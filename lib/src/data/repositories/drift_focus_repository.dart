import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:study_mode/src/data/database/app_database.dart';
import 'package:study_mode/src/domain/entities/focus_session.dart';
import 'package:study_mode/src/domain/repositories/focus_repository.dart';

/// Drift-backed implementation of FocusRepository
class DriftFocusRepository implements FocusRepository {
  final AppDatabase _db;
  static const MethodChannel _nativeChannel = MethodChannel('study_mode/native');

  // Canonical DB string values (keep in one place to avoid mismatch bugs)
  static const _statusCompleted = 'completed';
  static const _statusActive = 'active';
  static const _statusPaused = 'paused';

  DriftFocusRepository(this._db);


  @override
  Future<FocusSession> createSession(FocusSession session) async {
    final companion = FocusSessionsCompanion.insert(
      startTime: session.startTime.millisecondsSinceEpoch,
      endTime: Value(session.endTime?.millisecondsSinceEpoch),
      plannedDuration: session.plannedDuration,
      actualDuration: session.actualDuration,
      blockedApps: jsonEncode(session.blockedApps),
      status: _statusToDb(session.status),
      mode: _modeToDb(session.mode),
      isStrictMode: session.isStrictMode,
      allowPause: session.allowPause,
      pausedAt: Value(session.pausedAt?.millisecondsSinceEpoch),
      pausedDuration: Value(session.pausedDuration),
    );

    final id = await _db.into(_db.focusSessions).insert(companion);
    final created = session.copyWith(id: id);
    await _syncNativeSessionState(created);
    return created;
  }


  @override
  Future<FocusSession?> getSession(int id) async {
    final row = await (_db.select(_db.focusSessions)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _mapToEntity(row);
  }

  @override
  Future<FocusSession> updateSession(FocusSession session) async {
    final companion = FocusSessionsCompanion(
      id: Value(session.id),
      startTime: Value(session.startTime.millisecondsSinceEpoch),
      endTime: Value(session.endTime?.millisecondsSinceEpoch),
      plannedDuration: Value(session.plannedDuration),
      actualDuration: Value(session.actualDuration),
      blockedApps: Value(jsonEncode(session.blockedApps)),
      status: Value(_statusToDb(session.status)),
      mode: Value(_modeToDb(session.mode)),
      isStrictMode: Value(session.isStrictMode),
      allowPause: Value(session.allowPause),
      pausedAt: Value(session.pausedAt?.millisecondsSinceEpoch),
      pausedDuration: Value(session.pausedDuration),
    );

    await (_db.update(_db.focusSessions)
          ..where((t) => t.id.equals(session.id)))
        .write(companion);
    await _syncNativeSessionState(session);
    return session;
  }


  @override
  Future<void> deleteSession(int id) async {
    await (_db.delete(_db.focusSessions)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<List<FocusSession>> getAllSessions({
    DateTime? startDate,
    DateTime? endDate,
    SessionStatus? status,
    int? limit,
    int? offset,
  }) async {
    var query = _db.select(_db.focusSessions);

    if (startDate != null) {
      query = query
        ..where((t) => t.startTime.isBiggerOrEqualValue(startDate.millisecondsSinceEpoch));
    }
    if (endDate != null) {
      final endMs = endDate.add(const Duration(days: 1)).millisecondsSinceEpoch;
      query = query..where((t) => t.startTime.isSmallerThanValue(endMs));
    }
    if (status != null) {
      query = query..where((t) => t.status.equals(_statusToDb(status)));
    }

    query = query..orderBy([(t) => OrderingTerm.desc(t.startTime)]);
    if (limit != null) query = query..limit(limit, offset: offset);

    final rows = await query.get();
    return rows.map(_mapToEntity).toList();
  }

  @override
  Future<List<FocusSession>> getSessionsByDate(DateTime date) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final rows = await (_db.select(_db.focusSessions)
          ..where((t) => t.startTime.isBiggerOrEqualValue(startOfDay.millisecondsSinceEpoch))
          ..where((t) => t.startTime.isSmallerThanValue(endOfDay.millisecondsSinceEpoch))
          ..orderBy([(t) => OrderingTerm.desc(t.startTime)]))
        .get();
    return rows.map(_mapToEntity).toList();
  }

  @override
  Future<List<FocusSession>> getRecentSessions(int limit) async {
    final rows = await (_db.select(_db.focusSessions)
          ..orderBy([(t) => OrderingTerm.desc(t.startTime)])
          ..limit(limit))
        .get();
    return rows.map(_mapToEntity).toList();
  }

  @override
  Future<int> getTotalFocusTime({DateTime? startDate, DateTime? endDate}) async {
    var query = _db.selectOnly(_db.focusSessions)
      ..addColumns([_db.focusSessions.actualDuration.sum()])
      ..where(_db.focusSessions.status.equals('completed'));

    if (startDate != null) {
      query = query
        ..where(_db.focusSessions.startTime.isBiggerOrEqualValue(startDate.millisecondsSinceEpoch));
    }
    if (endDate != null) {
      final endMs = endDate.add(const Duration(days: 1)).millisecondsSinceEpoch;
      query = query..where(_db.focusSessions.startTime.isSmallerThanValue(endMs));
    }

    final row = await query.getSingle();
    return row.read(_db.focusSessions.actualDuration.sum()) ?? 0;
  }

  @override
  Future<int> getCompletedSessionsCount({DateTime? startDate, DateTime? endDate}) async {
    var query = _db.selectOnly(_db.focusSessions)
      ..addColumns([_db.focusSessions.id.count()])
      ..where(_db.focusSessions.status.equals('completed'));

    if (startDate != null) {
      query = query
        ..where(_db.focusSessions.startTime.isBiggerOrEqualValue(startDate.millisecondsSinceEpoch));
    }
    if (endDate != null) {
      final endMs = endDate.add(const Duration(days: 1)).millisecondsSinceEpoch;
      query = query..where(_db.focusSessions.startTime.isSmallerThanValue(endMs));
    }

    final row = await query.getSingle();
    return row.read(_db.focusSessions.id.count()) ?? 0;
  }

  @override
  Future<double> getAverageSessionDuration({DateTime? startDate, DateTime? endDate}) async {
    var query = _db.selectOnly(_db.focusSessions)
      ..addColumns([_db.focusSessions.actualDuration.avg()])
      ..where(_db.focusSessions.status.equals('completed'));

    if (startDate != null) {
      query = query
        ..where(_db.focusSessions.startTime.isBiggerOrEqualValue(startDate.millisecondsSinceEpoch));
    }
    if (endDate != null) {
      final endMs = endDate.add(const Duration(days: 1)).millisecondsSinceEpoch;
      query = query..where(_db.focusSessions.startTime.isSmallerThanValue(endMs));
    }

    final row = await query.getSingle();
    return row.read(_db.focusSessions.actualDuration.avg()) ?? 0.0;
  }

  @override
  Future<FocusSession?> getActiveSession() async {
    final row = await (_db.select(_db.focusSessions)
          ..where((t) => t.status.isIn([_statusActive, _statusPaused]))
          ..orderBy([(t) => OrderingTerm.desc(t.startTime)])
          ..limit(1))
        .getSingleOrNull();
    if (row == null) return null;
    return _mapToEntity(row);
  }

  @override
  Future<int> getLongestSessionDuration({DateTime? startDate, DateTime? endDate}) async {
    var query = _db.selectOnly(_db.focusSessions)
      ..addColumns([_db.focusSessions.actualDuration.max()])
      ..where(_db.focusSessions.status.equals(_statusCompleted));

    if (startDate != null) {
      query = query
        ..where(_db.focusSessions.startTime.isBiggerOrEqualValue(startDate.millisecondsSinceEpoch));
    }
    if (endDate != null) {
      final endMs = endDate.add(const Duration(days: 1)).millisecondsSinceEpoch;
      query = query..where(_db.focusSessions.startTime.isSmallerThanValue(endMs));
    }

    final row = await query.getSingle();
    return row.read(_db.focusSessions.actualDuration.max()) ?? 0;
  }

  Future<void> _syncNativeSessionState(FocusSession session) async {
    try {
      final statusStr = _statusToDb(session.status);
      if (statusStr == _statusActive) {
        final remainingSeconds = session.plannedDuration - session.actualDuration;
        final durationMs = (remainingSeconds > 0 ? remainingSeconds : session.plannedDuration) * 1000;
        await _nativeChannel.invokeMethod('startFocusSession', {
          'duration': durationMs,
          'sessionId': session.id,
          'blockedPackages': session.blockedApps,
          'isStrict': session.isStrictMode,
          'allowPause': session.allowPause,
        });
      } else if (statusStr == _statusPaused) {
        await _nativeChannel.invokeMethod('pauseFocusSession');
      } else if (statusStr == _statusCompleted ||
          statusStr == 'cancelled' ||
          statusStr.startsWith('failed')) {
        await _nativeChannel.invokeMethod('stopFocusSession');
      }
    } catch (_) {
      // Ignore if running in non-Android test environment
    }
  }


  @override
  Future<void> clearActiveSession() async {
    await (_db.update(_db.focusSessions)
          ..where((t) => t.status.isIn([_statusActive, _statusPaused])))
        .write(const FocusSessionsCompanion(
          status: Value('cancelled'),
        ));
    try {
      await _nativeChannel.invokeMethod('stopFocusSession');
    } catch (_) {}
  }


  @override
  Future<Map<DateTime, int>> getDailyFocusTimeMap({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final startMs = startDate.millisecondsSinceEpoch;
    final endMs = endDate.add(const Duration(days: 1)).millisecondsSinceEpoch;

    final rows = await (_db.select(_db.focusSessions)
          ..where((t) => t.status.equals('completed'))
          ..where((t) => t.startTime.isBiggerOrEqualValue(startMs))
          ..where((t) => t.startTime.isSmallerThanValue(endMs)))
        .get();

    final map = <DateTime, int>{};
    for (final row in rows) {
      final date = DateTime.fromMillisecondsSinceEpoch(row.startTime);
      final dayKey = DateTime(date.year, date.month, date.day);
      map[dayKey] = (map[dayKey] ?? 0) + row.actualDuration;
    }
    return map;
  }

  @override
  Future<Map<String, int>> getBlockedAppsFrequency({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final sessions = await getAllSessions(
      startDate: startDate,
      endDate: endDate,
      status: const SessionStatus.completed(),
    );

    final map = <String, int>{};
    for (final session in sessions) {
      for (final pkg in session.blockedApps) {
        map[pkg] = (map[pkg] ?? 0) + 1;
      }
    }
    return map;
  }

  FocusSession _mapToEntity(FocusSessionRow row) {
    List<String> blockedApps = [];
    try {
      final decoded = jsonDecode(row.blockedApps);
      if (decoded is List) {
        blockedApps = decoded.cast<String>();
      }
    } catch (_) {
      // Legacy comma-separated format
      blockedApps = row.blockedApps.split(',').where((s) => s.isNotEmpty).toList();
    }

    return FocusSession(
      id: row.id,
      startTime: DateTime.fromMillisecondsSinceEpoch(row.startTime),
      endTime: row.endTime != null
          ? DateTime.fromMillisecondsSinceEpoch(row.endTime!)
          : null,
      plannedDuration: row.plannedDuration,
      actualDuration: row.actualDuration,
      blockedApps: blockedApps,
      status: _statusFromDb(row.status),
      mode: _modeFromDb(row.mode),
      isStrictMode: row.isStrictMode,
      allowPause: row.allowPause,
      pausedAt: row.pausedAt != null
          ? DateTime.fromMillisecondsSinceEpoch(row.pausedAt!)
          : null,
      pausedDuration: row.pausedDuration,
    );
  }

  String _statusToDb(SessionStatus status) {
    // Canonical short values used everywhere (statistics queries rely on these)
    return status.map(
      planned: () => 'planned',
      active: () => 'active',
      paused: () => 'paused',
      completed: () => 'completed',
      cancelled: () => 'cancelled',
      failed: (f) => 'failed:${f.reason}',
    );
  }

  SessionStatus _statusFromDb(String db) {
    switch (db) {
      case 'planned':
      case 'SessionStatus.planned':
        return const SessionStatus.planned();
      case 'active':
      case 'SessionStatus.active':
        return const SessionStatus.active();
      case 'paused':
      case 'SessionStatus.paused':
        return const SessionStatus.paused();
      case 'completed':
      case 'SessionStatus.completed':
        return const SessionStatus.completed();
      case 'cancelled':
      case 'SessionStatus.cancelled':
        return const SessionStatus.cancelled();
      default:
        if (db.startsWith('failed:')) {
          return SessionStatus.failed(db.substring('failed:'.length));
        }
        if (db.startsWith('SessionStatus.failed(')) {
          final reason = db.substring('SessionStatus.failed('.length, db.length - 1);
          return SessionStatus.failed(reason);
        }
        return const SessionStatus.planned();
    }
  }

  String _modeToDb(FocusMode mode) {
    return mode.map(
      focus: () => 'focus',
      shortBreak: () => 'shortBreak',
      longBreak: () => 'longBreak',
      custom: (label) => 'custom:$label',
    );
  }

  FocusMode _modeFromDb(String db) {
    switch (db) {
      case 'focus':
      case 'FocusMode.focus':
        return const FocusMode.focus();
      case 'shortBreak':
      case 'FocusMode.shortBreak':
        return const FocusMode.shortBreak();
      case 'longBreak':
      case 'FocusMode.longBreak':
        return const FocusMode.longBreak();
      default:
        if (db.startsWith('custom:')) {
          return FocusMode.custom(db.substring('custom:'.length));
        }
        if (db.startsWith('FocusMode.custom(')) {
          final label = db.substring('FocusMode.custom('.length, db.length - 1);
          return FocusMode.custom(label);
        }
        return const FocusMode.focus();
    }
  }
}