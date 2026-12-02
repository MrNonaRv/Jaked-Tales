import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'providers/app_provider.dart';

// Screens
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'screens/library_screen.dart';
import 'screens/story_reader_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/rankings_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/admin/manage_stories_screen.dart';
import 'screens/admin/story_form_screen.dart';
import 'screens/admin/manage_quizzes_screen.dart';
import 'screens/admin/quiz_form_screen.dart';
import 'screens/admin/story_quizzes_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase initialization failed: $e');
  }
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: const JaikedTalesApp(),
    ),
  );
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

CustomTransitionPage<void> _fadeTransition(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

CustomTransitionPage<void> _slideTransition(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeInOutCubic;
      final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

final GoRouter _router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      pageBuilder: (context, state) => _fadeTransition(state, const OnboardingScreen()),
    ),
    GoRoute(
      path: '/admin',
      pageBuilder: (context, state) => _fadeTransition(state, const AdminDashboardScreen()),
    ),
    GoRoute(
      path: '/admin/stories',
      pageBuilder: (context, state) => _fadeTransition(state, const ManageStoriesScreen()),
    ),
    GoRoute(
      path: '/admin/stories/form',
      pageBuilder: (context, state) {
        String? cloudId;
        int? localId;
        String? initialCategory;
        if (state.extra is String) {
          cloudId = state.extra as String;
        } else if (state.extra is Map<String, dynamic>) {
          final map = state.extra as Map<String, dynamic>;
          cloudId = map['cloudId'] as String?;
          localId = map['localId'] as int?;
          initialCategory = map['category'] as String?;
        }
        return _slideTransition(state, StoryFormScreen(
          cloudId: cloudId,
          localId: localId,
          initialCategory: initialCategory,
        ));
      },
    ),
    GoRoute(
      path: '/admin/quizzes',
      pageBuilder: (context, state) => _fadeTransition(state, const ManageQuizzesScreen()),
    ),
    GoRoute(
      path: '/admin/quizzes/list',
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return _slideTransition(state, StoryQuizzesScreen(
          storyId: extra['storyId'],
          storyCloudId: extra['storyCloudId'],
          storyTitle: extra['storyTitle'],
        ));
      },
    ),
    GoRoute(
      path: '/admin/quizzes/form',
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return _slideTransition(state, QuizFormScreen(
          questionId: extra['questionId'],
          storyId: extra['storyId'],
          storyCloudId: extra['storyCloudId'],
          questionCloudId: extra['questionCloudId'],
        ));
      },
    ),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => ScaffoldWithNavBar(child: child),
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) => _fadeTransition(state, const HomeScreen()),
        ),
        GoRoute(
          path: '/library',
          pageBuilder: (context, state) => _fadeTransition(state, const LibraryScreen()),
        ),
        GoRoute(
          path: '/ranks',
          pageBuilder: (context, state) => _fadeTransition(state, const RankingsScreen()),
        ),
        GoRoute(
          path: '/leaderboard',
          pageBuilder: (context, state) => _fadeTransition(state, const LeaderboardScreen()),
        ),
        GoRoute(
          path: '/profile',
          pageBuilder: (context, state) => _fadeTransition(state, const ProfileScreen()),
        ),
        GoRoute(
          path: '/settings',
          pageBuilder: (context, state) => _fadeTransition(state, const SettingsScreen()),
        ),
      ],
    ),
    GoRoute(
      path: '/user_profile/:username',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) {
        final username = state.pathParameters['username']!;
        return _slideTransition(state, ProfileScreen(targetUsername: username));
      },
    ),
    GoRoute(
      path: '/story/:storyId',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) {
        final storyId = int.parse(state.pathParameters['storyId']!);
        return _slideTransition(state, StoryReaderScreen(storyId: storyId));
      },
    ),
    GoRoute(
      path: '/quiz/:storyId',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) {
        final storyId = int.parse(state.pathParameters['storyId']!);
        return _slideTransition(state, QuizScreen(storyId: storyId));
      },
    ),
  ],
);

// --- Exact color palette from the original Kotlin app ---
// Light Theme (Tropical Islands & Sunsets)
const _primaryLight = Color(0xFF059669);
const _onPrimaryLight = Color(0xFFFFFFFF);
const _primaryContainerLight = Color(0xFFD1FAE5);
const _onPrimaryContainerLight = Color(0xFF064E3B);
const _secondaryLight = Color(0xFFE11D48);
const _onSecondaryLight = Color(0xFFFFFFFF);
const _secondaryContainerLight = Color(0xFFFFE4E6);
const _onSecondaryContainerLight = Color(0xFF881337);
const _tertiaryLight = Color(0xFFD97706);
const _backgroundLight = Color(0xFFF0FDF4);
const _surfaceLight = Color(0xFFFFFFFF);
const _onSurfaceLight = Color(0xFF0F172A);
const _surfaceVariantLight = Color(0xFFE2E8F0);
const _onSurfaceVariantLight = Color(0xFF334155);
const _outlineLight = Color(0xFF94A3B8);

// Dark Theme (Deep Jungle Night)
const _primaryDark = Color(0xFF34D399);
const _onPrimaryDark = Color(0xFF022C22);
const _primaryContainerDark = Color(0xFF047857);
const _onPrimaryContainerDark = Color(0xFFD1FAE5);
const _secondaryDark = Color(0xFFFB7185);
const _onSecondaryDark = Color(0xFF4C0519);
const _secondaryContainerDark = Color(0xFF9F1239);
const _onSecondaryContainerDark = Color(0xFFFFE4E6);
const _tertiaryDark = Color(0xFFFBBF24);
const _backgroundDark = Color(0xFF022C22);
const _surfaceDark = Color(0xFF064E3B);
const _onSurfaceDark = Color(0xFFF8FAFC);
const _surfaceVariantDark = Color(0xFF065F46);
const _onSurfaceVariantDark = Color(0xFFCBD5E1);
const _outlineDark = Color(0xFF10B981);

class JaikedTalesApp extends StatelessWidget {
  const JaikedTalesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Jaked Tales',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _backgroundLight,
        colorScheme: const ColorScheme.light(
          primary: _primaryLight,
          onPrimary: _onPrimaryLight,
          primaryContainer: _primaryContainerLight,
          onPrimaryContainer: _onPrimaryContainerLight,
          secondary: _secondaryLight,
          onSecondary: _onSecondaryLight,
          secondaryContainer: _secondaryContainerLight,
          onSecondaryContainer: _onSecondaryContainerLight,
          tertiary: _tertiaryLight,
          surface: _surfaceLight,
          onSurface: _onSurfaceLight,
          surfaceContainerHighest: _surfaceVariantLight,
          onSurfaceVariant: _onSurfaceVariantLight,
          outline: _outlineLight,
          outlineVariant: _outlineLight,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _backgroundDark,
        colorScheme: const ColorScheme.dark(
          primary: _primaryDark,
          onPrimary: _onPrimaryDark,
          primaryContainer: _primaryContainerDark,
          onPrimaryContainer: _onPrimaryContainerDark,
          secondary: _secondaryDark,
          onSecondary: _onSecondaryDark,
          secondaryContainer: _secondaryContainerDark,
          onSecondaryContainer: _onSecondaryContainerDark,
          tertiary: _tertiaryDark,
          surface: _surfaceDark,
          onSurface: _onSurfaceDark,
          surfaceContainerHighest: _surfaceVariantDark,
          onSurfaceVariant: _onSurfaceVariantDark,
          outline: _outlineDark,
          outlineVariant: _outlineDark,
        ),
      ),
      routerConfig: _router,
    );
  }
}

class ScaffoldWithNavBar extends StatelessWidget {
  final Widget child;

  const ScaffoldWithNavBar({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final theme = Theme.of(context);

    int currentIndex = 0;
    if (location.startsWith('/library')) {
      currentIndex = 1;
    } else if (location.startsWith('/leaderboard')) {
      currentIndex = 2;
    } else if (location.startsWith('/profile')) {
      currentIndex = 3;
    } else if (location.startsWith('/settings')) {
      currentIndex = 4;
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(color: theme.colorScheme.outline, width: 1),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _NavItem(icon: '🏠', label: 'Home', isSelected: currentIndex == 0, onTap: () => context.go('/home')),
            _NavItem(icon: '📖', label: 'Tales', isSelected: currentIndex == 1, onTap: () => context.go('/library')),
            _NavItem(icon: '🔥', label: 'Streaks', isSelected: currentIndex == 2, onTap: () => context.go('/leaderboard')),
            _NavItem(icon: '👤', label: 'Profile', isSelected: currentIndex == 3, onTap: () => context.go('/profile')),
            _NavItem(icon: '⚙️', label: 'Settings', isSelected: currentIndex == 4, onTap: () => context.go('/settings')),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isSelected)
            Container(
              width: 48,
              height: 32,
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: Text(icon, style: const TextStyle(fontSize: 20)),
            )
          else
            SizedBox(
              width: 32,
              height: 32,
              child: Center(child: Text(icon, style: const TextStyle(fontSize: 20))),
            ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected
                  ? theme.colorScheme.onPrimaryContainer
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
