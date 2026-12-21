import 'package:study_mode/src/domain/entities/usage_stats.dart';

abstract class UsageRepository {
  // Daily usage
  Future<DailyUsageSummary?> getTodayUsage();
  Future<DailyUsageSummary?> getUsageForDate(DateTime date);
  Future<List<DailyUsageSummary>> getUsageRange(
    DateTime startDate,
    DateTime endDate,
  );
  Future<List<DailyUsageSummary>> getLastNDays(int days);

  // Hourly usage
  Future<List<HourlyUsage>> getHourlyUsageForDate(DateTime date);

  // Weekly usage
  Future<WeeklyUsageSummary?> getWeeklyUsage(DateTime weekStart);
  Future<List<WeeklyUsageSummary>> getWeeklyUsageRange(
    DateTime startWeek,
    DateTime endWeek,
  );

  // App-specific usage
  Future<List<AppUsageStats>> getTopApps({
    DateTime? startDate,
    DateTime? endDate,
    int limit = 10,
  });
  Future<AppUsageStats?> getAppUsage(String packageName, DateTime date);

  // Permissions
  Future<bool> hasUsageAccess();
  Future<void> requestUsageAccess();
  Future<bool> isUsageAccessGranted();
}