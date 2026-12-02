import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:page_flip/page_flip.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

class StoryReaderScreen extends StatefulWidget {
  final int storyId;
  const StoryReaderScreen({super.key, required this.storyId});

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen> {
  Story? _story;
  final _pageFlipKey = GlobalKey<PageFlipWidgetState>();
  int _currentPage = 0;
  List<String> _pages = [];

  final FlutterTts flutterTts = FlutterTts();
  bool _isLoading = true;
  bool _isPlaying = false;
  bool _isManualStop = false;
  late AppProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = context.read<AppProvider>();
    _initTts();
    _loadStory();
  }

  void _initTts() {
    flutterTts.setCompletionHandler(() {
      if (_isManualStop) return;
      if (mounted) {
        if (_currentPage < _pages.length - 1) {
          // Auto advance to next page, onPageChanged will handle reading it
          _pageFlipKey.currentState?.nextPage();
        } else {
          setState(() => _isPlaying = false);
          _provider.setMusicVolume(1.0);
        }
      }
    });
  }

  @override
  void dispose() {
    _isManualStop = true;
    flutterTts.stop();
    // Restore volume using saved provider reference
    _provider.setMusicVolume(1.0);
    super.dispose();
  }

  Future<void> _loadStory() async {
    final story = await _provider.getStory(widget.storyId);
    if (mounted) {
      setState(() {
        _isLoading = false;
        _story = story;
        if (story != null) {
          // Split content into pages by double newline
          _pages = story.content.split('\n\n').where((p) => p.trim().isNotEmpty).toList();
          if (_pages.isEmpty) {
            _pages = [story.content.trim().isEmpty ? 'No content available.' : story.content];
          }
          _provider.recordStoryHistory(story.id);
        }
      });
    }
  }

  Future<void> _readCurrentPage() async {
    final provider = context.read<AppProvider>();
    if (_pages.isNotEmpty && _currentPage >= 0 && _currentPage < _pages.length) {
      if (mounted) setState(() => _isPlaying = true);
      provider.setMusicVolume(0.3); // Reduce bg music volume
      await flutterTts.speak(_pages[_currentPage]);
    }
  }

  Future<void> _toggleTts() async {
    final provider = context.read<AppProvider>();
    if (_isPlaying) {
      _isManualStop = true;
      await flutterTts.stop();
      _isManualStop = false;
      if (mounted) setState(() => _isPlaying = false);
      provider.setMusicVolume(1.0);
    } else {
      await _readCurrentPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface.withValues(alpha: 0.9),
        title: Text(_story?.title ?? 'Loading...'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          if (_story != null)
            IconButton(
              icon: Icon(_isPlaying ? Icons.stop_circle : Icons.play_circle),
              iconSize: 32,
              color: _isPlaying ? theme.colorScheme.error : theme.colorScheme.primary,
              onPressed: _toggleTts,
            ),
          const SizedBox(width: 8),
        ],
      ),
      bottomNavigationBar: _story != null
          ? BottomAppBar(
              color: theme.colorScheme.surface.withValues(alpha: 0.9),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: ElevatedButton(
                  onPressed: () => context.push('/quiz/${widget.storyId}'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Take Quiz', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            )
          : null,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _story == null
              ? const Center(child: Text('Story not found.'))
              : Stack(
              fit: StackFit.expand,
              children: [
                // Background image
                if (_story!.imageUrl.startsWith('assets/'))
                  Image.asset(
                    _story!.imageUrl,
                    fit: BoxFit.cover,
                    color: Colors.black.withValues(alpha: 0.4),
                    colorBlendMode: BlendMode.darken,
                    errorBuilder: (context, error, stackTrace) =>
                        Container(color: theme.colorScheme.surface),
                  )
                else
                  Image.file(
                    File(_story!.imageUrl),
                    fit: BoxFit.cover,
                    color: Colors.black.withValues(alpha: 0.4),
                    colorBlendMode: BlendMode.darken,
                    errorBuilder: (context, error, stackTrace) =>
                        Container(color: theme.colorScheme.surface),
                  ),
                // Paged content
                SafeArea(
                  child: Column(
                    children: [
                      Expanded(
                        child: PageFlipWidget(
                          key: _pageFlipKey,
                          backgroundColor: Colors.transparent,
                          initialIndex: 0,
                          onPageFlipped: (index) async {
                            setState(() => _currentPage = index);
                            if (_isPlaying) {
                              _isManualStop = true;
                              await flutterTts.stop();
                              _isManualStop = false;
                              if (mounted) _readCurrentPage(); // Auto-read next page if playing
                            }
                          },
                          children: _pages.map((pageText) {
                            return Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF0F172A).withValues(alpha: 0.75), // Semi-transparent frosted backdrop
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: Colors.white.withValues(alpha: 0.25),
                                        width: 1.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.45),
                                          blurRadius: 18,
                                          offset: const Offset(0, 6),
                                        )
                                      ],
                                    ),
                                    padding: const EdgeInsets.all(28),
                                    child: SingleChildScrollView(
                                      child: Text(
                                        pageText,
                                        style: const TextStyle(
                                          fontSize: 21,
                                          height: 1.85, // Proper line-height
                                          color: Color(0xFFFFFFFF), // High contrast pure white
                                          fontWeight: FontWeight.w600, // High-contrast font weight
                                          fontFamily: 'serif',
                                          shadows: [
                                            Shadow(
                                              offset: Offset(0, 1.5),
                                              blurRadius: 3.0,
                                              color: Color(0xFF000000), // Sharp text shadow
                                            ),
                                            Shadow(
                                              offset: Offset(0, 3.0),
                                              blurRadius: 6.0,
                                              color: Color(0x99000000),
                                            ),
                                          ],
                                        ),
                                        textAlign: TextAlign.justify,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      // Page indicator
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Page ${_currentPage + 1} of ${_pages.length}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
