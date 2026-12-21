import 'package:equatable/equatable.dart';

/// Session status enum
enum SessionStatusType { planned, active, paused, completed, cancelled, failed }

class SessionStatus extends Equatable {
  final SessionStatusType type;
  final String? reason;

  const SessionStatus({
    required this.type,
    this.reason,
  });

  const SessionStatus.planned() : this(type: SessionStatusType.planned, reason: null);
  const SessionStatus.active() : this(type: SessionStatusType.active, reason: null);
  const SessionStatus.paused() : this(type: SessionStatusType.paused, reason: null);
  const SessionStatus.completed() : this(type: SessionStatusType.completed, reason: null);
  const SessionStatus.cancelled() : this(type: SessionStatusType.cancelled, reason: null);
  const SessionStatus.failed(String reason) : this(type: SessionStatusType.failed, reason: reason);

  @override
  List<Object?> get props => [type, reason];

  @override
  String toString() {
    switch (type) {
      case SessionStatusType.planned:
        return 'SessionStatus.planned';
      case SessionStatusType.active:
        return 'SessionStatus.active';
      case SessionStatusType.paused:
        return 'SessionStatus.paused';
      case SessionStatusType.completed:
        return 'SessionStatus.completed';
      case SessionStatusType.cancelled:
        return 'SessionStatus.cancelled';
      case SessionStatusType.failed:
        return 'SessionStatus.failed($reason)';
    }
  }

  /// Map this status to a DB string value (canonical short form)
  T map<T>({
    required T Function() planned,
    required T Function() active,
    required T Function() paused,
    required T Function() completed,
    required T Function() cancelled,
    required T Function(SessionStatus) failed,
  }) {
    switch (type) {
      case SessionStatusType.planned:
        return planned();
      case SessionStatusType.active:
        return active();
      case SessionStatusType.paused:
        return paused();
      case SessionStatusType.completed:
        return completed();
      case SessionStatusType.cancelled:
        return cancelled();
      case SessionStatusType.failed:
        return failed(this);
    }
  }
}

/// Focus mode enum
enum FocusModeType { focus, shortBreak, longBreak, custom }

class FocusMode extends Equatable {
  final FocusModeType type;
  final String? label;

  const FocusMode({
    required this.type,
    this.label,
  });

  const FocusMode.focus() : this(type: FocusModeType.focus, label: null);
  const FocusMode.shortBreak() : this(type: FocusModeType.shortBreak, label: null);
  const FocusMode.longBreak() : this(type: FocusModeType.longBreak, label: null);
  const FocusMode.custom(String label) : this(type: FocusModeType.custom, label: label);

  @override
  List<Object?> get props => [type, label];

  @override
  String toString() {
    switch (type) {
      case FocusModeType.focus:
        return 'FocusMode.focus';
      case FocusModeType.shortBreak:
        return 'FocusMode.shortBreak';
      case FocusModeType.longBreak:
        return 'FocusMode.longBreak';
      case FocusModeType.custom:
        return 'FocusMode.custom($label)';
    }
  }

  T map<T>({
    required T Function() focus,
    required T Function() shortBreak,
    required T Function() longBreak,
    required T Function(String) custom,
  }) {
    switch (type) {
      case FocusModeType.focus:
        return focus();
      case FocusModeType.shortBreak:
        return shortBreak();
      case FocusModeType.longBreak:
        return longBreak();
      case FocusModeType.custom:
        return custom(label ?? '');
    }
  }
}

/// Focus session entity
class FocusSession extends Equatable {
  final int id;
  final DateTime startTime;
  final DateTime? endTime;
  final int plannedDuration;
  final int actualDuration;
  final List<String> blockedApps;
  final SessionStatus status;
  final FocusMode mode;
  final bool isStrictMode;
  final bool allowPause;
  final DateTime? pausedAt;
  final int? pausedDuration;

  const FocusSession({
    required this.id,
    required this.startTime,
    this.endTime,
    required this.plannedDuration,
    required this.actualDuration,
    required this.blockedApps,
    required this.status,
    required this.mode,
    required this.isStrictMode,
    required this.allowPause,
    this.pausedAt,
    this.pausedDuration,
  });

  FocusSession copyWith({
    int? id,
    DateTime? startTime,
    DateTime? endTime,
    int? plannedDuration,
    int? actualDuration,
    List<String>? blockedApps,
    SessionStatus? status,
    FocusMode? mode,
    bool? isStrictMode,
    bool? allowPause,
    DateTime? pausedAt,
    int? pausedDuration,
  }) {
    return FocusSession(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      plannedDuration: plannedDuration ?? this.plannedDuration,
      actualDuration: actualDuration ?? this.actualDuration,
      blockedApps: blockedApps ?? this.blockedApps,
      status: status ?? this.status,
      mode: mode ?? this.mode,
      isStrictMode: isStrictMode ?? this.isStrictMode,
      allowPause: allowPause ?? this.allowPause,
      pausedAt: pausedAt ?? this.pausedAt,
      pausedDuration: pausedDuration ?? this.pausedDuration,
    );
  }

  bool get isActive => status.type == SessionStatusType.active;
  bool get isPaused => status.type == SessionStatusType.paused;
  bool get isCompleted => status.type == SessionStatusType.completed;
  bool get isCancelled => status.type == SessionStatusType.cancelled;
  bool get isFinished => isCompleted || isCancelled;

  int get remainingSeconds {
    if (isActive) {
      final elapsed = DateTime.now().difference(startTime).inSeconds;
      final totalPaused = pausedDuration ?? 0;
      final effectiveElapsed = elapsed - totalPaused;
      return (plannedDuration - effectiveElapsed).clamp(0, plannedDuration);
    }
    if (isPaused) {
      return plannedDuration - (pausedDuration ?? 0);
    }
    return 0;
  }

  double get progress {
    if (plannedDuration == 0) return 0.0;
    final completed = plannedDuration - remainingSeconds;
    return (completed / plannedDuration).clamp(0.0, 1.0);
  }

  String get formattedDuration {
    final hours = plannedDuration ~/ 3600;
    final minutes = (plannedDuration % 3600) ~/ 60;
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  String get formattedActualDuration {
    final hours = actualDuration ~/ 3600;
    final minutes = (actualDuration % 3600) ~/ 60;
    final seconds = actualDuration % 60;
    if (hours > 0) {
      return '${hours}h ${minutes}m ${seconds}s';
    }
    if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    }
    return '${seconds}s';
  }

  @override
  List<Object?> get props => [
    id,
    startTime,
    endTime,
    plannedDuration,
    actualDuration,
    blockedApps,
    status,
    mode,
    isStrictMode,
    allowPause,
    pausedAt,
    pausedDuration,
  ];
}