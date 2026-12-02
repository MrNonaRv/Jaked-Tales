import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import '../../data/database_helper.dart';
import '../../models/models.dart';

Color _getCategoryColor(String category) {
  switch (category.toLowerCase()) {
    case 'alamat':
      return const Color(0xFFD97706); // Warm Amber
    case 'pabula':
      return const Color(0xFF059669); // Emerald Green
    case 'epiko':
      return const Color(0xFFE11D48); // Rose / Crimson
    case 'kwentong bayan':
      return const Color(0xFF0284C7); // Sky Blue
    default:
      return const Color(0xFF7C3AED); // Violet
  }
}

class ManageStoriesScreen extends StatefulWidget {
  const ManageStoriesScreen({super.key});

  @override
  State<ManageStoriesScreen> createState() => _ManageStoriesScreenState();
}

class _ManageStoriesScreenState extends State<ManageStoriesScreen> {
  List<Story> _allStories = [];
  bool _isLoading = true;
  String _selectedCategory = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _standardCategories = ['All', 'Alamat', 'Pabula', 'Epiko', 'Kwentong Bayan'];

  @override
  void initState() {
    super.initState();
    _loadStories();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadStories() async {
    setState(() => _isLoading = true);

    // 1. Immediately load all stories from local SQLite (instant & offline-first)
    final localStories = await DatabaseHelper.instance.getAllStories();
    if (mounted) {
      setState(() {
        _allStories = localStories;
        _isLoading = false;
      });
    }

    // 2. Fetch updates from Cloud Firestore in background if connected
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .get()
          .timeout(const Duration(seconds: 4));

      bool hasUpdates = false;
      for (var doc in snap.docs) {
        final data = doc.data();
        final story = Story(
          cloudId: doc.id,
          title: data['title']?.toString() ?? 'Untitled',
          description: data['description']?.toString() ?? '',
          content: data['content']?.toString() ?? '',
          isUnlocked: data['isUnlocked'] == true,
          cost: data['cost'] is num
              ? (data['cost'] as num).toInt()
              : int.tryParse(data['cost']?.toString() ?? '') ?? 0,
          imageUrl: data['imageUrl']?.toString() ?? 'assets/images/logo.jpg',
          category: data['category']?.toString() ?? 'All',
        );
        await DatabaseHelper.instance.insertOrUpdateStory(story);
        hasUpdates = true;
      }

      if (hasUpdates && mounted) {
        final refreshed = await DatabaseHelper.instance.getAllStories();
        setState(() {
          _allStories = refreshed;
        });
      }
    } catch (_) {
      // Offline fallback
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _deleteStory(Story story) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Story?'),
        content: Text(
          'Are you sure you want to delete "${story.title}"?\n\n'
          'This will also remove any quiz questions associated with this story.',
        ),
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
      await DatabaseHelper.instance.deleteStory(story.id, story.cloudId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Deleted "${story.title}".')),
      );
      _loadStories();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Filter stories by category and search text
    final filteredStories = _allStories.where((story) {
      final matchesCategory = _selectedCategory == 'All' ||
          story.category.toLowerCase() == _selectedCategory.toLowerCase();
      final matchesSearch = _searchQuery.isEmpty ||
          story.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          story.description.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Stories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Stories',
            onPressed: _loadStories,
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Search Bar ──────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search stories by title or description...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) => setState(() => _searchQuery = val.trim()),
            ),
          ),

          // ── Category Filter Tabs ────────────────────────────────────
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _standardCategories.length,
              itemBuilder: (context, index) {
                final cat = _standardCategories[index];
                final isSelected = _selectedCategory == cat;
                
                // Count stories in this category
                final count = cat == 'All'
                    ? _allStories.length
                    : _allStories.where((s) => s.category.toLowerCase() == cat.toLowerCase()).length;

                final catColor = cat == 'All' ? theme.colorScheme.primary : _getCategoryColor(cat);

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  child: FilterChip(
                    label: Text(
                      '$cat ($count)',
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected ? Colors.white : theme.colorScheme.onSurface,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: catColor,
                    checkmarkColor: Colors.white,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected ? catColor : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    onSelected: (_) {
                      setState(() => _selectedCategory = cat);
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 4),

          // ── Stories List ───────────────────────────────────────────
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredStories.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.menu_book, size: 64, color: Colors.grey.shade400),
                              const SizedBox(height: 16),
                              Text(
                                _searchQuery.isNotEmpty
                                    ? 'No stories match "$_searchQuery".'
                                    : 'No stories found in $_selectedCategory.',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Tap "+ New Story" below to add a story.',
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                        itemCount: filteredStories.length,
                        itemBuilder: (context, index) {
                          final story = filteredStories[index];
                          final catColor = _getCategoryColor(story.category);

                          return Card(
                            elevation: 1.5,
                            margin: const EdgeInsets.only(bottom: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(color: catColor.withValues(alpha: 0.3), width: 1),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Category color indicator bar
                                      Container(
                                        width: 4,
                                        height: 44,
                                        decoration: BoxDecoration(
                                          color: catColor,
                                          borderRadius: BorderRadius.circular(2),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              story.title,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              story.description.isNotEmpty
                                                  ? story.description
                                                  : 'No description provided.',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: theme.colorScheme.onSurfaceVariant,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  const Divider(height: 1),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      // Category pill
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: catColor.withValues(alpha: 0.15),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          story.category.toUpperCase(),
                                          style: TextStyle(
                                            color: catColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      // Unlocked or cost badge
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: story.isUnlocked
                                              ? Colors.green.shade50
                                              : Colors.amber.shade50,
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          story.isUnlocked ? 'Unlocked' : '${story.cost} ⭐',
                                          style: TextStyle(
                                            color: story.isUnlocked ? Colors.green.shade800 : Colors.amber.shade900,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                      // Action buttons
                                      IconButton(
                                        icon: const Icon(Icons.quiz_outlined, color: Colors.purple, size: 20),
                                        tooltip: 'Manage Quizzes',
                                        onPressed: () {
                                          context.push('/admin/quizzes/list', extra: {
                                            'storyId': story.id,
                                            'storyCloudId': story.cloudId,
                                            'storyTitle': story.title,
                                          });
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.edit_outlined, color: Colors.blue, size: 20),
                                        tooltip: 'Edit Story',
                                        onPressed: () async {
                                          await context.push('/admin/stories/form', extra: {
                                            'localId': story.id,
                                            'cloudId': story.cloudId,
                                            'category': story.category,
                                          });
                                          _loadStories();
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                                        tooltip: 'Delete Story',
                                        onPressed: () => _deleteStory(story),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          // Pass currently selected category to pre-select it in the form
          final initialCat = _selectedCategory != 'All' ? _selectedCategory : 'Alamat';
          await context.push('/admin/stories/form', extra: {
            'category': initialCat,
          });
          _loadStories();
        },
        icon: const Icon(Icons.add),
        label: Text(_selectedCategory != 'All' ? 'New $_selectedCategory Story' : 'New Story'),
      ),
    );
  }
}
