import 'package:study_mode/src/domain/entities/app_info.dart';

abstract class AppRepository {
  // Installed apps
  Future<List<AppInfo>> getInstalledApps({bool includeSystemApps = false});
  Future<List<AppInfo>> getLaunchableApps();
  Future<AppInfo?> getAppInfo(String packageName);
  Future<List<AppInfo>> searchApps(String query);

  // Selected apps (for blocking)
  Future<List<SelectedApp>> getSelectedApps();
  Future<SelectedApp> addSelectedApp(SelectedApp app);
  Future<void> removeSelectedApp(String packageName);
  Future<void> clearSelectedApps();
  Future<void> updateSelectedApps(List<SelectedApp> apps);
  Future<void> setAppBlocked(String packageName, bool blocked);

  // Saved app groups
  Future<List<SavedAppGroup>> getSavedGroups();
  Future<SavedAppGroup> saveGroup(SavedAppGroup group);
  Future<void> deleteGroup(int id);
  Future<SavedAppGroup?> getGroup(int id);
  Future<SavedAppGroup> updateGroup(SavedAppGroup group);
  Future<void> setDefaultGroup(int id);
  Future<SavedAppGroup?> getDefaultGroup();
}