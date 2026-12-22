import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.3, 1.0)),
    );

    _controller.forward();

    // Navigate after animation based on onboarding/permission state
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (!mounted || _navigated) return;
      _navigateToNextScreen();
    });
  }

  Future<void> _navigateToNextScreen() async {
    if (_navigated) return;
    _navigated = true;
    try {
      final getSettings = ref.read(getUserSettingsProvider);
      final updateSettings = ref.read(updateUserSettingsProvider);
      final settings = await getSettings();

      const channel = MethodChannel('study_mode/native');
      bool hasUsage = false;
      bool hasAccessibility = false;
      try {
        hasUsage = await channel.invokeMethod<bool>('hasUsageAccess') ?? false;
      } catch (_) {}
      try {
        // MainActivity returns a Map<String, dynamic>, NOT a bool
        final accMap = await channel.invokeMapMethod<String, dynamic>('hasAccessibilityService');
        if (accMap != null) {
          final enabled = accMap['enabled'] as bool? ?? false;
          final running = accMap['isServiceRunning'] as bool? ?? false;
          hasAccessibility = enabled && running;
        }
      } catch (_) {}

      bool hasOverlay = false;
      try {
        hasOverlay = await channel.invokeMethod<bool>('hasOverlayPermission') ?? false;
      } catch (_) {}

      final notificationStatus = await Permission.notification.status;
      final hasNotification = notificationStatus.isGranted;

      final allGranted = hasUsage && hasAccessibility && hasNotification && hasOverlay;

      // Keep persisted permission flags synced in background
      await updateSettings(settings.copyWith(
        hasUsageAccess: hasUsage,
        hasAccessibilityService: hasAccessibility,
        hasNotificationPermission: hasNotification,
        hasCompletedPermissionSetup: allGranted,
      ));

      if (!mounted) return;
      if (!settings.hasCompletedOnboarding) {
        context.go('/onboarding');
      } else if (!allGranted) {
        context.go('/permissions');
      } else {
        context.go('/dashboard');
      }
    } catch (_) {
      if (mounted) context.go('/onboarding');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // App logo/icon
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: theme.brightness == Brightness.light
                            ? AppColors.primaryGradientLight
                            : AppColors.primaryGradientDark,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                        boxShadow: [
                          BoxShadow(
                            color: colorScheme.primary.withValues(alpha: 0.3),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.psychology_outlined,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    // App name
                    Text(
                      'Study Mode',
                      style: AppTypography.displayMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    // Tagline
                    Text(
                      'Focus. Achieve. Succeed.',
                      style: AppTypography.bodyLarge.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxxl),
                    // Loading indicator
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}