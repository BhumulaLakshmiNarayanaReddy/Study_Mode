import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:study_mode/src/presentation/screens/splash_screen.dart';
import 'package:study_mode/src/presentation/screens/onboarding_screen.dart';
import 'package:study_mode/src/presentation/screens/permission_setup_screen.dart';
import 'package:study_mode/src/presentation/screens/dashboard_screen.dart';
import 'package:study_mode/src/presentation/screens/app_selection_screen.dart';
import 'package:study_mode/src/presentation/screens/focus_timer_setup_screen.dart';
import 'package:study_mode/src/presentation/screens/active_focus_screen.dart';
import 'package:study_mode/src/presentation/screens/session_completion_screen.dart';
import 'package:study_mode/src/presentation/screens/focus_history_screen.dart';
import 'package:study_mode/src/presentation/screens/screen_time_details_screen.dart';
import 'package:study_mode/src/presentation/screens/daily_goals_screen.dart';
import 'package:study_mode/src/presentation/screens/schedules_screen.dart';
import 'package:study_mode/src/presentation/screens/settings_screen.dart';
import 'package:study_mode/src/presentation/screens/about_screen.dart';

/// App router configuration using GoRouter
final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // Splash screen
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),

    // Onboarding
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),

    // Permission setup
    GoRoute(
      path: '/permissions',
      name: 'permissions',
      builder: (context, state) => const PermissionSetupScreen(),
    ),

    // Main app with bottom navigation
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScaffold(navigationShell: navigationShell);
      },
      branches: [
        // Dashboard branch
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/dashboard',
              name: 'dashboard',
              builder: (context, state) => const DashboardScreen(),
              routes: [
                GoRoute(
                  path: 'screen-time',
                  name: 'screen-time-details',
                  builder: (context, state) => const ScreenTimeDetailsScreen(),
                ),
              ],
            ),
          ],
        ),

        // Focus branch
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/focus',
              name: 'focus',
              redirect: (context, state) async {
                if (state.matchedLocation == '/focus') {
                  try {
                    const channel = MethodChannel('study_mode/native');
                    final result = await channel.invokeMapMethod<String, dynamic>('getSessionState');
                    final isActive = result?['isActive'] as bool? ?? false;
                    final remainingMs = (result?['remainingMs'] as num?)?.toInt() ?? 0;
                    if (isActive && remainingMs > 0) {
                      return '/focus/active';
                    }
                  } catch (_) {}
                }
                return null;
              },
              builder: (context, state) => const FocusTimerSetupScreen(),
              routes: [
                GoRoute(
                  path: 'select-apps',
                  name: 'select-apps',
                  builder: (context, state) => const AppSelectionScreen(),
                ),
                GoRoute(
                  path: 'active',
                  name: 'active-focus',
                  builder: (context, state) => const ActiveFocusScreen(),
                ),
                GoRoute(
                  path: 'completion',
                  name: 'session-completion',
                  builder: (context, state) => const SessionCompletionScreen(),
                ),
              ],
            ),
            // Standalone app selection route (pushed as /apps)
            GoRoute(
              path: '/apps',
              name: 'apps',
              builder: (context, state) => const AppSelectionScreen(),
            ),
          ],
        ),

        // History branch
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/history',
              name: 'history',
              builder: (context, state) => const FocusHistoryScreen(),
            ),
          ],
        ),

        // Settings branch
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              name: 'settings',
              builder: (context, state) => const SettingsScreen(),
              routes: [
                GoRoute(
                  path: 'goals',
                  name: 'daily-goals',
                  builder: (context, state) => const DailyGoalsScreen(),
                ),
                GoRoute(
                  path: 'schedules',
                  name: 'schedules',
                  builder: (context, state) => const SchedulesScreen(),
                ),
                GoRoute(
                  path: 'about',
                  name: 'about',
                  builder: (context, state) => const AboutScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

/// Main scaffold with bottom navigation
class MainScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScaffold({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.timer_outlined),
            selectedIcon: Icon(Icons.timer),
            label: 'Focus',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}