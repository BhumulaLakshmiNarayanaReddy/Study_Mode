import 'package:equatable/equatable.dart';

/// Theme mode enum
enum ThemeMode { light, dark, system }

/// Daily app limit entity
class DailyAppLimit extends Equatable {
  final String packageName;
  final int dailyLimitMs;
  final bool isEnabled;
  final DateTime createdAt;

  const DailyAppLimit({
    required this.packageName,
    required this.dailyLimitMs,
    required this.isEnabled,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [packageName, dailyLimitMs, isEnabled, createdAt];
}

/// User settings entity
class UserSettings extends Equatable {
  // Focus settings
  final int defaultFocusDuration;
  final List<int> customFocusDurations;
  final int shortBreakDuration;
  final int longBreakDuration;
  final int longBreakInterval;
  final bool strictModeDefault;
  final bool allowPause;
  final bool autoStartNextSession;

  // Blocking settings
  final List<String> blockedAppPackages;
  final List<int> savedGroupIds;
  final Map<String, DailyAppLimit> dailyAppLimits;

  // Goals
  final int dailyScreenTimeGoal;
  final int dailyFocusTimeGoal;

  // Appearance
  final ThemeMode themeMode;

  // Notifications
  final bool sessionCompletionNotifications;
  final bool breakReminders;
  final bool goalNotifications;
  final String? customNotificationSound;

  // Permissions state (cached)
  final bool hasUsageAccess;
  final bool hasAccessibilityService;
  final bool hasNotificationPermission;
  final bool hasOverlayPermission;

  // First-launch flags
  final bool hasCompletedOnboarding;
  final bool hasCompletedPermissionSetup;

  // Metadata
  final int schemaVersion;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserSettings({
    this.defaultFocusDuration = 25 * 60,
    this.customFocusDurations = const [],
    this.shortBreakDuration = 5 * 60,
    this.longBreakDuration = 15 * 60,
    this.longBreakInterval = 4,
    this.strictModeDefault = false,
    this.allowPause = true,
    this.autoStartNextSession = false,
    this.blockedAppPackages = const [],
    this.savedGroupIds = const [],
    this.dailyAppLimits = const {},
    this.dailyScreenTimeGoal = 8 * 60 * 60 * 1000,
    this.dailyFocusTimeGoal = 4 * 60 * 60,
    this.themeMode = ThemeMode.system,
    this.sessionCompletionNotifications = true,
    this.breakReminders = true,
    this.goalNotifications = true,
    this.customNotificationSound,
    this.hasUsageAccess = false,
    this.hasAccessibilityService = false,
    this.hasNotificationPermission = false,
    this.hasOverlayPermission = false,
    this.hasCompletedOnboarding = false,
    this.hasCompletedPermissionSetup = false,
    this.schemaVersion = 1,
    required this.createdAt,
    required this.updatedAt,
  });

  UserSettings copyWith({
    int? defaultFocusDuration,
    List<int>? customFocusDurations,
    int? shortBreakDuration,
    int? longBreakDuration,
    int? longBreakInterval,
    bool? strictModeDefault,
    bool? allowPause,
    bool? autoStartNextSession,
    List<String>? blockedAppPackages,
    List<int>? savedGroupIds,
    Map<String, DailyAppLimit>? dailyAppLimits,
    int? dailyScreenTimeGoal,
    int? dailyFocusTimeGoal,
    ThemeMode? themeMode,
    bool? sessionCompletionNotifications,
    bool? breakReminders,
    bool? goalNotifications,
    String? customNotificationSound,
    bool? hasUsageAccess,
    bool? hasAccessibilityService,
    bool? hasNotificationPermission,
    bool? hasOverlayPermission,
    bool? hasCompletedOnboarding,
    bool? hasCompletedPermissionSetup,
    int? schemaVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserSettings(
      defaultFocusDuration: defaultFocusDuration ?? this.defaultFocusDuration,
      customFocusDurations: customFocusDurations ?? this.customFocusDurations,
      shortBreakDuration: shortBreakDuration ?? this.shortBreakDuration,
      longBreakDuration: longBreakDuration ?? this.longBreakDuration,
      longBreakInterval: longBreakInterval ?? this.longBreakInterval,
      strictModeDefault: strictModeDefault ?? this.strictModeDefault,
      allowPause: allowPause ?? this.allowPause,
      autoStartNextSession: autoStartNextSession ?? this.autoStartNextSession,
      blockedAppPackages: blockedAppPackages ?? this.blockedAppPackages,
      savedGroupIds: savedGroupIds ?? this.savedGroupIds,
      dailyAppLimits: dailyAppLimits ?? this.dailyAppLimits,
      dailyScreenTimeGoal: dailyScreenTimeGoal ?? this.dailyScreenTimeGoal,
      dailyFocusTimeGoal: dailyFocusTimeGoal ?? this.dailyFocusTimeGoal,
      themeMode: themeMode ?? this.themeMode,
      sessionCompletionNotifications: sessionCompletionNotifications ?? this.sessionCompletionNotifications,
      breakReminders: breakReminders ?? this.breakReminders,
      goalNotifications: goalNotifications ?? this.goalNotifications,
      customNotificationSound: customNotificationSound ?? this.customNotificationSound,
      hasUsageAccess: hasUsageAccess ?? this.hasUsageAccess,
      hasAccessibilityService: hasAccessibilityService ?? this.hasAccessibilityService,
      hasNotificationPermission: hasNotificationPermission ?? this.hasNotificationPermission,
      hasOverlayPermission: hasOverlayPermission ?? this.hasOverlayPermission,
      hasCompletedOnboarding: hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      hasCompletedPermissionSetup: hasCompletedPermissionSetup ?? this.hasCompletedPermissionSetup,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    defaultFocusDuration,
    customFocusDurations,
    shortBreakDuration,
    longBreakDuration,
    longBreakInterval,
    strictModeDefault,
    allowPause,
    autoStartNextSession,
    blockedAppPackages,
    savedGroupIds,
    dailyAppLimits,
    dailyScreenTimeGoal,
    dailyFocusTimeGoal,
    themeMode,
    sessionCompletionNotifications,
    breakReminders,
    goalNotifications,
    customNotificationSound,
    hasUsageAccess,
    hasAccessibilityService,
    hasNotificationPermission,
    hasOverlayPermission,
    schemaVersion,
    createdAt,
    updatedAt,
  ];

  List<int> get allFocusDurations {
    final durations = <int>[defaultFocusDuration, ...customFocusDurations];
    durations.sort();
    return durations.toSet().toList();
  }

  bool get hasCustomFocusDurations => customFocusDurations.isNotEmpty;

  Duration get defaultFocusDurationDuration => Duration(seconds: defaultFocusDuration);
  Duration get shortBreakDurationDuration => Duration(seconds: shortBreakDuration);
  Duration get longBreakDurationDuration => Duration(seconds: longBreakDuration);

  String get formattedDailyScreenTimeGoal {
    final hours = dailyScreenTimeGoal ~/ (1000 * 60 * 60);
    final minutes = (dailyScreenTimeGoal % (1000 * 60 * 60)) ~/ (1000 * 60);
    if (hours > 0) return '${hours}h ${minutes}m';
    return '${minutes}m';
  }

  String get formattedDailyFocusTimeGoal {
    final hours = dailyFocusTimeGoal ~/ 3600;
    final minutes = (dailyFocusTimeGoal % 3600) ~/ 60;
    if (hours > 0) return '${hours}h ${minutes}m';
    return '${minutes}m';
  }
}