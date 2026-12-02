import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import '../data/repository.dart';

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../data/database_helper.dart';

class AppProvider with ChangeNotifier, WidgetsBindingObserver {
  final JaikedRepository _repository = JaikedRepository();

  String? _activeUsername;
  UserProfile? _userProfile;
  List<Story> _stories = [];
  List<UserProfile> _allUserProfiles = [];

  final AudioPlayer _audioPlayer = AudioPlayer();
  final AudioPlayer _sfxPlayer = AudioPlayer();
  bool _isMusicEnabled = true;

  static const String _musicPrefKey = 'isMusicEnabled';

  String? get activeUsername => _activeUsername;
  UserProfile? get userProfile => _userProfile;
  int get userPoints => _userProfile?.stars ?? 0;
  List<Story> get stories => _stories;
  List<UserProfile> get allUserProfiles => _allUserProfiles;
  bool get isMusicEnabled => _isMusicEnabled;

  AppProvider() {
    WidgetsBinding.instance.addObserver(this);
    _loadAllData();
    _initAudio();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden || state == AppLifecycleState.inactive) {
      if (_isMusicEnabled) {
        _audioPlayer.pause();
      }
    } else if (state == AppLifecycleState.resumed) {
      if (_isMusicEnabled) {
        _audioPlayer.resume();
      }
    }
  }

  Future<void> _initAudio() async {
    // Load saved preference
    final prefs = await SharedPreferences.getInstance();
    _isMusicEnabled = prefs.getBool(_musicPrefKey) ?? true;
    notifyListeners();

    await _audioPlayer.setReleaseMode(ReleaseMode.loop);
    await _sfxPlayer.setReleaseMode(ReleaseMode.release);
    if (_isMusicEnabled) {
      await _audioPlayer.play(AssetSource('audio/bg_music.mp4'));
    }
  }

  Future<void> toggleMusic(bool enabled) async {
    _isMusicEnabled = enabled;
    // Persist to SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_musicPrefKey, enabled);

    if (_isMusicEnabled) {
      _audioPlayer.play(AssetSource('audio/bg_music.mp4'));
    } else {
      _audioPlayer.pause();
    }
    notifyListeners();
  }

  Future<void> setMusicVolume(double volume) async {
    await _audioPlayer.setVolume(volume);
    if (_isMusicEnabled) {
      // Resume in case the OS paused it when SFX played
      await _audioPlayer.resume();
    }
  }

  Future<void> playSfx(String assetName) async {
    try {
      await _sfxPlayer.stop();
      await _sfxPlayer.play(AssetSource(assetName));
    } catch (_) {}
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _audioPlayer.dispose();
    _sfxPlayer.dispose();
    super.dispose();
  }


  Future<void> syncDataFromCloud() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('stories')
          .get()
          .timeout(const Duration(seconds: 4));
      final appDir = await getApplicationDocumentsDirectory();

      for (var doc in snapshot.docs) {
        final data = doc.data();
        
        // Handle image downloading with non-blocking caching
        String localImagePath = 'assets/images/logo.jpg';
        final rawImageUrl = data['imageUrl']?.toString().trim() ?? '';
        if (rawImageUrl.startsWith('http')) {
          final localFile = File('${appDir.path}/cover_${doc.id}_${rawImageUrl.hashCode}.img');
          if (await localFile.exists()) {
            localImagePath = localFile.path;
          } else {
            // Asynchronously download in background without blocking story sync
            http.get(Uri.parse(rawImageUrl)).timeout(const Duration(seconds: 5)).then((response) async {
              if (response.statusCode == 200) {
                await localFile.writeAsBytes(response.bodyBytes);
              }
            }).catchError((_) {});
          }
        } else if (rawImageUrl.isNotEmpty) {
          localImagePath = rawImageUrl;
        }

        final story = Story(
          cloudId: doc.id,
          title: data['title']?.toString() ?? 'Untitled',
          description: data['description']?.toString() ?? '',
          content: data['content']?.toString() ?? '',
          isUnlocked: data['isUnlocked'] == true,
          cost: data['cost'] is num
              ? (data['cost'] as num).toInt()
              : int.tryParse(data['cost']?.toString() ?? '') ?? 0,
          imageUrl: localImagePath,
          category: data['category']?.toString() ?? 'All',
        );

        await DatabaseHelper.instance.insertOrUpdateStory(story);
      }

      // Sync Questions with timeout
      final questionsSnapshot = await FirebaseFirestore.instance
          .collection('questions')
          .get()
          .timeout(const Duration(seconds: 4));
      for (var doc in questionsSnapshot.docs) {
        final data = doc.data();
        
        int localStoryId = 0;
        if (data['storyCloudId'] != null) {
           final fetchedId = await DatabaseHelper.instance.getStoryIdByCloudId(data['storyCloudId'].toString());
           if (fetchedId != null) {
              localStoryId = fetchedId;
           }
        } else if (data['storyId'] != null) {
           localStoryId = data['storyId'] is int ? data['storyId'] : int.tryParse(data['storyId'].toString()) ?? 0;
        }

        if (localStoryId == 0) continue; // Skip if we couldn't match it to a local story

        final question = Question(
          cloudId: doc.id,
          storyId: localStoryId,
          questionText: data['questionText'] ?? '',
          optionA: data['optionA'] ?? '',
          optionB: data['optionB'] ?? '',
          optionC: data['optionC'] ?? '',
          optionD: data['optionD'] ?? '',
          correctOption: data['correctOption'] ?? 'A',
        );

        await DatabaseHelper.instance.insertOrUpdateQuestion(question);
      }

      await _loadAllData();
    } catch (e) {
      debugPrint("Notice: Cloud sync completed with status: $e");
    }
  }
  Future<void> _loadAllData() async {
    await DatabaseHelper.instance.ensureMinimumStoriesSeeded();
    _stories = await _repository.getAllStories();
    _allUserProfiles = await _repository.getAllUserProfiles();
    notifyListeners();
  }

  Future<void> loadData() async {
    await _loadAllData();
  }

  Future<String?> createAccount(String name) async {
    final exists = await _repository.checkUsernameExists(name);
    if (exists) return "Username already taken";
    
    await _repository.createOrSetUsername(name);
    _activeUsername = name;
    await _updateLoginStreak(name);
    await _refreshUserData();
    return null;
  }

  Future<String?> loginAccount(String name) async {
    final exists = await _repository.checkUsernameExists(name);
    if (!exists) return "Username not found";
    
    _activeUsername = name;
    await _updateLoginStreak(name);
    await _refreshUserData();
    return null;
  }

  Future<void> _updateLoginStreak(String username) async {
    final profile = await _repository.getUserProfile(username);
    if (profile == null) return;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    int newStreak = profile.currentStreak;
    String todayStr = today.toIso8601String();

    if (profile.lastLoginDate != null) {
      final lastLogin = DateTime.parse(profile.lastLoginDate!);
      final difference = today.difference(lastLogin).inDays;

      if (difference == 1) {
        newStreak += 1;
      } else if (difference > 1) {
        newStreak = 1;
      }
    } else {
      newStreak = 1;
    }

    if (profile.lastLoginDate != todayStr || profile.currentStreak != newStreak) {
      final updatedProfile = UserProfile(
        username: profile.username,
        totalPoints: profile.totalPoints,
        stars: profile.stars,
        lastLoginDate: todayStr,
        currentStreak: newStreak,
      );
      await _repository.updateUserProfile(updatedProfile);
    }
  }

  Future<void> _refreshUserData() async {
    if (_activeUsername == null) return;
    _userProfile = await _repository.getUserProfile(_activeUsername!);
    _loadAllData(); // Reload stories and profiles
  }

  Future<Story?> getStory(int id) async {
    return await _repository.getStory(id);
  }

  Future<List<Question>> getQuestions(int storyId) async {
    return await _repository.getQuestions(storyId);
  }

  Future<void> unlockStory(Story story) async {
    if (_activeUsername == null) return;
    await _repository.unlockStory(_activeUsername!, story, story.cost);
    await _refreshUserData();
    playSfx('audio/sfx_unlock.wav');
  }

  Future<void> addPoints(int points) async {
    if (_activeUsername == null) return;
    await _repository.addPoints(_activeUsername!, points);
    await _refreshUserData();
  }

  Future<void> recordQuizHistory(int storyId, int score, int totalQuestions) async {
    if (_activeUsername == null) return;
    final history = QuizHistory(
      username: _activeUsername!,
      storyId: storyId,
      score: score,
      totalQuestions: totalQuestions,
      dateTaken: DateTime.now().toIso8601String(),
    );
    await DatabaseHelper.instance.insertQuizHistory(history);
  }

  Future<void> recordStoryHistory(int storyId) async {
    if (_activeUsername == null) return;
    final history = StoryHistory(
      username: _activeUsername!,
      storyId: storyId,
      dateRead: DateTime.now().toIso8601String(),
    );
    await DatabaseHelper.instance.insertStoryHistory(history);
  }
}
