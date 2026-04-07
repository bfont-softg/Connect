import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';

/// App Router
/// Handles all navigation using GoRouter
class AppRouter {
  AppRouter._();

  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  /// Create the router
  static GoRouter createRouter() {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/login',
      debugLogDiagnostics: true,
      redirect: (context, state) {
        // TODO: Add auth redirect logic
        return null;
      },
      routes: [
        // Auth Routes
        GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          name: 'register',
          builder: (context, state) => const RegisterScreen(),
        ),
        
        // Onboarding Routes
        GoRoute(
          path: '/onboarding/mbti',
          name: 'mbti-test',
          builder: (context, state) => const _PlaceholderScreen(
            title: 'MBTI Test',
            description: 'MBTI test screen will go here',
          ),
        ),
        GoRoute(
          path: '/onboarding/voice',
          name: 'voice-verification',
          builder: (context, state) => const _PlaceholderScreen(
            title: 'Voice Verification',
            description: 'Voice verification screen will go here',
          ),
        ),
        GoRoute(
          path: '/onboarding/welcome',
          name: 'welcome',
          builder: (context, state) => const _PlaceholderScreen(
            title: 'Welcome',
            description: 'Welcome screen will go here',
          ),
        ),
        
        // Main App Routes
        ShellRoute(
          navigatorKey: _shellNavigatorKey,
          builder: (context, state, child) => _MainShell(child: child),
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              builder: (context, state) => const _PlaceholderScreen(
                title: 'Home',
                description: 'Match moments will go here',
              ),
            ),
            GoRoute(
              path: '/communities',
              name: 'communities',
              builder: (context, state) => const _PlaceholderScreen(
                title: 'Communities',
                description: 'Culture rooms will go here',
              ),
            ),
            GoRoute(
              path: '/explore',
              name: 'explore',
              builder: (context, state) => const _PlaceholderScreen(
                title: 'Explore',
                description: 'Global map will go here',
              ),
            ),
            GoRoute(
              path: '/profile',
              name: 'profile',
              builder: (context, state) => const _PlaceholderScreen(
                title: 'Profile',
                description: 'User profile will go here',
              ),
            ),
          ],
        ),
        
        // Other Routes
        GoRoute(
          path: '/waitlist-success',
          name: 'waitlist-success',
          builder: (context, state) => const _PlaceholderScreen(
            title: 'Waitlist',
            description: 'You joined the waitlist!',
          ),
        ),
        GoRoute(
          path: '/pricing',
          name: 'pricing',
          builder: (context, state) => const _PlaceholderScreen(
            title: 'Pricing',
            description: 'Pricing page will go here',
          ),
        ),
        GoRoute(
          path: '/vip',
          name: 'vip',
          builder: (context, state) => const _PlaceholderScreen(
            title: 'VIP',
            description: 'VIP invitation page will go here',
          ),
        ),
      ],
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Text('Page not found: ${state.uri}'),
        ),
      ),
    );
  }
}

/// Main Shell (bottom navigation)
class _MainShell extends StatelessWidget {
  final Widget child;
  
  const _MainShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _calculateSelectedIndex(context),
        onTap: (index) => _onItemTapped(index, context),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups_outlined),
            activeIcon: Icon(Icons.groups),
            label: 'Rooms',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/communities')) return 1;
    if (location.startsWith('/explore')) return 2;
    if (location.startsWith('/profile')) return 3;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/communities');
        break;
      case 2:
        context.go('/explore');
        break;
      case 3:
        context.go('/profile');
        break;
    }
  }
}

/// Placeholder Screen (for not-yet-implemented screens)
class _PlaceholderScreen extends StatelessWidget {
  final String title;
  final String description;

  const _PlaceholderScreen({
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.construction,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}