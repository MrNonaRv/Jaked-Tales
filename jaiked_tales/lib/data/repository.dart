import '../models/models.dart';
import 'database_helper.dart';

class JaikedRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<void> checkInitialization(String username) async {
    await _dbHelper.ensureMinimumStoriesSeeded();
    await createOrSetUsername(username);
  }

  Future<UserProfile?> getUserProfile(String username) async {
    return await _dbHelper.getUserProfile(username);
  }

  Future<void> updateUserProfile(UserProfile profile) async {
    await _dbHelper.updateUserProfile(profile);
  }

  Future<bool> checkUsernameExists(String username) async {
    return await _dbHelper.checkUsernameExists(username);
  }

  Future<Story?> getStory(int id) async {
    return await _dbHelper.getStoryById(id);
  }

  Future<List<Question>> getQuestions(int storyId) async {
    return await _dbHelper.getQuestionsForStory(storyId);
  }

  Future<List<Story>> getAllStories() async {
    return await _dbHelper.getAllStories();
  }
  
  Future<List<UserProfile>> getAllUserProfiles() async {
    return await _dbHelper.getAllUserProfiles();
  }

  Future<void> unlockStory(String username, Story story, int cost) async {
    final currentProfile = await _dbHelper.getUserProfile(username);
    if (currentProfile != null && currentProfile.stars >= cost) {
      await _dbHelper.updateUserProfile(
        UserProfile(
          username: currentProfile.username,
          totalPoints: currentProfile.totalPoints,
          stars: currentProfile.stars - cost,
        ),
      );
      
      final updatedStory = Story(
        id: story.id,
        title: story.title,
        description: story.description,
        content: story.content,
        isUnlocked: true,
        cost: story.cost,
        imageUrl: story.imageUrl,
        category: story.category,
      );
      await _dbHelper.updateStory(updatedStory);
    }
  }

  Future<void> addPoints(String username, int points) async {
    final currentProfile = await _dbHelper.getUserProfile(username);
    if (currentProfile != null) {
      await _dbHelper.updateUserProfile(
        UserProfile(
          username: currentProfile.username,
          totalPoints: currentProfile.totalPoints + points,
          stars: currentProfile.stars + points,
        ),
      );
    }
  }

  Future<void> createOrSetUsername(String username) async {
    final currentProfile = await _dbHelper.getUserProfile(username);
    if (currentProfile == null) {
      await _dbHelper.createUserProfile(UserProfile(username: username));
    }
  }
}
