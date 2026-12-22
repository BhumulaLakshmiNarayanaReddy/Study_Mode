import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:study_mode/src/domain/entities/daily_goals.dart';

class DailyGoalsScreen extends ConsumerStatefulWidget {
  const DailyGoalsScreen({super.key});

  @override
  ConsumerState<DailyGoalsScreen> createState() => _DailyGoalsScreenState();
}

class _DailyGoalsScreenState extends ConsumerState<DailyGoalsScreen> {
  final TextEditingController _screenTimeHoursController = TextEditingController();
  final TextEditingController _screenTimeMinutesController = TextEditingController();
  final TextEditingController _focusTimeHoursController = TextEditingController();
  final TextEditingController _focusTimeMinutesController = TextEditingController();

  DailyGoal? _todayGoal;
  WeeklyGoalSummary? _weeklySummary;
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _screenTimeHoursController.dispose();
    _screenTimeMinutesController.dispose();
    _focusTimeHoursController.dispose();
    _focusTimeMinutesController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final getSettings = ref.read(getUserSettingsProvider);
      final settings = await getSettings();

      final getOrCreateGoal = ref.read(getOrCreateDailyGoalProvider);
      final todayGoal = await getOrCreateGoal(DateTime.now());

      final getWeeklySummary = ref.read(getWeeklyGoalSummaryProvider);
      final weeklySummary = await getWeeklySummary(
        DateTime.now().subtract(const Duration(days: 6)), // This week start
      );

      if (!mounted) return;
      setState(() {
        _todayGoal = todayGoal;
        _weeklySummary = weeklySummary;
        _screenTimeHoursController.text = (settings.dailyScreenTimeGoal ~/ (1000 * 60 * 60)).toString();
        _screenTimeMinutesController.text = ((settings.dailyScreenTimeGoal % (1000 * 60 * 60)) ~/ (1000 * 60)).toString();
        _focusTimeHoursController.text = (settings.dailyFocusTimeGoal ~/ 3600).toString();
        _focusTimeMinutesController.text = ((settings.dailyFocusTimeGoal % 3600) ~/ 60).toString();
        _isLoading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('Daily Goals', style: AppTypography.titleLarge),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: AppSpacing.screenAll,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Screen Time Goal
                  Text('Screen Time Limit',
                      style: AppTypography.titleMedium.copyWith(
                          color: colorScheme.onSurface, fontWeight: FontWeight.w600)),
                  const SizedBox(height: AppSpacing.sm),
                  Text('Set a daily limit for total phone usage',
                      style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurfaceVariant)),
                  const SizedBox(height: AppSpacing.lg),
                  Card(
                    child: Padding(
                      padding: AppSpacing.cardAll,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _screenTimeHoursController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Hours',
                                    suffixText: 'h',
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSpacing.radiusMd)),
                                  ),
                                  style: AppTypography.bodyLarge,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: TextField(
                                  controller: _screenTimeMinutesController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Minutes',
                                    suffixText: 'm',
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSpacing.radiusMd)),
                                  ),
                                  style: AppTypography.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          LinearProgressIndicator(
                            value: _todayGoal != null
                                ? (_todayGoal!.screenTimeProgress).clamp(0.0, 1.0)
                                : 0.0,
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                            backgroundColor: colorScheme.surfaceContainerHighest,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            _todayGoal != null
                                ? 'Current: ${_todayGoal!.formattedActualScreenTime} / ${_todayGoal!.formattedScreenTimeGoal}'
                                : 'No goal set',
                            style: AppTypography.bodySmall.copyWith(color: colorScheme.onSurfaceVariant)),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: AppSpacing.xxxl),

                  // Focus Time Goal
                  Text('Focus Time Target',
                      style: AppTypography.titleMedium.copyWith(color: colorScheme.onSurface, fontWeight: FontWeight.w600)),
                  const SizedBox(height: AppSpacing.sm),
                  Text('Set a daily target for focus sessions',
                      style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurfaceVariant)),
                  const SizedBox(height: AppSpacing.lg),
                  Card(
                    child: Padding(
                      padding: AppSpacing.cardAll,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _focusTimeHoursController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Hours',
                                    suffixText: 'h',
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSpacing.radiusMd)),
                                  ),
                                  style: AppTypography.bodyLarge,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: TextField(
                                  controller: _focusTimeMinutesController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Minutes',
                                    suffixText: 'm',
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSpacing.radiusMd)),
                                  ),
                                  style: AppTypography.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          LinearProgressIndicator(
                            value: _todayGoal != null
                                ? (_todayGoal!.focusTimeProgress).clamp(0.0, 1.0)
                                : 0.0,
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                            backgroundColor: colorScheme.surfaceContainerHighest,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.focusComplete),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            _todayGoal != null
                                ? 'Current: ${_todayGoal!.formattedActualFocusTime} / ${_todayGoal!.formattedFocusTimeGoal}'
                                : 'No goal set',
                            style: AppTypography.bodySmall.copyWith(color: colorScheme.onSurfaceVariant)),
                          ],
                        ),
                      ),
                    ),

              const SizedBox(height: AppSpacing.xxxl),

              // Weekly goal summary
              Text('This Week', style: AppTypography.titleMedium.copyWith(color: colorScheme.onSurface, fontWeight: FontWeight.w600)),
              const SizedBox(height: AppSpacing.lg),
              Card(
                child: Column(
                  children: [
                    _WeeklyGoalDay(day: 'Mon', screenTimeMet: _isScreenTimeMet(1), focusTimeMet: _isFocusTimeMet(1), isToday: _todayDayStatic() == 'Mon'),
                    _WeeklyGoalDay(day: 'Tue', screenTimeMet: _isScreenTimeMet(2), focusTimeMet: _isFocusTimeMet(2), isToday: _todayDayStatic() == 'Tue'),
                    _WeeklyGoalDay(day: 'Wed', screenTimeMet: _isScreenTimeMet(3), focusTimeMet: _isFocusTimeMet(3), isToday: _todayDayStatic() == 'Wed'),
                    _WeeklyGoalDay(day: 'Thu', screenTimeMet: _isScreenTimeMet(4), focusTimeMet: _isFocusTimeMet(4), isToday: _todayDayStatic() == 'Thu'),
                    _WeeklyGoalDay(day: 'Fri', screenTimeMet: _isScreenTimeMet(5), focusTimeMet: _isFocusTimeMet(5), isToday: _todayDayStatic() == 'Fri'),
                    _WeeklyGoalDay(day: 'Sat', screenTimeMet: _isScreenTimeMet(6), focusTimeMet: _isFocusTimeMet(6), isToday: _todayDayStatic() == 'Sat'),
                    _WeeklyGoalDay(day: 'Sun', screenTimeMet: _isScreenTimeMet(7), focusTimeMet: _isFocusTimeMet(7), isToday: _todayDayStatic() == 'Sun'),
                  ],
                ),
              ),

            const SizedBox(height: AppSpacing.xxxl),

            // Save button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton(
                onPressed: _isSaving ? null : _saveGoals,
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text('Save Goals', style: AppTypography.buttonText),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _isScreenTimeMet(int weekday) {
    final goals = _weeklySummary?.dailyGoals ?? [];
    for (final goal in goals) {
      if (goal.date.weekday == weekday) {
        return goal.screenTimeGoalMs > 0 && goal.screenTimeProgress <= 1.0;
      }
    }
    return false;
  }

  bool _isFocusTimeMet(int weekday) {
    final goals = _weeklySummary?.dailyGoals ?? [];
    for (final goal in goals) {
      if (goal.date.weekday == weekday) {
        return goal.focusTimeGoalSec > 0 && goal.focusTimeProgress >= 1.0;
      }
    }
    return false;
  }

  Future<void> _saveGoals() async {
    final hoursScreen = int.tryParse(_screenTimeHoursController.text.trim()) ?? 0;
    final minsScreen = int.tryParse(_screenTimeMinutesController.text.trim()) ?? 0;
    final hoursFocus = int.tryParse(_focusTimeHoursController.text.trim()) ?? 0;
    final minsFocus = int.tryParse(_focusTimeMinutesController.text.trim()) ?? 0;

    final screenTimeMs = (hoursScreen * 60 * 60 + minsScreen * 60) * 1000;
    final focusTimeSec = hoursFocus * 3600 + minsFocus * 60;

    if (screenTimeMs <= 0 && focusTimeSec <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please set at least one goal')),
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      final updateSettings = ref.read(updateUserSettingsProvider);
      final settings = await ref.read(getUserSettingsProvider).call();
      await updateSettings(settings.copyWith(
        dailyScreenTimeGoal: screenTimeMs,
        dailyFocusTimeGoal: focusTimeSec,
      ));

      // Update today's goal
      if (_todayGoal != null) {
        final updateGoal = ref.read(updateDailyGoalProvider);
        await updateGoal(_todayGoal!.copyWith(
          screenTimeGoalMs: screenTimeMs,
          focusTimeGoalSec: focusTimeSec,
        ));
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Goals saved')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}

class _WeeklyGoalDay extends StatelessWidget {
  final String day;
  final bool screenTimeMet;
  final bool focusTimeMet;
  final bool isToday;

  const _WeeklyGoalDay({
    required this.day,
    required this.screenTimeMet,
    required this.focusTimeMet,
    required this.isToday,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: isToday ? AppColors.accentContainer : colorScheme.surfaceContainerHighest,
        child: Text(day, style: AppTypography.labelMedium.copyWith(color: isToday ? AppColors.accent : colorScheme.onSurfaceVariant)),
      ),
      title: Text(isToday ? 'Today' : _getDayName(day), style: AppTypography.bodyLarge.copyWith(fontWeight: isToday ? FontWeight.w600 : FontWeight.w400)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(screenTimeMet ? Icons.check_circle : Icons.cancel, color: screenTimeMet ? AppColors.success : AppColors.warning, size: AppSpacing.iconMd),
          const SizedBox(width: AppSpacing.sm),
          Icon(focusTimeMet ? Icons.check_circle : Icons.cancel, color: focusTimeMet ? AppColors.success : AppColors.warning, size: AppSpacing.iconMd),
        ],
      ),
    );
  }

  String _getDayName(String day) {
    switch (day) {
      case 'Mon': return 'Monday';
      case 'Tue': return 'Tuesday';
      case 'Wed': return 'Wednesday';
      case 'Thu': return 'Thursday';
      case 'Fri': return 'Friday';
      case 'Sat': return 'Saturday';
      case 'Sun': return 'Sunday';
      default: return day;
    }
  }
}

String _todayDayStatic() {
  final now = DateTime.now();
  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  return days[now.weekday - 1];
}