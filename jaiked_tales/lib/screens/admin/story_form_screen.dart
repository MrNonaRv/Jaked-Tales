import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/database_helper.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';

class StoryFormScreen extends StatefulWidget {
  final String? cloudId;
  final int? localId;
  final String? initialCategory;

  const StoryFormScreen({
    super.key,
    this.cloudId,
    this.localId,
    this.initialCategory,
  });

  @override
  State<StoryFormScreen> createState() => _StoryFormScreenState();
}

class _StoryFormScreenState extends State<StoryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _contentController = TextEditingController();
  final _costController = TextEditingController(text: '20');
  final _imageUrlController = TextEditingController();
  
  String _selectedCategory = 'Alamat';
  bool _isUnlocked = true;
  bool _isLoading = false;

  final List<String> _categories = ['Alamat', 'Pabula', 'Epiko', 'Kwentong Bayan'];

  @override
  void initState() {
    super.initState();
    if (widget.initialCategory != null && _categories.contains(widget.initialCategory)) {
      _selectedCategory = widget.initialCategory!;
    }
    if (widget.localId != null || widget.cloudId != null) {
      _loadStoryData();
    }
  }
  
  Future<void> _loadStoryData() async {
    setState(() => _isLoading = true);

    // 1. Try loading from local SQLite first
    if (widget.localId != null) {
      final localStory = await DatabaseHelper.instance.getStoryById(widget.localId!);
      if (localStory != null) {
        _titleController.text = localStory.title;
        _descriptionController.text = localStory.description;
        _contentController.text = localStory.content;
        _costController.text = localStory.cost.toString();
        _isUnlocked = localStory.isUnlocked;
        _imageUrlController.text = localStory.imageUrl;
        if (_categories.contains(localStory.category)) {
          _selectedCategory = localStory.category;
        }
        if (mounted) setState(() => _isLoading = false);
        return;
      }
    }

    // 2. Fallback to Cloud Firestore
    if (widget.cloudId != null && widget.cloudId!.isNotEmpty) {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.cloudId)
            .get()
            .timeout(const Duration(seconds: 4));
        if (doc.exists) {
          final data = doc.data()!;
          _titleController.text = data['title'] ?? '';
          _descriptionController.text = data['description'] ?? '';
          _contentController.text = data['content'] ?? '';
          
          String category = data['category'] ?? 'Alamat';
          if (_categories.contains(category)) {
            _selectedCategory = category;
          }

          _costController.text = (data['cost'] ?? 0).toString();
          _isUnlocked = data['isUnlocked'] ?? true;
          _imageUrlController.text = data['imageUrl'] ?? '';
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

  String _formatImageUrl(String url) {
    if (url.contains('drive.google.com/file/d/')) {
      final regex = RegExp(r'/d/([a-zA-Z0-9_-]+)');
      final match = regex.firstMatch(url);
      if (match != null) {
        return 'https://drive.google.com/uc?id=${match.group(1)}';
      }
    }
    return url;
  }

  Future<void> _saveStory() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);
    
    try {
      final formattedImageUrl = _formatImageUrl(_imageUrlController.text.trim());
      final cost = int.tryParse(_costController.text) ?? 0;

      // 1. Save or update locally in SQLite (ensures instant offline availability)
      final story = Story(
        id: widget.localId ?? 0,
        cloudId: widget.cloudId,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        content: _contentController.text.trim(),
        category: _selectedCategory,
        cost: cost,
        isUnlocked: _isUnlocked,
        imageUrl: formattedImageUrl.isNotEmpty ? formattedImageUrl : 'assets/images/logo.jpg',
      );

      await DatabaseHelper.instance.insertOrUpdateStory(story);

      // 2. Synchronize to Cloud Firestore if reachable
      try {
        final storyData = {
          'title': _titleController.text.trim(),
          'description': _descriptionController.text.trim(),
          'content': _contentController.text.trim(),
          'category': _selectedCategory,
          'cost': cost,
          'isUnlocked': _isUnlocked,
          'imageUrl': formattedImageUrl,
          'updatedAt': FieldValue.serverTimestamp(),
        };

        if (widget.cloudId == null) {
          storyData['createdAt'] = FieldValue.serverTimestamp();
          final docRef = await FirebaseFirestore.instance
              .collection('stories')
              .add(storyData)
              .timeout(const Duration(seconds: 4));

          // Update local story with the new cloud ID
          await DatabaseHelper.instance.insertOrUpdateStory(
            Story(
              id: widget.localId ?? 0,
              cloudId: docRef.id,
              title: _titleController.text.trim(),
              description: _descriptionController.text.trim(),
              content: _contentController.text.trim(),
              category: _selectedCategory,
              cost: cost,
              isUnlocked: _isUnlocked,
              imageUrl: formattedImageUrl.isNotEmpty ? formattedImageUrl : 'assets/images/logo.jpg',
            ),
          );
        } else {
          await FirebaseFirestore.instance
              .collection('stories')
              .doc(widget.cloudId)
              .update(storyData)
              .timeout(const Duration(seconds: 4));
        }
      } catch (e) {
        debugPrint('Cloud sync skipped: $e');
      }

      if (mounted) {
        await context.read<AppProvider>().loadData();
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Story saved successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        context.pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving story: $e'),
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
    final isEditing = widget.localId != null || widget.cloudId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Story' : 'Add New Story'),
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
                      controller: _imageUrlController,
                      decoration: const InputDecoration(
                        labelText: 'Cover Image URL (Optional)', 
                        border: OutlineInputBorder(),
                        hintText: 'e.g. https://imgur.com/your-image.jpg',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder()),
                      validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _descriptionController,
                      decoration: const InputDecoration(labelText: 'Short Description', border: OutlineInputBorder()),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedCategory,
                      decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                      items: _categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _selectedCategory = val);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _costController,
                      decoration: const InputDecoration(labelText: 'Cost (Stars needed to unlock)', border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      title: const Text('Is Unlocked by Default?'),
                      value: _isUnlocked,
                      onChanged: (val) => setState(() => _isUnlocked = val),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _contentController,
                      decoration: const InputDecoration(
                        labelText: 'Story Content', 
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                        hintText: 'Type your story here. Use double line breaks to separate pages.',
                      ),
                      maxLines: 15,
                      validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _saveStory,
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: const Text('Save Story', style: TextStyle(fontSize: 16)),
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
    _titleController.dispose();
    _descriptionController.dispose();
    _contentController.dispose();
    _costController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }
}
