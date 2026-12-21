import 'package:drift/drift.dart';
import 'package:study_mode/src/data/database/drift_connection.dart';

part 'app_database.g.dart';

/// Focus Sessions table
@DataClassName('FocusSessionRow')
class FocusSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get startTime => integer()(); // Unix timestamp in milliseconds
  IntColumn get endTime => integer().nullable()(); // Unix timestamp in milliseconds
  IntColumn get plannedDuration => integer()(); // in seconds
  IntColumn get actualDuration => integer()(); // in seconds
  TextColumn get blockedApps => text()(); // JSON array of package names
  TextColumn get status => text()(); // Enum: planned, active, paused, completed, cancelled, failed
  TextColumn get mode => text()(); // Enum: focus, shortBreak, longBreak, custom
  BoolColumn get isStrictMode => boolean()();
  BoolColumn get allowPause => boolean()();
  IntColumn get pausedAt => integer().nullable()(); // Unix timestamp in milliseconds
  IntColumn get pausedDuration => integer().nullable()(); // in seconds

  @override
  Set<Column> get primaryKey => {id};
}

/// Selected Apps table (apps selected for blocking)
@DataClassName('SelectedAppRow')
class SelectedApps extends Table {
  TextColumn get packageName => text()();
  TextColumn get appName => text()();
  TextColumn get iconPath => text().nullable()();
  IntColumn get selectedAt => integer()(); // Unix timestamp in milliseconds
  BoolColumn get isBlocked => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {packageName};
}

/// Saved App Groups table
@DataClassName('SavedAppGroupRow')
class SavedAppGroups extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get packageNames => text()(); // JSON array of package names
  IntColumn get createdAt => integer()(); // Unix timestamp in milliseconds
  IntColumn get updatedAt => integer()(); // Unix timestamp in milliseconds
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// User Settings table (single row)
@DataClassName('UserSettingsRow')
class UserSettingsTable extends Table {
  // Focus settings
  IntColumn get defaultFocusDuration => integer().withDefault(const Constant(25 * 60))();
  TextColumn get customFocusDurations => text().withDefault(const Constant(''))(); // JSON array
  IntColumn get shortBreakDuration => integer().withDefault(const Constant(5 * 60))();
  IntColumn get longBreakDuration => integer().withDefault(const Constant(15 * 60))();
  IntColumn get longBreakInterval => integer().withDefault(const Constant(4))();
  BoolColumn get strictModeDefault => boolean().withDefault(const Constant(false))();
  BoolColumn get allowPause => boolean().withDefault(const Constant(true))();
  BoolColumn get autoStartNextSession => boolean().withDefault(const Constant(false))();

  // Blocking settings
  TextColumn get blockedAppPackages => text().withDefault(const Constant(''))(); // JSON array
  TextColumn get savedGroupIds => text().withDefault(const Constant(''))(); // JSON array
  TextColumn get dailyAppLimits => text().withDefault(const Constant(''))(); // JSON map

  // Goals
  IntColumn get dailyScreenTimeGoal => integer().withDefault(const Constant(8 * 60 * 60 * 1000))(); // milliseconds
  IntColumn get dailyFocusTimeGoal => integer().withDefault(const Constant(4 * 60 * 60))(); // seconds

  // Appearance
  TextColumn get themeMode => text().withDefault(const Constant('system'))(); // light, dark, system

  // Notifications
  BoolColumn get sessionCompletionNotifications => boolean().withDefault(const Constant(true))();
  BoolColumn get breakReminders => boolean().withDefault(const Constant(true))();
  BoolColumn get goalNotifications => boolean().withDefault(const Constant(true))();
  TextColumn get customNotificationSound => text().nullable()();

  // Permissions state (cached)
  BoolColumn get hasUsageAccess => boolean().withDefault(const Constant(false))();
  BoolColumn get hasAccessibilityService => boolean().withDefault(const Constant(false))();
  BoolColumn get hasNotificationPermission => boolean().withDefault(const Constant(false))();
  BoolColumn get hasOverlayPermission => boolean().withDefault(const Constant(false))();

  // First-launch flags
  BoolColumn get hasCompletedOnboarding => boolean().withDefault(const Constant(false))();
  BoolColumn get hasCompletedPermissionSetup => boolean().withDefault(const Constant(false))();

  // Metadata
  IntColumn get schemaVersion => integer().withDefault(const Constant(1))();
  IntColumn get createdAt => integer()(); // Unix timestamp in milliseconds
  IntColumn get updatedAt => integer()(); // Unix timestamp in milliseconds

  @override
  Set<Column> get primaryKey => {}; // Single row table
}

/// Daily Goals table
@DataClassName('DailyGoalRow')
class DailyGoals extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get date => integer()(); // Unix timestamp in milliseconds (start of day)
  IntColumn get screenTimeGoalMs => integer()();
  IntColumn get focusTimeGoalSec => integer()();
  IntColumn get actualScreenTimeMs => integer().withDefault(const Constant(0))();
  IntColumn get actualFocusTimeSec => integer().withDefault(const Constant(0))();
  BoolColumn get screenTimeExceeded => boolean().withDefault(const Constant(false))();
  BoolColumn get focusTimeMet => boolean().withDefault(const Constant(false))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'UNIQUE(date)',
  ];
}

/// Focus Schedules table
@DataClassName('FocusScheduleRow')
class FocusSchedules extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get startHour => integer()(); // 0-23
  IntColumn get startMinute => integer()(); // 0-59
  IntColumn get endHour => integer()(); // 0-23
  IntColumn get endMinute => integer()(); // 0-59
  IntColumn get duration => integer()(); // in seconds
  TextColumn get daysOfWeek => text()(); // JSON array [1-7] (Monday=1)
  TextColumn get blockedAppPackages => text()(); // JSON array
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  BoolColumn get isStrictMode => boolean().withDefault(const Constant(false))();
  BoolColumn get allowPause => boolean().withDefault(const Constant(true))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Daily Usage Statistics cache table
@DataClassName('DailyUsageCacheRow')
class DailyUsageCache extends Table {
  IntColumn get date => integer()(); // Unix timestamp in milliseconds (start of day)
  IntColumn get totalScreenTime => integer()(); // milliseconds
  IntColumn get totalAppLaunches => integer()();
  TextColumn get appUsageList => text()(); // JSON array
  IntColumn get previousDayScreenTime => integer().nullable()();
  RealColumn get percentageChange => real().nullable()();

  @override
  Set<Column> get primaryKey => {date};
}

/// Converters for complex types
class DateTimeConverter extends TypeConverter<DateTime, int> {
  const DateTimeConverter();

  @override
  DateTime fromSql(int fromDb) => DateTime.fromMillisecondsSinceEpoch(fromDb);

  @override
  int toSql(DateTime value) => value.millisecondsSinceEpoch;
}

/// Database class
@DriftDatabase(
  tables: [
    FocusSessions,
    SelectedApps,
    SavedAppGroups,
    UserSettingsTable,
    DailyGoals,
    FocusSchedules,
    DailyUsageCache,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        // Insert default settings
        await into(userSettingsTable).insert(
          UserSettingsTableCompanion.insert(
            createdAt: DateTime.now().millisecondsSinceEpoch,
            updatedAt: DateTime.now().millisecondsSinceEpoch,
          ),
        );
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await m.addColumn(
            userSettingsTable,
            userSettingsTable.hasCompletedOnboarding,
          );
          await m.addColumn(
            userSettingsTable,
            userSettingsTable.hasCompletedPermissionSetup,
          );
        }
      },
    );
  }
}