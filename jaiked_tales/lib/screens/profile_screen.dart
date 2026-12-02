import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/app_provider.dart';
import '../data/database_helper.dart';
import '../models/models.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  final String? targetUsername;
  const ProfileScreen({super.key, this.targetUsername});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<QuizHistory> _history = [];
  List<StoryHistory> _storyHistory = [];
  bool _isLoading = true;

  UserProfile? _targetProfile;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final provider = context.read<AppProvider>();
    final username = widget.targetUsername ?? provider.activeUsername;
    
    if (username != null) {
      final history = await DatabaseHelper.instance.getQuizHistoryForUser(username);
      final storyHistory = await DatabaseHelper.instance.getStoryHistoryForUser(username);
      UserProfile? profile;
      if (widget.targetUsername != null) {
        profile = await DatabaseHelper.instance.getUserProfile(username);
      } else {
        profile = provider.userProfile;
      }
      
      if (mounted) {
        setState(() {
          _history = history;
          _storyHistory = storyHistory;
          _targetProfile = profile;
          _isLoading = false;
        });
      }
    } else {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<AppProvider>();
    final profile = widget.targetUsername != null ? _targetProfile : provider.userProfile;
    final isCurrentUser = widget.targetUsername == null || widget.targetUsername == provider.activeUsername;

    if (profile == null) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.targetUsername != null ? 'Profile' : 'My Profile')),
        body: const Center(child: Text('User not found.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(isCurrentUser ? 'My Profile' : '${profile.username}\'s Profile'),
        actions: [
          if (isCurrentUser)
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                context.go('/splash'); // Logout
              },
            )
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // User Stats Card
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: theme.colorScheme.primaryContainer,
                            child: Text(
                              profile.username.substring(0, 1).toUpperCase(),
                              style: theme.textTheme.headlineMedium?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            profile.username,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _StatItem(
                                icon: '⭐',
                                label: 'Stars',
                                value: profile.stars.toString(),
                              ),
                              _StatItem(
                                icon: '🔥',
                                label: 'Day Streak',
                                value: profile.currentStreak.toString(),
                              ),
                              _StatItem(
                                icon: '🏆',
                                label: 'Total Points',
                                value: profile.totalPoints.toString(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Reading History
                  Text(
                    'Reading History',
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  
                  if (_storyHistory.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Center(
                        child: Text(isCurrentUser ? 'No reading history yet. Go read a story!' : 'No reading history for this user.'),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _storyHistory.length,
                      itemBuilder: (context, index) {
                        final item = _storyHistory[index];
                        final date = DateTime.parse(item.dateRead);
                        final dateStr = DateFormat.yMMMd().add_jm().format(date);
                        
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.secondaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: const Text('📖', style: TextStyle(fontSize: 18)),
                            ),
                            title: Text('Story #${item.storyId}'),
                            subtitle: Text(dateStr),
                          ),
                        );
                      },
                    ),
                  const SizedBox(height: 32),
                  
                  // Quiz History
                  Text(
                    'Quiz History',
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  
                  if (_history.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Center(
                        child: Text(isCurrentUser ? 'No quiz history yet. Take a quiz!' : 'No quiz history for this user.'),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _history.length,
                      itemBuilder: (context, index) {
                        final item = _history[index];
                        final date = DateTime.parse(item.dateTaken);
                        final dateStr = DateFormat.yMMMd().add_jm().format(date);
                        
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: const Text('📝', style: TextStyle(fontSize: 18)),
                            ),
                            title: Text('Story #${item.storyId} Quiz'),
                            subtitle: Text(dateStr),
                            trailing: Text(
                              '${item.score}/${item.totalQuestions}',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 28)),
        const SizedBox(height: 8),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
