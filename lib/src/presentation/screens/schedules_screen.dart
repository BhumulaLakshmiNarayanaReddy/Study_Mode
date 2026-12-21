import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/schedule_service.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:study_mode/src/domain/entities/focus_schedule.dart';

class SchedulesScreen extends ConsumerStatefulWidget {
  const SchedulesScreen({super.key});

  @override
  ConsumerState<SchedulesScreen> createState() => _SchedulesScreenState();
}

class _SchedulesScreenState extends ConsumerState<SchedulesScreen> {
  List<FocusSchedule>? _schedules;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSchedules();
  }

  Future<void> _loadSchedules() async {
    setState(() => _isLoading = true);
    try {
      final getSchedules = ref.read(getSchedulesProvider);
      final schedules = await getSchedules();
      if (!mounted) return;
      setState(() {
        _schedules = schedules;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _schedules = [];
        _isLoading = false;
      });
    }
  }

  Future<void> _syncAlarms() async {
    await ref.read(scheduleServiceProvider).syncAllSchedules();
  }

Future<void> _verifyBackgroundReadiness() async {
    final service = ref.read(scheduleServiceProvider);
    final canExact = await service.canScheduleExactAlarms();
    if (!canExact && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Enable "Alarms & reminders" so schedules start on time.'),
          action: SnackBarAction(
            label: 'Allow',
            onPressed: () => service.requestExactAlarmPermission(),
          ),
        ),
      );
    }
  }

  Future<void> _toggleSchedule(FocusSchedule schedule, bool enabled) async {
    try {
      if (enabled) {
        await _verifyBackgroundReadiness();
      }
      final updateSchedule = ref.read(updateScheduleProvider);
      await updateSchedule(schedule.copyWith(isEnabled: enabled));
      await _syncAlarms();
      await _loadSchedules();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update schedule: $e')),
        );
      }
    }
  }

  Future<void> _deleteSchedule(FocusSchedule schedule) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Schedule?'),
        content: Text('"${schedule.name}" will no longer start automatically.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.warning),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await ref.read(scheduleServiceProvider).cancelSchedule(schedule.id);
      final deleteSchedule = ref.read(deleteScheduleProvider);
      await deleteSchedule(schedule.id);
      await _syncAlarms();
      await _loadSchedules();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not delete schedule: $e')),
        );
      }
    }
  }

  void _showScheduleDialog({FocusSchedule? existing}) {
    showDialog(
      context: context,
      builder: (context) => _ScheduleDialog(
        existing: existing,
        onSave: (schedule) async {
          try {
            if (existing == null) {
              final saveSchedule = ref.read(saveScheduleProvider);
              await saveSchedule(schedule);
            } else {
              final updateSchedule = ref.read(updateScheduleProvider);
              await updateSchedule(schedule);
            }
            await _syncAlarms();
            await _loadSchedules();
          } catch (e) {
            if (mounted) {
              ScaffoldMessenger.of(this.context).showSnackBar(
                SnackBar(content: Text('Could not save schedule: $e')),
              );
            }
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final schedules = _schedules ?? [];

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('Focus Schedules', style: AppTypography.titleLarge),
        actions: [
          IconButton(
            onPressed: () => _showScheduleDialog(),
            icon: const Icon(Icons.add),
            tooltip: 'Add Schedule',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : schedules.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.schedule_outlined, size: 80, color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
                      const SizedBox(height: AppSpacing.lg),
                      Text('No schedules yet', style: AppTypography.headlineSmall.copyWith(color: colorScheme.onSurfaceVariant)),
                      const SizedBox(height: AppSpacing.sm),
                      Text('Create schedules to automatically start focus sessions',
                          style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurfaceVariant)),
                      const SizedBox(height: AppSpacing.xl),
                      FilledButton.icon(
                        onPressed: () => _showScheduleDialog(),
                        icon: const Icon(Icons.add),
                        label: const Text('Create Schedule'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: AppSpacing.screenAll,
                  itemCount: schedules.length,
                  itemBuilder: (context, index) {
                    final schedule = schedules[index];
                    return _ScheduleCard(
                      schedule: schedule,
                      onToggle: (enabled) => _toggleSchedule(schedule, enabled),
                      onTap: () => _showScheduleDialog(existing: schedule),
                      onDelete: () => _deleteSchedule(schedule),
                    );
                  },
                ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final FocusSchedule schedule;
  final ValueChanged<bool> onToggle;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _ScheduleCard({
    required this.schedule,
    required this.onToggle,
    required this.onTap,
    required this.onDelete,
  });

  String _formatDays(List<int> days) {
    const dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final sorted = [...days]..sort();
    if (sorted.length == 7) return 'Every day';
    if (sorted.length == 5 && !sorted.contains(6) && !sorted.contains(7)) return 'Weekdays';
    if (sorted.length == 2 && sorted.contains(6) && sorted.contains(7)) return 'Weekends';
    return sorted.map((d) => dayNames[d - 1]).join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.cardBorderRadius,
        child: Padding(
          padding: AppSpacing.cardAll,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: schedule.isEnabled ? AppColors.success : colorScheme.outlineVariant,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      schedule.name,
                      style: AppTypography.bodyLarge.copyWith(
                        color: schedule.isEnabled ? colorScheme.onSurface : colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (schedule.isStrictMode)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.warningContainer,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                      ),
                      child: Text('Strict', style: AppTypography.labelSmall.copyWith(color: AppColors.warning)),
                    ),
                  const SizedBox(width: AppSpacing.sm),
                  Switch(value: schedule.isEnabled, onChanged: onToggle, activeThumbColor: AppColors.accent),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Padding(
                padding: const EdgeInsets.only(left: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${schedule.startTime.formatted} - ${schedule.endTime.formatted}',
                      style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${_formatDays(schedule.daysOfWeek)} • ${schedule.duration ~/ 60} min',
                            style: AppTypography.bodySmall.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ),
                        IconButton(
                          onPressed: onDelete,
                          icon: Icon(Icons.delete_outline, size: AppSpacing.iconMd, color: colorScheme.onSurfaceVariant),
                          tooltip: 'Delete schedule',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScheduleDialog extends StatefulWidget {
  final FocusSchedule? existing;
  final Future<void> Function(FocusSchedule) onSave;

  const _ScheduleDialog({this.existing, required this.onSave});

  @override
  State<_ScheduleDialog> createState() => _ScheduleDialogState();
}

class _ScheduleDialogState extends State<_ScheduleDialog> {
  late TextEditingController _nameController;
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;
  late List<int> _selectedDays;
  late bool _isStrict;
  late bool _allowPause;
  bool _saving = false;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameController = TextEditingController(text: e?.name ?? '');
    _startTime = e != null
        ? TimeOfDay(hour: e.startTime.hour, minute: e.startTime.minute)
        : const TimeOfDay(hour: 9, minute: 0);
    _endTime = e != null
        ? TimeOfDay(hour: e.endTime.hour, minute: e.endTime.minute)
        : const TimeOfDay(hour: 11, minute: 0);
    _selectedDays = List<int>.from(e?.daysOfWeek ?? [1, 2, 3, 4, 5]);
    _isStrict = e?.isStrictMode ?? false;
    _allowPause = e?.allowPause ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  int _durationSeconds() {
    final startMinutes = _startTime.hour * 60 + _startTime.minute;
    final endMinutes = _endTime.hour * 60 + _endTime.minute;
    var diff = endMinutes - startMinutes;
    if (diff <= 0) diff += 24 * 60; // overnight schedule
    return diff * 60;
  }

  Future<void> _save() async {
    if (_nameController.text.trim().isEmpty || _selectedDays.isEmpty) return;
    setState(() => _saving = true);
    final now = DateTime.now();
    final duration = _durationSeconds();
    final schedule = FocusSchedule(
      id: widget.existing?.id ?? 0,
      name: _nameController.text.trim(),
      startTime: ScheduleTimeOfDay(hour: _startTime.hour, minute: _startTime.minute),
      endTime: ScheduleTimeOfDay(hour: _endTime.hour, minute: _endTime.minute),
      duration: duration,
      daysOfWeek: _selectedDays,
      blockedAppPackages: widget.existing?.blockedAppPackages ?? const [],
      isEnabled: true,
      isStrictMode: _isStrict,
      allowPause: _allowPause && !_isStrict,
      createdAt: widget.existing?.createdAt ?? now,
      updatedAt: now,
    );
    await widget.onSave(schedule);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      title: Text(_isEditing ? 'Edit Schedule' : 'New Schedule'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'Schedule Name'),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final t = await showTimePicker(context: context, initialTime: _startTime);
                      if (t != null) setState(() => _startTime = t);
                    },
                    child: Text(_startTime.format(context)),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                  child: Icon(Icons.arrow_forward, size: 16),
                ),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final t = await showTimePicker(context: context, initialTime: _endTime);
                      if (t != null) setState(() => _endTime = t);
                    },
                    child: Text(_endTime.format(context)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Days', style: AppTypography.labelLarge),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              children: List.generate(7, (index) {
                final day = index + 1;
                final isSelected = _selectedDays.contains(day);
                const names = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                return FilterChip(
                  label: Text(names[index]),
                  selected: isSelected,
                  onSelected: (_) => setState(() {
                    if (isSelected) {
                      _selectedDays.remove(day);
                    } else {
                      _selectedDays.add(day);
                    }
                  }),
                  selectedColor: AppColors.accentContainer,
                  checkmarkColor: AppColors.accent,
                );
              }),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Session length: ${_durationSeconds() ~/ 60} min',
                style: AppTypography.bodySmall.copyWith(color: colorScheme.onSurfaceVariant)),
            SwitchListTile(
              title: const Text('Strict Mode'),
              subtitle: const Text('Cannot end session early'),
              value: _isStrict,
              onChanged: (v) => setState(() {
                _isStrict = v;
                if (v) _allowPause = false;
              }),
              activeThumbColor: AppColors.accent,
              contentPadding: EdgeInsets.zero,
            ),
            SwitchListTile(
              title: const Text('Allow Pause'),
              value: _allowPause && !_isStrict,
              onChanged: _isStrict ? null : (v) => setState(() => _allowPause = v),
              activeThumbColor: AppColors.accent,
              contentPadding: EdgeInsets.zero,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving || _nameController.text.trim().isEmpty || _selectedDays.isEmpty ? null : _save,
          child: Text(_saving ? 'Saving...' : 'Save'),
        ),
      ],
    );
  }
}