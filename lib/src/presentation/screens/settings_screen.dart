import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:study_mode/src/domain/entities/user_settings.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late UserSettings _settings;
  bool _isLoading = true;

  late final TextEditingController _defaultFocusController;
  late final TextEditingController _shortBreakController;

  @override
  void initState() {
    super.initState();
    _defaultFocusController = TextEditingController();
    _shortBreakController = TextEditingController();
    _loadSettings();
  }

  @override
  void dispose() {
    _defaultFocusController.dispose();
    _shortBreakController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final settings = await ref.read(getUserSettingsProvider).call();
    if (!mounted) return;
    setState(() {
      _settings = settings;
      _defaultFocusController.text = (settings.defaultFocusDuration / 60).toString();
      _shortBreakController.text = (settings.shortBreakDuration / 60).toString();
      _isLoading = false;
    });
  }

  Future<void> _updateSetting(int value, UserSettings Function(UserSettings, int) updat) async {
    final settings = await ref.read(getUserSettingsProvider).call();
    final updated = updat(settings, value);
    await ref.read(updateUserSettingsProvider)(updated);
    if (!mounted) return;
    setState(() => _settings = updated);
  }

  Future<void> _updateSettingBool(bool value, UserSettings Function(UserSettings, bool) updat) async {
    final settings = await ref.read(getUserSettingsProvider).call();
    final updated = updat(settings, value);
    await ref.read(updateUserSettingsProvider)(updated);
    if (!mounted) return;
    setState(() => _settings = updated);
  }

  String _formatDuration(int seconds) {
    final m = (seconds / 60).round();
    return '$m min';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (_isLoading) {
      return Scaffold(
        backgroundColor: colorScheme.surface,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('Settings', style: AppTypography.titleLarge),
      ),
      body: ListView(
        padding: AppSpacing.screenAll,
        children: [
          // Focus Settings
          _SettingsSection(
            title: 'Focus',
            icon: Icons.timer_outlined,
            color: AppColors.accent,
            children: [
              // Default Focus Duration
              ListTile(
                title: Text('Default Focus Duration', style: AppTypography.bodyLarge),
                subtitle: Text(_formatDuration(_settings.defaultFocusDuration),
                    style: AppTypography.bodySmall.copyWith(color: colorScheme.onSurfaceVariant)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showDurationSelector(
                  context,
                  'Default Focus Duration',
                  _settings.defaultFocusDuration,
                  (val) => _updateSetting(val, (s, v) => s.copyWith(defaultFocusDuration: v)),
                ),
              ),
              // Short Break Duration
              ListTile(
                title: Text('Short Break Duration', style: AppTypography.bodyLarge),
                subtitle: Text(_formatDuration(_settings.shortBreakDuration),
                    style: AppTypography.bodySmall.copyWith(color: colorScheme.onSurfaceVariant)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showDurationSelector(context, 'Short Break Duration', _settings.shortBreakDuration,
                    (val) => _updateSetting(val, (s, v) => s.copyWith(shortBreakDuration: v))),
              ),
              // Strict Mode by Default
              SwitchListTile(
                title: Text('Strict Mode by Default', style: AppTypography.bodyLarge),
                subtitle: Text('Sessions cannot be ended early by default', style: AppTypography.bodySmall),
                value: _settings.strictModeDefault,
                onChanged: (v) => _updateSettingBool(v, (s, v) => s.copyWith(strictModeDefault: v)),
                activeThumbColor: AppColors.accent,
              ),
              // Allow Pause Button
              SwitchListTile(
                title: Text('Allow Pause Button', style: AppTypography.bodyLarge),
                subtitle: Text('Pause and resume during sessions', style: AppTypography.bodySmall),
                value: _settings.allowPause,
                onChanged: (v) => _updateSettingBool(v, (s, v) => s.copyWith(allowPause: v)),
                activeThumbColor: AppColors.accent,
              ),
              // Auto-start Next Session
              SwitchListTile(
                title: Text('Auto-start Next Session', style: AppTypography.bodyLarge),
                subtitle: Text('Automatically start break after focus', style: AppTypography.bodySmall),
                value: _settings.autoStartNextSession,
                onChanged: (v) => _updateSettingBool(v, (s, v) => s.copyWith(autoStartNextSession: v)),
                activeThumbColor: AppColors.accent,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Blocking Settings
          _SettingsSection(
            title: 'Blocking',
            icon: Icons.block_outlined,
            color: AppColors.warning,
            children: [
              _SettingsTile(
                title: 'Blocked Apps',
                subtitle: 'Manage apps to block during focus',
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/focus/select-apps'),
              ),
              _SettingsTile(
                title: 'Blocking Schedules',
                subtitle: 'Automatic focus sessions',
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/schedules'),
              ),
              _SettingsTile(
                title: 'App Permissions',
                subtitle: 'Accessibility, Usage Access, Overlay & Battery',
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/permissions'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Goals Settings
          _SettingsSection(
            title: 'Goals',
            icon: Icons.flag_outlined,
            color: AppColors.success,
            children: [
              _SettingsTile(
                title: 'Daily Screen Time Goal',
                subtitle: _settings.formattedDailyScreenTimeGoal,
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/goals'),
              ),
              _SettingsTile(
                title: 'Daily Focus Time Goal',
                subtitle: _settings.formattedDailyFocusTimeGoal,
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/goals'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Notifications Settings
          _SettingsSection(
            title: 'Notifications',
            icon: Icons.notifications_outlined,
            color: AppColors.accent,
            children: [
              SwitchListTile(
                title: Text('Session Completion', style: AppTypography.bodyLarge),
                subtitle: Text('Notify when focus session ends', style: AppTypography.bodySmall),
                value: _settings.sessionCompletionNotifications,
                onChanged: (v) => _updateSettingBool(v, (s, v) => s.copyWith(sessionCompletionNotifications: v)),
                activeThumbColor: AppColors.accent,
              ),
              SwitchListTile(
                title: Text('Break Reminders', style: AppTypography.bodyLarge),
                subtitle: Text('Remind me to take breaks', style: AppTypography.bodySmall),
                value: _settings.breakReminders,
                onChanged: (v) => _updateSettingBool(v, (s, v) => s.copyWith(breakReminders: v)),
                activeThumbColor: AppColors.accent,
              ),
              SwitchListTile(
                title: Text('Goal Notifications', style: AppTypography.bodyLarge),
                subtitle: Text('Alert when goals are met or exceeded', style: AppTypography.bodySmall),
                value: _settings.goalNotifications,
                onChanged: (v) => _updateSettingBool(v, (s, v) => s.copyWith(goalNotifications: v)),
                activeThumbColor: AppColors.accent,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Data & Privacy - Clear All Data only
          _SettingsSection(
            title: 'Data & Privacy',
            icon: Icons.security_outlined,
            color: colorScheme.onSurfaceVariant,
            children: [
              _SettingsTile(
                title: 'Clear All Data',
                subtitle: 'Delete all sessions and settings',
                trailing: const Icon(Icons.chevron_right),
                onTap: _showClearDataDialog,
                isDestructive: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxxl),

          // About
          _SettingsTile(
            title: 'About Study Mode',
            subtitle: 'Version 1.0.0',
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/about'),
          ),
          const SizedBox(height: AppSpacing.xxxl),
        ],
      ),
    );
  }

  void _showDurationSelector(
    BuildContext context,
    String title,
    int currentDuration,
    void Function(int) onSelect,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title, style: AppTypography.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final mins in [5, 10, 15, 25, 30, 45, 60, 90])
              ListTile(
                title: Text('$mins minutes', style: AppTypography.bodyLarge),
                trailing: currentDuration == mins * 60
                    ? const Icon(Icons.check, color: AppColors.accent)
                    : null,
                onTap: () {
                  Navigator.pop(context);
                  onSelect(mins * 60);
                },
              ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ],
      ),
    );
  }

  void _showClearDataDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear All Data?', style: AppTypography.titleLarge),
        content: Text(
          'This will delete all your focus sessions, settings, and app selections. This action cannot be undone.',
          style: AppTypography.bodyMedium,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              Navigator.pop(context);
              await ref.read(resetUserSettingsProvider)();
              await _loadSettings();
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings reset')),
              );
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.warning),
            child: const Text('Clear All Data'),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.icon,
    required this.color,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.xs),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Icon(icon, color: color, size: AppSpacing.iconSm),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              title,
              style: AppTypography.titleMedium.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Card(
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget trailing;
  final VoidCallback onTap;
  final bool isDestructive;

  const _SettingsTile({
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      onTap: onTap,
      title: Text(title, style: AppTypography.bodyLarge.copyWith(color: isDestructive ? AppColors.warning : colorScheme.onSurface)),
      subtitle: Text(subtitle, style: AppTypography.bodySmall.copyWith(color: colorScheme.onSurfaceVariant)),
      trailing: IconTheme(
        data: IconThemeData(color: isDestructive ? AppColors.warning : colorScheme.onSurfaceVariant),
        child: trailing,
      ),
    );
  }
}