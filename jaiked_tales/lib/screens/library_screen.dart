import 'dart:io';
import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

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

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final allStories = provider.stories;
    
    // Extract unique categories with predefined standard ordering
    final predefinedOrder = ['All', 'Alamat', 'Pabula', 'Epiko', 'Kwentong Bayan'];
    final categories = <String>['All'];
    for (var cat in predefinedOrder) {
      if (cat != 'All' && allStories.any((s) => s.category == cat) && !categories.contains(cat)) {
        categories.add(cat);
      }
    }
    for (var story in allStories) {
      if (!categories.contains(story.category)) {
        categories.add(story.category);
      }
    }

    // Filter stories
    final stories = _selectedCategory == 'All' 
        ? allStories 
        : allStories.where((s) => s.category == _selectedCategory).toList();

    final points = provider.userPoints;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Story Library',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 24,
            shadows: [
              Shadow(offset: Offset(0, 1.5), blurRadius: 4.0, color: Colors.black),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: _AnimatedPointsBadge(points: points),
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Underlying background visual
          Image.asset(
            'assets/images/backgrounds/onboarding_bg.jpg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: const Color(0xFF064E3B),
            ),
          ),
          // Atmospheric dark tropical vignette gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF0F172A).withValues(alpha: 0.72),
                  const Color(0xFF064E3B).withValues(alpha: 0.65),
                  const Color(0xFF022C22).withValues(alpha: 0.88),
                ],
              ),
            ),
          ),
          // Content Area
          SafeArea(
            child: Column(
              children: [
                // Category Filter with Frosted Glass Chips
                SizedBox(
                  height: 52,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 3.0),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected = category == _selectedCategory;
                      final count = category == 'All' 
                          ? allStories.length 
                          : allStories.where((s) => s.category == category).length;
                      return Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF059669).withValues(alpha: 0.88)
                                    : const Color(0xFF0F172A).withValues(alpha: 0.52),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFF34D399)
                                      : Colors.white.withValues(alpha: 0.28),
                                  width: isSelected ? 2.0 : 1.2,
                                ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: const Color(0xFF10B981).withValues(alpha: 0.4),
                                          blurRadius: 10,
                                          offset: const Offset(0, 3),
                                        )
                                      ]
                                    : [],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(20),
                                  onTap: () {
                                    setState(() {
                                      _selectedCategory = category;
                                    });
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          category,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                                            fontSize: 14,
                                            shadows: const [
                                              Shadow(offset: Offset(0, 1), blurRadius: 3, color: Colors.black),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? Colors.black.withValues(alpha: 0.3)
                                                : Colors.white.withValues(alpha: 0.18),
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            '$count',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                // Stories List
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: stories.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 18),
                    itemBuilder: (context, index) {
                      final story = stories[index];
                      return _StoryCard(
                        story: story,
                        userPoints: points,
                        index: index,
                        onReadClick: () => context.push('/story/${story.id}'),
                        onUnlockClick: () async {
                          await _showUnlockDialog(context, story, provider);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Animated unlock confirmation dialog
  static Future<void> _showUnlockDialog(BuildContext context, Story story, AppProvider provider) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      builder: (ctx) => _UnlockDialog(story: story),
    );
    if (confirmed == true && context.mounted) {
      await provider.unlockStory(story);
      if (context.mounted) {
        _showUnlockSuccessOverlay(context, story);
      }
    }
  }

  // Full-screen success overlay after unlocking
  static void _showUnlockSuccessOverlay(BuildContext context, Story story) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (ctx) => _UnlockSuccessOverlay(
        storyTitle: story.title,
        onDone: () => entry.remove(),
      ),
    );
    overlay.insert(entry);
  }
}

// ─────────────────────────────────────────────────────────────────
// Animated points badge
// ─────────────────────────────────────────────────────────────────
class _AnimatedPointsBadge extends StatefulWidget {
  final int points;
  const _AnimatedPointsBadge({required this.points});

  @override
  State<_AnimatedPointsBadge> createState() => _AnimatedPointsBadgeState();
}

class _AnimatedPointsBadgeState extends State<_AnimatedPointsBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _scaleAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.4), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.4, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void didUpdateWidget(_AnimatedPointsBadge old) {
    super.didUpdateWidget(old);
    if (old.points != widget.points) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnim,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFFEF3C7),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFFFC107), width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('⭐', style: TextStyle(fontSize: 16)),
            const SizedBox(width: 4),
            Text(
              '${widget.points}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF92400E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// Story card with staggered entrance animation
// ─────────────────────────────────────────────────────────────────
class _StoryCard extends StatefulWidget {
  final Story story;
  final int userPoints;
  final int index;
  final VoidCallback onReadClick;
  final VoidCallback onUnlockClick;

  const _StoryCard({
    required this.story,
    required this.userPoints,
    required this.index,
    required this.onReadClick,
    required this.onUnlockClick,
  });

  @override
  State<_StoryCard> createState() => _StoryCardState();
}

class _StoryCardState extends State<_StoryCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    // Snappy entrance stagger capped at 125ms total so all cards load immediately
    final staggerDelay = (widget.index < 5 ? widget.index * 25 : 0);
    if (staggerDelay == 0) {
      _controller.forward();
    } else {
      Future.delayed(Duration(milliseconds: staggerDelay), () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final story = widget.story;
    final canAfford = widget.userPoints >= story.cost;

    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            color: story.isUnlocked
                ? const Color(0xFF0F172A).withValues(alpha: 0.78)
                : const Color(0xFF0F172A).withValues(alpha: 0.90),
            borderRadius: BorderRadius.circular(24.0),
            border: Border.all(
              color: story.isUnlocked
                  ? const Color(0xFF34D399).withValues(alpha: 0.55)
                  : Colors.white.withValues(alpha: 0.22),
              width: story.isUnlocked ? 2.0 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: (story.isUnlocked ? const Color(0xFF059669) : Colors.black).withValues(alpha: 0.30),
                blurRadius: 14,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Cover image with lock overlay
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.0),
                      child: Stack(
                        children: [
                          if (story.imageUrl.startsWith('assets/'))
                            Image.asset(
                              story.imageUrl,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 200,
                                  color: Colors.black.withValues(alpha: 0.5),
                                  child: const Icon(Icons.image_not_supported,
                                      size: 50, color: Colors.white70),
                                );
                              },
                            )
                          else
                            Image.file(
                              File(story.imageUrl),
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 200,
                                  color: Colors.black.withValues(alpha: 0.5),
                                  child: const Icon(Icons.image_not_supported,
                                      size: 50, color: Colors.white70),
                                );
                              },
                            ),
                          // Lock overlay for locked stories
                          if (!story.isUnlocked)
                            Positioned.fill(
                              child: Container(
                                color: Colors.black.withValues(alpha: 0.55),
                                child: Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text('🔒', style: TextStyle(fontSize: 42)),
                                      const SizedBox(height: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(alpha: 0.75),
                                          borderRadius: BorderRadius.circular(14),
                                          border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                                        ),
                                        child: Text(
                                          '${story.cost} ⭐ to unlock',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14,
                                            shadows: [
                                              Shadow(offset: Offset(0, 1), blurRadius: 2, color: Colors.black),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          // Category badge on top left of image
                          Positioned(
                            top: 10,
                            left: 10,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: _getCategoryColor(story.category).withValues(alpha: 0.88),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 1),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black45,
                                    blurRadius: 6,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                story.category.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 10,
                                  letterSpacing: 0.8,
                                  shadows: [
                                    Shadow(offset: Offset(0, 1), blurRadius: 2, color: Colors.black),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // "UNLOCKED" badge for newly unlocked
                          if (story.isUnlocked)
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF059669).withValues(alpha: 0.9),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: const Color(0xFF34D399), width: 1),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black45,
                                      blurRadius: 6,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: const Text(
                                  'UNLOCKED',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 10,
                                    letterSpacing: 0.8,
                                    shadows: [
                                      Shadow(offset: Offset(0, 1), blurRadius: 2, color: Colors.black),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Title with sharp text shadows, proper line-height, and high-contrast font weight
                    Text(
                      story.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900, // High-contrast bold weight
                        color: Color(0xFFFFFFFF), // Pure white
                        height: 1.28, // Proper line-height
                        letterSpacing: -0.2,
                        shadows: [
                          Shadow(
                            offset: Offset(0, 1.5),
                            blurRadius: 3.0,
                            color: Color(0xFF000000), // Sharp text shadow
                          ),
                          Shadow(
                            offset: Offset(0, 3.0),
                            blurRadius: 8.0,
                            color: Color(0xCC000000), // Depth shadow
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Description with sharp text shadows, proper line-height, and high-contrast font weight
                    Text(
                      story.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600, // High-contrast medium-bold weight
                        color: Color(0xFFF8FAFC), // High contrast clear off-white
                        height: 1.55, // Proper comfortable line-height
                        letterSpacing: 0.1,
                        shadows: [
                          Shadow(
                            offset: Offset(0, 1.0),
                            blurRadius: 3.0,
                            color: Color(0xFF000000), // Sharp text shadow
                          ),
                          Shadow(
                            offset: Offset(0, 2.0),
                            blurRadius: 6.0,
                            color: Color(0xB3000000),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Action button
                    Align(
                      alignment: Alignment.centerRight,
                      child: story.isUnlocked
                          ? ElevatedButton.icon(
                              onPressed: widget.onReadClick,
                              icon: const Icon(Icons.menu_book, size: 18),
                              label: const Text(
                                'Read Tale',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF059669),
                                foregroundColor: Colors.white,
                                elevation: 4,
                                shadowColor: const Color(0xFF059669).withValues(alpha: 0.5),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
                              ),
                            )
                          : ElevatedButton.icon(
                              onPressed: canAfford ? widget.onUnlockClick : null,
                              icon: Text(canAfford ? '🔓' : '🔒', style: const TextStyle(fontSize: 16)),
                              label: Text(
                                'Unlock (${story.cost} ⭐)',
                                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: canAfford
                                    ? const Color(0xFFD97706)
                                    : const Color(0xFF334155),
                                foregroundColor: Colors.white,
                                elevation: canAfford ? 4 : 0,
                                shadowColor: const Color(0xFFD97706).withValues(alpha: 0.5),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
  }
}

// ─────────────────────────────────────────────────────────────────
// Animated confirmation dialog for unlocking a story
// ─────────────────────────────────────────────────────────────────
class _UnlockDialog extends StatefulWidget {
  final Story story;
  const _UnlockDialog({required this.story});

  @override
  State<_UnlockDialog> createState() => _UnlockDialogState();
}

class _UnlockDialogState extends State<_UnlockDialog> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _scaleAnim = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ScaleTransition(
      scale: _scaleAnim,
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Column(
          children: [
            const Text('🔓', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 8),
            Text(
              'Unlock Story?',
              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.story.title,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('⭐', style: TextStyle(fontSize: 24)),
                  const SizedBox(width: 8),
                  Text(
                    '${widget.story.cost} Stars',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Cancel', style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: const Text('Unlock! 🎉', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// Full-screen unlock success celebration overlay
// ─────────────────────────────────────────────────────────────────
class _UnlockSuccessOverlay extends StatefulWidget {
  final String storyTitle;
  final VoidCallback onDone;
  const _UnlockSuccessOverlay({required this.storyTitle, required this.onDone});

  @override
  State<_UnlockSuccessOverlay> createState() => _UnlockSuccessOverlayState();
}

class _UnlockSuccessOverlayState extends State<_UnlockSuccessOverlay>
    with TickerProviderStateMixin {
  late AnimationController _entryController;
  late AnimationController _confettiController;
  late AnimationController _exitController;
  late Animation<double> _scale;
  late Animation<double> _fade;

  final _rand = Random();
  final List<_Particle> _particles = [];

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < 40; i++) {
      _particles.add(_Particle(
        x: _rand.nextDouble(),
        y: -_rand.nextDouble() * 0.2,
        dx: (_rand.nextDouble() - 0.5) * 1.0,
        dy: _rand.nextDouble() * 1.0 + 0.3,
        color: [
          Colors.amber, Colors.green, Colors.blue,
          Colors.pink, Colors.purple, Colors.orange, Colors.cyan,
        ][_rand.nextInt(7)],
        size: _rand.nextDouble() * 12 + 6,
        rotation: _rand.nextDouble() * pi * 2,
      ));
    }

    _entryController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _confettiController = AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _exitController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));

    _scale = CurvedAnimation(parent: _entryController, curve: Curves.elasticOut);
    _fade = CurvedAnimation(parent: _entryController, curve: Curves.easeIn);

    _entryController.forward();
    _confettiController.forward();

    // Auto dismiss after 2.5 seconds
    Future.delayed(const Duration(milliseconds: 2500), () async {
      if (mounted) {
        await _exitController.forward();
        widget.onDone();
      }
    });
  }

  @override
  void dispose() {
    _entryController.dispose();
    _confettiController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: GestureDetector(
        onTap: widget.onDone,
        child: AnimatedBuilder(
          animation: Listenable.merge([_entryController, _confettiController, _exitController]),
          builder: (context, _) {
            final exitFade = 1.0 - _exitController.value;
            return Opacity(
              opacity: exitFade,
              child: Stack(
                children: [
                  // Dark backdrop
                  Container(color: Colors.black.withValues(alpha: 0.7 * exitFade)),

                  // Confetti
                  CustomPaint(
                    painter: _ConfettiPainter(_particles, _confettiController.value),
                    child: const SizedBox.expand(),
                  ),

                  // Center content
                  Center(
                    child: FadeTransition(
                      opacity: _fade,
                      child: ScaleTransition(
                        scale: _scale,
                        child: Container(
                          margin: const EdgeInsets.all(32),
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(32),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 30,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('🎉', style: TextStyle(fontSize: 64)),
                              const SizedBox(height: 12),
                              const Text(
                                'Story Unlocked!',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF059669),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                widget.storyTitle,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Tap anywhere to continue',
                                style: TextStyle(fontSize: 13, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// Shared confetti particle painter
// ─────────────────────────────────────────────────────────────────
class _Particle {
  final double x, y, dx, dy, size, rotation;
  final Color color;
  _Particle({
    required this.x, required this.y,
    required this.dx, required this.dy,
    required this.color, required this.size,
    required this.rotation,
  });
}

class _ConfettiPainter extends CustomPainter {
  final List<_Particle> particles;
  final double progress;
  _ConfettiPainter(this.particles, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final x = (p.x + p.dx * progress) * size.width;
      final y = (p.y + p.dy * progress) * size.height;
      final opacity = (1 - progress * 0.7).clamp(0.0, 1.0);
      final paint = Paint()..color = p.color.withValues(alpha: opacity);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.rotation + progress * 5);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.5),
          const Radius.circular(2),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.progress != progress;
}
