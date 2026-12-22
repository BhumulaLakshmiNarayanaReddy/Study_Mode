import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:study_mode/src/domain/entities/focus_session.dart';

class FocusHistoryScreen extends ConsumerStatefulWidget {
  const FocusHistoryScreen({super.key});

  @override
  ConsumerState<FocusHistoryScreen> createState() => _FocusHistoryScreenState();
}

class _FocusHistoryScreenState extends ConsumerState<FocusHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
        title: Text('Focus History', style: AppTypography.titleLarge),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Sessions'),
            Tab(text: 'Statistics'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _SessionsTab(),
          _StatisticsTab(),
        ],
      ),
    );
  }
}

// ==================== SESSIONS TAB ====================

class _SessionsTab extends ConsumerStatefulWidget {
  const _SessionsTab();

  @override
  ConsumerState<_SessionsTab> createState() => _SessionsTabState();
}

class _SessionsTabState extends ConsumerState<_SessionsTab> {
  List<FocusSession>? _sessions;
  String _filter = 'all'; // all | completed | cancelled

  @override
  void initState() {
    super.initState();
    _loadSessions();
  }

  Future<void> _loadSessions() async {
    try {
      final repo = ref.read(focusRepositoryProvider);
      final sessions = await repo.getRecentSessions(100);
      if (!mounted) return;
      setState(() => _sessions = sessions);
    } catch (_) {
      if (!mounted) return;
      setState(() => _sessions = []);
    }
  }

  List<FocusSession> get _filtered {
    final sessions = _sessions ?? [];
    switch (_filter) {
      case 'completed':
        return sessions.where((s) => s.isCompleted).toList();
      case 'cancelled':
        return sessions.where((s) => s.isCancelled).toList();
      default:
        return sessions;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final sessions = _sessions;

    if (sessions == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final filtered = _filtered;

    return Column(
      children: [
        // Filter chips
        Padding(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, 0),
          child: Row(
            children: [
              _FilterChip(
                label: 'All',
                selected: _filter == 'all',
                onTap: () => setState(() => _filter = 'all'),
              ),
              const SizedBox(width: AppSpacing.sm),
              _FilterChip(
                label: 'Completed',
                selected: _filter == 'completed',
                onTap: () => setState(() => _filter = 'completed'),
              ),
              const SizedBox(width: AppSpacing.sm),
              _FilterChip(
                label: 'Cancelled',
                selected: _filter == 'cancelled',
                onTap: () => setState(() => _filter = 'cancelled'),
              ),
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? RefreshIndicator(
                  onRefresh: _loadSessions,
                  child: ListView(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.6,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.history_outlined,
                                size: 80,
                                color: colorScheme.onSurfaceVariant
                                    .withValues(alpha: 0.5)),
                            const SizedBox(height: AppSpacing.lg),
                            Text('No sessions yet',
                                style: AppTypography.headlineSmall
                                    .copyWith(color: colorScheme.onSurfaceVariant)),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              'Start your first focus session to see history here',
                              style: AppTypography.bodyMedium
                                  .copyWith(color: colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadSessions,
                  child: ListView.builder(
                    padding: AppSpacing.screenAll,
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      return _SessionCard(session: filtered[index]);
                    },
                  ),
                ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppColors.accentContainer,
      checkmarkColor: AppColors.accent,
      labelStyle: AppTypography.labelMedium.copyWith(
        color: selected ? AppColors.accent : colorScheme.onSurface,
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final FocusSession session;

  const _SessionCard({required this.session});

  String _formatDuration(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    if (h > 0) return '${h}h ${m}m';
    if (m > 0) return '${m}m';
    return '${seconds}s';
  }

  String _statusLabel() {
    return session.status.map(
      planned: () => 'Planned',
      active: () => 'Active',
      paused: () => 'Paused',
      completed: () => 'Completed',
      cancelled: () => 'Cancelled',
      failed: (f) => 'Failed',
    );
  }

  Color _statusColor() {
    return session.status.map(
      planned: () => AppColors.accent,
      active: () => AppColors.accent,
      paused: () => AppColors.warning,
      completed: () => AppColors.success,
      cancelled: () => AppColors.warning,
      failed: (_) => AppColors.warning,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final dateFormat = DateFormat('MMM d, yyyy • h:mm a');
    final statusColor = _statusColor();
    final isFinished = session.isFinished;
    // Actual duration: for finished sessions use actualDuration, else planned
    final duration = isFinished && session.actualDuration > 0
        ? session.actualDuration
        : session.plannedDuration;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: session.isCompleted
                ? AppColors.successContainer
                : colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          child: Icon(
            session.mode.map(
              focus: () => Icons.timer,
              shortBreak: () => Icons.coffee,
              longBreak: () => Icons.restaurant,
              custom: (_) => Icons.timer,
            ),
            color: session.isCompleted
                ? AppColors.success
                : colorScheme.onSurfaceVariant,
          ),
        ),
        title: Text(
          session.mode.map(
            focus: () => 'Focus',
            shortBreak: () => 'Short Break',
            longBreak: () => 'Long Break',
            custom: (label) => label,
          ),
          style: AppTypography.bodyLarge.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          dateFormat.format(session.startTime),
          style: AppTypography.bodySmall.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm, vertical: 2),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
              child: Text(
                _statusLabel(),
                style: AppTypography.labelSmall.copyWith(color: statusColor),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              _formatDuration(duration),
              style: AppTypography.bodyMedium.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== STATISTICS TAB ====================

class _StatisticsTab extends ConsumerStatefulWidget {
  const _StatisticsTab();

  @override
  ConsumerState<_StatisticsTab> createState() => _StatisticsTabState();
}

class _WeeklyStatsData {
  final int totalFocusTime; // seconds
  final int completedCount;
  final double avgDuration; // seconds
  final int longestSession; // seconds
  final Map<DateTime, int> dailyFocus; // date -> seconds
  final Map<String, int> blockedApps;
  final DateTime weekStart; // Monday of the week

  _WeeklyStatsData({
    required this.totalFocusTime,
    required this.completedCount,
    required this.avgDuration,
    required this.longestSession,
    required this.dailyFocus,
    required this.blockedApps,
    required this.weekStart,
  });
}

class _StatisticsTabState extends ConsumerState<_StatisticsTab> {
  _WeeklyStatsData? _stats;
  bool _isLoading = true;
  int _weekOffset = 0; // 0 = current week, -1 = last week, etc.

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    setState(() => _isLoading = true);
    try {
      final repo = ref.read(focusRepositoryProvider);
      final now = DateTime.now();
      // Get the start of the current week
      final currentWeekStart = _getWeekStart(now).add(Duration(days: 7 * _weekOffset));
      final weekEnd = currentWeekStart.add(
        const Duration(days: 6, hours: 23, minutes: 59, seconds: 59),
      );

      final results = await Future.wait([
        repo.getTotalFocusTime(startDate: currentWeekStart, endDate: weekEnd),
        repo.getCompletedSessionsCount(startDate: currentWeekStart, endDate: weekEnd),
        repo.getAverageSessionDuration(startDate: currentWeekStart, endDate: weekEnd),
        repo.getLongestSessionDuration(startDate: currentWeekStart, endDate: weekEnd),
        repo.getDailyFocusTimeMap(startDate: currentWeekStart, endDate: weekEnd),
        repo.getBlockedAppsFrequency(startDate: currentWeekStart, endDate: weekEnd),
      ]);

      if (!mounted) return;
      setState(() {
        _stats = _WeeklyStatsData(
          totalFocusTime: results[0] as int,
          completedCount: results[1] as int,
          avgDuration: results[2] as double,
          longestSession: results[3] as int,
          dailyFocus: results[4] as Map<DateTime, int>,
          blockedApps: results[5] as Map<String, int>,
          weekStart: currentWeekStart,
        );
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _stats = null;
        _isLoading = false;
      });
    }
  }

  DateTime _getWeekStart(DateTime date) {
    // Returns Monday of the week containing date
    final daysFromMonday = date.weekday - 1;
    return DateTime(date.year, date.month, date.day).subtract(Duration(days: daysFromMonday));
  }

  void _changeWeek(int delta) {
    setState(() {
      _weekOffset += delta;
      _loadStats();
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _stats?.weekStart ?? now,
      firstDate: DateTime(now.year - 2),
      lastDate: now,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.dark(
            primary: AppColors.accent,
            onPrimary: Colors.white,
            surface: Theme.of(context).colorScheme.surface,
            onSurface: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null && mounted) {
      final weekStart = _getWeekStart(picked);
      final nowWeekStart = _getWeekStart(now);
      final diff = nowWeekStart.difference(weekStart).inDays ~/ 7;
      _weekOffset = -diff;
      _loadStats();
    }
  }

  String _formatDurationHours(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  String _bestDayLabel() {
    final daily = _stats?.dailyFocus ?? {};
    if (daily.isEmpty) return '—';
    DateTime? best;
    int bestVal = 0;
    daily.forEach((day, val) {
      if (val > bestVal) {
        bestVal = val;
        best = day;
      }
    });
    if (best == null) return '—';
    return DateFormat('EEEE').format(best!);
  }

  String _weekRangeLabel() {
    final stats = _stats;
    if (stats == null) return '';
    final start = stats.weekStart;
    final end = start.add(const Duration(days: 6));
    return '${DateFormat('MMM d').format(start)} - ${DateFormat('MMM d, y').format(end)}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final stats = _stats;

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (stats == null || stats.completedCount == 0) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.insights_outlined,
                size: 80,
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
            const SizedBox(height: AppSpacing.lg),
            Text('No statistics yet',
                style: AppTypography.headlineSmall
                    .copyWith(color: colorScheme.onSurfaceVariant)),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Complete your first focus session to see trends',
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium
                  .copyWith(color: colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      );
    }

    // Build chart data for the week (Mon-Sun)
    final chartBars = <BarChartGroupData>[];
    final dayLabels = <String>[];
    final dayFmt = DateFormat('E');
    for (var i = 0; i < 7; i++) {
      final day = stats.weekStart.add(Duration(days: i));
      final seconds = stats.dailyFocus[day] ?? 0;
      final minutes = seconds / 60.0;
      chartBars.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: minutes,
              color: DateTime.now().weekday - 1 == i ? AppColors.accent : AppColors.accent.withValues(alpha: 0.5),
              width: 16,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            ),
          ],
        ),
      );
      dayLabels.add(dayFmt.format(day));
    }

    final maxMinutes = chartBars.fold<double>(
        0, (max, g) => g.barRods.fold(max, (m, r) => r.toY > m ? r.toY : m));
    final chartMaxY = maxMinutes > 0 ? (maxMinutes * 1.2) : 10.0;

    // Top blocked apps (up to 5)
    final sortedApps = stats.blockedApps.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topApps = sortedApps.take(5).toList();
    final appColors = [
      AppColors.warning,
      AppColors.focusComplete,
      AppColors.accent,
      AppColors.success,
      AppColors.focusComplete,
    ];

    return RefreshIndicator(
      onRefresh: _loadStats,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: AppSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Week navigation header
            Row(
              children: [
                IconButton(
                  onPressed: () => _changeWeek(-1),
                  icon: const Icon(Icons.chevron_left),
                  tooltip: 'Previous week',
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: _pickDate,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm, horizontal: AppSpacing.md),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _weekRangeLabel(),
                            style: AppTypography.titleMedium.copyWith(
                                color: colorScheme.onSurface, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Icon(Icons.calendar_today, size: AppSpacing.iconSm, color: colorScheme.onSurfaceVariant),
                        ],
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => _changeWeek(1),
                  icon: const Icon(Icons.chevron_right),
                  tooltip: 'Next week',
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xl),

            // Summary cards
            Row(
              children: [
                Expanded(
                  child: _SummaryCard(
                    title: 'Total Focus',
                    value: _formatDurationHours(stats.totalFocusTime),
                    icon: Icons.timer,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _SummaryCard(
                    title: 'Sessions',
                    value: '${stats.completedCount}',
                    icon: Icons.check_circle,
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
                    title: 'Avg Session',
                    value: _formatDurationHours(stats.avgDuration.round()),
                    icon: Icons.analytics,
                    color: AppColors.focusComplete,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _SummaryCard(
                    title: 'Longest',
                    value: _formatDurationHours(stats.longestSession),
                    icon: Icons.emoji_events,
                    color: AppColors.warning,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xxxl),

            // Weekly chart
            Text('Daily Focus Time',
                style: AppTypography.titleMedium.copyWith(
                    color: colorScheme.onSurface, fontWeight: FontWeight.w600)),
            const SizedBox(height: AppSpacing.lg),
            Container(
              height: 200,
              padding: const EdgeInsets.fromLTRB(8, 16, 16, 8),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainer,
                borderRadius: AppSpacing.cardBorderRadius,
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: BarChart(
                BarChartData(
                  maxY: chartMaxY,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: chartMaxY / 4,
                    getDrawingHorizontalLine: (v) => FlLine(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                      strokeWidth: 1,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= dayLabels.length) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(dayLabels[idx],
                                style: AppTypography.labelSmall.copyWith(
                                    color: colorScheme.onSurfaceVariant)),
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
                          AppTypography.labelMedium
                              .copyWith(color: colorScheme.onSurface),
                        );
                      },
                    ),
                  ),
                  barGroups: chartBars,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xxxl),

            // Best day
            Row(
              children: [
                Icon(Icons.emoji_events,
                    size: AppSpacing.iconMd, color: AppColors.warning),
                const SizedBox(width: AppSpacing.sm),
                Text('Best focus day: ',
                    style: AppTypography.bodyMedium
                        .copyWith(color: colorScheme.onSurfaceVariant)),
                Text(_bestDayLabel(),
                    style: AppTypography.bodyMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600)),
              ],
            ),

            const SizedBox(height: AppSpacing.xxxl),

            // Most blocked apps
            if (topApps.isNotEmpty) ...[
              Text('Most Blocked Apps',
                  style: AppTypography.titleMedium.copyWith(
                      color: colorScheme.onSurface, fontWeight: FontWeight.w600)),
              const SizedBox(height: AppSpacing.lg),
              Card(
                child: Column(
                  children: [
                    for (var i = 0; i < topApps.length; i++)
                      _AppFrequencyItem(
                        rank: i + 1,
                        name: topApps[i].key,
                        count: topApps[i].value,
                        color: appColors[i % appColors.length],
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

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
            Text(value,
                style: AppTypography.statValue
                    .copyWith(fontSize: 24, color: colorScheme.onSurface)),
            Text(title,
                style: AppTypography.statLabel
                    .copyWith(color: colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}

class _AppFrequencyItem extends StatelessWidget {
  final int rank;
  final String name;
  final int count;
  final Color color;

  const _AppFrequencyItem({
    required this.rank,
    required this.name,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.1),
        child: Text('$rank',
            style: AppTypography.labelLarge.copyWith(color: color)),
      ),
      title: Text(name, style: AppTypography.bodyLarge),
      trailing: Text(
        '$count times',
        style: AppTypography.bodyMedium.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}