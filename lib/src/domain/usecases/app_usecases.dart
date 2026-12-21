import 'package:study_mode/src/domain/entities/app_info.dart';
import 'package:study_mode/src/domain/repositories/app_repository.dart';

/// Use case for getting installed apps
class GetInstalledApps {
  final AppRepository _repository;

  GetInstalledApps(this._repository);

  Future<List<AppInfo>> call({bool includeSystemApps = false}) async {
    return await _repository.getInstalledApps(includeSystemApps: includeSystemApps);
  }
}

/// Use case for getting launchable apps
class GetLaunchableApps {
  final AppRepository _repository;

  GetLaunchableApps(this._repository);

  Future<List<AppInfo>> call() async {
    return await _repository.getLaunchableApps();
  }
}

/// Use case for searching apps
class SearchApps {
  final AppRepository _repository;

  SearchApps(this._repository);

  Future<List<AppInfo>> call(String query) async {
    if (query.trim().isEmpty) {
      return [];
    }
    return await _repository.searchApps(query.trim());
  }
}

/// Use case for getting selected apps
class GetSelectedApps {
  final AppRepository _repository;

  GetSelectedApps(this._repository);

  Future<List<SelectedApp>> call() async {
    return await _repository.getSelectedApps();
  }
}

/// Use case for adding a selected app
class AddSelectedApp {
  final AppRepository _repository;

  AddSelectedApp(this._repository);

  Future<SelectedApp> call(SelectedApp app) async {
    return await _repository.addSelectedApp(app);
  }
}

/// Use case for removing a selected app
class RemoveSelectedApp {
  final AppRepository _repository;

  RemoveSelectedApp(this._repository);

  Future<void> call(String packageName) async {
    await _repository.removeSelectedApp(packageName);
  }
}

/// Use case for clearing all selected apps
class ClearSelectedApps {
  final AppRepository _repository;

  ClearSelectedApps(this._repository);

  Future<void> call() async {
    await _repository.clearSelectedApps();
  }
}

/// Use case for updating selected apps (bulk)
class UpdateSelectedApps {
  final AppRepository _repository;

  UpdateSelectedApps(this._repository);

  Future<void> call(List<SelectedApp> apps) async {
    await _repository.updateSelectedApps(apps);
  }
}

/// Use case for toggling app blocked state
class ToggleAppBlocked {
  final AppRepository _repository;

  ToggleAppBlocked(this._repository);

  Future<void> call(String packageName, bool blocked) async {
    await _repository.setAppBlocked(packageName, blocked);
  }
}

/// Use case for getting saved app groups
class GetSavedAppGroups {
  final AppRepository _repository;

  GetSavedAppGroups(this._repository);

  Future<List<SavedAppGroup>> call() async {
    return await _repository.getSavedGroups();
  }
}

/// Use case for saving an app group
class SaveAppGroup {
  final AppRepository _repository;

  SaveAppGroup(this._repository);

  Future<SavedAppGroup> call(SavedAppGroup group) async {
    return await _repository.saveGroup(group);
  }
}

/// Use case for deleting an app group
class DeleteAppGroup {
  final AppRepository _repository;

  DeleteAppGroup(this._repository);

  Future<void> call(int id) async {
    await _repository.deleteGroup(id);
  }
}

/// Use case for getting default app group
class GetDefaultAppGroup {
  final AppRepository _repository;

  GetDefaultAppGroup(this._repository);

  Future<SavedAppGroup?> call() async {
    return await _repository.getDefaultGroup();
  }
}

/// Use case for setting default app group
class SetDefaultAppGroup {
  final AppRepository _repository;

  SetDefaultAppGroup(this._repository);

  Future<void> call(int id) async {
    await _repository.setDefaultGroup(id);
  }
}

/// Use case for applying a saved group to selected apps
class ApplyAppGroup {
  final AppRepository _repository;

  ApplyAppGroup(this._repository);

  Future<void> call(SavedAppGroup group) async {
    final selectedApps = group.packageNames.map((pkg) {
      return SelectedApp(
        packageName: pkg,
        appName: pkg, // Will be resolved from installed apps
        iconPath: null,
        selectedAt: DateTime.now(),
        isBlocked: true,
      );
    }).toList();

    await _repository.updateSelectedApps(selectedApps);
  }
}