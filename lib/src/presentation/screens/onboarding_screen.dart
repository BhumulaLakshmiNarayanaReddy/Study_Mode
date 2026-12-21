import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Track Your Screen Time',
      description: 'Monitor how much time you spend on each app and understand your digital habits.',
      icon: Icons.bar_chart_outlined,
      gradient: [AppColors.accent, AppColors.lightTertiary],
    ),
    OnboardingPage(
      title: 'Block Distractions',
      description: 'Select apps that distract you and block them during focus sessions.',
      icon: Icons.block_outlined,
      gradient: [AppColors.warning, AppColors.warning.withValues(alpha: 0.7)],
    ),
    OnboardingPage(
      title: 'Focus Sessions',
      description: 'Use customizable timers with Pomodoro-style breaks to maximize productivity.',
      icon: Icons.timer_outlined,
      gradient: [AppColors.success, AppColors.success.withValues(alpha: 0.7)],
    ),
    OnboardingPage(
      title: 'Set Goals & Build Habits',
      description: 'Set daily screen time limits and focus goals to build better habits.',
      icon: Icons.flag_outlined,
      gradient: [AppColors.focusComplete, AppColors.focusComplete.withValues(alpha: 0.7)],
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _markOnboardingComplete() async {
    try {
      final getSettings = ref.read(getUserSettingsProvider);
      final updateSettings = ref.read(updateUserSettingsProvider);
      final settings = await getSettings();
      await updateSettings(settings.copyWith(hasCompletedOnboarding: true));
    } catch (_) {}
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _markOnboardingComplete();
      context.go('/permissions');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: AppSpacing.screenHorizontal,
                child: TextButton(
                  onPressed: () {
                    _markOnboardingComplete();
                    context.go('/permissions');
                  },
                  child: Text(
                    'Skip',
                    style: AppTypography.labelLarge.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),

            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: AppSpacing.screenHorizontal,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Icon container
                        Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: page.gradient,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                            boxShadow: [
                              BoxShadow(
                                color: page.gradient.first.withValues(alpha: 0.3),
                                blurRadius: 30,
                                offset: const Offset(0, 15),
                              ),
                            ],
                          ),
                          child: Icon(
                            page.icon,
                            size: 70,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxxl),
                        // Title
                        Text(
                          page.title,
                          style: AppTypography.headlineLarge.copyWith(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        // Description
                        Text(
                          page.description,
                          style: AppTypography.bodyLarge.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.6,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                return AnimatedContainer(
                  duration: AppSpacing.durationNormal,
                  margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                  width: _currentPage == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? colorScheme.primary
                        : colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                );
              }),
            ),

            const SizedBox(height: AppSpacing.xxxl),

            // Next/Get Started button
            Padding(
              padding: AppSpacing.screenHorizontal,
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: _nextPage,
                  child: Text(
                    _currentPage == _pages.length - 1
                        ? 'Get Started'
                        : 'Next',
                    style: AppTypography.buttonText,
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final IconData icon;
  final List<Color> gradient;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.gradient,
  });
}