import 'package:study_mode/src/domain/entities/usage_stats.dart';
import 'package:study_mode/src/domain/repositories/usage_repository.dart';

/// Use case for getting today's usage
class GetTodayUsage {
  final UsageRepository _repository;

  GetTodayUsage(this._repository);

  Future<DailyUsageSummary?> call() async {
    return await _repository.getTodayUsage();
  }
}

/// Use case for getting usage for a specific date
class GetUsageForDate {
  final UsageRepository _repository;

  GetUsageForDate(this._repository);

  Future<DailyUsageSummary?> call(DateTime date) async {
    return await _repository.getUsageForDate(date);
  }
}

/// Use case for getting usage range
class GetUsageRange {
  final UsageRepository _repository;

  GetUsageRange(this._repository);

  Future<List<DailyUsageSummary>> call(DateTime startDate, DateTime endDate) async {
    return await _repository.getUsageRange(startDate, endDate);
  }
}

/// Use case for getting last N days usage
class GetLastNDaysUsage {
  final UsageRepository _repository;

  GetLastNDaysUsage(this._repository);

  Future<List<DailyUsageSummary>> call(int days) async {
    return await _repository.getLastNDays(days);
  }
}

/// Use case for getting hourly usage
class GetHourlyUsage {
  final UsageRepository _repository;

  GetHourlyUsage(this._repository);

  Future<List<HourlyUsage>> call(DateTime date) async {
    return await _repository.getHourlyUsageForDate(date);
  }
}

/// Use case for getting weekly usage
class GetWeeklyUsage {
  final UsageRepository _repository;

  GetWeeklyUsage(this._repository);

  Future<WeeklyUsageSummary?> call(DateTime weekStart) async {
    return await _repository.getWeeklyUsage(weekStart);
  }
}

/// Use case for getting top apps
class GetTopApps {
  final UsageRepository _repository;

  GetTopApps(this._repository);

  Future<List<AppUsageStats>> call({
    DateTime? startDate,
    DateTime? endDate,
    int limit = 10,
  }) async {
    return await _repository.getTopApps(
      startDate: startDate,
      endDate: endDate,
      limit: limit,
    );
  }
}

/// Use case for checking usage access permission
class CheckUsageAccess {
  final UsageRepository _repository;

  CheckUsageAccess(this._repository);

  Future<bool> call() async {
    return await _repository.hasUsageAccess();
  }
}

/// Use case for requesting usage access
class RequestUsageAccess {
  final UsageRepository _repository;

  RequestUsageAccess(this._repository);

  Future<void> call() async {
    await _repository.requestUsageAccess();
  }
}

/// Use case for checking if usage access is granted
class IsUsageAccessGranted {
  final UsageRepository _repository;

  IsUsageAccessGranted(this._repository);

  Future<bool> call() async {
    return await _repository.isUsageAccessGranted();
  }
}