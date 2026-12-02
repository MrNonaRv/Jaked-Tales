import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import '../../data/database_helper.dart';
import '../../models/models.dart';

class QuizFormScreen extends StatefulWidget {
  final int? questionId;
  final String? questionCloudId;
  final String? storyCloudId;
  final int? storyId;

  const QuizFormScreen({
    super.key,
    this.questionId,
    this.questionCloudId,
    this.storyCloudId,
    this.storyId,
  });

  @override
  State<QuizFormScreen> createState() => _QuizFormScreenState();
}

class _QuizFormScreenState extends State<QuizFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _questionTextController = TextEditingController();
  final _optionAController = TextEditingController();
  final _optionBController = TextEditingController();
  final _optionCController = TextEditingController();
  final _optionDController = TextEditingController();
  
  String _correctOption = 'A';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.questionId != null || widget.questionCloudId != null) {
      _loadQuestionData();
    }
  }

  Future<void> _loadQuestionData() async {
    setState(() => _isLoading = true);

    // 1. Try loading from local SQLite first
    if (widget.questionId != null) {
      final localQ = await DatabaseHelper.instance.getQuestionById(widget.questionId!);
      if (localQ != null) {
        _questionTextController.text = localQ.questionText;
        _optionAController.text = localQ.optionA;
        _optionBController.text = localQ.optionB;
        _optionCController.text = localQ.optionC;
        _optionDController.text = localQ.optionD;
        _correctOption = localQ.correctOption;
        if (mounted) setState(() => _isLoading = false);
        return;
      }
    }

    // 2. Fallback to Cloud Firestore
    if (widget.questionCloudId != null && widget.questionCloudId!.isNotEmpty) {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('questions')
            .doc(widget.questionCloudId)
            .get()
            .timeout(const Duration(seconds: 4));
        if (doc.exists) {
          final data = doc.data()!;
          _questionTextController.text = data['questionText'] ?? '';
          _optionAController.text = data['optionA'] ?? '';
          _optionBController.text = data['optionB'] ?? '';
          _optionCController.text = data['optionC'] ?? '';
          _optionDController.text = data['optionD'] ?? '';
          _correctOption = data['correctOption'] ?? 'A';
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Notice: Could not fetch cloud details: $e')),
          );
        }
      }
    }

    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _saveQuestion() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);
    
    try {
      // 1. Save or update locally in SQLite (ensures offline reliability)
      final question = Question(
        id: widget.questionId ?? 0,
        cloudId: widget.questionCloudId,
        storyId: widget.storyId ?? 0,
        questionText: _questionTextController.text.trim(),
        optionA: _optionAController.text.trim(),
        optionB: _optionBController.text.trim(),
        optionC: _optionCController.text.trim(),
        optionD: _optionDController.text.trim(),
        correctOption: _correctOption,
      );

      await DatabaseHelper.instance.insertOrUpdateQuestion(question);

      // 2. Synchronize to Cloud Firestore if connected
      try {
        final questionData = {
          if (widget.storyCloudId != null)
            'storyCloudId': widget.storyCloudId
          else if (widget.storyId != null)
            'storyId': widget.storyId,
          'questionText': _questionTextController.text.trim(),
          'optionA': _optionAController.text.trim(),
          'optionB': _optionBController.text.trim(),
          'optionC': _optionCController.text.trim(),
          'optionD': _optionDController.text.trim(),
          'correctOption': _correctOption,
          'updatedAt': FieldValue.serverTimestamp(),
        };

        if (widget.questionCloudId == null) {
          questionData['createdAt'] = FieldValue.serverTimestamp();
          final docRef = await FirebaseFirestore.instance
              .collection('questions')
              .add(questionData)
              .timeout(const Duration(seconds: 4));

          // Update local record with the new cloud ID
          await DatabaseHelper.instance.insertOrUpdateQuestion(
            Question(
              id: widget.questionId ?? 0,
              cloudId: docRef.id,
              storyId: widget.storyId ?? 0,
              questionText: _questionTextController.text.trim(),
              optionA: _optionAController.text.trim(),
              optionB: _optionBController.text.trim(),
              optionC: _optionCController.text.trim(),
              optionD: _optionDController.text.trim(),
              correctOption: _correctOption,
            ),
          );
        } else {
          await FirebaseFirestore.instance
              .collection('questions')
              .doc(widget.questionCloudId)
              .update(questionData)
              .timeout(const Duration(seconds: 4));
        }
      } catch (e) {
        debugPrint('Cloud sync skipped: $e');
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Question saved successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        context.pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving question: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.questionId != null || widget.questionCloudId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Question' : 'Add New Question'),
      ),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _questionTextController,
                      decoration: const InputDecoration(labelText: 'Question Text', border: OutlineInputBorder()),
                      maxLines: 3,
                      validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _optionAController,
                      decoration: const InputDecoration(labelText: 'Option A', border: OutlineInputBorder()),
                      validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _optionBController,
                      decoration: const InputDecoration(labelText: 'Option B', border: OutlineInputBorder()),
                      validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _optionCController,
                      decoration: const InputDecoration(labelText: 'Option C', border: OutlineInputBorder()),
                      validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _optionDController,
                      decoration: const InputDecoration(labelText: 'Option D', border: OutlineInputBorder()),
                      validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _correctOption,
                      decoration: const InputDecoration(labelText: 'Correct Option', border: OutlineInputBorder()),
                      items: const [
                        DropdownMenuItem(value: 'A', child: Text('A')),
                        DropdownMenuItem(value: 'B', child: Text('B')),
                        DropdownMenuItem(value: 'C', child: Text('C')),
                        DropdownMenuItem(value: 'D', child: Text('D')),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _correctOption = val);
                        }
                      },
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: _saveQuestion,
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: const Text('Save Question', style: TextStyle(fontSize: 16)),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
    );
  }

  @override
  void dispose() {
    _questionTextController.dispose();
    _optionAController.dispose();
    _optionBController.dispose();
    _optionCController.dispose();
    _optionDController.dispose();
    super.dispose();
  }
}
