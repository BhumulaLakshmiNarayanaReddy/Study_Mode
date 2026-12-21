import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:study_mode/src/domain/entities/usage_stats.dart';

String _formatDurationMs(int ms) {
  final totalSeconds = ms ~/ 1000;
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  if (hours > 0) return '${hours}h ${minutes}m';
  if (minutes > 0) return '${minutes}m';
  return '${totalSeconds}s';
}

Color _colorForRank(int rank) {
  switch (rank % 4) {
    case 1:
      return AppColors.warning;
    case 2:
      return AppColors.accent;
    case 3:
      return AppColors.success;
    default:
      return AppColors.focusComplete;
  }
}

class ScreenTimeDetailsScreen extends ConsumerStatefulWidget {
  const ScreenTimeDetailsScreen({super.key});

  @override
  ConsumerState<ScreenTimeDetailsScreen> createState() => _ScreenTimeDetailsScreenState();
}

class _ScreenTimeDetailsScreenState extends ConsumerState<ScreenTimeDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('Screen Time Details', style: AppTypography.titleLarge),
        actions: [
          IconButton(
            onPressed: () {
              ref.invalidate(usageAccessStatusProvider);
              ref.invalidate(todayUsageDataProvider);
              ref.invalidate(last7DaysUsageDataProvider);
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Today'),
            Tab(text: 'Week'),
            Tab(text: 'Apps'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _TodayTab(),
          _WeekTab(),
          _AppsTab(),
        ],
      ),
    );
  }
}

class _TodayTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final accessAsync = ref.watch(usageAccessStatusProvider);
    final todayAsync = ref.watch(todayUsageDataProvider);

    if (accessAsync.hasValue && accessAsync.value == false) {
      return Center(
        child: Padding(
          padding: AppSpacing.screenAll,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.analytics_outlined, size: 56, color: colorScheme.primary),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Usage Access Required',
                style: AppTypography.titleLarge.copyWith(color: colorScheme.onSurface),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Grant Usage Access permission so Study Mode can read your app usage and screen time.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.xl),
              FilledButton(
                onPressed: () => context.push('/permissions'),
                child: const Text('Grant Permission'),
              ),
            ],
          ),
        ),
      );
    }

    if (todayAsync.isLoading && !todayAsync.hasValue) {
      return const Center(child: CircularProgressIndicator());
    }

    final summary = todayAsync.valueOrNull;
    final totalMs = summary?.totalScreenTime ?? 0;
    final apps = summary?.appUsageList ?? [];
    final launches = summary?.totalAppLaunches ?? 0;
    final mostUsedMs = apps.isNotEmpty ? apps.first.totalTimeInForeground : 0;

    return SingleChildScrollView(
      padding: AppSpacing.screenAll,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Summary card
          Card(
            child: Padding(
              padding: AppSpacing.cardAll,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _SummaryStat(
                          value: _formatDurationMs(totalMs),
                          label: 'Total Screen Time',
                          color: AppColors.accent,
                        ),
                      ),
                      _Divider(),
                      Expanded(
                        child: _SummaryStat(
                          value: '${apps.length}',
                          label: 'Apps Used',
                          color: AppColors.success,
                        ),
                      ),
                      _Divider(),
                      Expanded(
                        child: _SummaryStat(
                          value: '$launches',
                          label: 'Opens',
                          color: AppColors.focusComplete,
                        ),
                      ),
                      _Divider(),
                      Expanded(
                        child: _SummaryStat(
                          value: apps.isNotEmpty ? _formatDurationMs(mostUsedMs) : '0m',
                          label: 'Most Used',
                          color: AppColors.warning,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.xxxl),

          // App breakdown
          Text(
            'App Usage Today',
            style: AppTypography.titleMedium.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (apps.isEmpty)
            Card(
              child: Padding(
                padding: AppSpacing.cardAll,
                child: Center(
                  child: Text(
                    'No app usage recorded yet today.',
                    style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (int i = 0; i < apps.length; i++)
                    _AppUsageItem(
                      rank: i + 1,
                      name: apps[i].appName,
                      time: _formatDurationMs(apps[i].totalTimeInForeground),
                      percentage: totalMs > 0
                          ? ((apps[i].totalTimeInForeground / totalMs) * 100).round().clamp(1, 100)
                          : 0,
                      color: _colorForRank(i + 1),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _WeekTab extends ConsumerWidget {
  String _dayAbbrev(int weekday) {
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return names[(weekday - 1).clamp(0, 6)];
  }

  String _dayFull(int weekday) {
    const names = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return names[(weekday - 1).clamp(0, 6)];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final weekAsync = ref.watch(last7DaysUsageDataProvider);

    if (weekAsync.isLoading && !weekAsync.hasValue) {
      return const Center(child: CircularProgressIndicator());
    }

    final days = weekAsync.valueOrNull ?? [];
    final totalWeekMs = days.fold<int>(0, (sum, d) => sum + d.totalScreenTime);
    final avgMs = days.isNotEmpty ? totalWeekMs ~/ days.length : 0;

    DailyUsageSummary? mostUsedDay;
    for (final d in days) {
      if (mostUsedDay == null || d.totalScreenTime > mostUsedDay.totalScreenTime) {
        mostUsedDay = d;
      }
    }

    return SingleChildScrollView(
      padding: AppSpacing.screenAll,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Weekly summary
          Row(
            children: [
              Expanded(
                child: _SummaryCard(
                  title: 'Last 7 Days',
                  value: _formatDurationMs(totalWeekMs),
                  icon: Icons.calendar_today,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _SummaryCard(
                  title: 'Daily Avg',
                  value: _formatDurationMs(avgMs),
                  icon: Icons.analytics,
                  color: AppColors.success,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _SummaryCard(
                  title: 'Days Tracked',
                  value: '${days.length}',
                  icon: Icons.event_available,
                  color: AppColors.focusComplete,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _SummaryCard(
                  title: 'Peak Day',
                  value: mostUsedDay != null ? _dayFull(mostUsedDay.date.weekday) : '—',
                  icon: Icons.emoji_events,
                  color: AppColors.warning,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.xxxl),

          // Daily breakdown
          Text(
            'Daily Breakdown',
            style: AppTypography.titleMedium.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (days.isEmpty)
            Card(
              child: Padding(
                padding: AppSpacing.cardAll,
                child: Center(
                  child: Text(
                    'No weekly usage data available.',
                    style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (int i = 0; i < days.length; i++)
                    _DailyBreakdownItem(
                      day: _dayAbbrev(days[i].date.weekday),
                      time: _formatDurationMs(days[i].totalScreenTime),
                      color: _colorForRank(i + 1),
                      isBest: mostUsedDay != null && days[i].date == mostUsedDay.date,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _AppsTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final weekAsync = ref.watch(last7DaysUsageDataProvider);

    if (weekAsync.isLoading && !weekAsync.hasValue) {
      return const Center(child: CircularProgressIndicator());
    }

    final days = weekAsync.valueOrNull ?? [];
    final aggregated = <String, AppUsageStats>{};
    for (final day in days) {
      for (final app in day.appUsageList) {
        final existing = aggregated[app.packageName];
        if (existing == null) {
          aggregated[app.packageName] = app;
        } else {
          aggregated[app.packageName] = AppUsageStats(
            packageName: existing.packageName,
            appName: existing.appName,
            totalTimeInForeground: existing.totalTimeInForeground + app.totalTimeInForeground,
            launchCount: existing.launchCount + app.launchCount,
            lastTimeUsed: app.lastTimeUsed.isAfter(existing.lastTimeUsed)
                ? app.lastTimeUsed
                : existing.lastTimeUsed,
            iconPath: existing.iconPath,
          );
        }
      }
    }

    final apps = aggregated.values.toList()
      ..sort((a, b) => b.totalTimeInForeground.compareTo(a.totalTimeInForeground));
    final totalMs = apps.fold<int>(0, (sum, a) => sum + a.totalTimeInForeground);

    return SingleChildScrollView(
      padding: AppSpacing.screenAll,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'All Apps (Last 7 Days)',
            style: AppTypography.titleMedium.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (apps.isEmpty)
            Card(
              child: Padding(
                padding: AppSpacing.cardAll,
                child: Center(
                  child: Text(
                    'No app usage recorded yet.',
                    style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (int i = 0; i < apps.length; i++)
                    _AppUsageItem(
                      rank: i + 1,
                      name: apps[i].appName,
                      time: _formatDurationMs(apps[i].totalTimeInForeground),
                      percentage: totalMs > 0
                          ? ((apps[i].totalTimeInForeground / totalMs) * 100).round().clamp(1, 100)
                          : 0,
                      color: _colorForRank(i + 1),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _SummaryStat({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Text(value, style: AppTypography.statValue.copyWith(fontSize: 20, color: colorScheme.onSurface)),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: AppTypography.statLabel.copyWith(color: colorScheme.onSurfaceVariant), textAlign: TextAlign.center),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 40, color: Theme.of(context).colorScheme.outlineVariant);
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: AppSpacing.cardAll,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Icon(icon, color: color, size: AppSpacing.iconLg),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(value, style: AppTypography.statValue.copyWith(fontSize: 24, color: colorScheme.onSurface)),
            Text(title, style: AppTypography.statLabel.copyWith(color: colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}

class _AppUsageItem extends StatelessWidget {
  final int rank;
  final String name;
  final String time;
  final int percentage;
  final Color color;

  const _AppUsageItem({required this.rank, required this.name, required this.time, required this.percentage, required this.color});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.1),
        child: Text('$rank', style: AppTypography.labelLarge.copyWith(color: color)),
      ),
      title: Text(name, style: AppTypography.bodyLarge),
      subtitle: LinearProgressIndicator(
        value: percentage / 100,
        minHeight: 4,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        backgroundColor: colorScheme.surfaceContainerHighest,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
      trailing: Text(
        time,
        style: AppTypography.bodyMedium.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DailyBreakdownItem extends StatelessWidget {
  final String day;
  final String time;
  final Color color;
  final bool isBest;

  const _DailyBreakdownItem({required this.day, required this.time, required this.color, this.isBest = false});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: isBest ? AppColors.warningContainer : color.withValues(alpha: 0.1),
        child: Text(
          day,
          style: AppTypography.labelMedium.copyWith(
            color: isBest ? AppColors.warning : color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      title: Text(day == 'Mon' ? 'Monday' : day == 'Tue' ? 'Tuesday' : day == 'Wed' ? 'Wednesday' : day == 'Thu' ? 'Thursday' : day == 'Fri' ? 'Friday' : day == 'Sat' ? 'Saturday' : 'Sunday', style: AppTypography.bodyLarge),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(time, style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurface, fontWeight: FontWeight.w600)),
          if (isBest) ...[
            const SizedBox(width: AppSpacing.sm),
            Icon(Icons.star, color: AppColors.warning, size: AppSpacing.iconSm),
          ],
        ],
      ),
    );
  }
}