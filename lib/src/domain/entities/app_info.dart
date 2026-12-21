import 'package:equatable/equatable.dart';

/// App info entity
class AppInfo extends Equatable {
  final String packageName;
  final String appName;
  final String? iconPath;
  final bool isSystemApp;
  final bool isLaunchable;
  final int? uid;

  const AppInfo({
    required this.packageName,
    required this.appName,
    this.iconPath,
    required this.isSystemApp,
    required this.isLaunchable,
    this.uid,
  });

  @override
  List<Object?> get props => [packageName, appName, iconPath, isSystemApp, isLaunchable, uid];

  String get displayName => appName.isNotEmpty ? appName : packageName;

  bool get isEssentialSystemApp {
    const essentialPackages = {
      'android',
      'com.android.systemui',
      'com.android.settings',
      'com.android.phone',
      'com.android.dialer',
      'com.android.contacts',
      'com.android.mms',
      'com.google.android.gms',
      'com.android.vending',
    };
    return essentialPackages.contains(packageName) ||
        packageName.startsWith('android.') ||
        packageName.startsWith('com.android.system');
  }
}

/// Selected app entity
class SelectedApp extends Equatable {
  final String packageName;
  final String appName;
  final String? iconPath;
  final DateTime selectedAt;
  final bool isBlocked;

  const SelectedApp({
    required this.packageName,
    required this.appName,
    this.iconPath,
    required this.selectedAt,
    required this.isBlocked,
  });

  SelectedApp copyWith({
    String? packageName,
    String? appName,
    String? iconPath,
    DateTime? selectedAt,
    bool? isBlocked,
  }) {
    return SelectedApp(
      packageName: packageName ?? this.packageName,
      appName: appName ?? this.appName,
      iconPath: iconPath ?? this.iconPath,
      selectedAt: selectedAt ?? this.selectedAt,
      isBlocked: isBlocked ?? this.isBlocked,
    );
  }

  @override
  List<Object?> get props => [packageName, appName, iconPath, selectedAt, isBlocked];

  String get displayName => appName.isNotEmpty ? appName : packageName;
}

/// Saved app group entity
class SavedAppGroup extends Equatable {
  final int id;
  final String name;
  final List<String> packageNames;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDefault;

  const SavedAppGroup({
    required this.id,
    required this.name,
    required this.packageNames,
    required this.createdAt,
    required this.updatedAt,
    required this.isDefault,
  });

  SavedAppGroup copyWith({
    int? id,
    String? name,
    List<String>? packageNames,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDefault,
  }) {
    return SavedAppGroup(
      id: id ?? this.id,
      name: name ?? this.name,
      packageNames: packageNames ?? this.packageNames,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  @override
  List<Object?> get props => [id, name, packageNames, createdAt, updatedAt, isDefault];
}