import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen>
    with WidgetsBindingObserver {
  bool _dataLoaded = false;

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
    if (!_dataLoaded) {
      _dataLoaded = true;
      _loadData();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadData();
    }
  }

  Future<void> _loadData() async {
    ref.invalidate(usageAccessStatusProvider);
    ref.invalidate(todayUsageDataProvider);
    ref.invalidate(yesterdayUsageDataProvider);
    ref.invalidate(userSettingsDataProvider);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // App bar
            SliverAppBar(
              pinned: true,
              elevation: 0,
              backgroundColor: colorScheme.surface,
              surfaceTintColor: Colors.transparent,
              title: Text(
                'Study Mode',
                style: AppTypography.titleLarge.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: _loadData,
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Refresh Screen Time',
                ),
                IconButton(
                  onPressed: () => context.push('/settings'),
                  icon: const Icon(Icons.settings_outlined),
                  tooltip: 'Settings',
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
            ),

            // Content
            SliverPadding(
              padding: AppSpacing.screenAll,
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Today's Screen Time Card
                  _TodayScreenTimeCard(),
                  const SizedBox(height: AppSpacing.lg),

                  // Focus Statistics Card
                  _FocusStatsCard(),
                  const SizedBox(height: AppSpacing.lg),

                  // Daily Goal Card
                  _DailyGoalCard(),
                  const SizedBox(height: AppSpacing.xxxl),
                ]),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/focus'),
        icon: const Icon(Icons.timer_outlined),
        label: Text('Start Focus', style: AppTypography.buttonText),
      ),
    );
  }
}

class _TodayScreenTimeCard extends ConsumerWidget {
  String _formatDurationMs(int ms) {
    final totalMinutes = ms ~/ 60000;
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    return hours > 0 ? '${hours}h ${minutes}m' : '${minutes}m';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final accessAsync = ref.watch(usageAccessStatusProvider);
    final todayAsync = ref.watch(todayUsageDataProvider);
    final yesterdayAsync = ref.watch(yesterdayUsageDataProvider);

    final hasAccess = accessAsync.valueOrNull ?? true;
    final today = todayAsync.valueOrNull;
    final yesterday = yesterdayAsync.valueOrNull;

    final totalScreenTimeMs = today?.totalScreenTime ?? 0;
    final appsUsedCount = today?.appUsageList.length ?? 0;
    final formattedTime = todayAsync.isLoading && today == null
        ? '...'
        : _formatDurationMs(totalScreenTimeMs);

    final prevMs = yesterday?.totalScreenTime ?? 0;
    final hasPrev = prevMs > 0;
    final change = hasPrev ? ((totalScreenTimeMs - prevMs) / prevMs * 100) : 0.0;
    final hasDecreased = change <= 0;

    return Card(
      elevation: AppSpacing.elevationLow,
      shape: RoundedRectangleBorder(
        borderRadius: AppSpacing.cardBorderRadius,
        side: BorderSide(
          color: colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Padding(
        padding: AppSpacing.cardAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  child: Icon(
                    Icons.phone_android_outlined,
                    color: colorScheme.primary,
                    size: AppSpacing.iconMd,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Today\'s Screen Time',
                        style: AppTypography.titleMedium.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Tap to view details',
                        style: AppTypography.bodySmall.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => context.push('/dashboard/screen-time'),
                  child: Text(
                    'Details',
                    style: AppTypography.labelLarge.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            if (accessAsync.hasValue && !hasAccess)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Usage Access permission is required to read your screen time.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  FilledButton(
                    onPressed: () => context.push('/permissions'),
                    child: const Text('Grant'),
                  ),
                ],
              )
            else
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        formattedTime,
                        style: AppTypography.statValue.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Total screen time',
                        style: AppTypography.statLabel.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 60,
                  color: colorScheme.outlineVariant,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (hasPrev) ...[
                            Icon(
                              hasDecreased ? Icons.trending_down : Icons.trending_up,
                              size: AppSpacing.iconSm,
                              color: hasDecreased
                                  ? AppColors.success
                                  : AppColors.warning,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                          ],
                          Text(
                            hasPrev ? '${change.abs().toStringAsFixed(1)}%' : '—',
                            style: AppTypography.statValue.copyWith(
                              color: hasPrev
                                  ? (hasDecreased ? AppColors.success : AppColors.warning)
                                  : colorScheme.onSurfaceVariant,
                              fontSize: 24,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'vs Yesterday',
                        style: AppTypography.statLabel.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 60,
                  color: colorScheme.outlineVariant,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '$appsUsedCount',
                        style: AppTypography.statValue.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Apps Used',
                        style: AppTypography.statLabel.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FocusStatsCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Get the start and end of the current day
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
    final weekStart = todayStart.subtract(Duration(days: now.weekday - 1));
    final weekEnd = weekStart.add(const Duration(days: 6, hours: 23, minutes: 59, seconds: 59));
    final repo = ref.watch(focusRepositoryProvider);

    return FutureBuilder<List<dynamic>>(
      future: Future.wait([
        repo.getTotalFocusTime(startDate: todayStart, endDate: todayEnd),
        repo.getCompletedSessionsCount(startDate: todayStart, endDate: todayEnd),
        repo.getAverageSessionDuration(startDate: todayStart, endDate: todayEnd),
        repo.getDailyFocusTimeMap(startDate: weekStart, endDate: weekEnd),
      ]),
      builder: (context, snapshot) {
        final data = snapshot.data;
        final totalFocusTime = (data?[0] as int?) ?? 0;
        final sessionsCount = (data?[1] as int?) ?? 0;
        final avgSec = ((data?[2] as double?) ?? 0).round();
        final dailyFocus = (data?[3] as Map<DateTime, int>?) ?? {};

        final hours = totalFocusTime ~/ 3600;
        final minutes = (totalFocusTime % 3600) ~/ 60;
        final formattedTime = hours > 0 ? '${hours}h ${minutes}m' : '${minutes}m';

        final avgFormatted = avgSec >= 3600
            ? '${avgSec ~/ 3600}h ${(avgSec % 3600) ~/ 60}m'
            : '${avgSec ~/ 60}m';

        return Card(
          elevation: AppSpacing.elevationLow,
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.cardBorderRadius,
            side: BorderSide(
              color: colorScheme.outlineVariant,
              width: 1,
            ),
          ),
          child: Padding(
            padding: AppSpacing.cardAll,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: AppColors.accentContainer,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      child: Icon(
                        Icons.timer_outlined,
                        color: AppColors.accent,
                        size: AppSpacing.iconMd,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Focus Statistics',
                            style: AppTypography.titleMedium.copyWith(
                              color: colorScheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Today\'s focus sessions',
                            style: AppTypography.bodySmall.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.push('/history'),
                      child: Text(
                        'History',
                        style: AppTypography.labelLarge.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: _StatItem(
                        value: formattedTime,
                        label: 'Focus Time',
                        icon: Icons.timer,
                        color: AppColors.accent,
                      ),
                    ),
                    Expanded(
                      child: _StatItem(
                        value: sessionsCount.toString(),
                        label: 'Sessions',
                        icon: Icons.check_circle_outline,
                        color: AppColors.success,
                      ),
                    ),
                    Expanded(
                      child: _StatItem(
                        value: avgFormatted,
                        label: 'Avg Session',
                        icon: Icons.analytics_outlined,
                        color: AppColors.focusComplete,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                _buildWeeklyChart(weekStart, dailyFocus, colorScheme),
              ],
            ),
          ),
        );
      },
    );
  }
  Widget _buildWeeklyChart(
    DateTime weekStart,
    Map<DateTime, int> dailyFocus,
    ColorScheme colorScheme,
  ) {
    final dayFmt = DateFormat('E');
    final todayIdx = DateTime.now().weekday - 1;
    final bars = <BarChartGroupData>[];
    final labels = <String>[];
    double maxMinutes = 0;

    for (var i = 0; i < 7; i++) {
      final day = weekStart.add(Duration(days: i));
      final seconds = dailyFocus[day] ?? 0;
      final minutes = seconds / 60.0;
      if (minutes > maxMinutes) maxMinutes = minutes;

      bars.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: minutes,
              color: i == todayIdx
                  ? AppColors.accent
                  : AppColors.accent.withValues(alpha: 0.45),
              width: 14,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            ),
          ],
        ),
      );
      labels.add(dayFmt.format(day).substring(0, 1));
    }

    final maxY = maxMinutes > 0 ? maxMinutes * 1.25 : 30.0;

    return Container(
      height: 110,
      padding: const EdgeInsets.fromLTRB(8, 12, 8, 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: BarChart(
        BarChartData(
          maxY: maxY,
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final idx = value.toInt();
                  if (idx < 0 || idx >= labels.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      labels[idx],
                      style: AppTypography.labelSmall.copyWith(
                        color: idx == todayIdx
                            ? AppColors.accent
                            : colorScheme.onSurfaceVariant,
                        fontWeight: idx == todayIdx ? FontWeight.w700 : FontWeight.w400,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                return BarTooltipItem(
                  '${rod.toY.round()} min',
                  AppTypography.labelSmall.copyWith(color: colorScheme.onSurface),
                );
              },
            ),
          ),
          barGroups: bars,
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;

  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Icon(icon, color: color, size: AppSpacing.iconLg),
        const SizedBox(height: AppSpacing.sm),
        Text(
          value,
          style: AppTypography.statValue.copyWith(
            color: colorScheme.onSurface,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          style: AppTypography.statLabel.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _DailyGoalCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final today = ref.watch(todayUsageDataProvider).valueOrNull;
    final settings = ref.watch(userSettingsDataProvider).valueOrNull;

    final screenTimeGoal = settings?.dailyScreenTimeGoal ?? (6 * 3600 * 1000);
    final actualScreenTime = today?.totalScreenTime ?? 0;
    final focusTimeGoal = settings?.dailyFocusTimeGoal ?? (3 * 3600);
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
    final repo = ref.watch(focusRepositoryProvider);

    return FutureBuilder<int>(
      future: repo.getTotalFocusTime(startDate: todayStart, endDate: todayEnd),
      builder: (context, snapshot) {
        final actualFocusTime = snapshot.data ?? 0;

        final screenTimeProgress = (actualScreenTime / screenTimeGoal).clamp(0.0, 1.0);
        final focusTimeProgress = (actualFocusTime / focusTimeGoal).clamp(0.0, 1.0);
        final screenTimeExceeded = actualScreenTime > screenTimeGoal;

        return Card(
      elevation: AppSpacing.elevationLow,
      shape: RoundedRectangleBorder(
        borderRadius: AppSpacing.cardBorderRadius,
        side: BorderSide(
          color: screenTimeExceeded
              ? AppColors.warning.withValues(alpha: 0.5)
              : colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Padding(
        padding: AppSpacing.cardAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: AppColors.successContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  child: Icon(
                    Icons.flag_outlined,
                    color: AppColors.success,
                    size: AppSpacing.iconMd,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Daily Goals',
                        style: AppTypography.titleMedium.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Track your progress',
                        style: AppTypography.bodySmall.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => context.push('/settings/goals'),
                  child: Text(
                    'Edit',
                    style: AppTypography.labelLarge.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),

            // Screen Time Goal
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Screen Time Limit',
                      style: AppTypography.labelMedium.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      '${(screenTimeProgress * 100).toStringAsFixed(0)}%',
                      style: AppTypography.labelMedium.copyWith(
                        color: screenTimeExceeded
                            ? AppColors.warning
                            : colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                LinearProgressIndicator(
                  value: screenTimeProgress,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    screenTimeExceeded ? AppColors.warning : AppColors.accent,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${(actualScreenTime / (1000 * 60 * 60)).toStringAsFixed(1)}h used',
                      style: AppTypography.bodySmall.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      'of ${(screenTimeGoal / (1000 * 60 * 60)).toStringAsFixed(1)}h',
                      style: AppTypography.bodySmall.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // Focus Time Goal
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Focus Time Target',
                      style: AppTypography.labelMedium.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      '${(focusTimeProgress * 100).toStringAsFixed(0)}%',
                      style: AppTypography.labelMedium.copyWith(
                        color: focusTimeProgress >= 1.0
                            ? AppColors.success
                            : colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                LinearProgressIndicator(
                  value: focusTimeProgress,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    focusTimeProgress >= 1.0 ? AppColors.success : AppColors.focusComplete,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${(actualFocusTime / 3600).toStringAsFixed(1)}h focused',
                      style: AppTypography.bodySmall.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      'of ${(focusTimeGoal / 3600).toStringAsFixed(1)}h',
                      style: AppTypography.bodySmall.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            if (screenTimeExceeded) ...[
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.warningContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_outlined, color: AppColors.warning, size: AppSpacing.iconMd),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Screen time limit exceeded. Consider taking a break.',
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.onWarning,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
      },
    );
  }
}
