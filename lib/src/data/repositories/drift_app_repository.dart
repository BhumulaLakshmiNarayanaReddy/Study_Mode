import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:study_mode/src/data/database/app_database.dart';
import 'package:study_mode/src/domain/entities/app_info.dart';
import 'package:study_mode/src/domain/repositories/app_repository.dart';

/// Drift-backed implementation of AppRepository
/// Uses native MethodChannel for installed app discovery,
/// Drift database for selected apps and saved groups.
class DriftAppRepository implements AppRepository {
  final AppDatabase _db;
  static const MethodChannel _channel = MethodChannel('study_mode/native');

  DriftAppRepository(this._db);

  // ============ Installed apps (via native) ============

  @override
  Future<List<AppInfo>> getInstalledApps({bool includeSystemApps = false}) async {
    final apps = await getLaunchableApps();
    if (includeSystemApps) return apps;
    return apps.where((a) => !a.isSystemApp || a.displayName.isNotEmpty).toList();
  }

  @override
  Future<List<AppInfo>> getLaunchableApps() async {
    try {
      final List<dynamic> apps = await _channel.invokeMethod('getLaunchableApps');
      return apps.map((app) => AppInfo(
        packageName: app['packageName'] as String,
        appName: app['appName'] as String,
        iconPath: app['iconPath'] as String?,
        isSystemApp: app['isSystemApp'] as bool? ?? false,
        isLaunchable: true,
        uid: null,
      )).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<AppInfo?> getAppInfo(String packageName) async {
    try {
      final apps = await getLaunchableApps();
      return apps.where((a) => a.packageName == packageName).firstOrNull;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<AppInfo>> searchApps(String query) async {
    final allApps = await getLaunchableApps();
    if (query.trim().isEmpty) return allApps;
    final lower = query.trim().toLowerCase();
    return allApps
        .where((a) => a.appName.toLowerCase().contains(lower))
        .toList();
  }

  // ============ Selected apps (via Drift) ============

  @override
  Future<List<SelectedApp>> getSelectedApps() async {
    final rows = await (_db.select(_db.selectedApps)
          ..orderBy([(t) => OrderingTerm.desc(t.selectedAt)]))
        .get();
    return rows.map(_mapSelectedApp).toList();
  }

Future<void> _syncBlockedPackagesToNative() async {
    try {
      final selected = await getSelectedApps();
      final blockedPackages = selected
          .where((a) => a.isBlocked)
          .map((a) => a.packageName.trim())
          .where((pkg) => pkg.isNotEmpty)
          .toList();
      await _channel.invokeMethod('updateBlockedPackages', {
        'packages': blockedPackages,
      });
    } catch (_) {}
  }

  @override
  Future<SelectedApp> addSelectedApp(SelectedApp app) async {
    await _db.into(_db.selectedApps).insertOnConflictUpdate(
          SelectedAppsCompanion.insert(
            packageName: app.packageName,
            appName: app.appName,
            iconPath: Value(app.iconPath),
            selectedAt: app.selectedAt.millisecondsSinceEpoch,
            isBlocked: Value(app.isBlocked),
          ),
        );
    await _syncBlockedPackagesToNative();
    return app;
  }

  @override
  Future<void> removeSelectedApp(String packageName) async {
    await (_db.delete(_db.selectedApps)
          ..where((t) => t.packageName.equals(packageName)))
        .go();
    await _syncBlockedPackagesToNative();
  }

  @override
  Future<void> clearSelectedApps() async {
    await _db.delete(_db.selectedApps).go();
    await _syncBlockedPackagesToNative();
  }

  @override
  Future<void> updateSelectedApps(List<SelectedApp> apps) async {
    await _db.transaction(() async {
      await _db.delete(_db.selectedApps).go();
      for (final app in apps) {
        await _db.into(_db.selectedApps).insert(
              SelectedAppsCompanion.insert(
                packageName: app.packageName,
                appName: app.appName,
                iconPath: Value(app.iconPath),
                selectedAt: app.selectedAt.millisecondsSinceEpoch,
                isBlocked: Value(app.isBlocked),
              ),
            );
      }
    });
    await _syncBlockedPackagesToNative();
  }

  @override
  Future<void> setAppBlocked(String packageName, bool blocked) async {
    await (_db.update(_db.selectedApps)
          ..where((t) => t.packageName.equals(packageName)))
        .write(SelectedAppsCompanion(isBlocked: Value(blocked)));
    await _syncBlockedPackagesToNative();
  }

  // ============ Saved groups (via Drift) ============

  @override
  Future<List<SavedAppGroup>> getSavedGroups() async {
    final rows = await (_db.select(_db.savedAppGroups)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();
    return rows.map(_mapSavedGroup).toList();
  }

  @override
  Future<SavedAppGroup> saveGroup(SavedAppGroup group) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final id = await _db.into(_db.savedAppGroups).insert(
          SavedAppGroupsCompanion.insert(
            name: group.name,
            packageNames: jsonEncode(group.packageNames),
            createdAt: group.createdAt.millisecondsSinceEpoch,
            updatedAt: now,
            isDefault: Value(group.isDefault),
          ),
        );
    return group.copyWith(id: id, updatedAt: DateTime.now());
  }

  @override
  Future<void> deleteGroup(int id) async {
    await (_db.delete(_db.savedAppGroups)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<SavedAppGroup?> getGroup(int id) async {
    final row = await (_db.select(_db.savedAppGroups)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _mapSavedGroup(row);
  }

  @override
  Future<SavedAppGroup> updateGroup(SavedAppGroup group) async {
    await (_db.update(_db.savedAppGroups)
          ..where((t) => t.id.equals(group.id)))
        .write(SavedAppGroupsCompanion(
          name: Value(group.name),
          packageNames: Value(jsonEncode(group.packageNames)),
          updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
          isDefault: Value(group.isDefault),
        ));
    return group.copyWith(updatedAt: DateTime.now());
  }

  @override
  Future<void> setDefaultGroup(int id) async {
    await _db.transaction(() async {
      await (_db.update(_db.savedAppGroups)
            ..where((t) => t.isDefault.equals(true)))
          .write(SavedAppGroupsCompanion(isDefault: Value(false)));
      await (_db.update(_db.savedAppGroups)
            ..where((t) => t.id.equals(id)))
          .write(SavedAppGroupsCompanion(isDefault: Value(true)));
    });
  }

  @override
  Future<SavedAppGroup?> getDefaultGroup() async {
    final row = await (_db.select(_db.savedAppGroups)
          ..where((t) => t.isDefault.equals(true)))
        .getSingleOrNull();
    if (row == null) return null;
    return _mapSavedGroup(row);
  }

  SelectedApp _mapSelectedApp(SelectedAppRow row) {
    return SelectedApp(
      packageName: row.packageName,
      appName: row.appName,
      iconPath: row.iconPath,
      selectedAt: DateTime.fromMillisecondsSinceEpoch(row.selectedAt),
      isBlocked: row.isBlocked,
    );
  }

  SavedAppGroup _mapSavedGroup(SavedAppGroupRow row) {
    List<String> packages = [];
    try {
      final decoded = jsonDecode(row.packageNames);
      if (decoded is List) {
        packages = decoded.cast<String>();
      }
    } catch (_) {
      packages = row.packageNames.split(',').where((s) => s.isNotEmpty).toList();
    }

    return SavedAppGroup(
      id: row.id,
      name: row.name,
      packageNames: packages,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
      isDefault: row.isDefault,
    );
  }
}