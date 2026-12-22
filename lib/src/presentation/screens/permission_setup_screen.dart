import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';

class PermissionSetupScreen extends ConsumerStatefulWidget {
  const PermissionSetupScreen({super.key});

  @override
  ConsumerState<PermissionSetupScreen> createState() => _PermissionSetupScreenState();
}

class _PermissionSetupScreenState extends ConsumerState<PermissionSetupScreen>
    with WidgetsBindingObserver {
  static const _channel = MethodChannel('study_mode/native');

  bool _usageAccessGranted = false;
  bool _accessibilityGranted = false;
  bool _accessibilityToggleOnButKilled = false;
  bool _notificationGranted = false;
  bool _overlayGranted = false;
  bool _batteryOptExempt = false;
  bool _isChecking = true;
  bool _permissionsLoaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_permissionsLoaded) {
      _permissionsLoaded = true;
      _checkPermissions();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Slight delay allows Android Settings provider to commit toggle changes
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted) _checkPermissions();
      });
    }
  }

  Future<void> _checkPermissions() async {
    if (mounted) {
      setState(() => _isChecking = true);
    }

    final notificationStatus = await Permission.notification.status;
    bool notificationGranted = notificationStatus.isGranted;
    try {
      final nativeNotif = await _channel.invokeMethod<bool>('hasNotificationPermission');
      if (nativeNotif != null) notificationGranted = nativeNotif;
    } catch (_) {}

    bool usageAccessGranted = false;
    bool accessibilityGranted = false;
    bool toggleButKilled = false;
    bool overlayGranted = false;
    bool batteryExempt = false;

    try {
      usageAccessGranted = await _channel.invokeMethod<bool>('hasUsageAccess') ?? false;
    } catch (_) {}

    try {
      // MainActivity returns a Map<String, dynamic>, NOT a bool
      final accMap = await _channel.invokeMapMethod<String, dynamic>('hasAccessibilityService');
      if (accMap != null) {
        final enabled = accMap['enabled'] as bool? ?? false;
        final running = accMap['isServiceRunning'] as bool? ?? false;
        accessibilityGranted = enabled && running;
        toggleButKilled = enabled && !running;
      }
    } catch (_) {}

    try {
      overlayGranted = await _channel.invokeMethod<bool>('hasOverlayPermission') ?? false;
    } catch (_) {}

    try {
      batteryExempt =
          await _channel.invokeMethod<bool>('hasBatteryOptimizationExemption') ?? false;
    } catch (_) {}

    if (!mounted) return;
    setState(() {
      _usageAccessGranted = usageAccessGranted;
      _notificationGranted = notificationGranted;
      _accessibilityGranted = accessibilityGranted;
      _accessibilityToggleOnButKilled = toggleButKilled;
      _overlayGranted = overlayGranted;
      _batteryOptExempt = batteryExempt;
      _isChecking = false;
    });

final allGranted = usageAccessGranted &&
      accessibilityGranted &&
      notificationGranted &&
      overlayGranted &&
      batteryExempt;

    // Persist confirmed permission status
    bool wasSetupCompleted = false;
    try {
      final getSettings = ref.read(getUserSettingsProvider);
      final updateSettings = ref.read(updateUserSettingsProvider);
      final settings = await getSettings();
      wasSetupCompleted = settings.hasCompletedPermissionSetup;
      await updateSettings(settings.copyWith(
        hasUsageAccess: usageAccessGranted,
        hasAccessibilityService: accessibilityGranted,
        hasNotificationPermission: notificationGranted,
        hasOverlayPermission: overlayGranted,
        hasCompletedPermissionSetup: allGranted ? true : wasSetupCompleted,
      ));
    } catch (_) {}

    if (allGranted && !wasSetupCompleted && mounted) {
      context.go('/dashboard');
    }
  }

  Future<void> _requestUsageAccess() async {
    try {
      await _channel.invokeMethod('requestUsageAccess');
    } catch (_) {
      await openAppSettings();
    }
  }

  Future<void> _requestNotificationPermission() async {
    final status = await Permission.notification.request();
    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return;
    }
    await _checkPermissions();
  }

  Future<void> _openAccessibilitySettings() async {
    try {
      await _channel.invokeMethod('requestAccessibilityService');
    } catch (_) {
      await openAppSettings();
    }
  }

  Future<void> _requestOverlayPermission() async {
    try {
      await _channel.invokeMethod('requestOverlayPermission');
    } catch (_) {
      await openAppSettings();
    }
  }

  Future<void> _requestBatteryOptimization() async {
    try {
      await _channel.invokeMethod('requestBatteryOptimizationExemption');
    } catch (_) {
      await openAppSettings();
    }
  }

  Future<void> _completeSetup() async {
    final updateSettings = ref.read(updateUserSettingsProvider);
    final getSettings = ref.read(getUserSettingsProvider);
    final settings = await getSettings();

    await updateSettings(settings.copyWith(
      hasUsageAccess: _usageAccessGranted,
      hasAccessibilityService: _accessibilityGranted,
      hasNotificationPermission: _notificationGranted,
      hasOverlayPermission: _overlayGranted,
      hasCompletedPermissionSetup: true,
    ));

    if (mounted) {
      context.go('/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenAll,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/dashboard');
                      }
                    },
                    icon: const Icon(Icons.arrow_back_ios_new),
                  ),
                  TextButton.icon(
                    onPressed: _isChecking ? null : _checkPermissions,
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Re-check'),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.md),

              Text(
                'Permissions Required',
                style: AppTypography.headlineLarge.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Study Mode needs these permissions to track screen time and reliably block distracting apps.',
                style: AppTypography.bodyLarge.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              Expanded(
                child: ListView(
                  children: [
                    _PermissionCard(
                      icon: Icons.analytics_outlined,
                      title: 'Usage Access',
                      description:
                          'Allows Study Mode to track your screen time and app usage statistics.',
                      isGranted: _usageAccessGranted,
                      isLoading: _isChecking,
                      onTap: _requestUsageAccess,
                      actionLabel: 'Grant Permission',
                    ),

                    const SizedBox(height: AppSpacing.md),

                    _PermissionCard(
                      icon: Icons.accessibility_new_outlined,
                      title: 'Accessibility Service',
                      description: _accessibilityToggleOnButKilled
                          ? 'Service was stopped by system battery saver. Tap to toggle OFF and ON again.'
                          : 'Required to detect foreground apps and block selected apps during focus sessions.',
                      isGranted: _accessibilityGranted,
                      isWarning: _accessibilityToggleOnButKilled,
                      isLoading: _isChecking,
                      onTap: _openAccessibilitySettings,
                      actionLabel: _accessibilityToggleOnButKilled ? 'Re-enable' : 'Enable',
                    ),

                    const SizedBox(height: AppSpacing.md),

                    _PermissionCard(
                      icon: Icons.notifications_outlined,
                      title: 'Notifications',
                      description:
                          'Shows "Focus Mode On" status and session completion alerts.',
                      isGranted: _notificationGranted,
                      isLoading: _isChecking,
                      onTap: _requestNotificationPermission,
                      actionLabel: 'Allow',
                    ),

                    const SizedBox(height: AppSpacing.md),

                    _PermissionCard(
                      icon: Icons.layers_outlined,
                      title: 'Display Over Other Apps',
                      description:
                          'Required to show the blocking screen over restricted apps.',
                      isGranted: _overlayGranted,
                      isLoading: _isChecking,
                      onTap: _requestOverlayPermission,
                      actionLabel: 'Allow Overlay',
                    ),

                    const SizedBox(height: AppSpacing.md),

                    _PermissionCard(
                      icon: Icons.battery_charging_full_outlined,
                      title: 'Unrestricted Background',
                      description:
                          'Prevents Android / HyperOS from killing the focus timer and app blocker.',
                      isGranted: _batteryOptExempt,
                      isLoading: _isChecking,
                      onTap: _requestBatteryOptimization,
                      actionLabel: 'Allow',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: _completeSetup,
                  child: Text(
                    'Continue to Dashboard',
                    style: AppTypography.buttonText,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.sm),

              Center(
                child: TextButton(
                  onPressed: _completeSetup,
                  child: Text(
                    'Skip for now',
                    style: AppTypography.labelLarge.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PermissionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isGranted;
  final bool isWarning;
  final bool isLoading;
  final VoidCallback onTap;
  final String actionLabel;

  const _PermissionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.isGranted,
    this.isWarning = false,
    required this.isLoading,
    required this.onTap,
    required this.actionLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final borderColor = isGranted
        ? AppColors.success
        : (isWarning ? AppColors.warning : colorScheme.outlineVariant);

    return Card(
      elevation: AppSpacing.elevationLow,
      shape: RoundedRectangleBorder(
        borderRadius: AppSpacing.cardBorderRadius,
        side: BorderSide(
          color: isGranted ? borderColor.withValues(alpha: 0.7) : borderColor,
          width: isGranted ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: AppSpacing.cardBorderRadius,
        child: Padding(
          padding: AppSpacing.cardAll,
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isGranted
                      ? AppColors.successContainer
                      : (isWarning
                          ? AppColors.warningContainer
                          : colorScheme.primaryContainer),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Icon(
                  icon,
                  size: AppSpacing.iconMd,
                  color: isGranted
                      ? AppColors.success
                      : (isWarning ? AppColors.warning : colorScheme.primary),
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.titleMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      description,
                      style: AppTypography.bodySmall.copyWith(
                        color: isWarning
                            ? AppColors.warning
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: AppSpacing.sm),

              if (isGranted)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.successContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: AppSpacing.iconSm,
                        color: AppColors.success,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'Granted',
                        style: AppTypography.labelMedium.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                )
              else
                FilledButton.tonal(
                  onPressed: isLoading ? null : onTap,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                    ),
                  ),
                  child: Text(
                    actionLabel,
                    style: AppTypography.labelMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}