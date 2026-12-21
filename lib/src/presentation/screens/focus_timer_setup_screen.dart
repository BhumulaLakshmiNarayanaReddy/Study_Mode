import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:study_mode/src/domain/entities/focus_session.dart';

class FocusTimerSetupScreen extends ConsumerStatefulWidget {
  const FocusTimerSetupScreen({super.key});

  @override
  ConsumerState<FocusTimerSetupScreen> createState() => _FocusTimerSetupScreenState();
}

class _FocusTimerSetupScreenState extends ConsumerState<FocusTimerSetupScreen>
    with WidgetsBindingObserver {
  static const _channel = MethodChannel('study_mode/native');

  int _selectedDuration = 25 * 60; // 25 minutes default
  bool _strictMode = false;
  bool _allowPause = true;
  bool _isStarting = false;
  int _blockedAppsCount = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _redirectIfSessionActive();
    _loadBlockedCount();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _redirectIfSessionActive();
      _loadBlockedCount();
    }
  }

  Future<void> _redirectIfSessionActive() async {
    try {
      final result = await _channel.invokeMapMethod<String, dynamic>('getSessionState');
      if (!mounted) return;
      final isActive = result?['isActive'] as bool? ?? false;
      final remainingMs = (result?['remainingMs'] as num?)?.toInt() ?? 0;
      if (isActive && remainingMs > 0) {
        context.go('/focus/active');
      }
    } catch (_) {}
  }

  Future<void> _loadBlockedCount() async {
    try {
      final selected = await ref.read(getSelectedAppsProvider)();
      if (!mounted) return;
      setState(() {
        _blockedAppsCount = selected.where((a) => a.isBlocked).length;
      });
    } catch (_) {}
  }

  final List<int> _presetDurations = [
    15 * 60, // 15 min
    25 * 60, // 25 min
    45 * 60, // 45 min
    60 * 60, // 60 min
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('Focus Session', style: AppTypography.titleLarge),
        leading: IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/dashboard');
            }
          },
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: AppSpacing.screenAll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Duration selection
                    Text(
                      'Duration',
                      style: AppTypography.titleMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: _presetDurations.map((duration) {
                        final isSelected = _selectedDuration == duration;
                        return FilterChip(
                          label: Text(_formatDuration(duration)),
                          selected: isSelected,
                          onSelected: (_) => setState(() => _selectedDuration = duration),
                          selectedColor: AppColors.accentContainer,
                          checkmarkColor: AppColors.accent,
                          labelStyle: AppTypography.labelLarge.copyWith(
                            color: isSelected ? AppColors.accent : colorScheme.onSurface,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                            side: BorderSide(
                              color: isSelected
                                  ? AppColors.accent
                                  : colorScheme.outlineVariant,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    // Custom duration
                    OutlinedButton.icon(
                      onPressed: _showCustomDurationDialog,
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Custom Duration'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xxl),

                    // Break settings
                    Text(
                      'Break',
                      style: AppTypography.titleMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Card(
                      child: Padding(
                        padding: AppSpacing.cardAll,
                        child: Column(
                          children: [
                            _BreakOption(
                              label: 'Short Break',
                              duration: '5 min',
                              icon: Icons.coffee_outlined,
                              color: AppColors.success,
                              onTap: () {},
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xxl),

                    // Session options
                    Text(
                      'Session Options',
                      style: AppTypography.titleMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Card(
                      child: Column(
                        children: [
                          SwitchListTile(
                            title: Row(
                              children: [
                                Text(
                                  'Strict Mode',
                                  style: AppTypography.bodyLarge,
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                InkWell(
                                  onTap: _showStrictModeInfoDialog,
                                  child: Icon(
                                    Icons.info_outline,
                                    size: 18,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            subtitle: Text(
                              'Locks pause, early end, and app list until timer finishes',
                              style: AppTypography.bodySmall,
                            ),
                            value: _strictMode,
                            onChanged: (value) => setState(() => _strictMode = value),
                            activeThumbColor: AppColors.warning,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                          ),
                          const Divider(height: 1, indent: AppSpacing.lg, endIndent: AppSpacing.lg),
                          SwitchListTile(
                            title: Text(
                              'Allow Pause',
                              style: AppTypography.bodyLarge,
                            ),
                            subtitle: Text(
                              'Pause and resume during session',
                              style: AppTypography.bodySmall,
                            ),
                            value: _allowPause && !_strictMode,
                            onChanged: _strictMode
                                ? null
                                : (value) => setState(() => _allowPause = value),
                            activeThumbColor: AppColors.accent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xxxl),

                    // Selected apps preview
                    Text(
                      'Apps to Block',
                      style: AppTypography.titleMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.block_outlined, color: colorScheme.primary),
                        title: Text(
                          _blockedAppsCount == 0
                              ? 'No apps selected'
                              : '$_blockedAppsCount apps selected to block',
                          style: AppTypography.bodyLarge,
                        ),
                        subtitle: Text(
                          'Tap to choose distracting apps',
                          style: AppTypography.bodySmall,
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () async {
                          await context.push('/apps');
                          _loadBlockedCount();
                        },
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xxxl),

                    Card(
                      color: colorScheme.primaryContainer,
                      child: ListTile(
                        leading: Icon(Icons.add_circle_outline, color: colorScheme.primary),
                        title: Text(
                          'Select Apps to Block',
                          style: AppTypography.bodyLarge.copyWith(
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                        subtitle: Text(
                          'Choose which apps to block during focus',
                          style: AppTypography.bodySmall.copyWith(
                            color: colorScheme.onPrimaryContainer.withValues(alpha: 0.7),
                          ),
                        ),
                        trailing: Icon(Icons.arrow_forward_ios, color: colorScheme.primary),
                        onTap: () => context.push('/apps'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Start button
            Padding(
              padding: AppSpacing.screenAll,
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: _isStarting ? null : _startFocusSession,
                  style: FilledButton.styleFrom(
                    backgroundColor: _strictMode ? AppColors.warning : AppColors.accent,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_strictMode) ...[
                        Icon(Icons.lock_outline, size: AppSpacing.iconMd),
                        const SizedBox(width: AppSpacing.sm),
                      ],
                      Text(
                        _strictMode ? 'Start Strict Focus' : 'Start Focus Session',
                        style: AppTypography.buttonText,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    if (minutes < 60) return '${minutes}min';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    return mins > 0 ? '${hours}h ${mins}min' : '${hours}h';
  }

  void _showCustomDurationDialog() {
    final controller = TextEditingController(text: (_selectedDuration / 60).toString());
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Custom Duration', style: AppTypography.titleLarge),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Minutes',
            hintText: 'Enter duration in minutes',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final minutes = int.tryParse(controller.text) ?? 25;
              if (minutes > 0 && minutes <= 480) {
                setState(() => _selectedDuration = minutes * 60);
              }
              Navigator.pop(context);
            },
            child: const Text('Set'),
          ),
        ],
      ),
    );
  }

  void _showStrictModeInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Strict Mode', style: AppTypography.titleLarge),
        content: const Text(
          'When Strict Mode is enabled:\n'
          '• Pause and End Session controls are hidden in the app and notification.\n'
          '• The blocked-apps list is locked until the timer completes.\n'
          '• The blocking screen offers zero bypass buttons.\n\n'
          'Android OS Limitations: For device safety, Android still allows booting into Safe Mode, force-stopping via ADB, or revoking Accessibility permissions in System Settings.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  Future<void> _startFocusSession() async {
    // Mandatory permission & service check before starting
    final canStart = await _checkAndPromptAllPermissions();
    if (!canStart) return;

    setState(() => _isStarting = true);
    try {
      final selectedApps = await ref.read(getSelectedAppsProvider)();
      final blockedPackages = selectedApps
          .where((a) => a.isBlocked)
          .map((a) => a.packageName)
          .toList();

      final now = DateTime.now();
      final session = FocusSession(
        id: now.millisecondsSinceEpoch,
        startTime: now,
        plannedDuration: _selectedDuration,
        actualDuration: 0,
        blockedApps: blockedPackages,
        status: const SessionStatus.active(),
        mode: const FocusMode.focus(),
        isStrictMode: _strictMode,
        allowPause: _allowPause && !_strictMode,
      );

      final created = await ref.read(focusRepositoryProvider).createSession(session);

      await _channel.invokeMethod('startFocusSession', {
        'duration': _selectedDuration * 1000,
        'sessionId': created.id,
        'blockedPackages': blockedPackages,
        'isStrict': _strictMode,
        'allowPause': _allowPause && !_strictMode,
      });

      if (mounted) {
        context.go('/focus/active');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to start focus session: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isStarting = false);
    }
  }

  Future<bool> _checkAndPromptAllPermissions() async {
    try {
      final result = await _channel.invokeMapMethod<String, dynamic>('hasAccessibilityService');
      if (!mounted) return false;

      final enabled = result?['enabled'] as bool? ?? false;
      final isServiceRunning = result?['isServiceRunning'] as bool? ?? false;
      final toggleEnabledButNotRunning = result?['toggleEnabledButNotRunning'] as bool? ?? false;

      // Check all required permissions
      final hasOverlay = await _channel.invokeMethod<bool>('hasOverlayPermission') ?? false;
      final hasUsage = await _channel.invokeMethod<bool>('hasUsageAccess') ?? false;
      final hasNotification = await _channel.invokeMethod<bool>('hasNotificationPermission') ?? false;

      if (!enabled || !isServiceRunning) {
        _showPermissionDialog(
          title: 'Accessibility Service Required',
          message: toggleEnabledButNotRunning
              ? 'The Accessibility Service is enabled in Settings but not running (crashed or killed by battery saver). Please toggle it OFF then ON again in Accessibility Settings, and disable Battery Saver for Study Mode.'
              : 'The Accessibility Service is required to block apps during Focus Mode. Please enable it in Settings.',
          onAction: () => _channel.invokeMethod('requestAccessibilityService'),
          actionLabel: 'Open Accessibility Settings',
        );
        return false;
      }

      if (!hasOverlay) {
        _showPermissionDialog(
          title: 'Overlay Permission Required',
          message: 'Display over other apps permission is required to show the blocking screen when a blocked app is opened.',
          onAction: () => _channel.invokeMethod('requestOverlayPermission'),
          actionLabel: 'Grant Overlay Permission',
        );
        return false;
      }

      if (!hasUsage) {
        _showPermissionDialog(
          title: 'Usage Access Required',
          message: 'Usage access permission is required to detect which app is in the foreground for blocking.',
          onAction: () => _channel.invokeMethod('requestUsageAccess'),
          actionLabel: 'Grant Usage Access',
        );
        return false;
      }

      if (!hasNotification) {
        _showPermissionDialog(
          title: 'Notification Permission Required',
          message: 'Notification permission is required for the focus timer foreground service.',
          onAction: () => _channel.invokeMethod('requestNotificationPermission'),
          actionLabel: 'Grant Notification Permission',
        );
        return false;
      }

      return true;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Permission check failed: $e')),
        );
      }
      return false;
    }
  }

  void _showPermissionDialog({
    required String title,
    required String message,
    required VoidCallback onAction,
    required String actionLabel,
  }) {
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(title, style: AppTypography.titleLarge),
        content: Text(message, style: AppTypography.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              onAction();
            },
            child: Text(actionLabel),
          ),
        ],
      ),
    );
  }
}

class _BreakOption extends StatelessWidget {
  final String label;
  final String duration;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _BreakOption({
    required this.label,
    required this.duration,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Icon(icon, color: color, size: AppSpacing.iconMd),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(label, style: AppTypography.bodyLarge),
            ),
            Text(
              duration,
              style: AppTypography.bodyMedium.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}