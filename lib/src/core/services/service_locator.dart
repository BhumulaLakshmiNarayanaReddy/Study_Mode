import 'package:riverpod/riverpod.dart';
import 'package:study_mode/src/data/database/app_database.dart';
import 'package:study_mode/src/domain/entities/usage_stats.dart';
import 'package:study_mode/src/domain/entities/user_settings.dart';
import 'package:study_mode/src/domain/repositories/focus_repository.dart';
import 'package:study_mode/src/domain/repositories/app_repository.dart';
import 'package:study_mode/src/domain/repositories/usage_repository.dart';
import 'package:study_mode/src/domain/repositories/settings_repository.dart';
import 'package:study_mode/src/domain/usecases/focus_usecases.dart';
import 'package:study_mode/src/domain/usecases/app_usecases.dart';
import 'package:study_mode/src/domain/usecases/usage_usecases.dart';
import 'package:study_mode/src/domain/usecases/settings_usecases.dart';
import 'package:study_mode/src/data/repositories/drift_focus_repository.dart';
import 'package:study_mode/src/data/repositories/drift_app_repository.dart';
import 'package:study_mode/src/data/repositories/drift_settings_repository.dart';

/// Drift database provider (singleton)
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Repository providers (Drift-backed, persistent across restarts)
final focusRepositoryProvider = Provider<FocusRepository>((ref) {
  return DriftFocusRepository(ref.watch(appDatabaseProvider));
});

final appRepositoryProvider = Provider<AppRepository>((ref) {
  return DriftAppRepository(ref.watch(appDatabaseProvider));
});

final usageRepositoryProvider = Provider<UsageRepository>((ref) {
  return DriftUsageRepository(ref.watch(appDatabaseProvider));
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return DriftSettingsRepository(ref.watch(appDatabaseProvider));
});

/// Use case providers
final startFocusSessionProvider = Provider<StartFocusSession>((ref) {
  return StartFocusSession(ref.watch(focusRepositoryProvider));
});

final endFocusSessionProvider = Provider<EndFocusSession>((ref) {
  return EndFocusSession(ref.watch(focusRepositoryProvider));
});

final pauseFocusSessionProvider = Provider<PauseFocusSession>((ref) {
  return PauseFocusSession(ref.watch(focusRepositoryProvider));
});

final resumeFocusSessionProvider = Provider<ResumeFocusSession>((ref) {
  return ResumeFocusSession(ref.watch(focusRepositoryProvider));
});

final getFocusStatisticsProvider = Provider<GetFocusStatistics>((ref) {
  return GetFocusStatistics(ref.watch(focusRepositoryProvider));
});

final getActiveSessionProvider = Provider<GetActiveSession>((ref) {
  return GetActiveSession(ref.watch(focusRepositoryProvider));
});

final getRecentSessionsProvider = Provider<GetRecentSessions>((ref) {
  return GetRecentSessions(ref.watch(focusRepositoryProvider));
});

final getInstalledAppsProvider = Provider<GetInstalledApps>((ref) {
  return GetInstalledApps(ref.watch(appRepositoryProvider));
});

final getLaunchableAppsProvider = Provider<GetLaunchableApps>((ref) {
  return GetLaunchableApps(ref.watch(appRepositoryProvider));
});

final searchAppsProvider = Provider<SearchApps>((ref) {
  return SearchApps(ref.watch(appRepositoryProvider));
});

final getSelectedAppsProvider = Provider<GetSelectedApps>((ref) {
  return GetSelectedApps(ref.watch(appRepositoryProvider));
});

final addSelectedAppProvider = Provider<AddSelectedApp>((ref) {
  return AddSelectedApp(ref.watch(appRepositoryProvider));
});

final removeSelectedAppProvider = Provider<RemoveSelectedApp>((ref) {
  return RemoveSelectedApp(ref.watch(appRepositoryProvider));
});

final clearSelectedAppsProvider = Provider<ClearSelectedApps>((ref) {
  return ClearSelectedApps(ref.watch(appRepositoryProvider));
});

final updateSelectedAppsProvider = Provider<UpdateSelectedApps>((ref) {
  return UpdateSelectedApps(ref.watch(appRepositoryProvider));
});

final toggleAppBlockedProvider = Provider<ToggleAppBlocked>((ref) {
  return ToggleAppBlocked(ref.watch(appRepositoryProvider));
});

final getSavedAppGroupsProvider = Provider<GetSavedAppGroups>((ref) {
  return GetSavedAppGroups(ref.watch(appRepositoryProvider));
});

final saveAppGroupProvider = Provider<SaveAppGroup>((ref) {
  return SaveAppGroup(ref.watch(appRepositoryProvider));
});

final deleteAppGroupProvider = Provider<DeleteAppGroup>((ref) {
  return DeleteAppGroup(ref.watch(appRepositoryProvider));
});

final getDefaultAppGroupProvider = Provider<GetDefaultAppGroup>((ref) {
  return GetDefaultAppGroup(ref.watch(appRepositoryProvider));
});

final setDefaultAppGroupProvider = Provider<SetDefaultAppGroup>((ref) {
  return SetDefaultAppGroup(ref.watch(appRepositoryProvider));
});

final applyAppGroupProvider = Provider<ApplyAppGroup>((ref) {
  return ApplyAppGroup(ref.watch(appRepositoryProvider));
});

final getTodayUsageProvider = Provider<GetTodayUsage>((ref) {
  return GetTodayUsage(ref.watch(usageRepositoryProvider));
});

final getUsageForDateProvider = Provider<GetUsageForDate>((ref) {
  return GetUsageForDate(ref.watch(usageRepositoryProvider));
});

final getUsageRangeProvider = Provider<GetUsageRange>((ref) {
  return GetUsageRange(ref.watch(usageRepositoryProvider));
});

final getLastNDaysUsageProvider = Provider<GetLastNDaysUsage>((ref) {
  return GetLastNDaysUsage(ref.watch(usageRepositoryProvider));
});

final getHourlyUsageProvider = Provider<GetHourlyUsage>((ref) {
  return GetHourlyUsage(ref.watch(usageRepositoryProvider));
});

final getWeeklyUsageProvider = Provider<GetWeeklyUsage>((ref) {
  return GetWeeklyUsage(ref.watch(usageRepositoryProvider));
});

final getTopAppsProvider = Provider<GetTopApps>((ref) {
  return GetTopApps(ref.watch(usageRepositoryProvider));
});

final checkUsageAccessProvider = Provider<CheckUsageAccess>((ref) {
  return CheckUsageAccess(ref.watch(usageRepositoryProvider));
});

final requestUsageAccessProvider = Provider<RequestUsageAccess>((ref) {
  return RequestUsageAccess(ref.watch(usageRepositoryProvider));
});

final isUsageAccessGrantedProvider = Provider<IsUsageAccessGranted>((ref) {
  return IsUsageAccessGranted(ref.watch(usageRepositoryProvider));
});

final getUserSettingsProvider = Provider<GetUserSettings>((ref) {
  return GetUserSettings(ref.watch(settingsRepositoryProvider));
});

final updateUserSettingsProvider = Provider<UpdateUserSettings>((ref) {
  return UpdateUserSettings(ref.watch(settingsRepositoryProvider));
});

final resetUserSettingsProvider = Provider<ResetUserSettings>((ref) {
  return ResetUserSettings(ref.watch(settingsRepositoryProvider));
});

final getOrCreateDailyGoalProvider = Provider<GetOrCreateDailyGoal>((ref) {
  return GetOrCreateDailyGoal(ref.watch(settingsRepositoryProvider));
});

final updateDailyGoalProvider = Provider<UpdateDailyGoal>((ref) {
  return UpdateDailyGoal(ref.watch(settingsRepositoryProvider));
});

final getDailyGoalsRangeProvider = Provider<GetDailyGoalsRange>((ref) {
  return GetDailyGoalsRange(ref.watch(settingsRepositoryProvider));
});

final getWeeklyGoalSummaryProvider = Provider<GetWeeklyGoalSummary>((ref) {
  return GetWeeklyGoalSummary(ref.watch(settingsRepositoryProvider));
});

final getSchedulesProvider = Provider<GetSchedules>((ref) {
  return GetSchedules(ref.watch(settingsRepositoryProvider));
});

final saveScheduleProvider = Provider<SaveSchedule>((ref) {
  return SaveSchedule(ref.watch(settingsRepositoryProvider));
});

final deleteScheduleProvider = Provider<DeleteSchedule>((ref) {
  return DeleteSchedule(ref.watch(settingsRepositoryProvider));
});

final getScheduleProvider = Provider<GetSchedule>((ref) {
  return GetSchedule(ref.watch(settingsRepositoryProvider));
});

final updateScheduleProvider = Provider<UpdateSchedule>((ref) {
  return UpdateSchedule(ref.watch(settingsRepositoryProvider));
});

final getEnabledSchedulesProvider = Provider<GetEnabledSchedules>((ref) {
  return GetEnabledSchedules(ref.watch(settingsRepositoryProvider));
});

final getSchedulesForDayProvider = Provider<GetSchedulesForDay>((ref) {
  return GetSchedulesForDay(ref.watch(settingsRepositoryProvider));
});

/// Live async data providers for usage & permissions
final usageAccessStatusProvider = FutureProvider<bool>((ref) async {
  return ref.watch(usageRepositoryProvider).hasUsageAccess();
});

final todayUsageDataProvider = FutureProvider<DailyUsageSummary?>((ref) async {
  return ref.watch(usageRepositoryProvider).getUsageForDate(DateTime.now());
});

final yesterdayUsageDataProvider = FutureProvider<DailyUsageSummary?>((ref) async {
  final yesterday = DateTime.now().subtract(const Duration(days: 1));
  return ref.watch(usageRepositoryProvider).getUsageForDate(yesterday);
});

final last7DaysUsageDataProvider = FutureProvider<List<DailyUsageSummary>>((ref) async {
  return ref.watch(usageRepositoryProvider).getLastNDays(7);
});

final userSettingsDataProvider = FutureProvider<UserSettings>((ref) async {
  return ref.watch(settingsRepositoryProvider).getSettings();
});