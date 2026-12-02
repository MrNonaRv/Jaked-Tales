import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/database_helper.dart';
import '../data/default_stories.dart';
import '../models/models.dart';
import '../providers/app_provider.dart';
import 'package:go_router/go_router.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _totalUsers = 0;
  int _totalQuizzes = 0;
  bool _isLoading = true;
  bool _isSyncing = false;
  bool _isSeedingCloud = false;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final users = await DatabaseHelper.instance.getTotalUsers();
    final quizzes = await DatabaseHelper.instance.getTotalQuizzesTaken();
    
    if (mounted) {
      setState(() {
        _totalUsers = users;
        _totalQuizzes = quizzes;
        _isLoading = false;
      });
    }
  }

  Future<void> _syncData() async {
    setState(() => _isSyncing = true);
    await context.read<AppProvider>().syncDataFromCloud();
    if (mounted) {
      setState(() => _isSyncing = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sync complete!')));
    }
  }

  Future<void> _seedCloudData() async {
    setState(() => _isSeedingCloud = true);
    try {
      final defaultStories = DefaultStoryData.getDefaultStories();
      final defaultQuestions = DefaultStoryData.getDefaultQuestions();
      final firestore = FirebaseFirestore.instance;

      int addedCount = 0;
      for (var story in defaultStories) {
        final existing = await firestore
            .collection('stories')
            .where('title', isEqualTo: story.title)
            .get();
        if (existing.docs.isEmpty) {
          final docRef = await firestore.collection('stories').add({
            'title': story.title,
            'description': story.description,
            'content': story.content,
            'category': story.category,
            'cost': story.cost,
            'isUnlocked': story.isUnlocked,
            'imageUrl': story.imageUrl,
            'createdAt': FieldValue.serverTimestamp(),
          });
          addedCount++;

          // Update local story with its cloudId
          await DatabaseHelper.instance.insertOrUpdateStory(
            Story(
              id: story.id,
              cloudId: docRef.id,
              title: story.title,
              description: story.description,
              content: story.content,
              isUnlocked: story.isUnlocked,
              cost: story.cost,
              imageUrl: story.imageUrl,
              category: story.category,
            ),
          );

          final questions = defaultQuestions.where((q) => q.storyId == story.id);
          for (var q in questions) {
            final qDocRef = await firestore.collection('questions').add({
              'storyCloudId': docRef.id,
              'storyId': story.id,
              'questionText': q.questionText,
              'optionA': q.optionA,
              'optionB': q.optionB,
              'optionC': q.optionC,
              'optionD': q.optionD,
              'correctOption': q.correctOption,
            });

            await DatabaseHelper.instance.insertOrUpdateQuestion(
              Question(
                id: q.id,
                cloudId: qDocRef.id,
                storyId: story.id,
                questionText: q.questionText,
                optionA: q.optionA,
                optionB: q.optionB,
                optionC: q.optionC,
                optionD: q.optionD,
                correctOption: q.correctOption,
              ),
            );
          }
        }
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Cloud seeding complete! Added $addedCount new stories.')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Cloud seed notice: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSeedingCloud = false);
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/splash'), // Go back to splash or onboarding
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'System Overview',
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          title: 'Total Users',
                          value: _totalUsers.toString(),
                          icon: Icons.people,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _StatCard(
                          title: 'Quizzes Taken',
                          value: _totalQuizzes.toString(),
                          icon: Icons.quiz,
                          color: Colors.purple,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    'Data Management',
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _isSyncing ? null : _syncData,
                    icon: _isSyncing 
                        ? const SizedBox(
                            width: 20, height: 20, 
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)
                          )
                        : const Icon(Icons.sync),
                    label: Text(_isSyncing ? 'Syncing Data...' : 'Sync Local Data (Check for Updates)'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: (_isSyncing || _isSeedingCloud) ? null : _seedCloudData,
                    icon: _isSeedingCloud
                        ? const SizedBox(
                            width: 20, height: 20, 
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)
                          )
                        : const Icon(Icons.cloud_upload),
                    label: Text(_isSeedingCloud ? 'Seeding Stories to Cloud...' : 'Seed Cloud Stories (Firestore - 10/category)'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: theme.colorScheme.tertiary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => context.push('/admin/stories'),
                    icon: const Icon(Icons.menu_book),
                    label: const Text('Manage Stories'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: theme.colorScheme.secondaryContainer,
                      foregroundColor: theme.colorScheme.onSecondaryContainer,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () => context.push('/admin/quizzes'),
                    icon: const Icon(Icons.quiz),
                    label: const Text('Manage Quizzes'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: theme.colorScheme.secondaryContainer,
                      foregroundColor: theme.colorScheme.onSecondaryContainer,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const Text(
                    'Note: Jaiked Tales operates on an Offline-First principle. '
                    'Click "Sync Local Data" when connected to the internet to download '
                    'the latest stories, folkstories, and system configurations.',
                    style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
