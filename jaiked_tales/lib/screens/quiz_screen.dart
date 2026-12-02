import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

class QuizScreen extends StatefulWidget {
  final int storyId;
  const QuizScreen({super.key, required this.storyId});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  bool _isLoading = true;
  bool _isFinished = false;
  bool _pointsAwarded = false;
  late AppProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = context.read<AppProvider>();
    _provider.setMusicVolume(0.3); // Fade music during the quiz
    _loadQuestions();
  }

  @override
  void dispose() {
    _provider.setMusicVolume(1.0); // Restore music volume when leaving
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    final allQuestions = await _provider.getQuestions(widget.storyId);
    allQuestions.shuffle();
    final questions = allQuestions.take(5).toList();
    if (mounted) {
      setState(() {
        _questions = questions;
        _isLoading = false;
      });
    }
  }

  void _onAnswerSelected(bool isCorrect) {
    if (isCorrect) _score++;
    if (_currentIndex < _questions.length - 1) {
      setState(() => _currentIndex++);
    } else {
      setState(() => _isFinished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Time'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _questions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.quiz_outlined, size: 56, color: Colors.grey),
                        const SizedBox(height: 16),
                        const Text(
                          'No quiz questions available for this story yet.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () => context.pop(),
                          child: const Text('Go Back'),
                        ),
                      ],
                    ),
                  )
                : _isFinished
                ? _QuizResultScreen(
                    score: _score,
                    total: _questions.length,
                    onDone: () async {
                      if (_pointsAwarded) return;
                      _pointsAwarded = true;
                      final provider = context.read<AppProvider>();
                      await provider.addPoints(_score * 10);
                      await provider.recordQuizHistory(widget.storyId, _score, _questions.length);
                      if (context.mounted) {
                        context.go('/library');
                      }
                    },
                  )
                : _QuizQuestion(
                    key: ValueKey(_currentIndex),
                    question: _questions[_currentIndex],
                    questionNumber: _currentIndex + 1,
                    totalQuestions: _questions.length,
                    onAnswerSelected: _onAnswerSelected,
                  ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// Quiz Question with shake + bounce effects
// ─────────────────────────────────────────────────────────────────
class _QuizQuestion extends StatefulWidget {
  final Question question;
  final int questionNumber;
  final int totalQuestions;
  final void Function(bool isCorrect) onAnswerSelected;

  const _QuizQuestion({
    super.key,
    required this.question,
    required this.questionNumber,
    required this.totalQuestions,
    required this.onAnswerSelected,
  });

  @override
  State<_QuizQuestion> createState() => _QuizQuestionState();
}

class _QuizQuestionState extends State<_QuizQuestion> with TickerProviderStateMixin {
  String? _selectedOption;
  bool _isSubmitted = false;
  int _timeLeft = 60;
  Timer? _timer;
  String? _feedbackMessage;

  // Shake controller (wrong answer)
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  // Bounce/scale controller (correct answer)
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  // Feedback overlay controller
  late AnimationController _feedbackController;
  late Animation<double> _feedbackAnimation;

  @override
  void initState() {
    super.initState();

    // Shake animation for wrong answers
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );

    // Bounce animation for correct answers
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _bounceAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.2), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 0.9), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.05), weight: 25),
      TweenSequenceItem(tween: Tween(begin: 1.05, end: 1.0), weight: 25),
    ]).animate(CurvedAnimation(parent: _bounceController, curve: Curves.easeOut));

    // Feedback fade overlay
    _feedbackController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _feedbackAnimation = CurvedAnimation(parent: _feedbackController, curve: Curves.easeIn);

    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) { timer.cancel(); return; }
      setState(() => _timeLeft--);
      if (_timeLeft <= 0) {
        timer.cancel();
        _submitAnswer();
      }
    });
  }

  Future<void> _submitAnswer() async {
    if (_isSubmitted) return;
    _timer?.cancel();
    setState(() => _isSubmitted = true);

    final isCorrect = _selectedOption == widget.question.correctOption;
    final provider = context.read<AppProvider>();

    if (isCorrect) {
      setState(() => _feedbackMessage = '✅ Correct!');
      _bounceController.forward();
      provider.playSfx('audio/sfx_correct.wav');
    } else {
      setState(() => _feedbackMessage = '❌ Wrong!');
      _shakeController.forward();
      provider.playSfx('audio/sfx_wrong.wav');
    }
    _feedbackController.forward();

    // Auto-advance after delay
    await Future.delayed(const Duration(milliseconds: 1400));
    if (mounted) {
      _feedbackController.reverse();
      await Future.delayed(const Duration(milliseconds: 300));
      widget.onAnswerSelected(isCorrect);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _shakeController.dispose();
    _bounceController.dispose();
    _feedbackController.dispose();
    super.dispose();
  }

  double _shakeOffset() {
    final t = _shakeAnimation.value;
    return sin(t * pi * 5) * 10 * (1 - t);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final options = [
      ('A', widget.question.optionA),
      ('B', widget.question.optionB),
      ('C', widget.question.optionC),
      ('D', widget.question.optionD),
    ];

    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Question ${widget.questionNumber} of ${widget.totalQuestions}',
                  style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.primary),
                ),
                // Pulsing timer
                _TimerBadge(timeLeft: _timeLeft),
              ],
            ),
            const SizedBox(height: 12),

            // Progress bar
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: widget.questionNumber / widget.totalQuestions),
              duration: const Duration(milliseconds: 500),
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 24),

            // Question text
            Text(
              widget.question.questionText,
              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Answer options
            ...options.map((entry) {
              final key = entry.$1;
              final value = entry.$2;
              final isSelected = _selectedOption == key;
              final isCorrectKey = key == widget.question.correctOption;

              Color bgColor;
              IconData? trailingIcon;
              if (!_isSubmitted && isSelected) {
                bgColor = theme.colorScheme.primaryContainer;
              } else if (_isSubmitted && isCorrectKey) {
                bgColor = const Color(0xFF86EFAC); // green
                trailingIcon = Icons.check_circle;
              } else if (_isSubmitted && isSelected && !isCorrectKey) {
                bgColor = const Color(0xFFFCA5A5); // red
                trailingIcon = Icons.cancel;
              } else {
                bgColor = theme.colorScheme.surfaceContainerHighest;
              }

              Widget card = AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected && !_isSubmitted
                        ? theme.colorScheme.primary
                        : Colors.transparent,
                    width: 2,
                  ),
                  boxShadow: isSelected && !_isSubmitted
                      ? [BoxShadow(color: theme.colorScheme.primary.withValues(alpha: 0.3), blurRadius: 8)]
                      : [],
                ),
                child: Row(
                  children: [
                    // Radio circle
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? theme.colorScheme.primary
                              : theme.colorScheme.onSurfaceVariant,
                          width: 2,
                        ),
                      ),
                      child: isSelected
                          ? Center(
                              child: Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(value, style: theme.textTheme.bodyLarge)),
                    if (trailingIcon != null)
                      Icon(
                        trailingIcon,
                        color: isCorrectKey ? Colors.green.shade700 : Colors.red.shade700,
                        size: 22,
                      ),
                  ],
                ),
              );

              // Wrap wrong-answer option in shake
              if (_isSubmitted && isSelected && !isCorrectKey) {
                card = AnimatedBuilder(
                  animation: _shakeAnimation,
                  builder: (context, child) => Transform.translate(
                    offset: Offset(_shakeOffset(), 0),
                    child: child,
                  ),
                  child: card,
                );
              }

              // Wrap correct-answer option in bounce
              if (_isSubmitted && isCorrectKey && isSelected) {
                card = AnimatedBuilder(
                  animation: _bounceAnimation,
                  builder: (context, child) => Transform.scale(
                    scale: _bounceAnimation.value,
                    child: child,
                  ),
                  child: card,
                );
              }

              return GestureDetector(
                onTap: _isSubmitted ? null : () => setState(() => _selectedOption = key),
                child: card,
              );
            }),

            const Spacer(),

            // Submit button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _selectedOption != null && !_isSubmitted ? _submitAnswer : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  disabledBackgroundColor: theme.colorScheme.surfaceContainerHighest,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Submit', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),

        // Feedback overlay (Correct! / Wrong!)
        if (_feedbackMessage != null)
          FadeTransition(
            opacity: _feedbackAnimation,
            child: IgnorePointer(
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                  decoration: BoxDecoration(
                    color: _feedbackMessage!.contains('✅')
                        ? Colors.green.shade700.withValues(alpha: 0.92)
                        : Colors.red.shade700.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Text(
                    _feedbackMessage!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// Pulsing timer badge
// ─────────────────────────────────────────────────────────────────
class _TimerBadge extends StatefulWidget {
  final int timeLeft;
  const _TimerBadge({required this.timeLeft});

  @override
  State<_TimerBadge> createState() => _TimerBadgeState();
}

class _TimerBadgeState extends State<_TimerBadge> with SingleTickerProviderStateMixin {
  late AnimationController _pulse;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 600))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pulse, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLow = widget.timeLeft <= 10;

    return AnimatedBuilder(
      animation: _pulseAnim,
      builder: (context, child) => Transform.scale(
        scale: isLow ? _pulseAnim.value : 1.0,
        child: child,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isLow ? Colors.red.shade600 : theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.timer,
              size: 16,
              color: isLow ? Colors.white : theme.colorScheme.onPrimaryContainer,
            ),
            const SizedBox(width: 4),
            Text(
              '${widget.timeLeft}s',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isLow ? Colors.white : theme.colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// Quiz Result with confetti-like animated stars
// ─────────────────────────────────────────────────────────────────
class _QuizResultScreen extends StatefulWidget {
  final int score;
  final int total;
  final VoidCallback onDone;

  const _QuizResultScreen({required this.score, required this.total, required this.onDone});

  @override
  State<_QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends State<_QuizResultScreen> with TickerProviderStateMixin {
  late AnimationController _entryController;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  late AnimationController _confettiController;

  final Random _rand = Random();
  final List<_Particle> _particles = [];

  @override
  void initState() {
    super.initState();

    _entryController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _scaleAnim = CurvedAnimation(parent: _entryController, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(parent: _entryController, curve: Curves.easeIn);

    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    // Spawn particles
    for (int i = 0; i < 30; i++) {
      _particles.add(_Particle(
        x: _rand.nextDouble(),
        y: -_rand.nextDouble() * 0.3,
        dx: (_rand.nextDouble() - 0.5) * 0.8,
        dy: _rand.nextDouble() * 0.8 + 0.4,
        color: [
          Colors.amber,
          Colors.green,
          Colors.blue,
          Colors.pink,
          Colors.purple,
          Colors.orange,
        ][_rand.nextInt(6)],
        size: _rand.nextDouble() * 10 + 6,
        rotation: _rand.nextDouble() * pi * 2,
      ));
    }

    _entryController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _confettiController.forward();
    });
  }

  @override
  void dispose() {
    _entryController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percent = widget.total > 0 ? widget.score / widget.total : 0.0;
    final isPassing = percent >= 0.6;

    return Stack(
      children: [
        // Confetti particles
        AnimatedBuilder(
          animation: _confettiController,
          builder: (context, _) {
            return CustomPaint(
              painter: _ConfettiPainter(_particles, _confettiController.value),
              child: const SizedBox.expand(),
            );
          },
        ),

        FadeTransition(
          opacity: _fadeAnim,
          child: ScaleTransition(
            scale: _scaleAnim,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Trophy emoji
                  Text(
                    isPassing ? '🏆' : '📚',
                    style: const TextStyle(fontSize: 80),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    isPassing ? 'Excellent!' : 'Keep Reading!',
                    style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${widget.score} / ${widget.total} Correct',
                    style: theme.textTheme.headlineSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24),

                  // Animated circular score
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: percent),
                    duration: const Duration(milliseconds: 1200),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) {
                      return SizedBox(
                        width: 130,
                        height: 130,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CircularProgressIndicator(
                              value: value,
                              strokeWidth: 12,
                              backgroundColor: theme.colorScheme.surfaceContainerHighest,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                value >= 0.6 ? theme.colorScheme.primary : theme.colorScheme.error,
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${(value * 100).round()}%',
                                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  '+${widget.score * 10} pts',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: widget.onDone,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.primary,
                          foregroundColor: theme.colorScheme.onPrimary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 4,
                        ),
                        child: const Text('Back to Library', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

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
      canvas.rotate(p.rotation + progress * 4);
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
