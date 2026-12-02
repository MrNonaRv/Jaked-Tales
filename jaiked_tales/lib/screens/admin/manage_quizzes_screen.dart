import 'package:flutter/material.dart';
import 'package:jaiked_tales/data/database_helper.dart';
import 'package:jaiked_tales/models/models.dart';
import 'package:go_router/go_router.dart';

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

class ManageQuizzesScreen extends StatefulWidget {
  const ManageQuizzesScreen({super.key});

  @override
  State<ManageQuizzesScreen> createState() => _ManageQuizzesScreenState();
}

class _ManageQuizzesScreenState extends State<ManageQuizzesScreen> {
  List<Story> _allStories = [];
  Map<int, int> _questionCounts = {};
  bool _isLoading = true;
  String _selectedCategory = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _standardCategories = ['All', 'Alamat', 'Pabula', 'Epiko', 'Kwentong Bayan'];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final stories = await DatabaseHelper.instance.getAllStories();
    final counts = await DatabaseHelper.instance.getQuestionCountsByStoryId();
    if (mounted) {
      setState(() {
        _allStories = stories;
        _questionCounts = counts;
        _isLoading = false;
      });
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
          story.title.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Quizzes by Story'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Quizzes',
            onPressed: _loadData,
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
                hintText: 'Search story for quizzes...',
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

          // ── Stories & Quiz Counts List ──────────────────────────────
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
                              Icon(Icons.quiz_outlined, size: 64, color: Colors.grey.shade400),
                              const SizedBox(height: 16),
                              Text(
                                _searchQuery.isNotEmpty
                                    ? 'No stories match "$_searchQuery".'
                                    : 'No stories found in $_selectedCategory.',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                        itemCount: filteredStories.length,
                        itemBuilder: (context, index) {
                          final story = filteredStories[index];
                          final catColor = _getCategoryColor(story.category);
                          final questionCount = _questionCounts[story.id] ?? 0;

                          return Card(
                            elevation: 1.5,
                            margin: const EdgeInsets.only(bottom: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(color: catColor.withValues(alpha: 0.3), width: 1),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: () async {
                                await context.push('/admin/quizzes/list', extra: {
                                  'storyId': story.id,
                                  'storyCloudId': story.cloudId,
                                  'storyTitle': story.title,
                                });
                                _loadData();
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Row(
                                  children: [
                                    // Category color indicator bar
                                    Container(
                                      width: 4,
                                      height: 52,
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
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              // Category badge
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: catColor.withValues(alpha: 0.15),
                                                  borderRadius: BorderRadius.circular(6),
                                                ),
                                                child: Text(
                                                  story.category.toUpperCase(),
                                                  style: TextStyle(
                                                    color: catColor,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 10,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              // Question count badge
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: questionCount > 0
                                                      ? Colors.green.shade50
                                                      : Colors.orange.shade50,
                                                  borderRadius: BorderRadius.circular(6),
                                                  border: Border.all(
                                                    color: questionCount > 0
                                                        ? Colors.green.shade300
                                                        : Colors.orange.shade300,
                                                    width: 1,
                                                  ),
                                                ),
                                                child: Text(
                                                  '$questionCount ${questionCount == 1 ? 'Question' : 'Questions'}',
                                                  style: TextStyle(
                                                    color: questionCount > 0
                                                        ? Colors.green.shade900
                                                        : Colors.orange.shade900,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 11,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    // Quick Add Question Button
                                    IconButton(
                                      icon: const Icon(Icons.add_circle_outline, color: Colors.blue),
                                      tooltip: 'Add Question to this story',
                                      onPressed: () async {
                                        await context.push('/admin/quizzes/form', extra: {
                                          'storyId': story.id,
                                          'storyCloudId': story.cloudId,
                                        });
                                        _loadData();
                                      },
                                    ),
                                    const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
