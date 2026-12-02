import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import '../../data/database_helper.dart';
import '../../models/models.dart';

class StoryQuizzesScreen extends StatefulWidget {
  final int? storyId;
  final String? storyCloudId;
  final String storyTitle;

  const StoryQuizzesScreen({
    super.key,
    this.storyId,
    this.storyCloudId,
    required this.storyTitle,
  });

  @override
  State<StoryQuizzesScreen> createState() => _StoryQuizzesScreenState();
}

class _StoryQuizzesScreenState extends State<StoryQuizzesScreen> {
  List<Question> _questions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    setState(() => _isLoading = true);

    // 1. Immediately load local SQLite questions (offline-first & instant)
    if (widget.storyId != null) {
      final localQuestions = await DatabaseHelper.instance.getQuestionsForStory(widget.storyId!);
      if (mounted) {
        setState(() {
          _questions = localQuestions;
          _isLoading = false;
        });
      }
    }

    // 2. Fetch and merge any Cloud Firestore questions in background
    try {
      Query query = FirebaseFirestore.instance.collection('questions');
      if (widget.storyCloudId != null && widget.storyCloudId!.isNotEmpty) {
        query = query.where('storyCloudId', isEqualTo: widget.storyCloudId);
      } else if (widget.storyId != null) {
        query = query.where('storyId', isEqualTo: widget.storyId);
      }

      final snap = await query.get().timeout(const Duration(seconds: 4));
      bool hasNewQuestions = false;
      for (var doc in snap.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final question = Question(
          cloudId: doc.id,
          storyId: widget.storyId ?? 0,
          questionText: data['questionText'] ?? '',
          optionA: data['optionA'] ?? '',
          optionB: data['optionB'] ?? '',
          optionC: data['optionC'] ?? '',
          optionD: data['optionD'] ?? '',
          correctOption: data['correctOption'] ?? 'A',
        );
        await DatabaseHelper.instance.insertOrUpdateQuestion(question);
        hasNewQuestions = true;
      }

      if (hasNewQuestions && widget.storyId != null && mounted) {
        final updatedList = await DatabaseHelper.instance.getQuestionsForStory(widget.storyId!);
        setState(() {
          _questions = updatedList;
        });
      }
    } catch (_) {
      // Offline fallback: keep local SQLite questions intact
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _deleteQuestion(Question question) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Question?'),
        content: Text('Are you sure you want to delete this question:\n"${question.questionText}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await DatabaseHelper.instance.deleteQuestion(question.id, question.cloudId);
      if (question.cloudId != null && question.cloudId!.isNotEmpty) {
        try {
          await FirebaseFirestore.instance.collection('questions').doc(question.cloudId).delete();
        } catch (_) {}
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Question deleted.')),
      );
      _loadQuestions();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Quizzes: ${widget.storyTitle}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadQuestions,
            tooltip: 'Refresh Quizzes',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _questions.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.quiz_outlined, size: 64, color: Colors.grey),
                        const SizedBox(height: 16),
                        const Text(
                          'No quizzes found for this story.',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Tap "+ New Question" below to add a question.',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _questions.length,
                  itemBuilder: (context, index) {
                    final q = _questions[index];
                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                          title: Text(
                            q.questionText.isNotEmpty ? q.questionText : 'Untitled Question',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 6),
                              Text('A: ${q.optionA}'),
                              Text('B: ${q.optionB}'),
                              Text('C: ${q.optionC}'),
                              Text('D: ${q.optionD}'),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade100,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(color: Colors.green.shade600),
                                    ),
                                    child: Text(
                                      'Correct: ${q.correctOption}',
                                      style: TextStyle(
                                        color: Colors.green.shade900,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    q.cloudId != null ? 'Synced' : 'Local',
                                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () async {
                                  await context.push('/admin/quizzes/form', extra: {
                                    'questionId': q.id,
                                    'questionCloudId': q.cloudId,
                                    'storyCloudId': widget.storyCloudId,
                                    'storyId': widget.storyId,
                                  });
                                  _loadQuestions();
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.red),
                                onPressed: () => _deleteQuestion(q),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await context.push('/admin/quizzes/form', extra: {
            'storyCloudId': widget.storyCloudId,
            'storyId': widget.storyId,
          });
          _loadQuestions();
        },
        icon: const Icon(Icons.add),
        label: const Text('New Question'),
      ),
    );
  }
}
