import 'package:equatable/equatable.dart';

/// Daily goal entity
class DailyGoal extends Equatable {
  final int id;
  final DateTime date;
  final int screenTimeGoalMs;
  final int focusTimeGoalSec;
  final int actualScreenTimeMs;
  final int actualFocusTimeSec;
  final bool screenTimeExceeded;
  final bool focusTimeMet;
  final DateTime createdAt;
  final DateTime updatedAt;

  const DailyGoal({
    required this.id,
    required this.date,
    required this.screenTimeGoalMs,
    required this.focusTimeGoalSec,
    required this.actualScreenTimeMs,
    required this.actualFocusTimeSec,
    required this.screenTimeExceeded,
    required this.focusTimeMet,
    required this.createdAt,
    required this.updatedAt,
  });

  DailyGoal copyWith({
    int? id,
    DateTime? date,
    int? screenTimeGoalMs,
    int? focusTimeGoalSec,
    int? actualScreenTimeMs,
    int? actualFocusTimeSec,
    bool? screenTimeExceeded,
    bool? focusTimeMet,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DailyGoal(
      id: id ?? this.id,
      date: date ?? this.date,
      screenTimeGoalMs: screenTimeGoalMs ?? this.screenTimeGoalMs,
      focusTimeGoalSec: focusTimeGoalSec ?? this.focusTimeGoalSec,
      actualScreenTimeMs: actualScreenTimeMs ?? this.actualScreenTimeMs,
      actualFocusTimeSec: actualFocusTimeSec ?? this.actualFocusTimeSec,
      screenTimeExceeded: screenTimeExceeded ?? this.screenTimeExceeded,
      focusTimeMet: focusTimeMet ?? this.focusTimeMet,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    date,
    screenTimeGoalMs,
    focusTimeGoalSec,
    actualScreenTimeMs,
    actualFocusTimeSec,
    screenTimeExceeded,
    focusTimeMet,
    createdAt,
    updatedAt,
  ];

  double get screenTimeProgress {
    if (screenTimeGoalMs == 0) return 0.0;
    return (actualScreenTimeMs / screenTimeGoalMs).clamp(0.0, 1.0);
  }

  double get focusTimeProgress {
    if (focusTimeGoalSec == 0) return 0.0;
    return (actualFocusTimeSec / focusTimeGoalSec).clamp(0.0, 1.0);
  }

  String get formattedScreenTimeGoal {
    final hours = screenTimeGoalMs ~/ (1000 * 60 * 60);
    final minutes = (screenTimeGoalMs % (1000 * 60 * 60)) ~/ (1000 * 60);
    if (hours > 0) return '${hours}h ${minutes}m';
    return '${minutes}m';
  }

  String get formattedActualScreenTime {
    final hours = actualScreenTimeMs ~/ (1000 * 60 * 60);
    final minutes = (actualScreenTimeMs % (1000 * 60 * 60)) ~/ (1000 * 60);
    if (hours > 0) return '${hours}h ${minutes}m';
    return '${minutes}m';
  }

  String get formattedFocusTimeGoal {
    final hours = focusTimeGoalSec ~/ 3600;
    final minutes = (focusTimeGoalSec % 3600) ~/ 60;
    if (hours > 0) return '${hours}h ${minutes}m';
    return '${minutes}m';
  }

  String get formattedActualFocusTime {
    final hours = actualFocusTimeSec ~/ 3600;
    final minutes = (actualFocusTimeSec % 3600) ~/ 60;
    if (hours > 0) return '${hours}h ${minutes}m';
    return '${minutes}m';
  }

  bool get isToday {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}

/// Weekly goal summary entity
class WeeklyGoalSummary extends Equatable {
  final DateTime weekStart;
  final List<DailyGoal> dailyGoals;
  final int daysScreenTimeMet;
  final int daysFocusTimeMet;
  final double avgScreenTimeMs;
  final double avgFocusTimeSec;
  final int totalFocusSessions;
  final int totalFocusTimeSec;

  const WeeklyGoalSummary({
    required this.weekStart,
    required this.dailyGoals,
    required this.daysScreenTimeMet,
    required this.daysFocusTimeMet,
    required this.avgScreenTimeMs,
    required this.avgFocusTimeSec,
    required this.totalFocusSessions,
    required this.totalFocusTimeSec,
  });

  @override
  List<Object?> get props => [
    weekStart,
    dailyGoals,
    daysScreenTimeMet,
    daysFocusTimeMet,
    avgScreenTimeMs,
    avgFocusTimeSec,
    totalFocusSessions,
    totalFocusTimeSec,
  ];
}