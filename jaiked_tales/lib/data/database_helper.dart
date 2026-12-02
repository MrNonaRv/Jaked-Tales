import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/models.dart';
import 'default_stories.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('jaiked_tales.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    final db = await openDatabase(
      path,
      version: 7,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
    await ensureMinimumStoriesSeeded(db);
    return db;
  }

  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Schema upgrade only. Data is synced from cloud.
    }
    if (oldVersion < 3) {
      await db.execute('ALTER TABLE stories ADD COLUMN category TEXT NOT NULL DEFAULT "All"');
    }
    if (oldVersion < 4) {
      await db.execute('ALTER TABLE user_profile ADD COLUMN lastLoginDate TEXT');
      await db.execute('ALTER TABLE user_profile ADD COLUMN currentStreak INTEGER NOT NULL DEFAULT 0');
      
      await db.execute('''
        CREATE TABLE quiz_history (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          username TEXT NOT NULL,
          storyId INTEGER NOT NULL,
          score INTEGER NOT NULL,
          totalQuestions INTEGER NOT NULL,
          date_taken TEXT NOT NULL
        )
      ''');
    }
    if (oldVersion < 5) {
      await db.execute('ALTER TABLE stories ADD COLUMN cloudId TEXT');
    }
    if (oldVersion < 6) {
      await db.execute('ALTER TABLE questions ADD COLUMN cloudId TEXT');
    }
    if (oldVersion < 7) {
      await db.execute('''
        CREATE TABLE story_history (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          username TEXT NOT NULL,
          storyId INTEGER NOT NULL,
          date_read TEXT NOT NULL
        )
      ''');
    }
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE stories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        cloudId TEXT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        content TEXT NOT NULL,
        isUnlocked INTEGER NOT NULL,
        cost INTEGER NOT NULL,
        imageUrl TEXT NOT NULL,
        category TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE questions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        cloudId TEXT,
        storyId INTEGER NOT NULL,
        questionText TEXT NOT NULL,
        optionA TEXT NOT NULL,
        optionB TEXT NOT NULL,
        optionC TEXT NOT NULL,
        optionD TEXT NOT NULL,
        correctOption TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE user_profile (
        username TEXT PRIMARY KEY,
        totalPoints INTEGER NOT NULL,
        stars INTEGER NOT NULL,
        lastLoginDate TEXT,
        currentStreak INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE quiz_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        storyId INTEGER NOT NULL,
        score INTEGER NOT NULL,
        totalQuestions INTEGER NOT NULL,
        date_taken TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE story_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        storyId INTEGER NOT NULL,
        date_read TEXT NOT NULL
      )
    ''');

    await ensureMinimumStoriesSeeded(db);
  }

  Future<void> ensureMinimumStoriesSeeded([Database? db]) async {
    final targetDb = db ?? await database;
    await cleanDuplicateStoriesAndQuestions(targetDb);

    final categories = ['Alamat', 'Pabula', 'Epiko', 'Kwentong Bayan'];

    // Fast check: check category counts in a single query
    final totalResult = await targetDb.rawQuery(
      'SELECT category, COUNT(*) as count FROM stories GROUP BY category',
    );
    final Map<String, int> categoryCounts = {};
    for (final row in totalResult) {
      final cat = row['category'] as String?;
      final count = row['count'] as int? ?? 0;
      if (cat != null) categoryCounts[cat] = count;
    }

    bool needsSeeding = false;
    for (final cat in categories) {
      if ((categoryCounts[cat] ?? 0) < 15) {
        needsSeeding = true;
        break;
      }
    }

    // If all categories have at least 15 stories, return immediately (sub-millisecond)
    if (!needsSeeding) return;

    final defaultStories = DefaultStoryData.getDefaultStories();
    final defaultQuestions = DefaultStoryData.getDefaultQuestions();

    await targetDb.transaction((txn) async {
      for (final category in categories) {
        if ((categoryCounts[category] ?? 0) < 15) {
          final categoryDefaults = defaultStories.where((s) => s.category == category).toList();
          for (final story in categoryDefaults) {
            final existing = await txn.query(
              'stories',
              where: 'TRIM(LOWER(title)) = ?',
              whereArgs: [story.title.trim().toLowerCase()],
            );
            int localStoryId;
            if (existing.isEmpty) {
              final storyMap = story.toMap();
              storyMap.remove('id');
              localStoryId = await txn.insert('stories', storyMap);
            } else {
              localStoryId = existing.first['id'] as int;
            }

            // Ensure questions are seeded for this story
            final qExisting = await txn.query(
              'questions',
              where: 'storyId = ?',
              whereArgs: [localStoryId],
            );
            if (qExisting.isEmpty) {
              final questionsForStory = defaultQuestions.where((q) => q.storyId == story.id).toList();
              for (final q in questionsForStory) {
                final qMap = q.toMap();
                qMap.remove('id');
                qMap['storyId'] = localStoryId;
                await txn.insert('questions', qMap);
              }
            }
          }
        }
      }
    });
  }

  /// Automatically cleans up duplicate stories and questions that may have been created
  /// due to mismatched cloud IDs or multiple syncs, preserving unlock status and user history.
  Future<void> cleanDuplicateStoriesAndQuestions([Database? db]) async {
    final targetDb = db ?? await database;

    // Fast check: If COUNT(*) equals COUNT(DISTINCT title), there are no duplicates to clean
    final checkResult = await targetDb.rawQuery(
      'SELECT COUNT(*) as total, COUNT(DISTINCT TRIM(LOWER(title))) as distinct_titles FROM stories',
    );
    if (checkResult.isNotEmpty) {
      final total = checkResult.first['total'] as int? ?? 0;
      final distinctTitles = checkResult.first['distinct_titles'] as int? ?? 0;
      if (total == distinctTitles) {
        return; // Fast path: Zero duplicate stories!
      }
    }

    // 1. Deduplicate stories by title
    final allStories = await targetDb.query('stories', orderBy: 'id ASC');
    final Map<String, List<Map<String, dynamic>>> storiesByTitle = {};
    for (final s in allStories) {
      final titleKey = (s['title'] as String? ?? '').trim().toLowerCase();
      if (titleKey.isEmpty) continue;
      storiesByTitle.putIfAbsent(titleKey, () => []).add(s);
    }

    for (final entry in storiesByTitle.entries) {
      final list = entry.value;
      if (list.length > 1) {
        // Prefer keeping the one with a non-default cloudId, else the first entry
        Map<String, dynamic> keeper = list.first;
        for (final item in list) {
          final cloudId = item['cloudId'] as String?;
          if (cloudId != null && cloudId.isNotEmpty && !cloudId.contains('_')) {
            keeper = item;
            break;
          }
        }
        final keeperId = keeper['id'] as int;

        // Ensure keeper preserves unlocked status if any duplicate was unlocked
        final anyUnlocked = list.any((item) => item['isUnlocked'] == 1);
        if (anyUnlocked && keeper['isUnlocked'] != 1) {
          await targetDb.update(
            'stories',
            {'isUnlocked': 1},
            where: 'id = ?',
            whereArgs: [keeperId],
          );
        }

        // Reassign foreign keys & delete duplicates
        for (final item in list) {
          final dupId = item['id'] as int;
          if (dupId == keeperId) continue;

          await targetDb.update(
            'questions',
            {'storyId': keeperId},
            where: 'storyId = ?',
            whereArgs: [dupId],
          );
          await targetDb.update(
            'story_history',
            {'storyId': keeperId},
            where: 'storyId = ?',
            whereArgs: [dupId],
          );
          await targetDb.update(
            'quiz_history',
            {'storyId': keeperId},
            where: 'storyId = ?',
            whereArgs: [dupId],
          );

          await targetDb.delete(
            'stories',
            where: 'id = ?',
            whereArgs: [dupId],
          );
        }
      }
    }

    // 2. Deduplicate questions by (storyId, questionText)
    final allQuestions = await targetDb.query('questions', orderBy: 'id ASC');
    final Map<String, List<int>> questionsByKey = {};
    for (final q in allQuestions) {
      final sId = q['storyId'];
      final qText = (q['questionText'] as String? ?? '').trim().toLowerCase();
      final key = '${sId}_$qText';
      questionsByKey.putIfAbsent(key, () => []).add(q['id'] as int);
    }

    for (final entry in questionsByKey.entries) {
      final ids = entry.value;
      if (ids.length > 1) {
        final idsToDelete = ids.sublist(1);
        for (final id in idsToDelete) {
          await targetDb.delete(
            'questions',
            where: 'id = ?',
            whereArgs: [id],
          );
        }
      }
    }
  }

  Future<UserProfile?> getUserProfile(String username) async {
    final db = await instance.database;
    final maps = await db.query(
      'user_profile',
      where: 'username = ?',
      whereArgs: [username],
    );

    if (maps.isNotEmpty) {
      return UserProfile.fromMap(maps.first);
    } else {
      return null;
    }
  }

  Future<void> createUserProfile(UserProfile profile) async {
    final db = await instance.database;
    await db.insert(
      'user_profile',
      profile.toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> updateUserProfile(UserProfile profile) async {
    final db = await instance.database;
    await db.update(
      'user_profile',
      profile.toMap(),
      where: 'username = ?',
      whereArgs: [profile.username],
    );
  }

  Future<List<UserProfile>> getTopStreaks({int limit = 10}) async {
    final db = await instance.database;
    final result = await db.query(
      'user_profile',
      orderBy: 'currentStreak DESC, totalPoints DESC',
      limit: limit,
    );
    return result.map((map) => UserProfile.fromMap(map)).toList();
  }

  Future<int> getTotalUsers() async {
    final db = await instance.database;
    final result = await db.rawQuery('SELECT COUNT(*) FROM user_profile');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getTotalQuizzesTaken() async {
    final db = await instance.database;
    final result = await db.rawQuery('SELECT COUNT(*) FROM quiz_history');
    return Sqflite.firstIntValue(result) ?? 0;
  }



  Future<List<Story>> getAllStories() async {
    final db = await instance.database;
    final maps = await db.query('stories');
    return maps.map((map) => Story.fromMap(map)).toList();
  }

  Future<void> updateStory(Story story) async {
    final db = await instance.database;
    await db.update(
      'stories',
      story.toMap(),
      where: 'id = ?',
      whereArgs: [story.id],
    );
  }

  Future<void> deleteStory(int id, [String? cloudId]) async {
    final db = await instance.database;
    await db.delete(
      'stories',
      where: 'id = ?',
      whereArgs: [id],
    );
    await db.delete(
      'questions',
      where: 'storyId = ?',
      whereArgs: [id],
    );
    await db.delete(
      'story_history',
      where: 'storyId = ?',
      whereArgs: [id],
    );
    await db.delete(
      'quiz_history',
      where: 'storyId = ?',
      whereArgs: [id],
    );
    if (cloudId != null && cloudId.isNotEmpty) {
      try {
        await FirebaseFirestore.instance.collection('stories').doc(cloudId).delete();
      } catch (_) {}
    }
  }

  Future<Map<int, int>> getQuestionCountsByStoryId() async {
    final db = await instance.database;
    final results = await db.rawQuery(
      'SELECT storyId, COUNT(*) as count FROM questions GROUP BY storyId',
    );
    final Map<int, int> counts = {};
    for (final row in results) {
      final sId = row['storyId'] as int?;
      final count = row['count'] as int? ?? 0;
      if (sId != null) counts[sId] = count;
    }
    return counts;
  }

  Future<void> insertOrUpdateStory(Story story) async {
    final db = await instance.database;
    List<Map<String, dynamic>> existing = [];

    // Match by cloudId first if available
    if (story.cloudId != null && story.cloudId!.isNotEmpty) {
      existing = await db.query(
        'stories',
        where: 'cloudId = ?',
        whereArgs: [story.cloudId],
      );
    }

    // Fallback: match by title to avoid duplicating seeded local stories
    if (existing.isEmpty && story.title.trim().isNotEmpty) {
      existing = await db.query(
        'stories',
        where: 'TRIM(LOWER(title)) = ?',
        whereArgs: [story.title.trim().toLowerCase()],
      );
    }

    if (existing.isNotEmpty) {
      final existingRow = existing.first;
      final existingId = existingRow['id'] as int;

      // Update existing record while preserving local SQLite primary key and unlocked status
      final mapToUpdate = story.toMap();
      mapToUpdate.remove('id');
      if (existingRow['isUnlocked'] == 1) {
        mapToUpdate['isUnlocked'] = 1;
      }
      await db.update(
        'stories',
        mapToUpdate,
        where: 'id = ?',
        whereArgs: [existingId],
      );
      return;
    }

    // Insert new story (omit id=0 so SQLite AUTOINCREMENT assigns a unique ID)
    final mapToInsert = story.toMap();
    if (story.id == 0) {
      mapToInsert.remove('id');
    }
    await db.insert('stories', mapToInsert);
  }

  Future<int?> getStoryIdByCloudId(String cloudId) async {
    final db = await instance.database;
    final maps = await db.query(
      'stories',
      columns: ['id'],
      where: 'cloudId = ?',
      whereArgs: [cloudId],
    );
    if (maps.isNotEmpty) {
      return maps.first['id'] as int;
    }
    return null;
  }

  Future<void> insertOrUpdateQuestion(Question question) async {
    final db = await instance.database;
    List<Map<String, dynamic>> existing = [];

    // Match by cloudId first
    if (question.cloudId != null && question.cloudId!.isNotEmpty) {
      existing = await db.query(
        'questions',
        where: 'cloudId = ?',
        whereArgs: [question.cloudId],
      );
    }

    // Fallback: match by storyId and questionText to prevent duplicating seeded questions
    if (existing.isEmpty && question.storyId != 0 && question.questionText.trim().isNotEmpty) {
      existing = await db.query(
        'questions',
        where: 'storyId = ? AND TRIM(LOWER(questionText)) = ?',
        whereArgs: [question.storyId, question.questionText.trim().toLowerCase()],
      );
    }

    if (existing.isNotEmpty) {
      final existingId = existing.first['id'] as int;
      final mapToUpdate = question.toMap();
      mapToUpdate.remove('id');
      await db.update(
        'questions',
        mapToUpdate,
        where: 'id = ?',
        whereArgs: [existingId],
      );
      return;
    }

    // Insert new question (omit id=0 so SQLite AUTOINCREMENT assigns a unique ID)
    final mapToInsert = question.toMap();
    if (question.id == 0) {
      mapToInsert.remove('id');
    }
    await db.insert('questions', mapToInsert);
  }

  Future<Story?> getStoryById(int storyId) async {
    final db = await instance.database;
    final maps = await db.query(
      'stories',
      where: 'id = ?',
      whereArgs: [storyId],
    );
    if (maps.isNotEmpty) {
      return Story.fromMap(maps.first);
    } else {
      return null;
    }
  }

  Future<List<Question>> getQuestionsForStory(int storyId) async {
    final db = await instance.database;
    final maps = await db.query(
      'questions',
      where: 'storyId = ?',
      whereArgs: [storyId],
    );
    return maps.map((map) => Question.fromMap(map)).toList();
  }

  Future<Question?> getQuestionById(int id) async {
    final db = await instance.database;
    final maps = await db.query(
      'questions',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Question.fromMap(maps.first);
    }
    return null;
  }

  Future<void> deleteQuestion(int id, [String? cloudId]) async {
    final db = await instance.database;
    await db.delete(
      'questions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<UserProfile>> getAllUserProfiles() async {
    final db = await instance.database;
    final maps = await db.query('user_profile', orderBy: 'totalPoints DESC');
    return maps.map((map) => UserProfile.fromMap(map)).toList();
  }

  Future<bool> checkUsernameExists(String username) async {
    final db = await instance.database;
    final maps = await db.query(
      'user_profile',
      where: 'username = ?',
      whereArgs: [username],
    );
    return maps.isNotEmpty;
  }

  Future<void> insertQuizHistory(QuizHistory history) async {
    final db = await instance.database;
    await db.insert('quiz_history', history.toMap());
  }

  Future<List<QuizHistory>> getQuizHistoryForUser(String username) async {
    final db = await instance.database;
    final maps = await db.query(
      'quiz_history',
      where: 'username = ?',
      whereArgs: [username],
      orderBy: 'date_taken DESC',
    );
    return maps.map((map) => QuizHistory.fromMap(map)).toList();
  }

  Future<void> insertStoryHistory(StoryHistory history) async {
    final db = await instance.database;
    await db.insert('story_history', history.toMap());
  }

  Future<List<StoryHistory>> getStoryHistoryForUser(String username) async {
    final db = await instance.database;
    final maps = await db.query(
      'story_history',
      where: 'username = ?',
      whereArgs: [username],
      orderBy: 'date_read DESC',
    );
    return maps.map((map) => StoryHistory.fromMap(map)).toList();
  }
}
