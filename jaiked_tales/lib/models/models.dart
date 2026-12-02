class Story {
  final int id;
  final String? cloudId;
  final String title;
  final String description;
  final String content;
  final bool isUnlocked;
  final int cost;
  final String imageUrl;
  final String category;

  Story({
    this.id = 0,
    this.cloudId,
    required this.title,
    required this.description,
    required this.content,
    required this.isUnlocked,
    required this.cost,
    required this.imageUrl,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'cloudId': cloudId,
      'title': title,
      'description': description,
      'content': content,
      'isUnlocked': isUnlocked ? 1 : 0,
      'cost': cost,
      'imageUrl': imageUrl,
      'category': category,
    };
  }

  factory Story.fromMap(Map<String, dynamic> map) {
    return Story(
      id: map['id'] as int,
      cloudId: map['cloudId'] as String?,
      title: map['title'] as String,
      description: map['description'] as String,
      content: map['content'] as String,
      isUnlocked: map['isUnlocked'] == 1,
      cost: map['cost'] as int,
      imageUrl: map['imageUrl'] as String,
      category: map['category'] as String? ?? 'All',
    );
  }
}

class Question {
  final int id;
  final String? cloudId;
  final int storyId;
  final String questionText;
  final String optionA;
  final String optionB;
  final String optionC;
  final String optionD;
  final String correctOption;

  Question({
    this.id = 0,
    this.cloudId,
    required this.storyId,
    required this.questionText,
    required this.optionA,
    required this.optionB,
    required this.optionC,
    required this.optionD,
    required this.correctOption,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'cloudId': cloudId,
      'storyId': storyId,
      'questionText': questionText,
      'optionA': optionA,
      'optionB': optionB,
      'optionC': optionC,
      'optionD': optionD,
      'correctOption': correctOption,
    };
  }

  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      id: map['id'] as int,
      cloudId: map['cloudId'] as String?,
      storyId: map['storyId'] as int,
      questionText: map['questionText'] as String,
      optionA: map['optionA'] as String,
      optionB: map['optionB'] as String,
      optionC: map['optionC'] as String,
      optionD: map['optionD'] as String,
      correctOption: map['correctOption'] as String,
    );
  }
}

class UserProfile {
  final String username;
  final int totalPoints;
  final int stars;
  final String? lastLoginDate;
  final int currentStreak;

  UserProfile({
    required this.username,
    this.totalPoints = 0,
    this.stars = 0,
    this.lastLoginDate,
    this.currentStreak = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'totalPoints': totalPoints,
      'stars': stars,
      'lastLoginDate': lastLoginDate,
      'currentStreak': currentStreak,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      username: map['username'] as String,
      totalPoints: map['totalPoints'] as int,
      stars: map['stars'] as int,
      lastLoginDate: map['lastLoginDate'] as String?,
      currentStreak: map['currentStreak'] as int? ?? 0,
    );
  }
}

class QuizHistory {
  final int? id;
  final String username;
  final int storyId;
  final int score;
  final int totalQuestions;
  final String dateTaken;

  QuizHistory({
    this.id,
    required this.username,
    required this.storyId,
    required this.score,
    required this.totalQuestions,
    required this.dateTaken,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'username': username,
      'storyId': storyId,
      'score': score,
      'totalQuestions': totalQuestions,
      'date_taken': dateTaken,
    };
    if (id != null && id! > 0) {
      map['id'] = id;
    }
    return map;
  }

  factory QuizHistory.fromMap(Map<String, dynamic> map) {
    return QuizHistory(
      id: map['id'] as int?,
      username: map['username'] as String,
      storyId: map['storyId'] as int,
      score: map['score'] as int,
      totalQuestions: map['totalQuestions'] as int,
      dateTaken: map['date_taken'] as String,
    );
  }
}

class StoryHistory {
  final int? id;
  final String username;
  final int storyId;
  final String dateRead;

  StoryHistory({
    this.id,
    required this.username,
    required this.storyId,
    required this.dateRead,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'username': username,
      'storyId': storyId,
      'date_read': dateRead,
    };
    if (id != null && id! > 0) {
      map['id'] = id;
    }
    return map;
  }

  factory StoryHistory.fromMap(Map<String, dynamic> map) {
    return StoryHistory(
      id: map['id'] as int?,
      username: map['username'] as String,
      storyId: map['storyId'] as int,
      dateRead: map['date_read'] as String,
    );
  }
}
