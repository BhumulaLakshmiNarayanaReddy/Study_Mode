import 'package:equatable/equatable.dart';

/// Time of day entity (domain-specific, to avoid collision with Flutter's TimeOfDay)
class ScheduleTimeOfDay extends Equatable {
  final int hour;
  final int minute;

  const ScheduleTimeOfDay({
    required this.hour,
    required this.minute,
  });

  @override
  List<Object?> get props => [hour, minute];

  int get hourOfPeriod => hour % 12;
  bool get isAm => hour < 12;

  String get formatted {
    final h = hourOfPeriod == 0 ? 12 : hourOfPeriod;
    final m = minute.toString().padLeft(2, '0');
    final p = isAm ? 'AM' : 'PM';
    return '$h:$m $p';
  }

  String get formatted24 {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  int get totalMinutes => hour * 60 + minute;

  DateTime toDateTime(DateTime date) {
    return DateTime(date.year, date.month, date.day, hour, minute);
  }
}

/// Focus schedule entity
class FocusSchedule extends Equatable {
  final int id;
  final String name;
  final ScheduleTimeOfDay startTime;
  final ScheduleTimeOfDay endTime;
  final int duration;
  final List<int> daysOfWeek;
  final List<String> blockedAppPackages;
  final bool isEnabled;
  final bool isStrictMode;
  final bool allowPause;
  final DateTime createdAt;
  final DateTime updatedAt;

  const FocusSchedule({
    required this.id,
    required this.name,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.daysOfWeek,
    required this.blockedAppPackages,
    required this.isEnabled,
    required this.isStrictMode,
    required this.allowPause,
    required this.createdAt,
    required this.updatedAt,
  });

  FocusSchedule copyWith({
    int? id,
    String? name,
    ScheduleTimeOfDay? startTime,
    ScheduleTimeOfDay? endTime,
    int? duration,
    List<int>? daysOfWeek,
    List<String>? blockedAppPackages,
    bool? isEnabled,
    bool? isStrictMode,
    bool? allowPause,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FocusSchedule(
      id: id ?? this.id,
      name: name ?? this.name,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      duration: duration ?? this.duration,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek,
      blockedAppPackages: blockedAppPackages ?? this.blockedAppPackages,
      isEnabled: isEnabled ?? this.isEnabled,
      isStrictMode: isStrictMode ?? this.isStrictMode,
      allowPause: allowPause ?? this.allowPause,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    startTime,
    endTime,
    duration,
    daysOfWeek,
    blockedAppPackages,
    isEnabled,
    isStrictMode,
    allowPause,
    createdAt,
    updatedAt,
  ];

  bool get isActiveToday {
    final now = DateTime.now();
    final weekday = now.weekday;
    return isEnabled && daysOfWeek.contains(weekday);
  }

  bool get isActiveNow {
    if (!isActiveToday) return false;
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day, startTime.hour, startTime.minute);
    final end = DateTime(now.year, now.month, now.day, endTime.hour, endTime.minute);
    return now.isAfter(start) && now.isBefore(end);
  }

  String get formattedTimeRange {
    return '${startTime.formatted} - ${endTime.formatted}';
  }

  String get formattedDays {
    const dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return daysOfWeek.map((d) => dayNames[d - 1]).join(', ');
  }
}