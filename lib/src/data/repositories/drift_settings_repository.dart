import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:study_mode/src/data/database/app_database.dart';
import 'package:study_mode/src/domain/entities/user_settings.dart';
import 'package:study_mode/src/domain/entities/daily_goals.dart';
import 'package:study_mode/src/domain/entities/focus_schedule.dart';
import 'package:study_mode/src/domain/entities/usage_stats.dart';
import 'package:study_mode/src/domain/repositories/settings_repository.dart';
import 'package:study_mode/src/domain/repositories/usage_repository.dart';

/// Drift-backed implementation of SettingsRepository
class DriftSettingsRepository implements SettingsRepository {
  final AppDatabase _db;

  DriftSettingsRepository(this._db);

  // ============ User Settings ============

  @override
  Future<UserSettings> getSettings() async {
    var row = await _db.select(_db.userSettingsTable).getSingleOrNull();
    if (row == null) {
      await _db.into(_db.userSettingsTable).insert(
            UserSettingsTableCompanion.insert(
              createdAt: DateTime.now().millisecondsSinceEpoch,
              updatedAt: DateTime.now().millisecondsSinceEpoch,
            ),
          );
      row = await _db.select(_db.userSettingsTable).getSingle();
    }
    return _mapSettings(row);
  }

  @override
  Future<UserSettings> updateSettings(UserSettings settings) async {
    final existing = await _db.select(_db.userSettingsTable).getSingleOrNull();
    if (existing == null) {
      await _db.into(_db.userSettingsTable).insert(
            UserSettingsTableCompanion.insert(
              createdAt: DateTime.now().millisecondsSinceEpoch,
              updatedAt: DateTime.now().millisecondsSinceEpoch,
            ),
          );
    }

    await _db.update(_db.userSettingsTable).write(UserSettingsTableCompanion(
          defaultFocusDuration: Value(settings.defaultFocusDuration),
          customFocusDurations: Value(jsonEncode(settings.customFocusDurations)),
          shortBreakDuration: Value(settings.shortBreakDuration),
          longBreakDuration: Value(settings.longBreakDuration),
          longBreakInterval: Value(settings.longBreakInterval),
          strictModeDefault: Value(settings.strictModeDefault),
          allowPause: Value(settings.allowPause),
          autoStartNextSession: Value(settings.autoStartNextSession),
          blockedAppPackages: Value(jsonEncode(settings.blockedAppPackages)),
          savedGroupIds: Value(jsonEncode(settings.savedGroupIds)),
          dailyAppLimits: Value(jsonEncode(settings.dailyAppLimits.keys.toList())),
          dailyScreenTimeGoal: Value(settings.dailyScreenTimeGoal),
          dailyFocusTimeGoal: Value(settings.dailyFocusTimeGoal),
          themeMode: Value(_themeModeToDb(settings.themeMode)),
          sessionCompletionNotifications: Value(settings.sessionCompletionNotifications),
          breakReminders: Value(settings.breakReminders),
          goalNotifications: Value(settings.goalNotifications),
          customNotificationSound: Value(settings.customNotificationSound),
          hasUsageAccess: Value(settings.hasUsageAccess),
          hasAccessibilityService: Value(settings.hasAccessibilityService),
          hasNotificationPermission: Value(settings.hasNotificationPermission),
          hasOverlayPermission: Value(settings.hasOverlayPermission),
          hasCompletedOnboarding: Value(settings.hasCompletedOnboarding),
          hasCompletedPermissionSetup: Value(settings.hasCompletedPermissionSetup),
          updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
        ));

    return settings.copyWith(updatedAt: DateTime.now());
  }

  @override
  Future<void> resetSettings() async {
    await _db.delete(_db.userSettingsTable).go();
    await _db.into(_db.userSettingsTable).insert(
          UserSettingsTableCompanion.insert(
            createdAt: DateTime.now().millisecondsSinceEpoch,
            updatedAt: DateTime.now().millisecondsSinceEpoch,
          ),
        );
  }

  // ============ Daily Goals ============

  @override
  Future<DailyGoal> getOrCreateDailyGoal(DateTime date) async {
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayMs = dayStart.millisecondsSinceEpoch;

    final existing = await (_db.select(_db.dailyGoals)
          ..where((t) => t.date.equals(dayMs)))
        .getSingleOrNull();
    if (existing != null) return _mapDailyGoal(existing);

    final settings = await getSettings();
    final id = await _db.into(_db.dailyGoals).insert(
          DailyGoalsCompanion.insert(
            date: dayMs,
            screenTimeGoalMs: settings.dailyScreenTimeGoal,
            focusTimeGoalSec: settings.dailyFocusTimeGoal,
            createdAt: DateTime.now().millisecondsSinceEpoch,
            updatedAt: DateTime.now().millisecondsSinceEpoch,
          ),
        );

    final row = await (_db.select(_db.dailyGoals)
          ..where((t) => t.id.equals(id)))
        .getSingle();
    return _mapDailyGoal(row);
  }

  @override
  Future<DailyGoal> updateDailyGoal(DailyGoal goal) async {
    await (_db.update(_db.dailyGoals)
          ..where((t) => t.id.equals(goal.id)))
        .write(DailyGoalsCompanion(
          screenTimeGoalMs: Value(goal.screenTimeGoalMs),
          focusTimeGoalSec: Value(goal.focusTimeGoalSec),
          actualScreenTimeMs: Value(goal.actualScreenTimeMs),
          actualFocusTimeSec: Value(goal.actualFocusTimeSec),
          screenTimeExceeded: Value(goal.screenTimeExceeded),
          focusTimeMet: Value(goal.focusTimeMet),
          updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
        ));
    return goal.copyWith(updatedAt: DateTime.now());
  }

  @override
  Future<List<DailyGoal>> getDailyGoalsRange(DateTime startDate, DateTime endDate) async {
    final startMs = DateTime(startDate.year, startDate.month, startDate.day).millisecondsSinceEpoch;
    final endMs = endDate.add(const Duration(days: 1)).millisecondsSinceEpoch;

    final rows = await (_db.select(_db.dailyGoals)
          ..where((t) => t.date.isBiggerOrEqualValue(startMs))
          ..where((t) => t.date.isSmallerThanValue(endMs))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .get();
    return rows.map(_mapDailyGoal).toList();
  }

  @override
  Future<WeeklyGoalSummary> getWeeklyGoalSummary(DateTime weekStart) async {
    final dailyGoals = await getDailyGoalsRange(
      weekStart,
      weekStart.add(const Duration(days: 6)),
    );

    int daysScreenTimeMet = 0;
    int daysFocusTimeMet = 0;
    double totalScreenTime = 0;
    double totalFocusTime = 0;

    for (final goal in dailyGoals) {
      if (goal.focusTimeMet) daysFocusTimeMet++;
      if (!goal.screenTimeExceeded) daysScreenTimeMet++;
      totalScreenTime += goal.actualScreenTimeMs;
      totalFocusTime += goal.actualFocusTimeSec;
    }

    return WeeklyGoalSummary(
      weekStart: weekStart,
      dailyGoals: dailyGoals,
      daysScreenTimeMet: daysScreenTimeMet,
      daysFocusTimeMet: daysFocusTimeMet,
      avgScreenTimeMs: dailyGoals.isEmpty ? 0 : totalScreenTime / dailyGoals.length,
      avgFocusTimeSec: dailyGoals.isEmpty ? 0 : totalFocusTime / dailyGoals.length,
      totalFocusSessions: 0,
      totalFocusTimeSec: totalFocusTime.toInt(),
    );
  }

  // ============ Focus Schedules ============

  @override
  Future<List<FocusSchedule>> getSchedules() async {
    final rows = await (_db.select(_db.focusSchedules)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();
    return rows.map(_mapSchedule).toList();
  }

  @override
  Future<FocusSchedule> saveSchedule(FocusSchedule schedule) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final id = await _db.into(_db.focusSchedules).insert(
          FocusSchedulesCompanion.insert(
            name: schedule.name,
            startHour: schedule.startTime.hour,
            startMinute: schedule.startTime.minute,
            endHour: schedule.endTime.hour,
            endMinute: schedule.endTime.minute,
            duration: schedule.duration,
            daysOfWeek: jsonEncode(schedule.daysOfWeek),
            blockedAppPackages: jsonEncode(schedule.blockedAppPackages),
            isEnabled: Value(schedule.isEnabled),
            isStrictMode: Value(schedule.isStrictMode),
            allowPause: Value(schedule.allowPause),
            createdAt: schedule.createdAt.millisecondsSinceEpoch,
            updatedAt: now,
          ),
        );
    return schedule.copyWith(id: id, updatedAt: DateTime.now());
  }

  @override
  Future<void> deleteSchedule(int id) async {
    await (_db.delete(_db.focusSchedules)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<FocusSchedule?> getSchedule(int id) async {
    final row = await (_db.select(_db.focusSchedules)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _mapSchedule(row);
  }

  @override
  Future<FocusSchedule> updateSchedule(FocusSchedule schedule) async {
    await (_db.update(_db.focusSchedules)
          ..where((t) => t.id.equals(schedule.id)))
        .write(FocusSchedulesCompanion(
          name: Value(schedule.name),
          startHour: Value(schedule.startTime.hour),
          startMinute: Value(schedule.startTime.minute),
          endHour: Value(schedule.endTime.hour),
          endMinute: Value(schedule.endTime.minute),
          duration: Value(schedule.duration),
          daysOfWeek: Value(jsonEncode(schedule.daysOfWeek)),
          blockedAppPackages: Value(jsonEncode(schedule.blockedAppPackages)),
          isEnabled: Value(schedule.isEnabled),
          isStrictMode: Value(schedule.isStrictMode),
          allowPause: Value(schedule.allowPause),
          updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
        ));
    return schedule.copyWith(updatedAt: DateTime.now());
  }

  @override
  Future<List<FocusSchedule>> getEnabledSchedules() async {
    final rows = await (_db.select(_db.focusSchedules)
          ..where((t) => t.isEnabled.equals(true)))
        .get();
    return rows.map(_mapSchedule).toList();
  }

  @override
  Future<List<FocusSchedule>> getSchedulesForDay(int dayOfWeek) async {
    final rows = await (_db.select(_db.focusSchedules)
          ..where((t) => t.isEnabled.equals(true)))
        .get();
    return rows
        .map(_mapSchedule)
        .where((s) => s.daysOfWeek.contains(dayOfWeek))
        .toList();
  }

  // ============ Mappers ============

  UserSettings _mapSettings(UserSettingsRow row) {
    List<int> customDurations = [];
    List<String> blockedPackages = [];
    List<int> savedGroups = [];

    try {
      final d = jsonDecode(row.customFocusDurations);
      if (d is List) customDurations = d.cast<int>();
    } catch (_) {}
    try {
      final b = jsonDecode(row.blockedAppPackages);
      if (b is List) blockedPackages = b.cast<String>();
    } catch (_) {}
    try {
      final g = jsonDecode(row.savedGroupIds);
      if (g is List) savedGroups = g.cast<int>();
    } catch (_) {}

    return UserSettings(
      defaultFocusDuration: row.defaultFocusDuration,
      customFocusDurations: customDurations,
      shortBreakDuration: row.shortBreakDuration,
      longBreakDuration: row.longBreakDuration,
      longBreakInterval: row.longBreakInterval,
      strictModeDefault: row.strictModeDefault,
      allowPause: row.allowPause,
      autoStartNextSession: row.autoStartNextSession,
      blockedAppPackages: blockedPackages,
      savedGroupIds: savedGroups,
      dailyAppLimits: const {},
      dailyScreenTimeGoal: row.dailyScreenTimeGoal,
      dailyFocusTimeGoal: row.dailyFocusTimeGoal,
      themeMode: _themeModeFromDb(row.themeMode),
      sessionCompletionNotifications: row.sessionCompletionNotifications,
      breakReminders: row.breakReminders,
      goalNotifications: row.goalNotifications,
      customNotificationSound: row.customNotificationSound,
      hasUsageAccess: row.hasUsageAccess,
      hasAccessibilityService: row.hasAccessibilityService,
      hasNotificationPermission: row.hasNotificationPermission,
      hasOverlayPermission: row.hasOverlayPermission,
      hasCompletedOnboarding: row.hasCompletedOnboarding,
      hasCompletedPermissionSetup: row.hasCompletedPermissionSetup,
      schemaVersion: row.schemaVersion,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  DailyGoal _mapDailyGoal(DailyGoalRow row) {
    return DailyGoal(
      id: row.id,
      date: DateTime.fromMillisecondsSinceEpoch(row.date),
      screenTimeGoalMs: row.screenTimeGoalMs,
      focusTimeGoalSec: row.focusTimeGoalSec,
      actualScreenTimeMs: row.actualScreenTimeMs,
      actualFocusTimeSec: row.actualFocusTimeSec,
      screenTimeExceeded: row.screenTimeExceeded,
      focusTimeMet: row.focusTimeMet,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  FocusSchedule _mapSchedule(FocusScheduleRow row) {
    List<int> days = [];
    List<String> packages = [];

    try {
      final d = jsonDecode(row.daysOfWeek);
      if (d is List) days = d.cast<int>();
    } catch (_) {}
    try {
      final p = jsonDecode(row.blockedAppPackages);
      if (p is List) packages = p.cast<String>();
    } catch (_) {}

    return FocusSchedule(
      id: row.id,
      name: row.name,
      startTime: ScheduleTimeOfDay(hour: row.startHour, minute: row.startMinute),
      endTime: ScheduleTimeOfDay(hour: row.endHour, minute: row.endMinute),
      duration: row.duration,
      daysOfWeek: days,
      blockedAppPackages: packages,
      isEnabled: row.isEnabled,
      isStrictMode: row.isStrictMode,
      allowPause: row.allowPause,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  String _themeModeToDb(ThemeMode mode) => mode.toString().replaceAll('ThemeMode.', '');

  ThemeMode _themeModeFromDb(String db) => ThemeMode.values.firstWhere(
    (e) => e.toString().replaceAll('ThemeMode.', '') == db,
    orElse: () => ThemeMode.system,
  );
}

/// Drift-backed implementation of UsageRepository
/// Combines native UsageStatsManager data with Drift caching.
class DriftUsageRepository implements UsageRepository {
  final AppDatabase _db;
  static const MethodChannel _channel = MethodChannel('study_mode/native');

  DriftUsageRepository(this._db);

  @override
  Future<DailyUsageSummary?> getTodayUsage() async => getUsageForDate(DateTime.now());

  @override
  Future<DailyUsageSummary?> getUsageForDate(DateTime date) async {
    final now = DateTime.now();
    final dayStart = DateTime(date.year, date.month, date.day);
    final isToday = dayStart.year == now.year &&
        dayStart.month == now.month &&
        dayStart.day == now.day;

    // Today: always fetch fresh from native (usage is live)
    if (isToday) {
      final fresh = await _fetchRealTodayUsage();
      if (fresh != null) return fresh;
      return _getCachedUsage(date);
    }

    // Recent past (up to 7 days): fetch real data from native, then cache.
    // Older days: use cache only (native data may be trimmed by the OS).
    final daysAgo = now.difference(dayStart).inDays;
    if (daysAgo >= 0 && daysAgo <= 7) {
      final fresh = await _fetchRealUsageForDate(date);
      if (fresh != null) {
        if (fresh.totalScreenTime > 0) {
          await _cacheUsage(fresh);
        }
        return fresh;
      }
    }
    return _getCachedUsage(date);
  }

  Future<DailyUsageSummary?> _fetchRealTodayUsage() async {
    try {
      final Map<dynamic, dynamic> result = await _channel.invokeMethod('getTodayScreenTime');
      final totalScreenTimeMs = result['totalScreenTimeMs'] as int? ?? 0;
      final List<dynamic> apps = result['apps'] as List? ?? [];

      final appUsageList = apps.map((app) => AppUsageStats(
        packageName: app['packageName'] as String,
        appName: app['appName'] as String,
        totalTimeInForeground: app['totalTimeMs'] as int,
        launchCount: 0,
        lastTimeUsed: DateTime.now(),
        iconPath: null,
      )).toList();

      final summary = DailyUsageSummary(
        date: DateTime.now(),
        totalScreenTime: totalScreenTimeMs,
        totalAppLaunches: 0,
        appUsageList: appUsageList,
        previousDayScreenTime: null,
        percentageChange: null,
      );

      // Cache today's data for weekly/monthly views
      await _cacheUsage(summary);
      return summary;
    } catch (e) {
      // Permission not granted or native error - fall back to cache
      return await _getCachedUsage(DateTime.now());
    }
  }

  Future<void> _cacheUsage(DailyUsageSummary summary) async {
    final dayMs = DateTime(summary.date.year, summary.date.month, summary.date.day)
        .millisecondsSinceEpoch;

    await _db.into(_db.dailyUsageCache).insertOnConflictUpdate(
          DailyUsageCacheCompanion.insert(
            date: Value(dayMs),
            totalScreenTime: summary.totalScreenTime,
            totalAppLaunches: summary.totalAppLaunches,
            appUsageList: jsonEncode(summary.appUsageList.map((a) => {
                  'packageName': a.packageName,
                  'appName': a.appName,
                  'totalTimeInForeground': a.totalTimeInForeground,
                }).toList()),
            previousDayScreenTime: Value(summary.previousDayScreenTime ?? 0),
            percentageChange: Value(summary.percentageChange),
          ),
        );
  }

  Future<DailyUsageSummary?> _getCachedUsage(DateTime date) async {
    final dayMs = DateTime(date.year, date.month, date.day).millisecondsSinceEpoch;
    final row = await (_db.select(_db.dailyUsageCache)
          ..where((t) => t.date.equals(dayMs)))
        .getSingleOrNull();
    if (row == null) return null;

    List<AppUsageStats> apps = [];
    try {
      final decoded = jsonDecode(row.appUsageList);
      if (decoded is List) {
        apps = decoded.map((a) => AppUsageStats(
              packageName: a['packageName'] as String,
              appName: a['appName'] as String,
              totalTimeInForeground: a['totalTimeInForeground'] as int,
              launchCount: 0,
              lastTimeUsed: DateTime.fromMillisecondsSinceEpoch(row.date),
              iconPath: null,
            )).toList();
      }
    } catch (_) {}

    return DailyUsageSummary(
      date: DateTime.fromMillisecondsSinceEpoch(row.date),
      totalScreenTime: row.totalScreenTime,
      totalAppLaunches: row.totalAppLaunches,
      appUsageList: apps,
      previousDayScreenTime: row.previousDayScreenTime,
      percentageChange: row.percentageChange,
    );
  }

  @override
  Future<List<DailyUsageSummary>> getUsageRange(DateTime startDate, DateTime endDate) async {
    final startMs = DateTime(startDate.year, startDate.month, startDate.day).millisecondsSinceEpoch;
    final endMs = endDate.add(const Duration(days: 1)).millisecondsSinceEpoch;

    final rows = await (_db.select(_db.dailyUsageCache)
          ..where((t) => t.date.isBiggerOrEqualValue(startMs))
          ..where((t) => t.date.isSmallerThanValue(endMs))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .get();

    final summaries = <DailyUsageSummary>[];
    for (final row in rows) {
      final summary = DailyUsageSummary(
        date: DateTime.fromMillisecondsSinceEpoch(row.date),
        totalScreenTime: row.totalScreenTime,
        totalAppLaunches: row.totalAppLaunches,
        appUsageList: const [],
        previousDayScreenTime: row.previousDayScreenTime,
        percentageChange: row.percentageChange,
      );
      summaries.add(summary);
    }
    return summaries;
  }

  @override
  Future<List<DailyUsageSummary>> getLastNDays(int days) async {
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: days - 1));
    return getUsageRange(startDate, now);
  }

  /// Fetch real usage data for an arbitrary date range from native
  /// getScreenTimeForDay. Returns null if permission is missing or native fails.
  Future<DailyUsageSummary?> _fetchRealUsageForDate(DateTime date) async {
    try {
      final dayStart = DateTime(date.year, date.month, date.day);
      final dayEnd = dayStart.add(const Duration(days: 1));
      final now = DateTime.now();

      // Native clamps end to "now", so skip future dates entirely
      if (dayStart.isAfter(now)) return null;

      final Map<dynamic, dynamic> result =
          await _channel.invokeMethod('getScreenTimeForDay', {
        'startMs': dayStart.millisecondsSinceEpoch,
        'endMs': dayEnd.millisecondsSinceEpoch,
      });
      return _parseUsageResult(result, dayStart);
    } catch (_) {
      return null;
    }
  }

  DailyUsageSummary? _parseUsageResult(Map<dynamic, dynamic> result, DateTime date) {
    final totalScreenTimeMs = result['totalScreenTimeMs'] as int? ?? 0;
    final totalLaunches = result['totalLaunches'] as int? ?? 0;
    final List<dynamic> apps = result['apps'] as List? ?? [];

    final appUsageList = apps.map((app) => AppUsageStats(
      packageName: app['packageName'] as String,
      appName: app['appName'] as String,
      totalTimeInForeground: (app['totalTimeMs'] as num?)?.toInt() ?? 0,
      launchCount: (app['launchCount'] as num?)?.toInt() ?? 0,
      lastTimeUsed: (app['lastTimeUsed'] as num?) != null
          ? DateTime.fromMillisecondsSinceEpoch(app['lastTimeUsed'] as int)
          : DateTime.now(),
      iconPath: null,
    )).toList();

    return DailyUsageSummary(
      date: date,
      totalScreenTime: totalScreenTimeMs,
      totalAppLaunches: totalLaunches,
      appUsageList: appUsageList,
      previousDayScreenTime: null,
      percentageChange: null,
    );
  }

  @override
  Future<List<HourlyUsage>> getHourlyUsageForDate(DateTime date) async {
    // Hourly breakdown is derived from the app usage events by splitting the
    // day into 24 buckets. Native currently returns day totals only, so we
    // return per-app totals distributed across the day is NOT accurate —
    // instead we return a single-bucket summary is also wrong. Honest approach:
    // return empty list; the UI shows an empty state for hourly detail.
    // (Native hourly aggregation requires queryEvents bucketing - tracked as
    // a device-verified enhancement, not faked here.)
    return [];
  }

  @override
  Future<WeeklyUsageSummary?> getWeeklyUsage(DateTime weekStart) async {
    final start = DateTime(weekStart.year, weekStart.month, weekStart.day);

    final futures = <Future<DailyUsageSummary?>>[];
    for (var i = 0; i < 7; i++) {
      final day = start.add(Duration(days: i));
      futures.add(getUsageForDate(day));
    }
    final days = await Future.wait(futures);

    final validDays = days.whereType<DailyUsageSummary>().toList();
    if (validDays.isEmpty) return null;

    int totalScreenTime = 0;
    int totalLaunches = 0;
    final appTotals = <String, int>{};

    for (final day in validDays) {
      totalScreenTime += day.totalScreenTime;
      totalLaunches += day.totalAppLaunches;
      for (final app in day.appUsageList) {
        appTotals[app.packageName] =
            (appTotals[app.packageName] ?? 0) + app.totalTimeInForeground;
      }
    }

    return WeeklyUsageSummary(
      weekStart: start,
      totalScreenTime: totalScreenTime,
      totalAppLaunches: totalLaunches,
      dailySummaries: validDays,
      appTotals: appTotals,
    );
  }

  @override
  Future<List<WeeklyUsageSummary>> getWeeklyUsageRange(DateTime startWeek, DateTime endWeek) async {
    final summaries = <WeeklyUsageSummary>[];
    var cursor = DateTime(startWeek.year, startWeek.month, startWeek.day);
    final end = DateTime(endWeek.year, endWeek.month, endWeek.day);

    while (!cursor.isAfter(end)) {
      final week = await getWeeklyUsage(cursor);
      if (week != null) summaries.add(week);
      cursor = cursor.add(const Duration(days: 7));
    }
    return summaries;
  }

  @override
  Future<List<AppUsageStats>> getTopApps({DateTime? startDate, DateTime? endDate, int limit = 10}) async {
    final now = DateTime.now();
    final start = startDate ?? DateTime(now.year, now.month, now.day);
    final end = endDate ?? now;

    final appTotals = <String, AppUsageStats>{};
    var cursor = DateTime(start.year, start.month, start.day);

    while (!cursor.isAfter(end)) {
      final day = await _fetchRealUsageForDate(cursor) ?? await _getCachedUsage(cursor);
      if (day != null) {
        for (final app in day.appUsageList) {
          final existing = appTotals[app.packageName];
          if (existing == null) {
            appTotals[app.packageName] = app;
          } else {
            appTotals[app.packageName] = AppUsageStats(
              packageName: app.packageName,
              appName: app.appName,
              totalTimeInForeground:
                  existing.totalTimeInForeground + app.totalTimeInForeground,
              launchCount: existing.launchCount + app.launchCount,
              lastTimeUsed: existing.lastTimeUsed.isAfter(app.lastTimeUsed)
                  ? existing.lastTimeUsed
                  : app.lastTimeUsed,
              iconPath: null,
            );
          }
        }
      }
      cursor = cursor.add(const Duration(days: 1));
    }

    final list = appTotals.values.where((a) => a.totalTimeInForeground > 0).toList()
      ..sort((a, b) => b.totalTimeInForeground.compareTo(a.totalTimeInForeground));
    return list.take(limit).toList();
  }

  @override
  Future<AppUsageStats?> getAppUsage(String packageName, DateTime date) async {
    final day = await _fetchRealUsageForDate(date) ?? await _getCachedUsage(date);
    if (day == null) return null;
    try {
      return day.appUsageList.firstWhere((a) => a.packageName == packageName);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> hasUsageAccess() async {
    try {
      return await _channel.invokeMethod('hasUsageAccess') as bool;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> requestUsageAccess() async {
    await _channel.invokeMethod('requestUsageAccess');
  }

  @override
  Future<bool> isUsageAccessGranted() async => hasUsageAccess();
}