import 'package:study_mode/src/domain/entities/focus_session.dart';

abstract class FocusRepository {
  // Focus Sessions
  Future<FocusSession> createSession(FocusSession session);
  Future<FocusSession?> getSession(int id);
  Future<FocusSession> updateSession(FocusSession session);
  Future<void> deleteSession(int id);
  Future<List<FocusSession>> getAllSessions({
    DateTime? startDate,
    DateTime? endDate,
    SessionStatus? status,
    int? limit,
    int? offset,
  });
  Future<List<FocusSession>> getSessionsByDate(DateTime date);
  Future<List<FocusSession>> getRecentSessions(int limit);
  Future<int> getTotalFocusTime({DateTime? startDate, DateTime? endDate});
  Future<int> getCompletedSessionsCount({DateTime? startDate, DateTime? endDate});
  Future<double> getAverageSessionDuration({DateTime? startDate, DateTime? endDate});
  Future<int> getLongestSessionDuration({DateTime? startDate, DateTime? endDate});

  // Current active session
  Future<FocusSession?> getActiveSession();
  Future<void> clearActiveSession();

  // Statistics
  Future<Map<DateTime, int>> getDailyFocusTimeMap({
    required DateTime startDate,
    required DateTime endDate,
  });
  Future<Map<String, int>> getBlockedAppsFrequency({
    DateTime? startDate,
    DateTime? endDate,
  });
}