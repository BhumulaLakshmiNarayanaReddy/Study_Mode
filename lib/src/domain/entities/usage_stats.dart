import 'package:equatable/equatable.dart';

/// App usage stats entity
class AppUsageStats extends Equatable {
  final String packageName;
  final String appName;
  final int totalTimeInForeground;
  final int launchCount;
  final DateTime lastTimeUsed;
  final String? iconPath;

  const AppUsageStats({
    required this.packageName,
    required this.appName,
    required this.totalTimeInForeground,
    required this.launchCount,
    required this.lastTimeUsed,
    this.iconPath,
  });

  @override
  List<Object?> get props => [packageName, appName, totalTimeInForeground, launchCount, lastTimeUsed, iconPath];

  String get formattedTime {
    final seconds = totalTimeInForeground ~/ 1000;
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    if (minutes > 0) {
      return '${minutes}m ${secs}s';
    }
    return '${secs}s';
  }

  double get hours => totalTimeInForeground / (1000 * 60 * 60);
  double get minutes => totalTimeInForeground / (1000 * 60);
}

/// Daily usage summary entity
class DailyUsageSummary extends Equatable {
  final DateTime date;
  final int totalScreenTime;
  final int totalAppLaunches;
  final List<AppUsageStats> appUsageList;
  final int? previousDayScreenTime;
  final double? percentageChange;

  const DailyUsageSummary({
    required this.date,
    required this.totalScreenTime,
    required this.totalAppLaunches,
    required this.appUsageList,
    this.previousDayScreenTime,
    this.percentageChange,
  });

  @override
  List<Object?> get props => [date, totalScreenTime, totalAppLaunches, appUsageList, previousDayScreenTime, percentageChange];

  String get formattedTotalTime {
    final seconds = totalScreenTime ~/ 1000;
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  String get formattedPreviousDayTime {
    if (previousDayScreenTime == null) return 'N/A';
    final seconds = previousDayScreenTime! ~/ 1000;
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  String get changeIndicator {
    if (percentageChange == null) return '';
    if (percentageChange! > 0) return '↑ ${percentageChange!.toStringAsFixed(1)}%';
    if (percentageChange! < 0) return '↓ ${percentageChange!.abs().toStringAsFixed(1)}%';
    return '→ 0%';
  }

  bool get hasIncreased => (percentageChange ?? 0) > 0;
  bool get hasDecreased => (percentageChange ?? 0) < 0;
}

/// Hourly usage entity
class HourlyUsage extends Equatable {
  final int hour;
  final int screenTime;
  final int appLaunches;
  final List<String> topApps;

  const HourlyUsage({
    required this.hour,
    required this.screenTime,
    required this.appLaunches,
    required this.topApps,
  });

  @override
  List<Object?> get props => [hour, screenTime, appLaunches, topApps];

  String get formattedHour {
    if (hour == 0) return '12 AM';
    if (hour < 12) return '$hour AM';
    if (hour == 12) return '12 PM';
    return '${hour - 12} PM';
  }

  String get formattedTime {
    final seconds = screenTime ~/ 1000;
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;

    if (minutes > 0) {
      return '${minutes}m ${secs}s';
    }
    return '${secs}s';
  }
}

/// Weekly usage summary entity
class WeeklyUsageSummary extends Equatable {
  final DateTime weekStart;
  final int totalScreenTime;
  final int totalAppLaunches;
  final List<DailyUsageSummary> dailySummaries;
  final Map<String, int> appTotals;

  const WeeklyUsageSummary({
    required this.weekStart,
    required this.totalScreenTime,
    required this.totalAppLaunches,
    required this.dailySummaries,
    required this.appTotals,
  });

  @override
  List<Object?> get props => [weekStart, totalScreenTime, totalAppLaunches, dailySummaries, appTotals];
}