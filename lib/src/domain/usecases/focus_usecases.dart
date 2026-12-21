import 'package:study_mode/src/domain/entities/focus_session.dart';
import 'package:study_mode/src/domain/repositories/focus_repository.dart';

/// Use case for starting a new focus session
class StartFocusSession {
  final FocusRepository _repository;

  StartFocusSession(this._repository);

  Future<FocusSession> call({
    required int plannedDuration,
    required List<String> blockedApps,
    required FocusMode mode,
    required bool isStrictMode,
    required bool allowPause,
  }) async {
    final now = DateTime.now();
    final session = FocusSession(
      id: 0, // Will be assigned by database
      startTime: now,
      endTime: null,
      plannedDuration: plannedDuration,
      actualDuration: 0,
      blockedApps: blockedApps,
      status: SessionStatus.active(),
      mode: mode,
      isStrictMode: isStrictMode,
      allowPause: allowPause,
    );

    return await _repository.createSession(session);
  }
}

/// Use case for ending a focus session
class EndFocusSession {
  final FocusRepository _repository;

  EndFocusSession(this._repository);

  Future<FocusSession> call(int sessionId, {bool isCancelled = false}) async {
    final session = await _repository.getSession(sessionId);
    if (session == null) {
      throw Exception('Session not found');
    }

    final now = DateTime.now();
    final actualDuration = now.difference(session.startTime).inSeconds;

    final updatedSession = session.copyWith(
      endTime: now,
      actualDuration: isCancelled ? 0 : actualDuration,
      status: isCancelled
          ? SessionStatus.cancelled()
          : SessionStatus.completed(),
    );

    return await _repository.updateSession(updatedSession);
  }
}

/// Use case for pausing a focus session
class PauseFocusSession {
  final FocusRepository _repository;

  PauseFocusSession(this._repository);

  Future<FocusSession> call(int sessionId) async {
    final session = await _repository.getSession(sessionId);
    if (session == null) {
      throw Exception('Session not found');
    }

    if (!session.allowPause) {
      throw Exception('Pausing not allowed for this session');
    }

    if (session.isPaused) {
      throw Exception('Session already paused');
    }

    if (!session.isActive) {
      throw Exception('Can only pause active sessions');
    }

    final now = DateTime.now();
    final pausedDuration = now.difference(session.startTime).inSeconds;

    final updatedSession = session.copyWith(
      status: SessionStatus.paused(),
      pausedAt: now,
      pausedDuration: pausedDuration,
    );

    return await _repository.updateSession(updatedSession);
  }
}

/// Use case for resuming a focus session
class ResumeFocusSession {
  final FocusRepository _repository;

  ResumeFocusSession(this._repository);

  Future<FocusSession> call(int sessionId) async {
    final session = await _repository.getSession(sessionId);
    if (session == null) {
      throw Exception('Session not found');
    }

    if (!session.isPaused) {
      throw Exception('Session is not paused');
    }

    final now = DateTime.now();
    final additionalPaused = session.pausedAt != null
        ? now.difference(session.pausedAt!).inSeconds
        : 0;

    final updatedSession = session.copyWith(
      status: SessionStatus.active(),
      pausedAt: null,
      pausedDuration: (session.pausedDuration ?? 0) + additionalPaused,
    );

    return await _repository.updateSession(updatedSession);
  }
}

/// Use case for getting focus statistics
class GetFocusStatistics {
  final FocusRepository _repository;

  GetFocusStatistics(this._repository);

  Future<FocusStatistics> call({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final totalTime = await _repository.getTotalFocusTime(
      startDate: startDate,
      endDate: endDate,
    );
    final completedCount = await _repository.getCompletedSessionsCount(
      startDate: startDate,
      endDate: endDate,
    );
    final avgDuration = await _repository.getAverageSessionDuration(
      startDate: startDate,
      endDate: endDate,
    );
    final dailyMap = await _repository.getDailyFocusTimeMap(
      startDate: startDate ?? DateTime.now().subtract(const Duration(days: 7)),
      endDate: endDate ?? DateTime.now(),
    );
    final appsFrequency = await _repository.getBlockedAppsFrequency(
      startDate: startDate,
      endDate: endDate,
    );

    return FocusStatistics(
      totalFocusTime: totalTime,
      completedSessions: completedCount,
      averageSessionDuration: avgDuration,
      dailyFocusTime: dailyMap,
      blockedAppsFrequency: appsFrequency,
    );
  }
}

/// Use case for getting active session
class GetActiveSession {
  final FocusRepository _repository;

  GetActiveSession(this._repository);

  Future<FocusSession?> call() async {
    return await _repository.getActiveSession();
  }
}

/// Use case for getting recent sessions
class GetRecentSessions {
  final FocusRepository _repository;

  GetRecentSessions(this._repository);

  Future<List<FocusSession>> call(int limit) async {
    return await _repository.getRecentSessions(limit);
  }
}

class FocusStatistics {
  final int totalFocusTime;
  final int completedSessions;
  final double averageSessionDuration;
  final Map<DateTime, int> dailyFocusTime;
  final Map<String, int> blockedAppsFrequency;

  FocusStatistics({
    required this.totalFocusTime,
    required this.completedSessions,
    required this.averageSessionDuration,
    required this.dailyFocusTime,
    required this.blockedAppsFrequency,
  });
}