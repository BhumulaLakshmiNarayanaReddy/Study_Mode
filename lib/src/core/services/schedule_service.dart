import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:riverpod/riverpod.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:study_mode/src/domain/entities/focus_schedule.dart';

/// Syncs Drift schedules with native Android AlarmManager alarms.
class ScheduleService {
  ScheduleService(this._ref);

  final Ref _ref;
  static const _channel = MethodChannel('study_mode/native');

  static const _schedulePrefsName = 'study_mode_schedules';
  static const _scheduleSnapshotKey = 'enabled_schedules';

  /// Converts Dart weekday list (1=Mon..7=Sun) to Java Calendar.DAY_OF_WEEK (1=Sun, 2=Mon..7=Sat).
  List<int> _toJavaCalendarDays(List<int> dartDays) {
    return dartDays.map((d) => d == 7 ? 1 : d + 1).toList();
  }

  /// Re-arms every enabled schedule, cancels disabled ones, and refreshes the boot snapshot.
  Future<void> syncAllSchedules() async {
    try {
      final getSchedules = _ref.read(getSchedulesProvider);
      final schedules = await getSchedules();

      final enabled = <FocusSchedule>[];
      for (final schedule in schedules) {
        if (schedule.isEnabled && schedule.daysOfWeek.isNotEmpty) {
          enabled.add(schedule);
          await armSchedule(schedule);
        } else {
          await cancelSchedule(schedule.id);
        }
      }

      await _persistSnapshot(enabled);
    } catch (e) {
      log('syncAllSchedules error: $e');
    }
  }

  Future<List<String>> _resolveBlockedPackages(FocusSchedule schedule) async {
    if (schedule.blockedAppPackages.isNotEmpty) {
      return schedule.blockedAppPackages;
    }
    try {
      final selectedApps = await _ref.read(getSelectedAppsProvider)();
      final blocked =
          selectedApps.where((a) => a.isBlocked).map((a) => a.packageName).toList();
      if (blocked.isNotEmpty) return blocked;
    } catch (_) {}

    final settings = await _ref.read(getUserSettingsProvider)();
    return settings.blockedAppPackages;
  }

  Future<void> armSchedule(FocusSchedule schedule) async {
    try {
      final blockedPackages = await _resolveBlockedPackages(schedule);
      final javaDays = _toJavaCalendarDays(schedule.daysOfWeek);

      final result =
          await _channel.invokeMapMethod<String, dynamic>('armScheduleAlarm', {
        'scheduleId': schedule.id,
        'name': schedule.name,
        'startHour': schedule.startTime.hour,
        'startMinute': schedule.startTime.minute,
        'durationMs': schedule.duration * 1000,
        'isStrict': schedule.isStrictMode,
        'allowPause': schedule.allowPause,
        'blockedPackages': blockedPackages,
        'daysOfWeek': javaDays,
      });

      if (result != null && result['nextTriggerMillis'] != null) {
        final nextTrigger =
            DateTime.fromMillisecondsSinceEpoch(result['nextTriggerMillis'] as int);
        log('Schedule ${schedule.id} (${schedule.name}) armed for $nextTrigger');
      }
    } catch (e) {
      log('Failed to arm schedule ${schedule.id}: $e');
    }
  }

  Future<void> cancelSchedule(int scheduleId) async {
    try {
      await _channel
          .invokeMethod('cancelScheduleAlarm', {'scheduleId': scheduleId});
    } catch (_) {}
  }

  /// Returns the next scheduled trigger time across all enabled schedules (or null).
  /// `daysOfWeek` in FocusSchedule uses Dart convention: 1 = Monday .. 7 = Sunday.
  Future<DateTime?> getNextTriggerTime() async {
    try {
      final getSchedules = _ref.read(getSchedulesProvider);
      final schedules = await getSchedules();
      DateTime? next;
      final now = DateTime.now();

      for (final s in schedules) {
        if (!s.isEnabled || s.daysOfWeek.isEmpty) continue;
        for (int offset = 0; offset <= 7; offset++) {
          final dayDate = now.add(Duration(days: offset));
          if (!s.daysOfWeek.contains(dayDate.weekday)) continue;

          final candidate = DateTime(
            dayDate.year,
            dayDate.month,
            dayDate.day,
            s.startTime.hour,
            s.startTime.minute,
          );
          if (candidate.isAfter(now)) {
            if (next == null || candidate.isBefore(next)) {
              next = candidate;
            }
            break;
          }
        }
      }
      return next;
    } catch (_) {
      return null;
    }
  }

  Future<bool> canScheduleExactAlarms() async {
    try {
      return await _channel.invokeMethod<bool>('canScheduleExactAlarms') ?? true;
    } catch (_) {
      return true;
    }
  }

  Future<void> requestExactAlarmPermission() async {
    try {
      await _channel.invokeMethod('requestExactAlarmPermission');
    } catch (_) {}
  }

  Future<Map<String, dynamic>> _scheduleToSnapshot(FocusSchedule s) async {
    final blockedPackages = await _resolveBlockedPackages(s);
    return {
      'scheduleId': s.id,
      'name': s.name,
      'startHour': s.startTime.hour,
      'startMinute': s.startTime.minute,
      'durationMs': s.duration * 1000,
      'isStrict': s.isStrictMode,
      'allowPause': s.allowPause,
      'daysOfWeek': _toJavaCalendarDays(s.daysOfWeek),
      'blockedPackages': blockedPackages,
    };
  }

  Future<void> _persistSnapshot(List<FocusSchedule> schedules) async {
    final snapshot = <Map<String, dynamic>>[];
    for (final schedule in schedules) {
      snapshot.add(await _scheduleToSnapshot(schedule));
    }
    try {
      await _channel.invokeMethod('persistScheduleSnapshot', {
        'snapshotJson': jsonEncode(snapshot),
        'prefsName': _schedulePrefsName,
        'key': _scheduleSnapshotKey,
      });
    } catch (_) {}
  }
}

final scheduleServiceProvider = Provider<ScheduleService>((ref) {
  return ScheduleService(ref);
});