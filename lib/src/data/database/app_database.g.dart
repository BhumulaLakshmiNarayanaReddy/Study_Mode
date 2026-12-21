// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FocusSessionsTable extends FocusSessions
    with TableInfo<$FocusSessionsTable, FocusSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<int> startTime = GeneratedColumn<int>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<int> endTime = GeneratedColumn<int>(
    'end_time',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plannedDurationMeta = const VerificationMeta(
    'plannedDuration',
  );
  @override
  late final GeneratedColumn<int> plannedDuration = GeneratedColumn<int>(
    'planned_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualDurationMeta = const VerificationMeta(
    'actualDuration',
  );
  @override
  late final GeneratedColumn<int> actualDuration = GeneratedColumn<int>(
    'actual_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blockedAppsMeta = const VerificationMeta(
    'blockedApps',
  );
  @override
  late final GeneratedColumn<String> blockedApps = GeneratedColumn<String>(
    'blocked_apps',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isStrictModeMeta = const VerificationMeta(
    'isStrictMode',
  );
  @override
  late final GeneratedColumn<bool> isStrictMode = GeneratedColumn<bool>(
    'is_strict_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_strict_mode" IN (0, 1))',
    ),
  );
  static const VerificationMeta _allowPauseMeta = const VerificationMeta(
    'allowPause',
  );
  @override
  late final GeneratedColumn<bool> allowPause = GeneratedColumn<bool>(
    'allow_pause',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_pause" IN (0, 1))',
    ),
  );
  static const VerificationMeta _pausedAtMeta = const VerificationMeta(
    'pausedAt',
  );
  @override
  late final GeneratedColumn<int> pausedAt = GeneratedColumn<int>(
    'paused_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pausedDurationMeta = const VerificationMeta(
    'pausedDuration',
  );
  @override
  late final GeneratedColumn<int> pausedDuration = GeneratedColumn<int>(
    'paused_duration',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    }
    if (data.containsKey('planned_duration')) {
      context.handle(
        _plannedDurationMeta,
        plannedDuration.isAcceptableOrUnknown(
          data['planned_duration']!,
          _plannedDurationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedDurationMeta);
    }
    if (data.containsKey('actual_duration')) {
      context.handle(
        _actualDurationMeta,
        actualDuration.isAcceptableOrUnknown(
          data['actual_duration']!,
          _actualDurationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualDurationMeta);
    }
    if (data.containsKey('blocked_apps')) {
      context.handle(
        _blockedAppsMeta,
        blockedApps.isAcceptableOrUnknown(
          data['blocked_apps']!,
          _blockedAppsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_blockedAppsMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('is_strict_mode')) {
      context.handle(
        _isStrictModeMeta,
        isStrictMode.isAcceptableOrUnknown(
          data['is_strict_mode']!,
          _isStrictModeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isStrictModeMeta);
    }
    if (data.containsKey('allow_pause')) {
      context.handle(
        _allowPauseMeta,
        allowPause.isAcceptableOrUnknown(data['allow_pause']!, _allowPauseMeta),
      );
    } else if (isInserting) {
      context.missing(_allowPauseMeta);
    }
    if (data.containsKey('paused_at')) {
      context.handle(
        _pausedAtMeta,
        pausedAt.isAcceptableOrUnknown(data['paused_at']!, _pausedAtMeta),
      );
    }
    if (data.containsKey('paused_duration')) {
      context.handle(
        _pausedDurationMeta,
        pausedDuration.isAcceptableOrUnknown(
          data['paused_duration']!,
          _pausedDurationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusSessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_time'],
      ),
      plannedDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_duration'],
      )!,
      actualDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_duration'],
      )!,
      blockedApps: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blocked_apps'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      isStrictMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_strict_mode'],
      )!,
      allowPause: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_pause'],
      )!,
      pausedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paused_at'],
      ),
      pausedDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paused_duration'],
      ),
    );
  }

  @override
  $FocusSessionsTable createAlias(String alias) {
    return $FocusSessionsTable(attachedDatabase, alias);
  }
}

class FocusSessionRow extends DataClass implements Insertable<FocusSessionRow> {
  final int id;
  final int startTime;
  final int? endTime;
  final int plannedDuration;
  final int actualDuration;
  final String blockedApps;
  final String status;
  final String mode;
  final bool isStrictMode;
  final bool allowPause;
  final int? pausedAt;
  final int? pausedDuration;
  const FocusSessionRow({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_time'] = Variable<int>(startTime);
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<int>(endTime);
    }
    map['planned_duration'] = Variable<int>(plannedDuration);
    map['actual_duration'] = Variable<int>(actualDuration);
    map['blocked_apps'] = Variable<String>(blockedApps);
    map['status'] = Variable<String>(status);
    map['mode'] = Variable<String>(mode);
    map['is_strict_mode'] = Variable<bool>(isStrictMode);
    map['allow_pause'] = Variable<bool>(allowPause);
    if (!nullToAbsent || pausedAt != null) {
      map['paused_at'] = Variable<int>(pausedAt);
    }
    if (!nullToAbsent || pausedDuration != null) {
      map['paused_duration'] = Variable<int>(pausedDuration);
    }
    return map;
  }

  FocusSessionsCompanion toCompanion(bool nullToAbsent) {
    return FocusSessionsCompanion(
      id: Value(id),
      startTime: Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      plannedDuration: Value(plannedDuration),
      actualDuration: Value(actualDuration),
      blockedApps: Value(blockedApps),
      status: Value(status),
      mode: Value(mode),
      isStrictMode: Value(isStrictMode),
      allowPause: Value(allowPause),
      pausedAt: pausedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedAt),
      pausedDuration: pausedDuration == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedDuration),
    );
  }

  factory FocusSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusSessionRow(
      id: serializer.fromJson<int>(json['id']),
      startTime: serializer.fromJson<int>(json['startTime']),
      endTime: serializer.fromJson<int?>(json['endTime']),
      plannedDuration: serializer.fromJson<int>(json['plannedDuration']),
      actualDuration: serializer.fromJson<int>(json['actualDuration']),
      blockedApps: serializer.fromJson<String>(json['blockedApps']),
      status: serializer.fromJson<String>(json['status']),
      mode: serializer.fromJson<String>(json['mode']),
      isStrictMode: serializer.fromJson<bool>(json['isStrictMode']),
      allowPause: serializer.fromJson<bool>(json['allowPause']),
      pausedAt: serializer.fromJson<int?>(json['pausedAt']),
      pausedDuration: serializer.fromJson<int?>(json['pausedDuration']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startTime': serializer.toJson<int>(startTime),
      'endTime': serializer.toJson<int?>(endTime),
      'plannedDuration': serializer.toJson<int>(plannedDuration),
      'actualDuration': serializer.toJson<int>(actualDuration),
      'blockedApps': serializer.toJson<String>(blockedApps),
      'status': serializer.toJson<String>(status),
      'mode': serializer.toJson<String>(mode),
      'isStrictMode': serializer.toJson<bool>(isStrictMode),
      'allowPause': serializer.toJson<bool>(allowPause),
      'pausedAt': serializer.toJson<int?>(pausedAt),
      'pausedDuration': serializer.toJson<int?>(pausedDuration),
    };
  }

  FocusSessionRow copyWith({
    int? id,
    int? startTime,
    Value<int?> endTime = const Value.absent(),
    int? plannedDuration,
    int? actualDuration,
    String? blockedApps,
    String? status,
    String? mode,
    bool? isStrictMode,
    bool? allowPause,
    Value<int?> pausedAt = const Value.absent(),
    Value<int?> pausedDuration = const Value.absent(),
  }) => FocusSessionRow(
    id: id ?? this.id,
    startTime: startTime ?? this.startTime,
    endTime: endTime.present ? endTime.value : this.endTime,
    plannedDuration: plannedDuration ?? this.plannedDuration,
    actualDuration: actualDuration ?? this.actualDuration,
    blockedApps: blockedApps ?? this.blockedApps,
    status: status ?? this.status,
    mode: mode ?? this.mode,
    isStrictMode: isStrictMode ?? this.isStrictMode,
    allowPause: allowPause ?? this.allowPause,
    pausedAt: pausedAt.present ? pausedAt.value : this.pausedAt,
    pausedDuration: pausedDuration.present
        ? pausedDuration.value
        : this.pausedDuration,
  );
  FocusSessionRow copyWithCompanion(FocusSessionsCompanion data) {
    return FocusSessionRow(
      id: data.id.present ? data.id.value : this.id,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      plannedDuration: data.plannedDuration.present
          ? data.plannedDuration.value
          : this.plannedDuration,
      actualDuration: data.actualDuration.present
          ? data.actualDuration.value
          : this.actualDuration,
      blockedApps: data.blockedApps.present
          ? data.blockedApps.value
          : this.blockedApps,
      status: data.status.present ? data.status.value : this.status,
      mode: data.mode.present ? data.mode.value : this.mode,
      isStrictMode: data.isStrictMode.present
          ? data.isStrictMode.value
          : this.isStrictMode,
      allowPause: data.allowPause.present
          ? data.allowPause.value
          : this.allowPause,
      pausedAt: data.pausedAt.present ? data.pausedAt.value : this.pausedAt,
      pausedDuration: data.pausedDuration.present
          ? data.pausedDuration.value
          : this.pausedDuration,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionRow(')
          ..write('id: $id, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('plannedDuration: $plannedDuration, ')
          ..write('actualDuration: $actualDuration, ')
          ..write('blockedApps: $blockedApps, ')
          ..write('status: $status, ')
          ..write('mode: $mode, ')
          ..write('isStrictMode: $isStrictMode, ')
          ..write('allowPause: $allowPause, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('pausedDuration: $pausedDuration')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusSessionRow &&
          other.id == this.id &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.plannedDuration == this.plannedDuration &&
          other.actualDuration == this.actualDuration &&
          other.blockedApps == this.blockedApps &&
          other.status == this.status &&
          other.mode == this.mode &&
          other.isStrictMode == this.isStrictMode &&
          other.allowPause == this.allowPause &&
          other.pausedAt == this.pausedAt &&
          other.pausedDuration == this.pausedDuration);
}

class FocusSessionsCompanion extends UpdateCompanion<FocusSessionRow> {
  final Value<int> id;
  final Value<int> startTime;
  final Value<int?> endTime;
  final Value<int> plannedDuration;
  final Value<int> actualDuration;
  final Value<String> blockedApps;
  final Value<String> status;
  final Value<String> mode;
  final Value<bool> isStrictMode;
  final Value<bool> allowPause;
  final Value<int?> pausedAt;
  final Value<int?> pausedDuration;
  const FocusSessionsCompanion({
    this.id = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.plannedDuration = const Value.absent(),
    this.actualDuration = const Value.absent(),
    this.blockedApps = const Value.absent(),
    this.status = const Value.absent(),
    this.mode = const Value.absent(),
    this.isStrictMode = const Value.absent(),
    this.allowPause = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.pausedDuration = const Value.absent(),
  });
  FocusSessionsCompanion.insert({
    this.id = const Value.absent(),
    required int startTime,
    this.endTime = const Value.absent(),
    required int plannedDuration,
    required int actualDuration,
    required String blockedApps,
    required String status,
    required String mode,
    required bool isStrictMode,
    required bool allowPause,
    this.pausedAt = const Value.absent(),
    this.pausedDuration = const Value.absent(),
  }) : startTime = Value(startTime),
       plannedDuration = Value(plannedDuration),
       actualDuration = Value(actualDuration),
       blockedApps = Value(blockedApps),
       status = Value(status),
       mode = Value(mode),
       isStrictMode = Value(isStrictMode),
       allowPause = Value(allowPause);
  static Insertable<FocusSessionRow> custom({
    Expression<int>? id,
    Expression<int>? startTime,
    Expression<int>? endTime,
    Expression<int>? plannedDuration,
    Expression<int>? actualDuration,
    Expression<String>? blockedApps,
    Expression<String>? status,
    Expression<String>? mode,
    Expression<bool>? isStrictMode,
    Expression<bool>? allowPause,
    Expression<int>? pausedAt,
    Expression<int>? pausedDuration,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (plannedDuration != null) 'planned_duration': plannedDuration,
      if (actualDuration != null) 'actual_duration': actualDuration,
      if (blockedApps != null) 'blocked_apps': blockedApps,
      if (status != null) 'status': status,
      if (mode != null) 'mode': mode,
      if (isStrictMode != null) 'is_strict_mode': isStrictMode,
      if (allowPause != null) 'allow_pause': allowPause,
      if (pausedAt != null) 'paused_at': pausedAt,
      if (pausedDuration != null) 'paused_duration': pausedDuration,
    });
  }

  FocusSessionsCompanion copyWith({
    Value<int>? id,
    Value<int>? startTime,
    Value<int?>? endTime,
    Value<int>? plannedDuration,
    Value<int>? actualDuration,
    Value<String>? blockedApps,
    Value<String>? status,
    Value<String>? mode,
    Value<bool>? isStrictMode,
    Value<bool>? allowPause,
    Value<int?>? pausedAt,
    Value<int?>? pausedDuration,
  }) {
    return FocusSessionsCompanion(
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<int>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<int>(endTime.value);
    }
    if (plannedDuration.present) {
      map['planned_duration'] = Variable<int>(plannedDuration.value);
    }
    if (actualDuration.present) {
      map['actual_duration'] = Variable<int>(actualDuration.value);
    }
    if (blockedApps.present) {
      map['blocked_apps'] = Variable<String>(blockedApps.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (isStrictMode.present) {
      map['is_strict_mode'] = Variable<bool>(isStrictMode.value);
    }
    if (allowPause.present) {
      map['allow_pause'] = Variable<bool>(allowPause.value);
    }
    if (pausedAt.present) {
      map['paused_at'] = Variable<int>(pausedAt.value);
    }
    if (pausedDuration.present) {
      map['paused_duration'] = Variable<int>(pausedDuration.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionsCompanion(')
          ..write('id: $id, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('plannedDuration: $plannedDuration, ')
          ..write('actualDuration: $actualDuration, ')
          ..write('blockedApps: $blockedApps, ')
          ..write('status: $status, ')
          ..write('mode: $mode, ')
          ..write('isStrictMode: $isStrictMode, ')
          ..write('allowPause: $allowPause, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('pausedDuration: $pausedDuration')
          ..write(')'))
        .toString();
  }
}

class $SelectedAppsTable extends SelectedApps
    with TableInfo<$SelectedAppsTable, SelectedAppRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SelectedAppsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appNameMeta = const VerificationMeta(
    'appName',
  );
  @override
  late final GeneratedColumn<String> appName = GeneratedColumn<String>(
    'app_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconPathMeta = const VerificationMeta(
    'iconPath',
  );
  @override
  late final GeneratedColumn<String> iconPath = GeneratedColumn<String>(
    'icon_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _selectedAtMeta = const VerificationMeta(
    'selectedAt',
  );
  @override
  late final GeneratedColumn<int> selectedAt = GeneratedColumn<int>(
    'selected_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isBlockedMeta = const VerificationMeta(
    'isBlocked',
  );
  @override
  late final GeneratedColumn<bool> isBlocked = GeneratedColumn<bool>(
    'is_blocked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_blocked" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    packageName,
    appName,
    iconPath,
    selectedAt,
    isBlocked,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'selected_apps';
  @override
  VerificationContext validateIntegrity(
    Insertable<SelectedAppRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('app_name')) {
      context.handle(
        _appNameMeta,
        appName.isAcceptableOrUnknown(data['app_name']!, _appNameMeta),
      );
    } else if (isInserting) {
      context.missing(_appNameMeta);
    }
    if (data.containsKey('icon_path')) {
      context.handle(
        _iconPathMeta,
        iconPath.isAcceptableOrUnknown(data['icon_path']!, _iconPathMeta),
      );
    }
    if (data.containsKey('selected_at')) {
      context.handle(
        _selectedAtMeta,
        selectedAt.isAcceptableOrUnknown(data['selected_at']!, _selectedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_selectedAtMeta);
    }
    if (data.containsKey('is_blocked')) {
      context.handle(
        _isBlockedMeta,
        isBlocked.isAcceptableOrUnknown(data['is_blocked']!, _isBlockedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {packageName};
  @override
  SelectedAppRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SelectedAppRow(
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      appName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app_name'],
      )!,
      iconPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_path'],
      ),
      selectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_at'],
      )!,
      isBlocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_blocked'],
      )!,
    );
  }

  @override
  $SelectedAppsTable createAlias(String alias) {
    return $SelectedAppsTable(attachedDatabase, alias);
  }
}

class SelectedAppRow extends DataClass implements Insertable<SelectedAppRow> {
  final String packageName;
  final String appName;
  final String? iconPath;
  final int selectedAt;
  final bool isBlocked;
  const SelectedAppRow({
    required this.packageName,
    required this.appName,
    this.iconPath,
    required this.selectedAt,
    required this.isBlocked,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['package_name'] = Variable<String>(packageName);
    map['app_name'] = Variable<String>(appName);
    if (!nullToAbsent || iconPath != null) {
      map['icon_path'] = Variable<String>(iconPath);
    }
    map['selected_at'] = Variable<int>(selectedAt);
    map['is_blocked'] = Variable<bool>(isBlocked);
    return map;
  }

  SelectedAppsCompanion toCompanion(bool nullToAbsent) {
    return SelectedAppsCompanion(
      packageName: Value(packageName),
      appName: Value(appName),
      iconPath: iconPath == null && nullToAbsent
          ? const Value.absent()
          : Value(iconPath),
      selectedAt: Value(selectedAt),
      isBlocked: Value(isBlocked),
    );
  }

  factory SelectedAppRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SelectedAppRow(
      packageName: serializer.fromJson<String>(json['packageName']),
      appName: serializer.fromJson<String>(json['appName']),
      iconPath: serializer.fromJson<String?>(json['iconPath']),
      selectedAt: serializer.fromJson<int>(json['selectedAt']),
      isBlocked: serializer.fromJson<bool>(json['isBlocked']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'packageName': serializer.toJson<String>(packageName),
      'appName': serializer.toJson<String>(appName),
      'iconPath': serializer.toJson<String?>(iconPath),
      'selectedAt': serializer.toJson<int>(selectedAt),
      'isBlocked': serializer.toJson<bool>(isBlocked),
    };
  }

  SelectedAppRow copyWith({
    String? packageName,
    String? appName,
    Value<String?> iconPath = const Value.absent(),
    int? selectedAt,
    bool? isBlocked,
  }) => SelectedAppRow(
    packageName: packageName ?? this.packageName,
    appName: appName ?? this.appName,
    iconPath: iconPath.present ? iconPath.value : this.iconPath,
    selectedAt: selectedAt ?? this.selectedAt,
    isBlocked: isBlocked ?? this.isBlocked,
  );
  SelectedAppRow copyWithCompanion(SelectedAppsCompanion data) {
    return SelectedAppRow(
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      appName: data.appName.present ? data.appName.value : this.appName,
      iconPath: data.iconPath.present ? data.iconPath.value : this.iconPath,
      selectedAt: data.selectedAt.present
          ? data.selectedAt.value
          : this.selectedAt,
      isBlocked: data.isBlocked.present ? data.isBlocked.value : this.isBlocked,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SelectedAppRow(')
          ..write('packageName: $packageName, ')
          ..write('appName: $appName, ')
          ..write('iconPath: $iconPath, ')
          ..write('selectedAt: $selectedAt, ')
          ..write('isBlocked: $isBlocked')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(packageName, appName, iconPath, selectedAt, isBlocked);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SelectedAppRow &&
          other.packageName == this.packageName &&
          other.appName == this.appName &&
          other.iconPath == this.iconPath &&
          other.selectedAt == this.selectedAt &&
          other.isBlocked == this.isBlocked);
}

class SelectedAppsCompanion extends UpdateCompanion<SelectedAppRow> {
  final Value<String> packageName;
  final Value<String> appName;
  final Value<String?> iconPath;
  final Value<int> selectedAt;
  final Value<bool> isBlocked;
  final Value<int> rowid;
  const SelectedAppsCompanion({
    this.packageName = const Value.absent(),
    this.appName = const Value.absent(),
    this.iconPath = const Value.absent(),
    this.selectedAt = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SelectedAppsCompanion.insert({
    required String packageName,
    required String appName,
    this.iconPath = const Value.absent(),
    required int selectedAt,
    this.isBlocked = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : packageName = Value(packageName),
       appName = Value(appName),
       selectedAt = Value(selectedAt);
  static Insertable<SelectedAppRow> custom({
    Expression<String>? packageName,
    Expression<String>? appName,
    Expression<String>? iconPath,
    Expression<int>? selectedAt,
    Expression<bool>? isBlocked,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (packageName != null) 'package_name': packageName,
      if (appName != null) 'app_name': appName,
      if (iconPath != null) 'icon_path': iconPath,
      if (selectedAt != null) 'selected_at': selectedAt,
      if (isBlocked != null) 'is_blocked': isBlocked,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SelectedAppsCompanion copyWith({
    Value<String>? packageName,
    Value<String>? appName,
    Value<String?>? iconPath,
    Value<int>? selectedAt,
    Value<bool>? isBlocked,
    Value<int>? rowid,
  }) {
    return SelectedAppsCompanion(
      packageName: packageName ?? this.packageName,
      appName: appName ?? this.appName,
      iconPath: iconPath ?? this.iconPath,
      selectedAt: selectedAt ?? this.selectedAt,
      isBlocked: isBlocked ?? this.isBlocked,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (appName.present) {
      map['app_name'] = Variable<String>(appName.value);
    }
    if (iconPath.present) {
      map['icon_path'] = Variable<String>(iconPath.value);
    }
    if (selectedAt.present) {
      map['selected_at'] = Variable<int>(selectedAt.value);
    }
    if (isBlocked.present) {
      map['is_blocked'] = Variable<bool>(isBlocked.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SelectedAppsCompanion(')
          ..write('packageName: $packageName, ')
          ..write('appName: $appName, ')
          ..write('iconPath: $iconPath, ')
          ..write('selectedAt: $selectedAt, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavedAppGroupsTable extends SavedAppGroups
    with TableInfo<$SavedAppGroupsTable, SavedAppGroupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedAppGroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageNamesMeta = const VerificationMeta(
    'packageNames',
  );
  @override
  late final GeneratedColumn<String> packageNames = GeneratedColumn<String>(
    'package_names',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    packageNames,
    createdAt,
    updatedAt,
    isDefault,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_app_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedAppGroupRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('package_names')) {
      context.handle(
        _packageNamesMeta,
        packageNames.isAcceptableOrUnknown(
          data['package_names']!,
          _packageNamesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNamesMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedAppGroupRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedAppGroupRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      packageNames: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_names'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
    );
  }

  @override
  $SavedAppGroupsTable createAlias(String alias) {
    return $SavedAppGroupsTable(attachedDatabase, alias);
  }
}

class SavedAppGroupRow extends DataClass
    implements Insertable<SavedAppGroupRow> {
  final int id;
  final String name;
  final String packageNames;
  final int createdAt;
  final int updatedAt;
  final bool isDefault;
  const SavedAppGroupRow({
    required this.id,
    required this.name,
    required this.packageNames,
    required this.createdAt,
    required this.updatedAt,
    required this.isDefault,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['package_names'] = Variable<String>(packageNames);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['is_default'] = Variable<bool>(isDefault);
    return map;
  }

  SavedAppGroupsCompanion toCompanion(bool nullToAbsent) {
    return SavedAppGroupsCompanion(
      id: Value(id),
      name: Value(name),
      packageNames: Value(packageNames),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDefault: Value(isDefault),
    );
  }

  factory SavedAppGroupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedAppGroupRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      packageNames: serializer.fromJson<String>(json['packageNames']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'packageNames': serializer.toJson<String>(packageNames),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'isDefault': serializer.toJson<bool>(isDefault),
    };
  }

  SavedAppGroupRow copyWith({
    int? id,
    String? name,
    String? packageNames,
    int? createdAt,
    int? updatedAt,
    bool? isDefault,
  }) => SavedAppGroupRow(
    id: id ?? this.id,
    name: name ?? this.name,
    packageNames: packageNames ?? this.packageNames,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDefault: isDefault ?? this.isDefault,
  );
  SavedAppGroupRow copyWithCompanion(SavedAppGroupsCompanion data) {
    return SavedAppGroupRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      packageNames: data.packageNames.present
          ? data.packageNames.value
          : this.packageNames,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedAppGroupRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('packageNames: $packageNames, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, packageNames, createdAt, updatedAt, isDefault);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedAppGroupRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.packageNames == this.packageNames &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDefault == this.isDefault);
}

class SavedAppGroupsCompanion extends UpdateCompanion<SavedAppGroupRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> packageNames;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<bool> isDefault;
  const SavedAppGroupsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.packageNames = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDefault = const Value.absent(),
  });
  SavedAppGroupsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String packageNames,
    required int createdAt,
    required int updatedAt,
    this.isDefault = const Value.absent(),
  }) : name = Value(name),
       packageNames = Value(packageNames),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SavedAppGroupRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? packageNames,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<bool>? isDefault,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (packageNames != null) 'package_names': packageNames,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDefault != null) 'is_default': isDefault,
    });
  }

  SavedAppGroupsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? packageNames,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<bool>? isDefault,
  }) {
    return SavedAppGroupsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      packageNames: packageNames ?? this.packageNames,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (packageNames.present) {
      map['package_names'] = Variable<String>(packageNames.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedAppGroupsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('packageNames: $packageNames, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }
}

class $UserSettingsTableTable extends UserSettingsTable
    with TableInfo<$UserSettingsTableTable, UserSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _defaultFocusDurationMeta =
      const VerificationMeta('defaultFocusDuration');
  @override
  late final GeneratedColumn<int> defaultFocusDuration = GeneratedColumn<int>(
    'default_focus_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(25 * 60),
  );
  static const VerificationMeta _customFocusDurationsMeta =
      const VerificationMeta('customFocusDurations');
  @override
  late final GeneratedColumn<String> customFocusDurations =
      GeneratedColumn<String>(
        'custom_focus_durations',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _shortBreakDurationMeta =
      const VerificationMeta('shortBreakDuration');
  @override
  late final GeneratedColumn<int> shortBreakDuration = GeneratedColumn<int>(
    'short_break_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5 * 60),
  );
  static const VerificationMeta _longBreakDurationMeta = const VerificationMeta(
    'longBreakDuration',
  );
  @override
  late final GeneratedColumn<int> longBreakDuration = GeneratedColumn<int>(
    'long_break_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15 * 60),
  );
  static const VerificationMeta _longBreakIntervalMeta = const VerificationMeta(
    'longBreakInterval',
  );
  @override
  late final GeneratedColumn<int> longBreakInterval = GeneratedColumn<int>(
    'long_break_interval',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _strictModeDefaultMeta = const VerificationMeta(
    'strictModeDefault',
  );
  @override
  late final GeneratedColumn<bool> strictModeDefault = GeneratedColumn<bool>(
    'strict_mode_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("strict_mode_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allowPauseMeta = const VerificationMeta(
    'allowPause',
  );
  @override
  late final GeneratedColumn<bool> allowPause = GeneratedColumn<bool>(
    'allow_pause',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_pause" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _autoStartNextSessionMeta =
      const VerificationMeta('autoStartNextSession');
  @override
  late final GeneratedColumn<bool> autoStartNextSession = GeneratedColumn<bool>(
    'auto_start_next_session',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_start_next_session" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _blockedAppPackagesMeta =
      const VerificationMeta('blockedAppPackages');
  @override
  late final GeneratedColumn<String> blockedAppPackages =
      GeneratedColumn<String>(
        'blocked_app_packages',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _savedGroupIdsMeta = const VerificationMeta(
    'savedGroupIds',
  );
  @override
  late final GeneratedColumn<String> savedGroupIds = GeneratedColumn<String>(
    'saved_group_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dailyAppLimitsMeta = const VerificationMeta(
    'dailyAppLimits',
  );
  @override
  late final GeneratedColumn<String> dailyAppLimits = GeneratedColumn<String>(
    'daily_app_limits',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dailyScreenTimeGoalMeta =
      const VerificationMeta('dailyScreenTimeGoal');
  @override
  late final GeneratedColumn<int> dailyScreenTimeGoal = GeneratedColumn<int>(
    'daily_screen_time_goal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8 * 60 * 60 * 1000),
  );
  static const VerificationMeta _dailyFocusTimeGoalMeta =
      const VerificationMeta('dailyFocusTimeGoal');
  @override
  late final GeneratedColumn<int> dailyFocusTimeGoal = GeneratedColumn<int>(
    'daily_focus_time_goal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4 * 60 * 60),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _sessionCompletionNotificationsMeta =
      const VerificationMeta('sessionCompletionNotifications');
  @override
  late final GeneratedColumn<bool> sessionCompletionNotifications =
      GeneratedColumn<bool>(
        'session_completion_notifications',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("session_completion_notifications" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _breakRemindersMeta = const VerificationMeta(
    'breakReminders',
  );
  @override
  late final GeneratedColumn<bool> breakReminders = GeneratedColumn<bool>(
    'break_reminders',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("break_reminders" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _goalNotificationsMeta = const VerificationMeta(
    'goalNotifications',
  );
  @override
  late final GeneratedColumn<bool> goalNotifications = GeneratedColumn<bool>(
    'goal_notifications',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("goal_notifications" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _customNotificationSoundMeta =
      const VerificationMeta('customNotificationSound');
  @override
  late final GeneratedColumn<String> customNotificationSound =
      GeneratedColumn<String>(
        'custom_notification_sound',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _hasUsageAccessMeta = const VerificationMeta(
    'hasUsageAccess',
  );
  @override
  late final GeneratedColumn<bool> hasUsageAccess = GeneratedColumn<bool>(
    'has_usage_access',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_usage_access" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasAccessibilityServiceMeta =
      const VerificationMeta('hasAccessibilityService');
  @override
  late final GeneratedColumn<bool> hasAccessibilityService =
      GeneratedColumn<bool>(
        'has_accessibility_service',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_accessibility_service" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _hasNotificationPermissionMeta =
      const VerificationMeta('hasNotificationPermission');
  @override
  late final GeneratedColumn<bool> hasNotificationPermission =
      GeneratedColumn<bool>(
        'has_notification_permission',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_notification_permission" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _hasOverlayPermissionMeta =
      const VerificationMeta('hasOverlayPermission');
  @override
  late final GeneratedColumn<bool> hasOverlayPermission = GeneratedColumn<bool>(
    'has_overlay_permission',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_overlay_permission" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasCompletedOnboardingMeta =
      const VerificationMeta('hasCompletedOnboarding');
  @override
  late final GeneratedColumn<bool> hasCompletedOnboarding =
      GeneratedColumn<bool>(
        'has_completed_onboarding',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_completed_onboarding" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _hasCompletedPermissionSetupMeta =
      const VerificationMeta('hasCompletedPermissionSetup');
  @override
  late final GeneratedColumn<bool> hasCompletedPermissionSetup =
      GeneratedColumn<bool>(
        'has_completed_permission_setup',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_completed_permission_setup" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
    hasCompletedOnboarding,
    hasCompletedPermissionSetup,
    schemaVersion,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_settings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('default_focus_duration')) {
      context.handle(
        _defaultFocusDurationMeta,
        defaultFocusDuration.isAcceptableOrUnknown(
          data['default_focus_duration']!,
          _defaultFocusDurationMeta,
        ),
      );
    }
    if (data.containsKey('custom_focus_durations')) {
      context.handle(
        _customFocusDurationsMeta,
        customFocusDurations.isAcceptableOrUnknown(
          data['custom_focus_durations']!,
          _customFocusDurationsMeta,
        ),
      );
    }
    if (data.containsKey('short_break_duration')) {
      context.handle(
        _shortBreakDurationMeta,
        shortBreakDuration.isAcceptableOrUnknown(
          data['short_break_duration']!,
          _shortBreakDurationMeta,
        ),
      );
    }
    if (data.containsKey('long_break_duration')) {
      context.handle(
        _longBreakDurationMeta,
        longBreakDuration.isAcceptableOrUnknown(
          data['long_break_duration']!,
          _longBreakDurationMeta,
        ),
      );
    }
    if (data.containsKey('long_break_interval')) {
      context.handle(
        _longBreakIntervalMeta,
        longBreakInterval.isAcceptableOrUnknown(
          data['long_break_interval']!,
          _longBreakIntervalMeta,
        ),
      );
    }
    if (data.containsKey('strict_mode_default')) {
      context.handle(
        _strictModeDefaultMeta,
        strictModeDefault.isAcceptableOrUnknown(
          data['strict_mode_default']!,
          _strictModeDefaultMeta,
        ),
      );
    }
    if (data.containsKey('allow_pause')) {
      context.handle(
        _allowPauseMeta,
        allowPause.isAcceptableOrUnknown(data['allow_pause']!, _allowPauseMeta),
      );
    }
    if (data.containsKey('auto_start_next_session')) {
      context.handle(
        _autoStartNextSessionMeta,
        autoStartNextSession.isAcceptableOrUnknown(
          data['auto_start_next_session']!,
          _autoStartNextSessionMeta,
        ),
      );
    }
    if (data.containsKey('blocked_app_packages')) {
      context.handle(
        _blockedAppPackagesMeta,
        blockedAppPackages.isAcceptableOrUnknown(
          data['blocked_app_packages']!,
          _blockedAppPackagesMeta,
        ),
      );
    }
    if (data.containsKey('saved_group_ids')) {
      context.handle(
        _savedGroupIdsMeta,
        savedGroupIds.isAcceptableOrUnknown(
          data['saved_group_ids']!,
          _savedGroupIdsMeta,
        ),
      );
    }
    if (data.containsKey('daily_app_limits')) {
      context.handle(
        _dailyAppLimitsMeta,
        dailyAppLimits.isAcceptableOrUnknown(
          data['daily_app_limits']!,
          _dailyAppLimitsMeta,
        ),
      );
    }
    if (data.containsKey('daily_screen_time_goal')) {
      context.handle(
        _dailyScreenTimeGoalMeta,
        dailyScreenTimeGoal.isAcceptableOrUnknown(
          data['daily_screen_time_goal']!,
          _dailyScreenTimeGoalMeta,
        ),
      );
    }
    if (data.containsKey('daily_focus_time_goal')) {
      context.handle(
        _dailyFocusTimeGoalMeta,
        dailyFocusTimeGoal.isAcceptableOrUnknown(
          data['daily_focus_time_goal']!,
          _dailyFocusTimeGoalMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('session_completion_notifications')) {
      context.handle(
        _sessionCompletionNotificationsMeta,
        sessionCompletionNotifications.isAcceptableOrUnknown(
          data['session_completion_notifications']!,
          _sessionCompletionNotificationsMeta,
        ),
      );
    }
    if (data.containsKey('break_reminders')) {
      context.handle(
        _breakRemindersMeta,
        breakReminders.isAcceptableOrUnknown(
          data['break_reminders']!,
          _breakRemindersMeta,
        ),
      );
    }
    if (data.containsKey('goal_notifications')) {
      context.handle(
        _goalNotificationsMeta,
        goalNotifications.isAcceptableOrUnknown(
          data['goal_notifications']!,
          _goalNotificationsMeta,
        ),
      );
    }
    if (data.containsKey('custom_notification_sound')) {
      context.handle(
        _customNotificationSoundMeta,
        customNotificationSound.isAcceptableOrUnknown(
          data['custom_notification_sound']!,
          _customNotificationSoundMeta,
        ),
      );
    }
    if (data.containsKey('has_usage_access')) {
      context.handle(
        _hasUsageAccessMeta,
        hasUsageAccess.isAcceptableOrUnknown(
          data['has_usage_access']!,
          _hasUsageAccessMeta,
        ),
      );
    }
    if (data.containsKey('has_accessibility_service')) {
      context.handle(
        _hasAccessibilityServiceMeta,
        hasAccessibilityService.isAcceptableOrUnknown(
          data['has_accessibility_service']!,
          _hasAccessibilityServiceMeta,
        ),
      );
    }
    if (data.containsKey('has_notification_permission')) {
      context.handle(
        _hasNotificationPermissionMeta,
        hasNotificationPermission.isAcceptableOrUnknown(
          data['has_notification_permission']!,
          _hasNotificationPermissionMeta,
        ),
      );
    }
    if (data.containsKey('has_overlay_permission')) {
      context.handle(
        _hasOverlayPermissionMeta,
        hasOverlayPermission.isAcceptableOrUnknown(
          data['has_overlay_permission']!,
          _hasOverlayPermissionMeta,
        ),
      );
    }
    if (data.containsKey('has_completed_onboarding')) {
      context.handle(
        _hasCompletedOnboardingMeta,
        hasCompletedOnboarding.isAcceptableOrUnknown(
          data['has_completed_onboarding']!,
          _hasCompletedOnboardingMeta,
        ),
      );
    }
    if (data.containsKey('has_completed_permission_setup')) {
      context.handle(
        _hasCompletedPermissionSetupMeta,
        hasCompletedPermissionSetup.isAcceptableOrUnknown(
          data['has_completed_permission_setup']!,
          _hasCompletedPermissionSetupMeta,
        ),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  UserSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSettingsRow(
      defaultFocusDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_focus_duration'],
      )!,
      customFocusDurations: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_focus_durations'],
      )!,
      shortBreakDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}short_break_duration'],
      )!,
      longBreakDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}long_break_duration'],
      )!,
      longBreakInterval: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}long_break_interval'],
      )!,
      strictModeDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}strict_mode_default'],
      )!,
      allowPause: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_pause'],
      )!,
      autoStartNextSession: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_start_next_session'],
      )!,
      blockedAppPackages: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blocked_app_packages'],
      )!,
      savedGroupIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}saved_group_ids'],
      )!,
      dailyAppLimits: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}daily_app_limits'],
      )!,
      dailyScreenTimeGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_screen_time_goal'],
      )!,
      dailyFocusTimeGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_focus_time_goal'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      sessionCompletionNotifications: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}session_completion_notifications'],
      )!,
      breakReminders: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}break_reminders'],
      )!,
      goalNotifications: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}goal_notifications'],
      )!,
      customNotificationSound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_notification_sound'],
      ),
      hasUsageAccess: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_usage_access'],
      )!,
      hasAccessibilityService: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_accessibility_service'],
      )!,
      hasNotificationPermission: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_notification_permission'],
      )!,
      hasOverlayPermission: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_overlay_permission'],
      )!,
      hasCompletedOnboarding: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_completed_onboarding'],
      )!,
      hasCompletedPermissionSetup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_completed_permission_setup'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserSettingsTableTable createAlias(String alias) {
    return $UserSettingsTableTable(attachedDatabase, alias);
  }
}

class UserSettingsRow extends DataClass implements Insertable<UserSettingsRow> {
  final int defaultFocusDuration;
  final String customFocusDurations;
  final int shortBreakDuration;
  final int longBreakDuration;
  final int longBreakInterval;
  final bool strictModeDefault;
  final bool allowPause;
  final bool autoStartNextSession;
  final String blockedAppPackages;
  final String savedGroupIds;
  final String dailyAppLimits;
  final int dailyScreenTimeGoal;
  final int dailyFocusTimeGoal;
  final String themeMode;
  final bool sessionCompletionNotifications;
  final bool breakReminders;
  final bool goalNotifications;
  final String? customNotificationSound;
  final bool hasUsageAccess;
  final bool hasAccessibilityService;
  final bool hasNotificationPermission;
  final bool hasOverlayPermission;
  final bool hasCompletedOnboarding;
  final bool hasCompletedPermissionSetup;
  final int schemaVersion;
  final int createdAt;
  final int updatedAt;
  const UserSettingsRow({
    required this.defaultFocusDuration,
    required this.customFocusDurations,
    required this.shortBreakDuration,
    required this.longBreakDuration,
    required this.longBreakInterval,
    required this.strictModeDefault,
    required this.allowPause,
    required this.autoStartNextSession,
    required this.blockedAppPackages,
    required this.savedGroupIds,
    required this.dailyAppLimits,
    required this.dailyScreenTimeGoal,
    required this.dailyFocusTimeGoal,
    required this.themeMode,
    required this.sessionCompletionNotifications,
    required this.breakReminders,
    required this.goalNotifications,
    this.customNotificationSound,
    required this.hasUsageAccess,
    required this.hasAccessibilityService,
    required this.hasNotificationPermission,
    required this.hasOverlayPermission,
    required this.hasCompletedOnboarding,
    required this.hasCompletedPermissionSetup,
    required this.schemaVersion,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['default_focus_duration'] = Variable<int>(defaultFocusDuration);
    map['custom_focus_durations'] = Variable<String>(customFocusDurations);
    map['short_break_duration'] = Variable<int>(shortBreakDuration);
    map['long_break_duration'] = Variable<int>(longBreakDuration);
    map['long_break_interval'] = Variable<int>(longBreakInterval);
    map['strict_mode_default'] = Variable<bool>(strictModeDefault);
    map['allow_pause'] = Variable<bool>(allowPause);
    map['auto_start_next_session'] = Variable<bool>(autoStartNextSession);
    map['blocked_app_packages'] = Variable<String>(blockedAppPackages);
    map['saved_group_ids'] = Variable<String>(savedGroupIds);
    map['daily_app_limits'] = Variable<String>(dailyAppLimits);
    map['daily_screen_time_goal'] = Variable<int>(dailyScreenTimeGoal);
    map['daily_focus_time_goal'] = Variable<int>(dailyFocusTimeGoal);
    map['theme_mode'] = Variable<String>(themeMode);
    map['session_completion_notifications'] = Variable<bool>(
      sessionCompletionNotifications,
    );
    map['break_reminders'] = Variable<bool>(breakReminders);
    map['goal_notifications'] = Variable<bool>(goalNotifications);
    if (!nullToAbsent || customNotificationSound != null) {
      map['custom_notification_sound'] = Variable<String>(
        customNotificationSound,
      );
    }
    map['has_usage_access'] = Variable<bool>(hasUsageAccess);
    map['has_accessibility_service'] = Variable<bool>(hasAccessibilityService);
    map['has_notification_permission'] = Variable<bool>(
      hasNotificationPermission,
    );
    map['has_overlay_permission'] = Variable<bool>(hasOverlayPermission);
    map['has_completed_onboarding'] = Variable<bool>(hasCompletedOnboarding);
    map['has_completed_permission_setup'] = Variable<bool>(
      hasCompletedPermissionSetup,
    );
    map['schema_version'] = Variable<int>(schemaVersion);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  UserSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return UserSettingsTableCompanion(
      defaultFocusDuration: Value(defaultFocusDuration),
      customFocusDurations: Value(customFocusDurations),
      shortBreakDuration: Value(shortBreakDuration),
      longBreakDuration: Value(longBreakDuration),
      longBreakInterval: Value(longBreakInterval),
      strictModeDefault: Value(strictModeDefault),
      allowPause: Value(allowPause),
      autoStartNextSession: Value(autoStartNextSession),
      blockedAppPackages: Value(blockedAppPackages),
      savedGroupIds: Value(savedGroupIds),
      dailyAppLimits: Value(dailyAppLimits),
      dailyScreenTimeGoal: Value(dailyScreenTimeGoal),
      dailyFocusTimeGoal: Value(dailyFocusTimeGoal),
      themeMode: Value(themeMode),
      sessionCompletionNotifications: Value(sessionCompletionNotifications),
      breakReminders: Value(breakReminders),
      goalNotifications: Value(goalNotifications),
      customNotificationSound: customNotificationSound == null && nullToAbsent
          ? const Value.absent()
          : Value(customNotificationSound),
      hasUsageAccess: Value(hasUsageAccess),
      hasAccessibilityService: Value(hasAccessibilityService),
      hasNotificationPermission: Value(hasNotificationPermission),
      hasOverlayPermission: Value(hasOverlayPermission),
      hasCompletedOnboarding: Value(hasCompletedOnboarding),
      hasCompletedPermissionSetup: Value(hasCompletedPermissionSetup),
      schemaVersion: Value(schemaVersion),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSettingsRow(
      defaultFocusDuration: serializer.fromJson<int>(
        json['defaultFocusDuration'],
      ),
      customFocusDurations: serializer.fromJson<String>(
        json['customFocusDurations'],
      ),
      shortBreakDuration: serializer.fromJson<int>(json['shortBreakDuration']),
      longBreakDuration: serializer.fromJson<int>(json['longBreakDuration']),
      longBreakInterval: serializer.fromJson<int>(json['longBreakInterval']),
      strictModeDefault: serializer.fromJson<bool>(json['strictModeDefault']),
      allowPause: serializer.fromJson<bool>(json['allowPause']),
      autoStartNextSession: serializer.fromJson<bool>(
        json['autoStartNextSession'],
      ),
      blockedAppPackages: serializer.fromJson<String>(
        json['blockedAppPackages'],
      ),
      savedGroupIds: serializer.fromJson<String>(json['savedGroupIds']),
      dailyAppLimits: serializer.fromJson<String>(json['dailyAppLimits']),
      dailyScreenTimeGoal: serializer.fromJson<int>(
        json['dailyScreenTimeGoal'],
      ),
      dailyFocusTimeGoal: serializer.fromJson<int>(json['dailyFocusTimeGoal']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      sessionCompletionNotifications: serializer.fromJson<bool>(
        json['sessionCompletionNotifications'],
      ),
      breakReminders: serializer.fromJson<bool>(json['breakReminders']),
      goalNotifications: serializer.fromJson<bool>(json['goalNotifications']),
      customNotificationSound: serializer.fromJson<String?>(
        json['customNotificationSound'],
      ),
      hasUsageAccess: serializer.fromJson<bool>(json['hasUsageAccess']),
      hasAccessibilityService: serializer.fromJson<bool>(
        json['hasAccessibilityService'],
      ),
      hasNotificationPermission: serializer.fromJson<bool>(
        json['hasNotificationPermission'],
      ),
      hasOverlayPermission: serializer.fromJson<bool>(
        json['hasOverlayPermission'],
      ),
      hasCompletedOnboarding: serializer.fromJson<bool>(
        json['hasCompletedOnboarding'],
      ),
      hasCompletedPermissionSetup: serializer.fromJson<bool>(
        json['hasCompletedPermissionSetup'],
      ),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'defaultFocusDuration': serializer.toJson<int>(defaultFocusDuration),
      'customFocusDurations': serializer.toJson<String>(customFocusDurations),
      'shortBreakDuration': serializer.toJson<int>(shortBreakDuration),
      'longBreakDuration': serializer.toJson<int>(longBreakDuration),
      'longBreakInterval': serializer.toJson<int>(longBreakInterval),
      'strictModeDefault': serializer.toJson<bool>(strictModeDefault),
      'allowPause': serializer.toJson<bool>(allowPause),
      'autoStartNextSession': serializer.toJson<bool>(autoStartNextSession),
      'blockedAppPackages': serializer.toJson<String>(blockedAppPackages),
      'savedGroupIds': serializer.toJson<String>(savedGroupIds),
      'dailyAppLimits': serializer.toJson<String>(dailyAppLimits),
      'dailyScreenTimeGoal': serializer.toJson<int>(dailyScreenTimeGoal),
      'dailyFocusTimeGoal': serializer.toJson<int>(dailyFocusTimeGoal),
      'themeMode': serializer.toJson<String>(themeMode),
      'sessionCompletionNotifications': serializer.toJson<bool>(
        sessionCompletionNotifications,
      ),
      'breakReminders': serializer.toJson<bool>(breakReminders),
      'goalNotifications': serializer.toJson<bool>(goalNotifications),
      'customNotificationSound': serializer.toJson<String?>(
        customNotificationSound,
      ),
      'hasUsageAccess': serializer.toJson<bool>(hasUsageAccess),
      'hasAccessibilityService': serializer.toJson<bool>(
        hasAccessibilityService,
      ),
      'hasNotificationPermission': serializer.toJson<bool>(
        hasNotificationPermission,
      ),
      'hasOverlayPermission': serializer.toJson<bool>(hasOverlayPermission),
      'hasCompletedOnboarding': serializer.toJson<bool>(hasCompletedOnboarding),
      'hasCompletedPermissionSetup': serializer.toJson<bool>(
        hasCompletedPermissionSetup,
      ),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  UserSettingsRow copyWith({
    int? defaultFocusDuration,
    String? customFocusDurations,
    int? shortBreakDuration,
    int? longBreakDuration,
    int? longBreakInterval,
    bool? strictModeDefault,
    bool? allowPause,
    bool? autoStartNextSession,
    String? blockedAppPackages,
    String? savedGroupIds,
    String? dailyAppLimits,
    int? dailyScreenTimeGoal,
    int? dailyFocusTimeGoal,
    String? themeMode,
    bool? sessionCompletionNotifications,
    bool? breakReminders,
    bool? goalNotifications,
    Value<String?> customNotificationSound = const Value.absent(),
    bool? hasUsageAccess,
    bool? hasAccessibilityService,
    bool? hasNotificationPermission,
    bool? hasOverlayPermission,
    bool? hasCompletedOnboarding,
    bool? hasCompletedPermissionSetup,
    int? schemaVersion,
    int? createdAt,
    int? updatedAt,
  }) => UserSettingsRow(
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
    sessionCompletionNotifications:
        sessionCompletionNotifications ?? this.sessionCompletionNotifications,
    breakReminders: breakReminders ?? this.breakReminders,
    goalNotifications: goalNotifications ?? this.goalNotifications,
    customNotificationSound: customNotificationSound.present
        ? customNotificationSound.value
        : this.customNotificationSound,
    hasUsageAccess: hasUsageAccess ?? this.hasUsageAccess,
    hasAccessibilityService:
        hasAccessibilityService ?? this.hasAccessibilityService,
    hasNotificationPermission:
        hasNotificationPermission ?? this.hasNotificationPermission,
    hasOverlayPermission: hasOverlayPermission ?? this.hasOverlayPermission,
    hasCompletedOnboarding:
        hasCompletedOnboarding ?? this.hasCompletedOnboarding,
    hasCompletedPermissionSetup:
        hasCompletedPermissionSetup ?? this.hasCompletedPermissionSetup,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserSettingsRow copyWithCompanion(UserSettingsTableCompanion data) {
    return UserSettingsRow(
      defaultFocusDuration: data.defaultFocusDuration.present
          ? data.defaultFocusDuration.value
          : this.defaultFocusDuration,
      customFocusDurations: data.customFocusDurations.present
          ? data.customFocusDurations.value
          : this.customFocusDurations,
      shortBreakDuration: data.shortBreakDuration.present
          ? data.shortBreakDuration.value
          : this.shortBreakDuration,
      longBreakDuration: data.longBreakDuration.present
          ? data.longBreakDuration.value
          : this.longBreakDuration,
      longBreakInterval: data.longBreakInterval.present
          ? data.longBreakInterval.value
          : this.longBreakInterval,
      strictModeDefault: data.strictModeDefault.present
          ? data.strictModeDefault.value
          : this.strictModeDefault,
      allowPause: data.allowPause.present
          ? data.allowPause.value
          : this.allowPause,
      autoStartNextSession: data.autoStartNextSession.present
          ? data.autoStartNextSession.value
          : this.autoStartNextSession,
      blockedAppPackages: data.blockedAppPackages.present
          ? data.blockedAppPackages.value
          : this.blockedAppPackages,
      savedGroupIds: data.savedGroupIds.present
          ? data.savedGroupIds.value
          : this.savedGroupIds,
      dailyAppLimits: data.dailyAppLimits.present
          ? data.dailyAppLimits.value
          : this.dailyAppLimits,
      dailyScreenTimeGoal: data.dailyScreenTimeGoal.present
          ? data.dailyScreenTimeGoal.value
          : this.dailyScreenTimeGoal,
      dailyFocusTimeGoal: data.dailyFocusTimeGoal.present
          ? data.dailyFocusTimeGoal.value
          : this.dailyFocusTimeGoal,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      sessionCompletionNotifications:
          data.sessionCompletionNotifications.present
          ? data.sessionCompletionNotifications.value
          : this.sessionCompletionNotifications,
      breakReminders: data.breakReminders.present
          ? data.breakReminders.value
          : this.breakReminders,
      goalNotifications: data.goalNotifications.present
          ? data.goalNotifications.value
          : this.goalNotifications,
      customNotificationSound: data.customNotificationSound.present
          ? data.customNotificationSound.value
          : this.customNotificationSound,
      hasUsageAccess: data.hasUsageAccess.present
          ? data.hasUsageAccess.value
          : this.hasUsageAccess,
      hasAccessibilityService: data.hasAccessibilityService.present
          ? data.hasAccessibilityService.value
          : this.hasAccessibilityService,
      hasNotificationPermission: data.hasNotificationPermission.present
          ? data.hasNotificationPermission.value
          : this.hasNotificationPermission,
      hasOverlayPermission: data.hasOverlayPermission.present
          ? data.hasOverlayPermission.value
          : this.hasOverlayPermission,
      hasCompletedOnboarding: data.hasCompletedOnboarding.present
          ? data.hasCompletedOnboarding.value
          : this.hasCompletedOnboarding,
      hasCompletedPermissionSetup: data.hasCompletedPermissionSetup.present
          ? data.hasCompletedPermissionSetup.value
          : this.hasCompletedPermissionSetup,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsRow(')
          ..write('defaultFocusDuration: $defaultFocusDuration, ')
          ..write('customFocusDurations: $customFocusDurations, ')
          ..write('shortBreakDuration: $shortBreakDuration, ')
          ..write('longBreakDuration: $longBreakDuration, ')
          ..write('longBreakInterval: $longBreakInterval, ')
          ..write('strictModeDefault: $strictModeDefault, ')
          ..write('allowPause: $allowPause, ')
          ..write('autoStartNextSession: $autoStartNextSession, ')
          ..write('blockedAppPackages: $blockedAppPackages, ')
          ..write('savedGroupIds: $savedGroupIds, ')
          ..write('dailyAppLimits: $dailyAppLimits, ')
          ..write('dailyScreenTimeGoal: $dailyScreenTimeGoal, ')
          ..write('dailyFocusTimeGoal: $dailyFocusTimeGoal, ')
          ..write('themeMode: $themeMode, ')
          ..write(
            'sessionCompletionNotifications: $sessionCompletionNotifications, ',
          )
          ..write('breakReminders: $breakReminders, ')
          ..write('goalNotifications: $goalNotifications, ')
          ..write('customNotificationSound: $customNotificationSound, ')
          ..write('hasUsageAccess: $hasUsageAccess, ')
          ..write('hasAccessibilityService: $hasAccessibilityService, ')
          ..write('hasNotificationPermission: $hasNotificationPermission, ')
          ..write('hasOverlayPermission: $hasOverlayPermission, ')
          ..write('hasCompletedOnboarding: $hasCompletedOnboarding, ')
          ..write('hasCompletedPermissionSetup: $hasCompletedPermissionSetup, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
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
    hasCompletedOnboarding,
    hasCompletedPermissionSetup,
    schemaVersion,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSettingsRow &&
          other.defaultFocusDuration == this.defaultFocusDuration &&
          other.customFocusDurations == this.customFocusDurations &&
          other.shortBreakDuration == this.shortBreakDuration &&
          other.longBreakDuration == this.longBreakDuration &&
          other.longBreakInterval == this.longBreakInterval &&
          other.strictModeDefault == this.strictModeDefault &&
          other.allowPause == this.allowPause &&
          other.autoStartNextSession == this.autoStartNextSession &&
          other.blockedAppPackages == this.blockedAppPackages &&
          other.savedGroupIds == this.savedGroupIds &&
          other.dailyAppLimits == this.dailyAppLimits &&
          other.dailyScreenTimeGoal == this.dailyScreenTimeGoal &&
          other.dailyFocusTimeGoal == this.dailyFocusTimeGoal &&
          other.themeMode == this.themeMode &&
          other.sessionCompletionNotifications ==
              this.sessionCompletionNotifications &&
          other.breakReminders == this.breakReminders &&
          other.goalNotifications == this.goalNotifications &&
          other.customNotificationSound == this.customNotificationSound &&
          other.hasUsageAccess == this.hasUsageAccess &&
          other.hasAccessibilityService == this.hasAccessibilityService &&
          other.hasNotificationPermission == this.hasNotificationPermission &&
          other.hasOverlayPermission == this.hasOverlayPermission &&
          other.hasCompletedOnboarding == this.hasCompletedOnboarding &&
          other.hasCompletedPermissionSetup ==
              this.hasCompletedPermissionSetup &&
          other.schemaVersion == this.schemaVersion &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserSettingsTableCompanion extends UpdateCompanion<UserSettingsRow> {
  final Value<int> defaultFocusDuration;
  final Value<String> customFocusDurations;
  final Value<int> shortBreakDuration;
  final Value<int> longBreakDuration;
  final Value<int> longBreakInterval;
  final Value<bool> strictModeDefault;
  final Value<bool> allowPause;
  final Value<bool> autoStartNextSession;
  final Value<String> blockedAppPackages;
  final Value<String> savedGroupIds;
  final Value<String> dailyAppLimits;
  final Value<int> dailyScreenTimeGoal;
  final Value<int> dailyFocusTimeGoal;
  final Value<String> themeMode;
  final Value<bool> sessionCompletionNotifications;
  final Value<bool> breakReminders;
  final Value<bool> goalNotifications;
  final Value<String?> customNotificationSound;
  final Value<bool> hasUsageAccess;
  final Value<bool> hasAccessibilityService;
  final Value<bool> hasNotificationPermission;
  final Value<bool> hasOverlayPermission;
  final Value<bool> hasCompletedOnboarding;
  final Value<bool> hasCompletedPermissionSetup;
  final Value<int> schemaVersion;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const UserSettingsTableCompanion({
    this.defaultFocusDuration = const Value.absent(),
    this.customFocusDurations = const Value.absent(),
    this.shortBreakDuration = const Value.absent(),
    this.longBreakDuration = const Value.absent(),
    this.longBreakInterval = const Value.absent(),
    this.strictModeDefault = const Value.absent(),
    this.allowPause = const Value.absent(),
    this.autoStartNextSession = const Value.absent(),
    this.blockedAppPackages = const Value.absent(),
    this.savedGroupIds = const Value.absent(),
    this.dailyAppLimits = const Value.absent(),
    this.dailyScreenTimeGoal = const Value.absent(),
    this.dailyFocusTimeGoal = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.sessionCompletionNotifications = const Value.absent(),
    this.breakReminders = const Value.absent(),
    this.goalNotifications = const Value.absent(),
    this.customNotificationSound = const Value.absent(),
    this.hasUsageAccess = const Value.absent(),
    this.hasAccessibilityService = const Value.absent(),
    this.hasNotificationPermission = const Value.absent(),
    this.hasOverlayPermission = const Value.absent(),
    this.hasCompletedOnboarding = const Value.absent(),
    this.hasCompletedPermissionSetup = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserSettingsTableCompanion.insert({
    this.defaultFocusDuration = const Value.absent(),
    this.customFocusDurations = const Value.absent(),
    this.shortBreakDuration = const Value.absent(),
    this.longBreakDuration = const Value.absent(),
    this.longBreakInterval = const Value.absent(),
    this.strictModeDefault = const Value.absent(),
    this.allowPause = const Value.absent(),
    this.autoStartNextSession = const Value.absent(),
    this.blockedAppPackages = const Value.absent(),
    this.savedGroupIds = const Value.absent(),
    this.dailyAppLimits = const Value.absent(),
    this.dailyScreenTimeGoal = const Value.absent(),
    this.dailyFocusTimeGoal = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.sessionCompletionNotifications = const Value.absent(),
    this.breakReminders = const Value.absent(),
    this.goalNotifications = const Value.absent(),
    this.customNotificationSound = const Value.absent(),
    this.hasUsageAccess = const Value.absent(),
    this.hasAccessibilityService = const Value.absent(),
    this.hasNotificationPermission = const Value.absent(),
    this.hasOverlayPermission = const Value.absent(),
    this.hasCompletedOnboarding = const Value.absent(),
    this.hasCompletedPermissionSetup = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserSettingsRow> custom({
    Expression<int>? defaultFocusDuration,
    Expression<String>? customFocusDurations,
    Expression<int>? shortBreakDuration,
    Expression<int>? longBreakDuration,
    Expression<int>? longBreakInterval,
    Expression<bool>? strictModeDefault,
    Expression<bool>? allowPause,
    Expression<bool>? autoStartNextSession,
    Expression<String>? blockedAppPackages,
    Expression<String>? savedGroupIds,
    Expression<String>? dailyAppLimits,
    Expression<int>? dailyScreenTimeGoal,
    Expression<int>? dailyFocusTimeGoal,
    Expression<String>? themeMode,
    Expression<bool>? sessionCompletionNotifications,
    Expression<bool>? breakReminders,
    Expression<bool>? goalNotifications,
    Expression<String>? customNotificationSound,
    Expression<bool>? hasUsageAccess,
    Expression<bool>? hasAccessibilityService,
    Expression<bool>? hasNotificationPermission,
    Expression<bool>? hasOverlayPermission,
    Expression<bool>? hasCompletedOnboarding,
    Expression<bool>? hasCompletedPermissionSetup,
    Expression<int>? schemaVersion,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (defaultFocusDuration != null)
        'default_focus_duration': defaultFocusDuration,
      if (customFocusDurations != null)
        'custom_focus_durations': customFocusDurations,
      if (shortBreakDuration != null)
        'short_break_duration': shortBreakDuration,
      if (longBreakDuration != null) 'long_break_duration': longBreakDuration,
      if (longBreakInterval != null) 'long_break_interval': longBreakInterval,
      if (strictModeDefault != null) 'strict_mode_default': strictModeDefault,
      if (allowPause != null) 'allow_pause': allowPause,
      if (autoStartNextSession != null)
        'auto_start_next_session': autoStartNextSession,
      if (blockedAppPackages != null)
        'blocked_app_packages': blockedAppPackages,
      if (savedGroupIds != null) 'saved_group_ids': savedGroupIds,
      if (dailyAppLimits != null) 'daily_app_limits': dailyAppLimits,
      if (dailyScreenTimeGoal != null)
        'daily_screen_time_goal': dailyScreenTimeGoal,
      if (dailyFocusTimeGoal != null)
        'daily_focus_time_goal': dailyFocusTimeGoal,
      if (themeMode != null) 'theme_mode': themeMode,
      if (sessionCompletionNotifications != null)
        'session_completion_notifications': sessionCompletionNotifications,
      if (breakReminders != null) 'break_reminders': breakReminders,
      if (goalNotifications != null) 'goal_notifications': goalNotifications,
      if (customNotificationSound != null)
        'custom_notification_sound': customNotificationSound,
      if (hasUsageAccess != null) 'has_usage_access': hasUsageAccess,
      if (hasAccessibilityService != null)
        'has_accessibility_service': hasAccessibilityService,
      if (hasNotificationPermission != null)
        'has_notification_permission': hasNotificationPermission,
      if (hasOverlayPermission != null)
        'has_overlay_permission': hasOverlayPermission,
      if (hasCompletedOnboarding != null)
        'has_completed_onboarding': hasCompletedOnboarding,
      if (hasCompletedPermissionSetup != null)
        'has_completed_permission_setup': hasCompletedPermissionSetup,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserSettingsTableCompanion copyWith({
    Value<int>? defaultFocusDuration,
    Value<String>? customFocusDurations,
    Value<int>? shortBreakDuration,
    Value<int>? longBreakDuration,
    Value<int>? longBreakInterval,
    Value<bool>? strictModeDefault,
    Value<bool>? allowPause,
    Value<bool>? autoStartNextSession,
    Value<String>? blockedAppPackages,
    Value<String>? savedGroupIds,
    Value<String>? dailyAppLimits,
    Value<int>? dailyScreenTimeGoal,
    Value<int>? dailyFocusTimeGoal,
    Value<String>? themeMode,
    Value<bool>? sessionCompletionNotifications,
    Value<bool>? breakReminders,
    Value<bool>? goalNotifications,
    Value<String?>? customNotificationSound,
    Value<bool>? hasUsageAccess,
    Value<bool>? hasAccessibilityService,
    Value<bool>? hasNotificationPermission,
    Value<bool>? hasOverlayPermission,
    Value<bool>? hasCompletedOnboarding,
    Value<bool>? hasCompletedPermissionSetup,
    Value<int>? schemaVersion,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserSettingsTableCompanion(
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
      sessionCompletionNotifications:
          sessionCompletionNotifications ?? this.sessionCompletionNotifications,
      breakReminders: breakReminders ?? this.breakReminders,
      goalNotifications: goalNotifications ?? this.goalNotifications,
      customNotificationSound:
          customNotificationSound ?? this.customNotificationSound,
      hasUsageAccess: hasUsageAccess ?? this.hasUsageAccess,
      hasAccessibilityService:
          hasAccessibilityService ?? this.hasAccessibilityService,
      hasNotificationPermission:
          hasNotificationPermission ?? this.hasNotificationPermission,
      hasOverlayPermission: hasOverlayPermission ?? this.hasOverlayPermission,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      hasCompletedPermissionSetup:
          hasCompletedPermissionSetup ?? this.hasCompletedPermissionSetup,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (defaultFocusDuration.present) {
      map['default_focus_duration'] = Variable<int>(defaultFocusDuration.value);
    }
    if (customFocusDurations.present) {
      map['custom_focus_durations'] = Variable<String>(
        customFocusDurations.value,
      );
    }
    if (shortBreakDuration.present) {
      map['short_break_duration'] = Variable<int>(shortBreakDuration.value);
    }
    if (longBreakDuration.present) {
      map['long_break_duration'] = Variable<int>(longBreakDuration.value);
    }
    if (longBreakInterval.present) {
      map['long_break_interval'] = Variable<int>(longBreakInterval.value);
    }
    if (strictModeDefault.present) {
      map['strict_mode_default'] = Variable<bool>(strictModeDefault.value);
    }
    if (allowPause.present) {
      map['allow_pause'] = Variable<bool>(allowPause.value);
    }
    if (autoStartNextSession.present) {
      map['auto_start_next_session'] = Variable<bool>(
        autoStartNextSession.value,
      );
    }
    if (blockedAppPackages.present) {
      map['blocked_app_packages'] = Variable<String>(blockedAppPackages.value);
    }
    if (savedGroupIds.present) {
      map['saved_group_ids'] = Variable<String>(savedGroupIds.value);
    }
    if (dailyAppLimits.present) {
      map['daily_app_limits'] = Variable<String>(dailyAppLimits.value);
    }
    if (dailyScreenTimeGoal.present) {
      map['daily_screen_time_goal'] = Variable<int>(dailyScreenTimeGoal.value);
    }
    if (dailyFocusTimeGoal.present) {
      map['daily_focus_time_goal'] = Variable<int>(dailyFocusTimeGoal.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (sessionCompletionNotifications.present) {
      map['session_completion_notifications'] = Variable<bool>(
        sessionCompletionNotifications.value,
      );
    }
    if (breakReminders.present) {
      map['break_reminders'] = Variable<bool>(breakReminders.value);
    }
    if (goalNotifications.present) {
      map['goal_notifications'] = Variable<bool>(goalNotifications.value);
    }
    if (customNotificationSound.present) {
      map['custom_notification_sound'] = Variable<String>(
        customNotificationSound.value,
      );
    }
    if (hasUsageAccess.present) {
      map['has_usage_access'] = Variable<bool>(hasUsageAccess.value);
    }
    if (hasAccessibilityService.present) {
      map['has_accessibility_service'] = Variable<bool>(
        hasAccessibilityService.value,
      );
    }
    if (hasNotificationPermission.present) {
      map['has_notification_permission'] = Variable<bool>(
        hasNotificationPermission.value,
      );
    }
    if (hasOverlayPermission.present) {
      map['has_overlay_permission'] = Variable<bool>(
        hasOverlayPermission.value,
      );
    }
    if (hasCompletedOnboarding.present) {
      map['has_completed_onboarding'] = Variable<bool>(
        hasCompletedOnboarding.value,
      );
    }
    if (hasCompletedPermissionSetup.present) {
      map['has_completed_permission_setup'] = Variable<bool>(
        hasCompletedPermissionSetup.value,
      );
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsTableCompanion(')
          ..write('defaultFocusDuration: $defaultFocusDuration, ')
          ..write('customFocusDurations: $customFocusDurations, ')
          ..write('shortBreakDuration: $shortBreakDuration, ')
          ..write('longBreakDuration: $longBreakDuration, ')
          ..write('longBreakInterval: $longBreakInterval, ')
          ..write('strictModeDefault: $strictModeDefault, ')
          ..write('allowPause: $allowPause, ')
          ..write('autoStartNextSession: $autoStartNextSession, ')
          ..write('blockedAppPackages: $blockedAppPackages, ')
          ..write('savedGroupIds: $savedGroupIds, ')
          ..write('dailyAppLimits: $dailyAppLimits, ')
          ..write('dailyScreenTimeGoal: $dailyScreenTimeGoal, ')
          ..write('dailyFocusTimeGoal: $dailyFocusTimeGoal, ')
          ..write('themeMode: $themeMode, ')
          ..write(
            'sessionCompletionNotifications: $sessionCompletionNotifications, ',
          )
          ..write('breakReminders: $breakReminders, ')
          ..write('goalNotifications: $goalNotifications, ')
          ..write('customNotificationSound: $customNotificationSound, ')
          ..write('hasUsageAccess: $hasUsageAccess, ')
          ..write('hasAccessibilityService: $hasAccessibilityService, ')
          ..write('hasNotificationPermission: $hasNotificationPermission, ')
          ..write('hasOverlayPermission: $hasOverlayPermission, ')
          ..write('hasCompletedOnboarding: $hasCompletedOnboarding, ')
          ..write('hasCompletedPermissionSetup: $hasCompletedPermissionSetup, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyGoalsTable extends DailyGoals
    with TableInfo<$DailyGoalsTable, DailyGoalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<int> date = GeneratedColumn<int>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _screenTimeGoalMsMeta = const VerificationMeta(
    'screenTimeGoalMs',
  );
  @override
  late final GeneratedColumn<int> screenTimeGoalMs = GeneratedColumn<int>(
    'screen_time_goal_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _focusTimeGoalSecMeta = const VerificationMeta(
    'focusTimeGoalSec',
  );
  @override
  late final GeneratedColumn<int> focusTimeGoalSec = GeneratedColumn<int>(
    'focus_time_goal_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualScreenTimeMsMeta =
      const VerificationMeta('actualScreenTimeMs');
  @override
  late final GeneratedColumn<int> actualScreenTimeMs = GeneratedColumn<int>(
    'actual_screen_time_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualFocusTimeSecMeta =
      const VerificationMeta('actualFocusTimeSec');
  @override
  late final GeneratedColumn<int> actualFocusTimeSec = GeneratedColumn<int>(
    'actual_focus_time_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _screenTimeExceededMeta =
      const VerificationMeta('screenTimeExceeded');
  @override
  late final GeneratedColumn<bool> screenTimeExceeded = GeneratedColumn<bool>(
    'screen_time_exceeded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("screen_time_exceeded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _focusTimeMetMeta = const VerificationMeta(
    'focusTimeMet',
  );
  @override
  late final GeneratedColumn<bool> focusTimeMet = GeneratedColumn<bool>(
    'focus_time_met',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("focus_time_met" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyGoalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('screen_time_goal_ms')) {
      context.handle(
        _screenTimeGoalMsMeta,
        screenTimeGoalMs.isAcceptableOrUnknown(
          data['screen_time_goal_ms']!,
          _screenTimeGoalMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_screenTimeGoalMsMeta);
    }
    if (data.containsKey('focus_time_goal_sec')) {
      context.handle(
        _focusTimeGoalSecMeta,
        focusTimeGoalSec.isAcceptableOrUnknown(
          data['focus_time_goal_sec']!,
          _focusTimeGoalSecMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_focusTimeGoalSecMeta);
    }
    if (data.containsKey('actual_screen_time_ms')) {
      context.handle(
        _actualScreenTimeMsMeta,
        actualScreenTimeMs.isAcceptableOrUnknown(
          data['actual_screen_time_ms']!,
          _actualScreenTimeMsMeta,
        ),
      );
    }
    if (data.containsKey('actual_focus_time_sec')) {
      context.handle(
        _actualFocusTimeSecMeta,
        actualFocusTimeSec.isAcceptableOrUnknown(
          data['actual_focus_time_sec']!,
          _actualFocusTimeSecMeta,
        ),
      );
    }
    if (data.containsKey('screen_time_exceeded')) {
      context.handle(
        _screenTimeExceededMeta,
        screenTimeExceeded.isAcceptableOrUnknown(
          data['screen_time_exceeded']!,
          _screenTimeExceededMeta,
        ),
      );
    }
    if (data.containsKey('focus_time_met')) {
      context.handle(
        _focusTimeMetMeta,
        focusTimeMet.isAcceptableOrUnknown(
          data['focus_time_met']!,
          _focusTimeMetMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyGoalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyGoalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}date'],
      )!,
      screenTimeGoalMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}screen_time_goal_ms'],
      )!,
      focusTimeGoalSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}focus_time_goal_sec'],
      )!,
      actualScreenTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_screen_time_ms'],
      )!,
      actualFocusTimeSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_focus_time_sec'],
      )!,
      screenTimeExceeded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}screen_time_exceeded'],
      )!,
      focusTimeMet: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}focus_time_met'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DailyGoalsTable createAlias(String alias) {
    return $DailyGoalsTable(attachedDatabase, alias);
  }
}

class DailyGoalRow extends DataClass implements Insertable<DailyGoalRow> {
  final int id;
  final int date;
  final int screenTimeGoalMs;
  final int focusTimeGoalSec;
  final int actualScreenTimeMs;
  final int actualFocusTimeSec;
  final bool screenTimeExceeded;
  final bool focusTimeMet;
  final int createdAt;
  final int updatedAt;
  const DailyGoalRow({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<int>(date);
    map['screen_time_goal_ms'] = Variable<int>(screenTimeGoalMs);
    map['focus_time_goal_sec'] = Variable<int>(focusTimeGoalSec);
    map['actual_screen_time_ms'] = Variable<int>(actualScreenTimeMs);
    map['actual_focus_time_sec'] = Variable<int>(actualFocusTimeSec);
    map['screen_time_exceeded'] = Variable<bool>(screenTimeExceeded);
    map['focus_time_met'] = Variable<bool>(focusTimeMet);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  DailyGoalsCompanion toCompanion(bool nullToAbsent) {
    return DailyGoalsCompanion(
      id: Value(id),
      date: Value(date),
      screenTimeGoalMs: Value(screenTimeGoalMs),
      focusTimeGoalSec: Value(focusTimeGoalSec),
      actualScreenTimeMs: Value(actualScreenTimeMs),
      actualFocusTimeSec: Value(actualFocusTimeSec),
      screenTimeExceeded: Value(screenTimeExceeded),
      focusTimeMet: Value(focusTimeMet),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DailyGoalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyGoalRow(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<int>(json['date']),
      screenTimeGoalMs: serializer.fromJson<int>(json['screenTimeGoalMs']),
      focusTimeGoalSec: serializer.fromJson<int>(json['focusTimeGoalSec']),
      actualScreenTimeMs: serializer.fromJson<int>(json['actualScreenTimeMs']),
      actualFocusTimeSec: serializer.fromJson<int>(json['actualFocusTimeSec']),
      screenTimeExceeded: serializer.fromJson<bool>(json['screenTimeExceeded']),
      focusTimeMet: serializer.fromJson<bool>(json['focusTimeMet']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<int>(date),
      'screenTimeGoalMs': serializer.toJson<int>(screenTimeGoalMs),
      'focusTimeGoalSec': serializer.toJson<int>(focusTimeGoalSec),
      'actualScreenTimeMs': serializer.toJson<int>(actualScreenTimeMs),
      'actualFocusTimeSec': serializer.toJson<int>(actualFocusTimeSec),
      'screenTimeExceeded': serializer.toJson<bool>(screenTimeExceeded),
      'focusTimeMet': serializer.toJson<bool>(focusTimeMet),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  DailyGoalRow copyWith({
    int? id,
    int? date,
    int? screenTimeGoalMs,
    int? focusTimeGoalSec,
    int? actualScreenTimeMs,
    int? actualFocusTimeSec,
    bool? screenTimeExceeded,
    bool? focusTimeMet,
    int? createdAt,
    int? updatedAt,
  }) => DailyGoalRow(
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
  DailyGoalRow copyWithCompanion(DailyGoalsCompanion data) {
    return DailyGoalRow(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      screenTimeGoalMs: data.screenTimeGoalMs.present
          ? data.screenTimeGoalMs.value
          : this.screenTimeGoalMs,
      focusTimeGoalSec: data.focusTimeGoalSec.present
          ? data.focusTimeGoalSec.value
          : this.focusTimeGoalSec,
      actualScreenTimeMs: data.actualScreenTimeMs.present
          ? data.actualScreenTimeMs.value
          : this.actualScreenTimeMs,
      actualFocusTimeSec: data.actualFocusTimeSec.present
          ? data.actualFocusTimeSec.value
          : this.actualFocusTimeSec,
      screenTimeExceeded: data.screenTimeExceeded.present
          ? data.screenTimeExceeded.value
          : this.screenTimeExceeded,
      focusTimeMet: data.focusTimeMet.present
          ? data.focusTimeMet.value
          : this.focusTimeMet,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyGoalRow(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('screenTimeGoalMs: $screenTimeGoalMs, ')
          ..write('focusTimeGoalSec: $focusTimeGoalSec, ')
          ..write('actualScreenTimeMs: $actualScreenTimeMs, ')
          ..write('actualFocusTimeSec: $actualFocusTimeSec, ')
          ..write('screenTimeExceeded: $screenTimeExceeded, ')
          ..write('focusTimeMet: $focusTimeMet, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyGoalRow &&
          other.id == this.id &&
          other.date == this.date &&
          other.screenTimeGoalMs == this.screenTimeGoalMs &&
          other.focusTimeGoalSec == this.focusTimeGoalSec &&
          other.actualScreenTimeMs == this.actualScreenTimeMs &&
          other.actualFocusTimeSec == this.actualFocusTimeSec &&
          other.screenTimeExceeded == this.screenTimeExceeded &&
          other.focusTimeMet == this.focusTimeMet &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DailyGoalsCompanion extends UpdateCompanion<DailyGoalRow> {
  final Value<int> id;
  final Value<int> date;
  final Value<int> screenTimeGoalMs;
  final Value<int> focusTimeGoalSec;
  final Value<int> actualScreenTimeMs;
  final Value<int> actualFocusTimeSec;
  final Value<bool> screenTimeExceeded;
  final Value<bool> focusTimeMet;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const DailyGoalsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.screenTimeGoalMs = const Value.absent(),
    this.focusTimeGoalSec = const Value.absent(),
    this.actualScreenTimeMs = const Value.absent(),
    this.actualFocusTimeSec = const Value.absent(),
    this.screenTimeExceeded = const Value.absent(),
    this.focusTimeMet = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DailyGoalsCompanion.insert({
    this.id = const Value.absent(),
    required int date,
    required int screenTimeGoalMs,
    required int focusTimeGoalSec,
    this.actualScreenTimeMs = const Value.absent(),
    this.actualFocusTimeSec = const Value.absent(),
    this.screenTimeExceeded = const Value.absent(),
    this.focusTimeMet = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : date = Value(date),
       screenTimeGoalMs = Value(screenTimeGoalMs),
       focusTimeGoalSec = Value(focusTimeGoalSec),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DailyGoalRow> custom({
    Expression<int>? id,
    Expression<int>? date,
    Expression<int>? screenTimeGoalMs,
    Expression<int>? focusTimeGoalSec,
    Expression<int>? actualScreenTimeMs,
    Expression<int>? actualFocusTimeSec,
    Expression<bool>? screenTimeExceeded,
    Expression<bool>? focusTimeMet,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (screenTimeGoalMs != null) 'screen_time_goal_ms': screenTimeGoalMs,
      if (focusTimeGoalSec != null) 'focus_time_goal_sec': focusTimeGoalSec,
      if (actualScreenTimeMs != null)
        'actual_screen_time_ms': actualScreenTimeMs,
      if (actualFocusTimeSec != null)
        'actual_focus_time_sec': actualFocusTimeSec,
      if (screenTimeExceeded != null)
        'screen_time_exceeded': screenTimeExceeded,
      if (focusTimeMet != null) 'focus_time_met': focusTimeMet,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DailyGoalsCompanion copyWith({
    Value<int>? id,
    Value<int>? date,
    Value<int>? screenTimeGoalMs,
    Value<int>? focusTimeGoalSec,
    Value<int>? actualScreenTimeMs,
    Value<int>? actualFocusTimeSec,
    Value<bool>? screenTimeExceeded,
    Value<bool>? focusTimeMet,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return DailyGoalsCompanion(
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
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<int>(date.value);
    }
    if (screenTimeGoalMs.present) {
      map['screen_time_goal_ms'] = Variable<int>(screenTimeGoalMs.value);
    }
    if (focusTimeGoalSec.present) {
      map['focus_time_goal_sec'] = Variable<int>(focusTimeGoalSec.value);
    }
    if (actualScreenTimeMs.present) {
      map['actual_screen_time_ms'] = Variable<int>(actualScreenTimeMs.value);
    }
    if (actualFocusTimeSec.present) {
      map['actual_focus_time_sec'] = Variable<int>(actualFocusTimeSec.value);
    }
    if (screenTimeExceeded.present) {
      map['screen_time_exceeded'] = Variable<bool>(screenTimeExceeded.value);
    }
    if (focusTimeMet.present) {
      map['focus_time_met'] = Variable<bool>(focusTimeMet.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyGoalsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('screenTimeGoalMs: $screenTimeGoalMs, ')
          ..write('focusTimeGoalSec: $focusTimeGoalSec, ')
          ..write('actualScreenTimeMs: $actualScreenTimeMs, ')
          ..write('actualFocusTimeSec: $actualFocusTimeSec, ')
          ..write('screenTimeExceeded: $screenTimeExceeded, ')
          ..write('focusTimeMet: $focusTimeMet, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $FocusSchedulesTable extends FocusSchedules
    with TableInfo<$FocusSchedulesTable, FocusScheduleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startHourMeta = const VerificationMeta(
    'startHour',
  );
  @override
  late final GeneratedColumn<int> startHour = GeneratedColumn<int>(
    'start_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMinuteMeta = const VerificationMeta(
    'startMinute',
  );
  @override
  late final GeneratedColumn<int> startMinute = GeneratedColumn<int>(
    'start_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endHourMeta = const VerificationMeta(
    'endHour',
  );
  @override
  late final GeneratedColumn<int> endHour = GeneratedColumn<int>(
    'end_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMinuteMeta = const VerificationMeta(
    'endMinute',
  );
  @override
  late final GeneratedColumn<int> endMinute = GeneratedColumn<int>(
    'end_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMeta = const VerificationMeta(
    'duration',
  );
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
    'duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _daysOfWeekMeta = const VerificationMeta(
    'daysOfWeek',
  );
  @override
  late final GeneratedColumn<String> daysOfWeek = GeneratedColumn<String>(
    'days_of_week',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blockedAppPackagesMeta =
      const VerificationMeta('blockedAppPackages');
  @override
  late final GeneratedColumn<String> blockedAppPackages =
      GeneratedColumn<String>(
        'blocked_app_packages',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isStrictModeMeta = const VerificationMeta(
    'isStrictMode',
  );
  @override
  late final GeneratedColumn<bool> isStrictMode = GeneratedColumn<bool>(
    'is_strict_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_strict_mode" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allowPauseMeta = const VerificationMeta(
    'allowPause',
  );
  @override
  late final GeneratedColumn<bool> allowPause = GeneratedColumn<bool>(
    'allow_pause',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_pause" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    startHour,
    startMinute,
    endHour,
    endMinute,
    duration,
    daysOfWeek,
    blockedAppPackages,
    isEnabled,
    isStrictMode,
    allowPause,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusScheduleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('start_hour')) {
      context.handle(
        _startHourMeta,
        startHour.isAcceptableOrUnknown(data['start_hour']!, _startHourMeta),
      );
    } else if (isInserting) {
      context.missing(_startHourMeta);
    }
    if (data.containsKey('start_minute')) {
      context.handle(
        _startMinuteMeta,
        startMinute.isAcceptableOrUnknown(
          data['start_minute']!,
          _startMinuteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startMinuteMeta);
    }
    if (data.containsKey('end_hour')) {
      context.handle(
        _endHourMeta,
        endHour.isAcceptableOrUnknown(data['end_hour']!, _endHourMeta),
      );
    } else if (isInserting) {
      context.missing(_endHourMeta);
    }
    if (data.containsKey('end_minute')) {
      context.handle(
        _endMinuteMeta,
        endMinute.isAcceptableOrUnknown(data['end_minute']!, _endMinuteMeta),
      );
    } else if (isInserting) {
      context.missing(_endMinuteMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(
        _durationMeta,
        duration.isAcceptableOrUnknown(data['duration']!, _durationMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    if (data.containsKey('days_of_week')) {
      context.handle(
        _daysOfWeekMeta,
        daysOfWeek.isAcceptableOrUnknown(
          data['days_of_week']!,
          _daysOfWeekMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_daysOfWeekMeta);
    }
    if (data.containsKey('blocked_app_packages')) {
      context.handle(
        _blockedAppPackagesMeta,
        blockedAppPackages.isAcceptableOrUnknown(
          data['blocked_app_packages']!,
          _blockedAppPackagesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_blockedAppPackagesMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('is_strict_mode')) {
      context.handle(
        _isStrictModeMeta,
        isStrictMode.isAcceptableOrUnknown(
          data['is_strict_mode']!,
          _isStrictModeMeta,
        ),
      );
    }
    if (data.containsKey('allow_pause')) {
      context.handle(
        _allowPauseMeta,
        allowPause.isAcceptableOrUnknown(data['allow_pause']!, _allowPauseMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusScheduleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusScheduleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_hour'],
      )!,
      startMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minute'],
      )!,
      endHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_hour'],
      )!,
      endMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_minute'],
      )!,
      duration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration'],
      )!,
      daysOfWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}days_of_week'],
      )!,
      blockedAppPackages: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blocked_app_packages'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      isStrictMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_strict_mode'],
      )!,
      allowPause: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_pause'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FocusSchedulesTable createAlias(String alias) {
    return $FocusSchedulesTable(attachedDatabase, alias);
  }
}

class FocusScheduleRow extends DataClass
    implements Insertable<FocusScheduleRow> {
  final int id;
  final String name;
  final int startHour;
  final int startMinute;
  final int endHour;
  final int endMinute;
  final int duration;
  final String daysOfWeek;
  final String blockedAppPackages;
  final bool isEnabled;
  final bool isStrictMode;
  final bool allowPause;
  final int createdAt;
  final int updatedAt;
  const FocusScheduleRow({
    required this.id,
    required this.name,
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
    required this.duration,
    required this.daysOfWeek,
    required this.blockedAppPackages,
    required this.isEnabled,
    required this.isStrictMode,
    required this.allowPause,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['start_hour'] = Variable<int>(startHour);
    map['start_minute'] = Variable<int>(startMinute);
    map['end_hour'] = Variable<int>(endHour);
    map['end_minute'] = Variable<int>(endMinute);
    map['duration'] = Variable<int>(duration);
    map['days_of_week'] = Variable<String>(daysOfWeek);
    map['blocked_app_packages'] = Variable<String>(blockedAppPackages);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['is_strict_mode'] = Variable<bool>(isStrictMode);
    map['allow_pause'] = Variable<bool>(allowPause);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FocusSchedulesCompanion toCompanion(bool nullToAbsent) {
    return FocusSchedulesCompanion(
      id: Value(id),
      name: Value(name),
      startHour: Value(startHour),
      startMinute: Value(startMinute),
      endHour: Value(endHour),
      endMinute: Value(endMinute),
      duration: Value(duration),
      daysOfWeek: Value(daysOfWeek),
      blockedAppPackages: Value(blockedAppPackages),
      isEnabled: Value(isEnabled),
      isStrictMode: Value(isStrictMode),
      allowPause: Value(allowPause),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FocusScheduleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusScheduleRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      startHour: serializer.fromJson<int>(json['startHour']),
      startMinute: serializer.fromJson<int>(json['startMinute']),
      endHour: serializer.fromJson<int>(json['endHour']),
      endMinute: serializer.fromJson<int>(json['endMinute']),
      duration: serializer.fromJson<int>(json['duration']),
      daysOfWeek: serializer.fromJson<String>(json['daysOfWeek']),
      blockedAppPackages: serializer.fromJson<String>(
        json['blockedAppPackages'],
      ),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      isStrictMode: serializer.fromJson<bool>(json['isStrictMode']),
      allowPause: serializer.fromJson<bool>(json['allowPause']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'startHour': serializer.toJson<int>(startHour),
      'startMinute': serializer.toJson<int>(startMinute),
      'endHour': serializer.toJson<int>(endHour),
      'endMinute': serializer.toJson<int>(endMinute),
      'duration': serializer.toJson<int>(duration),
      'daysOfWeek': serializer.toJson<String>(daysOfWeek),
      'blockedAppPackages': serializer.toJson<String>(blockedAppPackages),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'isStrictMode': serializer.toJson<bool>(isStrictMode),
      'allowPause': serializer.toJson<bool>(allowPause),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  FocusScheduleRow copyWith({
    int? id,
    String? name,
    int? startHour,
    int? startMinute,
    int? endHour,
    int? endMinute,
    int? duration,
    String? daysOfWeek,
    String? blockedAppPackages,
    bool? isEnabled,
    bool? isStrictMode,
    bool? allowPause,
    int? createdAt,
    int? updatedAt,
  }) => FocusScheduleRow(
    id: id ?? this.id,
    name: name ?? this.name,
    startHour: startHour ?? this.startHour,
    startMinute: startMinute ?? this.startMinute,
    endHour: endHour ?? this.endHour,
    endMinute: endMinute ?? this.endMinute,
    duration: duration ?? this.duration,
    daysOfWeek: daysOfWeek ?? this.daysOfWeek,
    blockedAppPackages: blockedAppPackages ?? this.blockedAppPackages,
    isEnabled: isEnabled ?? this.isEnabled,
    isStrictMode: isStrictMode ?? this.isStrictMode,
    allowPause: allowPause ?? this.allowPause,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FocusScheduleRow copyWithCompanion(FocusSchedulesCompanion data) {
    return FocusScheduleRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      startHour: data.startHour.present ? data.startHour.value : this.startHour,
      startMinute: data.startMinute.present
          ? data.startMinute.value
          : this.startMinute,
      endHour: data.endHour.present ? data.endHour.value : this.endHour,
      endMinute: data.endMinute.present ? data.endMinute.value : this.endMinute,
      duration: data.duration.present ? data.duration.value : this.duration,
      daysOfWeek: data.daysOfWeek.present
          ? data.daysOfWeek.value
          : this.daysOfWeek,
      blockedAppPackages: data.blockedAppPackages.present
          ? data.blockedAppPackages.value
          : this.blockedAppPackages,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      isStrictMode: data.isStrictMode.present
          ? data.isStrictMode.value
          : this.isStrictMode,
      allowPause: data.allowPause.present
          ? data.allowPause.value
          : this.allowPause,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusScheduleRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startHour: $startHour, ')
          ..write('startMinute: $startMinute, ')
          ..write('endHour: $endHour, ')
          ..write('endMinute: $endMinute, ')
          ..write('duration: $duration, ')
          ..write('daysOfWeek: $daysOfWeek, ')
          ..write('blockedAppPackages: $blockedAppPackages, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('isStrictMode: $isStrictMode, ')
          ..write('allowPause: $allowPause, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    startHour,
    startMinute,
    endHour,
    endMinute,
    duration,
    daysOfWeek,
    blockedAppPackages,
    isEnabled,
    isStrictMode,
    allowPause,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusScheduleRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.startHour == this.startHour &&
          other.startMinute == this.startMinute &&
          other.endHour == this.endHour &&
          other.endMinute == this.endMinute &&
          other.duration == this.duration &&
          other.daysOfWeek == this.daysOfWeek &&
          other.blockedAppPackages == this.blockedAppPackages &&
          other.isEnabled == this.isEnabled &&
          other.isStrictMode == this.isStrictMode &&
          other.allowPause == this.allowPause &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FocusSchedulesCompanion extends UpdateCompanion<FocusScheduleRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> startHour;
  final Value<int> startMinute;
  final Value<int> endHour;
  final Value<int> endMinute;
  final Value<int> duration;
  final Value<String> daysOfWeek;
  final Value<String> blockedAppPackages;
  final Value<bool> isEnabled;
  final Value<bool> isStrictMode;
  final Value<bool> allowPause;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const FocusSchedulesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.startHour = const Value.absent(),
    this.startMinute = const Value.absent(),
    this.endHour = const Value.absent(),
    this.endMinute = const Value.absent(),
    this.duration = const Value.absent(),
    this.daysOfWeek = const Value.absent(),
    this.blockedAppPackages = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.isStrictMode = const Value.absent(),
    this.allowPause = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FocusSchedulesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int startHour,
    required int startMinute,
    required int endHour,
    required int endMinute,
    required int duration,
    required String daysOfWeek,
    required String blockedAppPackages,
    this.isEnabled = const Value.absent(),
    this.isStrictMode = const Value.absent(),
    this.allowPause = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : name = Value(name),
       startHour = Value(startHour),
       startMinute = Value(startMinute),
       endHour = Value(endHour),
       endMinute = Value(endMinute),
       duration = Value(duration),
       daysOfWeek = Value(daysOfWeek),
       blockedAppPackages = Value(blockedAppPackages),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<FocusScheduleRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? startHour,
    Expression<int>? startMinute,
    Expression<int>? endHour,
    Expression<int>? endMinute,
    Expression<int>? duration,
    Expression<String>? daysOfWeek,
    Expression<String>? blockedAppPackages,
    Expression<bool>? isEnabled,
    Expression<bool>? isStrictMode,
    Expression<bool>? allowPause,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (startHour != null) 'start_hour': startHour,
      if (startMinute != null) 'start_minute': startMinute,
      if (endHour != null) 'end_hour': endHour,
      if (endMinute != null) 'end_minute': endMinute,
      if (duration != null) 'duration': duration,
      if (daysOfWeek != null) 'days_of_week': daysOfWeek,
      if (blockedAppPackages != null)
        'blocked_app_packages': blockedAppPackages,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (isStrictMode != null) 'is_strict_mode': isStrictMode,
      if (allowPause != null) 'allow_pause': allowPause,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FocusSchedulesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? startHour,
    Value<int>? startMinute,
    Value<int>? endHour,
    Value<int>? endMinute,
    Value<int>? duration,
    Value<String>? daysOfWeek,
    Value<String>? blockedAppPackages,
    Value<bool>? isEnabled,
    Value<bool>? isStrictMode,
    Value<bool>? allowPause,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return FocusSchedulesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      startHour: startHour ?? this.startHour,
      startMinute: startMinute ?? this.startMinute,
      endHour: endHour ?? this.endHour,
      endMinute: endMinute ?? this.endMinute,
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
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (startHour.present) {
      map['start_hour'] = Variable<int>(startHour.value);
    }
    if (startMinute.present) {
      map['start_minute'] = Variable<int>(startMinute.value);
    }
    if (endHour.present) {
      map['end_hour'] = Variable<int>(endHour.value);
    }
    if (endMinute.present) {
      map['end_minute'] = Variable<int>(endMinute.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    if (daysOfWeek.present) {
      map['days_of_week'] = Variable<String>(daysOfWeek.value);
    }
    if (blockedAppPackages.present) {
      map['blocked_app_packages'] = Variable<String>(blockedAppPackages.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (isStrictMode.present) {
      map['is_strict_mode'] = Variable<bool>(isStrictMode.value);
    }
    if (allowPause.present) {
      map['allow_pause'] = Variable<bool>(allowPause.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startHour: $startHour, ')
          ..write('startMinute: $startMinute, ')
          ..write('endHour: $endHour, ')
          ..write('endMinute: $endMinute, ')
          ..write('duration: $duration, ')
          ..write('daysOfWeek: $daysOfWeek, ')
          ..write('blockedAppPackages: $blockedAppPackages, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('isStrictMode: $isStrictMode, ')
          ..write('allowPause: $allowPause, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DailyUsageCacheTable extends DailyUsageCache
    with TableInfo<$DailyUsageCacheTable, DailyUsageCacheRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyUsageCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<int> date = GeneratedColumn<int>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalScreenTimeMeta = const VerificationMeta(
    'totalScreenTime',
  );
  @override
  late final GeneratedColumn<int> totalScreenTime = GeneratedColumn<int>(
    'total_screen_time',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalAppLaunchesMeta = const VerificationMeta(
    'totalAppLaunches',
  );
  @override
  late final GeneratedColumn<int> totalAppLaunches = GeneratedColumn<int>(
    'total_app_launches',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appUsageListMeta = const VerificationMeta(
    'appUsageList',
  );
  @override
  late final GeneratedColumn<String> appUsageList = GeneratedColumn<String>(
    'app_usage_list',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousDayScreenTimeMeta =
      const VerificationMeta('previousDayScreenTime');
  @override
  late final GeneratedColumn<int> previousDayScreenTime = GeneratedColumn<int>(
    'previous_day_screen_time',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _percentageChangeMeta = const VerificationMeta(
    'percentageChange',
  );
  @override
  late final GeneratedColumn<double> percentageChange = GeneratedColumn<double>(
    'percentage_change',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    date,
    totalScreenTime,
    totalAppLaunches,
    appUsageList,
    previousDayScreenTime,
    percentageChange,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_usage_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyUsageCacheRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('total_screen_time')) {
      context.handle(
        _totalScreenTimeMeta,
        totalScreenTime.isAcceptableOrUnknown(
          data['total_screen_time']!,
          _totalScreenTimeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalScreenTimeMeta);
    }
    if (data.containsKey('total_app_launches')) {
      context.handle(
        _totalAppLaunchesMeta,
        totalAppLaunches.isAcceptableOrUnknown(
          data['total_app_launches']!,
          _totalAppLaunchesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAppLaunchesMeta);
    }
    if (data.containsKey('app_usage_list')) {
      context.handle(
        _appUsageListMeta,
        appUsageList.isAcceptableOrUnknown(
          data['app_usage_list']!,
          _appUsageListMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_appUsageListMeta);
    }
    if (data.containsKey('previous_day_screen_time')) {
      context.handle(
        _previousDayScreenTimeMeta,
        previousDayScreenTime.isAcceptableOrUnknown(
          data['previous_day_screen_time']!,
          _previousDayScreenTimeMeta,
        ),
      );
    }
    if (data.containsKey('percentage_change')) {
      context.handle(
        _percentageChangeMeta,
        percentageChange.isAcceptableOrUnknown(
          data['percentage_change']!,
          _percentageChangeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date};
  @override
  DailyUsageCacheRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyUsageCacheRow(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}date'],
      )!,
      totalScreenTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_screen_time'],
      )!,
      totalAppLaunches: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_app_launches'],
      )!,
      appUsageList: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app_usage_list'],
      )!,
      previousDayScreenTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}previous_day_screen_time'],
      ),
      percentageChange: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}percentage_change'],
      ),
    );
  }

  @override
  $DailyUsageCacheTable createAlias(String alias) {
    return $DailyUsageCacheTable(attachedDatabase, alias);
  }
}

class DailyUsageCacheRow extends DataClass
    implements Insertable<DailyUsageCacheRow> {
  final int date;
  final int totalScreenTime;
  final int totalAppLaunches;
  final String appUsageList;
  final int? previousDayScreenTime;
  final double? percentageChange;
  const DailyUsageCacheRow({
    required this.date,
    required this.totalScreenTime,
    required this.totalAppLaunches,
    required this.appUsageList,
    this.previousDayScreenTime,
    this.percentageChange,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<int>(date);
    map['total_screen_time'] = Variable<int>(totalScreenTime);
    map['total_app_launches'] = Variable<int>(totalAppLaunches);
    map['app_usage_list'] = Variable<String>(appUsageList);
    if (!nullToAbsent || previousDayScreenTime != null) {
      map['previous_day_screen_time'] = Variable<int>(previousDayScreenTime);
    }
    if (!nullToAbsent || percentageChange != null) {
      map['percentage_change'] = Variable<double>(percentageChange);
    }
    return map;
  }

  DailyUsageCacheCompanion toCompanion(bool nullToAbsent) {
    return DailyUsageCacheCompanion(
      date: Value(date),
      totalScreenTime: Value(totalScreenTime),
      totalAppLaunches: Value(totalAppLaunches),
      appUsageList: Value(appUsageList),
      previousDayScreenTime: previousDayScreenTime == null && nullToAbsent
          ? const Value.absent()
          : Value(previousDayScreenTime),
      percentageChange: percentageChange == null && nullToAbsent
          ? const Value.absent()
          : Value(percentageChange),
    );
  }

  factory DailyUsageCacheRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyUsageCacheRow(
      date: serializer.fromJson<int>(json['date']),
      totalScreenTime: serializer.fromJson<int>(json['totalScreenTime']),
      totalAppLaunches: serializer.fromJson<int>(json['totalAppLaunches']),
      appUsageList: serializer.fromJson<String>(json['appUsageList']),
      previousDayScreenTime: serializer.fromJson<int?>(
        json['previousDayScreenTime'],
      ),
      percentageChange: serializer.fromJson<double?>(json['percentageChange']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<int>(date),
      'totalScreenTime': serializer.toJson<int>(totalScreenTime),
      'totalAppLaunches': serializer.toJson<int>(totalAppLaunches),
      'appUsageList': serializer.toJson<String>(appUsageList),
      'previousDayScreenTime': serializer.toJson<int?>(previousDayScreenTime),
      'percentageChange': serializer.toJson<double?>(percentageChange),
    };
  }

  DailyUsageCacheRow copyWith({
    int? date,
    int? totalScreenTime,
    int? totalAppLaunches,
    String? appUsageList,
    Value<int?> previousDayScreenTime = const Value.absent(),
    Value<double?> percentageChange = const Value.absent(),
  }) => DailyUsageCacheRow(
    date: date ?? this.date,
    totalScreenTime: totalScreenTime ?? this.totalScreenTime,
    totalAppLaunches: totalAppLaunches ?? this.totalAppLaunches,
    appUsageList: appUsageList ?? this.appUsageList,
    previousDayScreenTime: previousDayScreenTime.present
        ? previousDayScreenTime.value
        : this.previousDayScreenTime,
    percentageChange: percentageChange.present
        ? percentageChange.value
        : this.percentageChange,
  );
  DailyUsageCacheRow copyWithCompanion(DailyUsageCacheCompanion data) {
    return DailyUsageCacheRow(
      date: data.date.present ? data.date.value : this.date,
      totalScreenTime: data.totalScreenTime.present
          ? data.totalScreenTime.value
          : this.totalScreenTime,
      totalAppLaunches: data.totalAppLaunches.present
          ? data.totalAppLaunches.value
          : this.totalAppLaunches,
      appUsageList: data.appUsageList.present
          ? data.appUsageList.value
          : this.appUsageList,
      previousDayScreenTime: data.previousDayScreenTime.present
          ? data.previousDayScreenTime.value
          : this.previousDayScreenTime,
      percentageChange: data.percentageChange.present
          ? data.percentageChange.value
          : this.percentageChange,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyUsageCacheRow(')
          ..write('date: $date, ')
          ..write('totalScreenTime: $totalScreenTime, ')
          ..write('totalAppLaunches: $totalAppLaunches, ')
          ..write('appUsageList: $appUsageList, ')
          ..write('previousDayScreenTime: $previousDayScreenTime, ')
          ..write('percentageChange: $percentageChange')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    date,
    totalScreenTime,
    totalAppLaunches,
    appUsageList,
    previousDayScreenTime,
    percentageChange,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyUsageCacheRow &&
          other.date == this.date &&
          other.totalScreenTime == this.totalScreenTime &&
          other.totalAppLaunches == this.totalAppLaunches &&
          other.appUsageList == this.appUsageList &&
          other.previousDayScreenTime == this.previousDayScreenTime &&
          other.percentageChange == this.percentageChange);
}

class DailyUsageCacheCompanion extends UpdateCompanion<DailyUsageCacheRow> {
  final Value<int> date;
  final Value<int> totalScreenTime;
  final Value<int> totalAppLaunches;
  final Value<String> appUsageList;
  final Value<int?> previousDayScreenTime;
  final Value<double?> percentageChange;
  const DailyUsageCacheCompanion({
    this.date = const Value.absent(),
    this.totalScreenTime = const Value.absent(),
    this.totalAppLaunches = const Value.absent(),
    this.appUsageList = const Value.absent(),
    this.previousDayScreenTime = const Value.absent(),
    this.percentageChange = const Value.absent(),
  });
  DailyUsageCacheCompanion.insert({
    this.date = const Value.absent(),
    required int totalScreenTime,
    required int totalAppLaunches,
    required String appUsageList,
    this.previousDayScreenTime = const Value.absent(),
    this.percentageChange = const Value.absent(),
  }) : totalScreenTime = Value(totalScreenTime),
       totalAppLaunches = Value(totalAppLaunches),
       appUsageList = Value(appUsageList);
  static Insertable<DailyUsageCacheRow> custom({
    Expression<int>? date,
    Expression<int>? totalScreenTime,
    Expression<int>? totalAppLaunches,
    Expression<String>? appUsageList,
    Expression<int>? previousDayScreenTime,
    Expression<double>? percentageChange,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (totalScreenTime != null) 'total_screen_time': totalScreenTime,
      if (totalAppLaunches != null) 'total_app_launches': totalAppLaunches,
      if (appUsageList != null) 'app_usage_list': appUsageList,
      if (previousDayScreenTime != null)
        'previous_day_screen_time': previousDayScreenTime,
      if (percentageChange != null) 'percentage_change': percentageChange,
    });
  }

  DailyUsageCacheCompanion copyWith({
    Value<int>? date,
    Value<int>? totalScreenTime,
    Value<int>? totalAppLaunches,
    Value<String>? appUsageList,
    Value<int?>? previousDayScreenTime,
    Value<double?>? percentageChange,
  }) {
    return DailyUsageCacheCompanion(
      date: date ?? this.date,
      totalScreenTime: totalScreenTime ?? this.totalScreenTime,
      totalAppLaunches: totalAppLaunches ?? this.totalAppLaunches,
      appUsageList: appUsageList ?? this.appUsageList,
      previousDayScreenTime:
          previousDayScreenTime ?? this.previousDayScreenTime,
      percentageChange: percentageChange ?? this.percentageChange,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<int>(date.value);
    }
    if (totalScreenTime.present) {
      map['total_screen_time'] = Variable<int>(totalScreenTime.value);
    }
    if (totalAppLaunches.present) {
      map['total_app_launches'] = Variable<int>(totalAppLaunches.value);
    }
    if (appUsageList.present) {
      map['app_usage_list'] = Variable<String>(appUsageList.value);
    }
    if (previousDayScreenTime.present) {
      map['previous_day_screen_time'] = Variable<int>(
        previousDayScreenTime.value,
      );
    }
    if (percentageChange.present) {
      map['percentage_change'] = Variable<double>(percentageChange.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyUsageCacheCompanion(')
          ..write('date: $date, ')
          ..write('totalScreenTime: $totalScreenTime, ')
          ..write('totalAppLaunches: $totalAppLaunches, ')
          ..write('appUsageList: $appUsageList, ')
          ..write('previousDayScreenTime: $previousDayScreenTime, ')
          ..write('percentageChange: $percentageChange')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FocusSessionsTable focusSessions = $FocusSessionsTable(this);
  late final $SelectedAppsTable selectedApps = $SelectedAppsTable(this);
  late final $SavedAppGroupsTable savedAppGroups = $SavedAppGroupsTable(this);
  late final $UserSettingsTableTable userSettingsTable =
      $UserSettingsTableTable(this);
  late final $DailyGoalsTable dailyGoals = $DailyGoalsTable(this);
  late final $FocusSchedulesTable focusSchedules = $FocusSchedulesTable(this);
  late final $DailyUsageCacheTable dailyUsageCache = $DailyUsageCacheTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    focusSessions,
    selectedApps,
    savedAppGroups,
    userSettingsTable,
    dailyGoals,
    focusSchedules,
    dailyUsageCache,
  ];
}

typedef $$FocusSessionsTableCreateCompanionBuilder =
    FocusSessionsCompanion Function({
      Value<int> id,
      required int startTime,
      Value<int?> endTime,
      required int plannedDuration,
      required int actualDuration,
      required String blockedApps,
      required String status,
      required String mode,
      required bool isStrictMode,
      required bool allowPause,
      Value<int?> pausedAt,
      Value<int?> pausedDuration,
    });
typedef $$FocusSessionsTableUpdateCompanionBuilder =
    FocusSessionsCompanion Function({
      Value<int> id,
      Value<int> startTime,
      Value<int?> endTime,
      Value<int> plannedDuration,
      Value<int> actualDuration,
      Value<String> blockedApps,
      Value<String> status,
      Value<String> mode,
      Value<bool> isStrictMode,
      Value<bool> allowPause,
      Value<int?> pausedAt,
      Value<int?> pausedDuration,
    });

class $$FocusSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plannedDuration => $composableBuilder(
    column: $table.plannedDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualDuration => $composableBuilder(
    column: $table.actualDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blockedApps => $composableBuilder(
    column: $table.blockedApps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isStrictMode => $composableBuilder(
    column: $table.isStrictMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowPause => $composableBuilder(
    column: $table.allowPause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pausedDuration => $composableBuilder(
    column: $table.pausedDuration,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FocusSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedDuration => $composableBuilder(
    column: $table.plannedDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualDuration => $composableBuilder(
    column: $table.actualDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockedApps => $composableBuilder(
    column: $table.blockedApps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isStrictMode => $composableBuilder(
    column: $table.isStrictMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowPause => $composableBuilder(
    column: $table.allowPause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pausedDuration => $composableBuilder(
    column: $table.pausedDuration,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FocusSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<int> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<int> get plannedDuration => $composableBuilder(
    column: $table.plannedDuration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualDuration => $composableBuilder(
    column: $table.actualDuration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get blockedApps => $composableBuilder(
    column: $table.blockedApps,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<bool> get isStrictMode => $composableBuilder(
    column: $table.isStrictMode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowPause => $composableBuilder(
    column: $table.allowPause,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pausedAt =>
      $composableBuilder(column: $table.pausedAt, builder: (column) => column);

  GeneratedColumn<int> get pausedDuration => $composableBuilder(
    column: $table.pausedDuration,
    builder: (column) => column,
  );
}

class $$FocusSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FocusSessionsTable,
          FocusSessionRow,
          $$FocusSessionsTableFilterComposer,
          $$FocusSessionsTableOrderingComposer,
          $$FocusSessionsTableAnnotationComposer,
          $$FocusSessionsTableCreateCompanionBuilder,
          $$FocusSessionsTableUpdateCompanionBuilder,
          (
            FocusSessionRow,
            BaseReferences<_$AppDatabase, $FocusSessionsTable, FocusSessionRow>,
          ),
          FocusSessionRow,
          PrefetchHooks Function()
        > {
  $$FocusSessionsTableTableManager(_$AppDatabase db, $FocusSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> startTime = const Value.absent(),
                Value<int?> endTime = const Value.absent(),
                Value<int> plannedDuration = const Value.absent(),
                Value<int> actualDuration = const Value.absent(),
                Value<String> blockedApps = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<bool> isStrictMode = const Value.absent(),
                Value<bool> allowPause = const Value.absent(),
                Value<int?> pausedAt = const Value.absent(),
                Value<int?> pausedDuration = const Value.absent(),
              }) => FocusSessionsCompanion(
                id: id,
                startTime: startTime,
                endTime: endTime,
                plannedDuration: plannedDuration,
                actualDuration: actualDuration,
                blockedApps: blockedApps,
                status: status,
                mode: mode,
                isStrictMode: isStrictMode,
                allowPause: allowPause,
                pausedAt: pausedAt,
                pausedDuration: pausedDuration,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int startTime,
                Value<int?> endTime = const Value.absent(),
                required int plannedDuration,
                required int actualDuration,
                required String blockedApps,
                required String status,
                required String mode,
                required bool isStrictMode,
                required bool allowPause,
                Value<int?> pausedAt = const Value.absent(),
                Value<int?> pausedDuration = const Value.absent(),
              }) => FocusSessionsCompanion.insert(
                id: id,
                startTime: startTime,
                endTime: endTime,
                plannedDuration: plannedDuration,
                actualDuration: actualDuration,
                blockedApps: blockedApps,
                status: status,
                mode: mode,
                isStrictMode: isStrictMode,
                allowPause: allowPause,
                pausedAt: pausedAt,
                pausedDuration: pausedDuration,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FocusSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FocusSessionsTable,
      FocusSessionRow,
      $$FocusSessionsTableFilterComposer,
      $$FocusSessionsTableOrderingComposer,
      $$FocusSessionsTableAnnotationComposer,
      $$FocusSessionsTableCreateCompanionBuilder,
      $$FocusSessionsTableUpdateCompanionBuilder,
      (
        FocusSessionRow,
        BaseReferences<_$AppDatabase, $FocusSessionsTable, FocusSessionRow>,
      ),
      FocusSessionRow,
      PrefetchHooks Function()
    >;
typedef $$SelectedAppsTableCreateCompanionBuilder =
    SelectedAppsCompanion Function({
      required String packageName,
      required String appName,
      Value<String?> iconPath,
      required int selectedAt,
      Value<bool> isBlocked,
      Value<int> rowid,
    });
typedef $$SelectedAppsTableUpdateCompanionBuilder =
    SelectedAppsCompanion Function({
      Value<String> packageName,
      Value<String> appName,
      Value<String?> iconPath,
      Value<int> selectedAt,
      Value<bool> isBlocked,
      Value<int> rowid,
    });

class $$SelectedAppsTableFilterComposer
    extends Composer<_$AppDatabase, $SelectedAppsTable> {
  $$SelectedAppsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appName => $composableBuilder(
    column: $table.appName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconPath => $composableBuilder(
    column: $table.iconPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selectedAt => $composableBuilder(
    column: $table.selectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SelectedAppsTableOrderingComposer
    extends Composer<_$AppDatabase, $SelectedAppsTable> {
  $$SelectedAppsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appName => $composableBuilder(
    column: $table.appName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconPath => $composableBuilder(
    column: $table.iconPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selectedAt => $composableBuilder(
    column: $table.selectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SelectedAppsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SelectedAppsTable> {
  $$SelectedAppsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get appName =>
      $composableBuilder(column: $table.appName, builder: (column) => column);

  GeneratedColumn<String> get iconPath =>
      $composableBuilder(column: $table.iconPath, builder: (column) => column);

  GeneratedColumn<int> get selectedAt => $composableBuilder(
    column: $table.selectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBlocked =>
      $composableBuilder(column: $table.isBlocked, builder: (column) => column);
}

class $$SelectedAppsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SelectedAppsTable,
          SelectedAppRow,
          $$SelectedAppsTableFilterComposer,
          $$SelectedAppsTableOrderingComposer,
          $$SelectedAppsTableAnnotationComposer,
          $$SelectedAppsTableCreateCompanionBuilder,
          $$SelectedAppsTableUpdateCompanionBuilder,
          (
            SelectedAppRow,
            BaseReferences<_$AppDatabase, $SelectedAppsTable, SelectedAppRow>,
          ),
          SelectedAppRow,
          PrefetchHooks Function()
        > {
  $$SelectedAppsTableTableManager(_$AppDatabase db, $SelectedAppsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SelectedAppsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SelectedAppsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SelectedAppsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> packageName = const Value.absent(),
                Value<String> appName = const Value.absent(),
                Value<String?> iconPath = const Value.absent(),
                Value<int> selectedAt = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SelectedAppsCompanion(
                packageName: packageName,
                appName: appName,
                iconPath: iconPath,
                selectedAt: selectedAt,
                isBlocked: isBlocked,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String packageName,
                required String appName,
                Value<String?> iconPath = const Value.absent(),
                required int selectedAt,
                Value<bool> isBlocked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SelectedAppsCompanion.insert(
                packageName: packageName,
                appName: appName,
                iconPath: iconPath,
                selectedAt: selectedAt,
                isBlocked: isBlocked,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SelectedAppsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SelectedAppsTable,
      SelectedAppRow,
      $$SelectedAppsTableFilterComposer,
      $$SelectedAppsTableOrderingComposer,
      $$SelectedAppsTableAnnotationComposer,
      $$SelectedAppsTableCreateCompanionBuilder,
      $$SelectedAppsTableUpdateCompanionBuilder,
      (
        SelectedAppRow,
        BaseReferences<_$AppDatabase, $SelectedAppsTable, SelectedAppRow>,
      ),
      SelectedAppRow,
      PrefetchHooks Function()
    >;
typedef $$SavedAppGroupsTableCreateCompanionBuilder =
    SavedAppGroupsCompanion Function({
      Value<int> id,
      required String name,
      required String packageNames,
      required int createdAt,
      required int updatedAt,
      Value<bool> isDefault,
    });
typedef $$SavedAppGroupsTableUpdateCompanionBuilder =
    SavedAppGroupsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> packageNames,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<bool> isDefault,
    });

class $$SavedAppGroupsTableFilterComposer
    extends Composer<_$AppDatabase, $SavedAppGroupsTable> {
  $$SavedAppGroupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageNames => $composableBuilder(
    column: $table.packageNames,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedAppGroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedAppGroupsTable> {
  $$SavedAppGroupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageNames => $composableBuilder(
    column: $table.packageNames,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedAppGroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedAppGroupsTable> {
  $$SavedAppGroupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get packageNames => $composableBuilder(
    column: $table.packageNames,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);
}

class $$SavedAppGroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedAppGroupsTable,
          SavedAppGroupRow,
          $$SavedAppGroupsTableFilterComposer,
          $$SavedAppGroupsTableOrderingComposer,
          $$SavedAppGroupsTableAnnotationComposer,
          $$SavedAppGroupsTableCreateCompanionBuilder,
          $$SavedAppGroupsTableUpdateCompanionBuilder,
          (
            SavedAppGroupRow,
            BaseReferences<
              _$AppDatabase,
              $SavedAppGroupsTable,
              SavedAppGroupRow
            >,
          ),
          SavedAppGroupRow,
          PrefetchHooks Function()
        > {
  $$SavedAppGroupsTableTableManager(
    _$AppDatabase db,
    $SavedAppGroupsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedAppGroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedAppGroupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedAppGroupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> packageNames = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
              }) => SavedAppGroupsCompanion(
                id: id,
                name: name,
                packageNames: packageNames,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDefault: isDefault,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String packageNames,
                required int createdAt,
                required int updatedAt,
                Value<bool> isDefault = const Value.absent(),
              }) => SavedAppGroupsCompanion.insert(
                id: id,
                name: name,
                packageNames: packageNames,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDefault: isDefault,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedAppGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedAppGroupsTable,
      SavedAppGroupRow,
      $$SavedAppGroupsTableFilterComposer,
      $$SavedAppGroupsTableOrderingComposer,
      $$SavedAppGroupsTableAnnotationComposer,
      $$SavedAppGroupsTableCreateCompanionBuilder,
      $$SavedAppGroupsTableUpdateCompanionBuilder,
      (
        SavedAppGroupRow,
        BaseReferences<_$AppDatabase, $SavedAppGroupsTable, SavedAppGroupRow>,
      ),
      SavedAppGroupRow,
      PrefetchHooks Function()
    >;
typedef $$UserSettingsTableTableCreateCompanionBuilder =
    UserSettingsTableCompanion Function({
      Value<int> defaultFocusDuration,
      Value<String> customFocusDurations,
      Value<int> shortBreakDuration,
      Value<int> longBreakDuration,
      Value<int> longBreakInterval,
      Value<bool> strictModeDefault,
      Value<bool> allowPause,
      Value<bool> autoStartNextSession,
      Value<String> blockedAppPackages,
      Value<String> savedGroupIds,
      Value<String> dailyAppLimits,
      Value<int> dailyScreenTimeGoal,
      Value<int> dailyFocusTimeGoal,
      Value<String> themeMode,
      Value<bool> sessionCompletionNotifications,
      Value<bool> breakReminders,
      Value<bool> goalNotifications,
      Value<String?> customNotificationSound,
      Value<bool> hasUsageAccess,
      Value<bool> hasAccessibilityService,
      Value<bool> hasNotificationPermission,
      Value<bool> hasOverlayPermission,
      Value<bool> hasCompletedOnboarding,
      Value<bool> hasCompletedPermissionSetup,
      Value<int> schemaVersion,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$UserSettingsTableTableUpdateCompanionBuilder =
    UserSettingsTableCompanion Function({
      Value<int> defaultFocusDuration,
      Value<String> customFocusDurations,
      Value<int> shortBreakDuration,
      Value<int> longBreakDuration,
      Value<int> longBreakInterval,
      Value<bool> strictModeDefault,
      Value<bool> allowPause,
      Value<bool> autoStartNextSession,
      Value<String> blockedAppPackages,
      Value<String> savedGroupIds,
      Value<String> dailyAppLimits,
      Value<int> dailyScreenTimeGoal,
      Value<int> dailyFocusTimeGoal,
      Value<String> themeMode,
      Value<bool> sessionCompletionNotifications,
      Value<bool> breakReminders,
      Value<bool> goalNotifications,
      Value<String?> customNotificationSound,
      Value<bool> hasUsageAccess,
      Value<bool> hasAccessibilityService,
      Value<bool> hasNotificationPermission,
      Value<bool> hasOverlayPermission,
      Value<bool> hasCompletedOnboarding,
      Value<bool> hasCompletedPermissionSetup,
      Value<int> schemaVersion,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$UserSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get defaultFocusDuration => $composableBuilder(
    column: $table.defaultFocusDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customFocusDurations => $composableBuilder(
    column: $table.customFocusDurations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shortBreakDuration => $composableBuilder(
    column: $table.shortBreakDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get longBreakDuration => $composableBuilder(
    column: $table.longBreakDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get longBreakInterval => $composableBuilder(
    column: $table.longBreakInterval,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get strictModeDefault => $composableBuilder(
    column: $table.strictModeDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowPause => $composableBuilder(
    column: $table.allowPause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoStartNextSession => $composableBuilder(
    column: $table.autoStartNextSession,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blockedAppPackages => $composableBuilder(
    column: $table.blockedAppPackages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get savedGroupIds => $composableBuilder(
    column: $table.savedGroupIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dailyAppLimits => $composableBuilder(
    column: $table.dailyAppLimits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyScreenTimeGoal => $composableBuilder(
    column: $table.dailyScreenTimeGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyFocusTimeGoal => $composableBuilder(
    column: $table.dailyFocusTimeGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sessionCompletionNotifications => $composableBuilder(
    column: $table.sessionCompletionNotifications,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get breakReminders => $composableBuilder(
    column: $table.breakReminders,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get goalNotifications => $composableBuilder(
    column: $table.goalNotifications,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customNotificationSound => $composableBuilder(
    column: $table.customNotificationSound,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasUsageAccess => $composableBuilder(
    column: $table.hasUsageAccess,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasAccessibilityService => $composableBuilder(
    column: $table.hasAccessibilityService,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasNotificationPermission => $composableBuilder(
    column: $table.hasNotificationPermission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasOverlayPermission => $composableBuilder(
    column: $table.hasOverlayPermission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasCompletedPermissionSetup => $composableBuilder(
    column: $table.hasCompletedPermissionSetup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get defaultFocusDuration => $composableBuilder(
    column: $table.defaultFocusDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customFocusDurations => $composableBuilder(
    column: $table.customFocusDurations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shortBreakDuration => $composableBuilder(
    column: $table.shortBreakDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get longBreakDuration => $composableBuilder(
    column: $table.longBreakDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get longBreakInterval => $composableBuilder(
    column: $table.longBreakInterval,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get strictModeDefault => $composableBuilder(
    column: $table.strictModeDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowPause => $composableBuilder(
    column: $table.allowPause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoStartNextSession => $composableBuilder(
    column: $table.autoStartNextSession,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockedAppPackages => $composableBuilder(
    column: $table.blockedAppPackages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get savedGroupIds => $composableBuilder(
    column: $table.savedGroupIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dailyAppLimits => $composableBuilder(
    column: $table.dailyAppLimits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyScreenTimeGoal => $composableBuilder(
    column: $table.dailyScreenTimeGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyFocusTimeGoal => $composableBuilder(
    column: $table.dailyFocusTimeGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sessionCompletionNotifications =>
      $composableBuilder(
        column: $table.sessionCompletionNotifications,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<bool> get breakReminders => $composableBuilder(
    column: $table.breakReminders,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get goalNotifications => $composableBuilder(
    column: $table.goalNotifications,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customNotificationSound => $composableBuilder(
    column: $table.customNotificationSound,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasUsageAccess => $composableBuilder(
    column: $table.hasUsageAccess,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasAccessibilityService => $composableBuilder(
    column: $table.hasAccessibilityService,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasNotificationPermission => $composableBuilder(
    column: $table.hasNotificationPermission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasOverlayPermission => $composableBuilder(
    column: $table.hasOverlayPermission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasCompletedPermissionSetup => $composableBuilder(
    column: $table.hasCompletedPermissionSetup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get defaultFocusDuration => $composableBuilder(
    column: $table.defaultFocusDuration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customFocusDurations => $composableBuilder(
    column: $table.customFocusDurations,
    builder: (column) => column,
  );

  GeneratedColumn<int> get shortBreakDuration => $composableBuilder(
    column: $table.shortBreakDuration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get longBreakDuration => $composableBuilder(
    column: $table.longBreakDuration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get longBreakInterval => $composableBuilder(
    column: $table.longBreakInterval,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get strictModeDefault => $composableBuilder(
    column: $table.strictModeDefault,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowPause => $composableBuilder(
    column: $table.allowPause,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoStartNextSession => $composableBuilder(
    column: $table.autoStartNextSession,
    builder: (column) => column,
  );

  GeneratedColumn<String> get blockedAppPackages => $composableBuilder(
    column: $table.blockedAppPackages,
    builder: (column) => column,
  );

  GeneratedColumn<String> get savedGroupIds => $composableBuilder(
    column: $table.savedGroupIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dailyAppLimits => $composableBuilder(
    column: $table.dailyAppLimits,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyScreenTimeGoal => $composableBuilder(
    column: $table.dailyScreenTimeGoal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyFocusTimeGoal => $composableBuilder(
    column: $table.dailyFocusTimeGoal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<bool> get sessionCompletionNotifications =>
      $composableBuilder(
        column: $table.sessionCompletionNotifications,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get breakReminders => $composableBuilder(
    column: $table.breakReminders,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get goalNotifications => $composableBuilder(
    column: $table.goalNotifications,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customNotificationSound => $composableBuilder(
    column: $table.customNotificationSound,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasUsageAccess => $composableBuilder(
    column: $table.hasUsageAccess,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasAccessibilityService => $composableBuilder(
    column: $table.hasAccessibilityService,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasNotificationPermission => $composableBuilder(
    column: $table.hasNotificationPermission,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasOverlayPermission => $composableBuilder(
    column: $table.hasOverlayPermission,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasCompletedPermissionSetup => $composableBuilder(
    column: $table.hasCompletedPermissionSetup,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserSettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserSettingsTableTable,
          UserSettingsRow,
          $$UserSettingsTableTableFilterComposer,
          $$UserSettingsTableTableOrderingComposer,
          $$UserSettingsTableTableAnnotationComposer,
          $$UserSettingsTableTableCreateCompanionBuilder,
          $$UserSettingsTableTableUpdateCompanionBuilder,
          (
            UserSettingsRow,
            BaseReferences<
              _$AppDatabase,
              $UserSettingsTableTable,
              UserSettingsRow
            >,
          ),
          UserSettingsRow,
          PrefetchHooks Function()
        > {
  $$UserSettingsTableTableTableManager(
    _$AppDatabase db,
    $UserSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSettingsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> defaultFocusDuration = const Value.absent(),
                Value<String> customFocusDurations = const Value.absent(),
                Value<int> shortBreakDuration = const Value.absent(),
                Value<int> longBreakDuration = const Value.absent(),
                Value<int> longBreakInterval = const Value.absent(),
                Value<bool> strictModeDefault = const Value.absent(),
                Value<bool> allowPause = const Value.absent(),
                Value<bool> autoStartNextSession = const Value.absent(),
                Value<String> blockedAppPackages = const Value.absent(),
                Value<String> savedGroupIds = const Value.absent(),
                Value<String> dailyAppLimits = const Value.absent(),
                Value<int> dailyScreenTimeGoal = const Value.absent(),
                Value<int> dailyFocusTimeGoal = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> sessionCompletionNotifications =
                    const Value.absent(),
                Value<bool> breakReminders = const Value.absent(),
                Value<bool> goalNotifications = const Value.absent(),
                Value<String?> customNotificationSound = const Value.absent(),
                Value<bool> hasUsageAccess = const Value.absent(),
                Value<bool> hasAccessibilityService = const Value.absent(),
                Value<bool> hasNotificationPermission = const Value.absent(),
                Value<bool> hasOverlayPermission = const Value.absent(),
                Value<bool> hasCompletedOnboarding = const Value.absent(),
                Value<bool> hasCompletedPermissionSetup = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsTableCompanion(
                defaultFocusDuration: defaultFocusDuration,
                customFocusDurations: customFocusDurations,
                shortBreakDuration: shortBreakDuration,
                longBreakDuration: longBreakDuration,
                longBreakInterval: longBreakInterval,
                strictModeDefault: strictModeDefault,
                allowPause: allowPause,
                autoStartNextSession: autoStartNextSession,
                blockedAppPackages: blockedAppPackages,
                savedGroupIds: savedGroupIds,
                dailyAppLimits: dailyAppLimits,
                dailyScreenTimeGoal: dailyScreenTimeGoal,
                dailyFocusTimeGoal: dailyFocusTimeGoal,
                themeMode: themeMode,
                sessionCompletionNotifications: sessionCompletionNotifications,
                breakReminders: breakReminders,
                goalNotifications: goalNotifications,
                customNotificationSound: customNotificationSound,
                hasUsageAccess: hasUsageAccess,
                hasAccessibilityService: hasAccessibilityService,
                hasNotificationPermission: hasNotificationPermission,
                hasOverlayPermission: hasOverlayPermission,
                hasCompletedOnboarding: hasCompletedOnboarding,
                hasCompletedPermissionSetup: hasCompletedPermissionSetup,
                schemaVersion: schemaVersion,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> defaultFocusDuration = const Value.absent(),
                Value<String> customFocusDurations = const Value.absent(),
                Value<int> shortBreakDuration = const Value.absent(),
                Value<int> longBreakDuration = const Value.absent(),
                Value<int> longBreakInterval = const Value.absent(),
                Value<bool> strictModeDefault = const Value.absent(),
                Value<bool> allowPause = const Value.absent(),
                Value<bool> autoStartNextSession = const Value.absent(),
                Value<String> blockedAppPackages = const Value.absent(),
                Value<String> savedGroupIds = const Value.absent(),
                Value<String> dailyAppLimits = const Value.absent(),
                Value<int> dailyScreenTimeGoal = const Value.absent(),
                Value<int> dailyFocusTimeGoal = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> sessionCompletionNotifications =
                    const Value.absent(),
                Value<bool> breakReminders = const Value.absent(),
                Value<bool> goalNotifications = const Value.absent(),
                Value<String?> customNotificationSound = const Value.absent(),
                Value<bool> hasUsageAccess = const Value.absent(),
                Value<bool> hasAccessibilityService = const Value.absent(),
                Value<bool> hasNotificationPermission = const Value.absent(),
                Value<bool> hasOverlayPermission = const Value.absent(),
                Value<bool> hasCompletedOnboarding = const Value.absent(),
                Value<bool> hasCompletedPermissionSetup = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsTableCompanion.insert(
                defaultFocusDuration: defaultFocusDuration,
                customFocusDurations: customFocusDurations,
                shortBreakDuration: shortBreakDuration,
                longBreakDuration: longBreakDuration,
                longBreakInterval: longBreakInterval,
                strictModeDefault: strictModeDefault,
                allowPause: allowPause,
                autoStartNextSession: autoStartNextSession,
                blockedAppPackages: blockedAppPackages,
                savedGroupIds: savedGroupIds,
                dailyAppLimits: dailyAppLimits,
                dailyScreenTimeGoal: dailyScreenTimeGoal,
                dailyFocusTimeGoal: dailyFocusTimeGoal,
                themeMode: themeMode,
                sessionCompletionNotifications: sessionCompletionNotifications,
                breakReminders: breakReminders,
                goalNotifications: goalNotifications,
                customNotificationSound: customNotificationSound,
                hasUsageAccess: hasUsageAccess,
                hasAccessibilityService: hasAccessibilityService,
                hasNotificationPermission: hasNotificationPermission,
                hasOverlayPermission: hasOverlayPermission,
                hasCompletedOnboarding: hasCompletedOnboarding,
                hasCompletedPermissionSetup: hasCompletedPermissionSetup,
                schemaVersion: schemaVersion,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserSettingsTableTable,
      UserSettingsRow,
      $$UserSettingsTableTableFilterComposer,
      $$UserSettingsTableTableOrderingComposer,
      $$UserSettingsTableTableAnnotationComposer,
      $$UserSettingsTableTableCreateCompanionBuilder,
      $$UserSettingsTableTableUpdateCompanionBuilder,
      (
        UserSettingsRow,
        BaseReferences<_$AppDatabase, $UserSettingsTableTable, UserSettingsRow>,
      ),
      UserSettingsRow,
      PrefetchHooks Function()
    >;
typedef $$DailyGoalsTableCreateCompanionBuilder =
    DailyGoalsCompanion Function({
      Value<int> id,
      required int date,
      required int screenTimeGoalMs,
      required int focusTimeGoalSec,
      Value<int> actualScreenTimeMs,
      Value<int> actualFocusTimeSec,
      Value<bool> screenTimeExceeded,
      Value<bool> focusTimeMet,
      required int createdAt,
      required int updatedAt,
    });
typedef $$DailyGoalsTableUpdateCompanionBuilder =
    DailyGoalsCompanion Function({
      Value<int> id,
      Value<int> date,
      Value<int> screenTimeGoalMs,
      Value<int> focusTimeGoalSec,
      Value<int> actualScreenTimeMs,
      Value<int> actualFocusTimeSec,
      Value<bool> screenTimeExceeded,
      Value<bool> focusTimeMet,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $$DailyGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyGoalsTable> {
  $$DailyGoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get screenTimeGoalMs => $composableBuilder(
    column: $table.screenTimeGoalMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get focusTimeGoalSec => $composableBuilder(
    column: $table.focusTimeGoalSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualScreenTimeMs => $composableBuilder(
    column: $table.actualScreenTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualFocusTimeSec => $composableBuilder(
    column: $table.actualFocusTimeSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get screenTimeExceeded => $composableBuilder(
    column: $table.screenTimeExceeded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get focusTimeMet => $composableBuilder(
    column: $table.focusTimeMet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyGoalsTable> {
  $$DailyGoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get screenTimeGoalMs => $composableBuilder(
    column: $table.screenTimeGoalMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get focusTimeGoalSec => $composableBuilder(
    column: $table.focusTimeGoalSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualScreenTimeMs => $composableBuilder(
    column: $table.actualScreenTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualFocusTimeSec => $composableBuilder(
    column: $table.actualFocusTimeSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get screenTimeExceeded => $composableBuilder(
    column: $table.screenTimeExceeded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get focusTimeMet => $composableBuilder(
    column: $table.focusTimeMet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyGoalsTable> {
  $$DailyGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get screenTimeGoalMs => $composableBuilder(
    column: $table.screenTimeGoalMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get focusTimeGoalSec => $composableBuilder(
    column: $table.focusTimeGoalSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualScreenTimeMs => $composableBuilder(
    column: $table.actualScreenTimeMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualFocusTimeSec => $composableBuilder(
    column: $table.actualFocusTimeSec,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get screenTimeExceeded => $composableBuilder(
    column: $table.screenTimeExceeded,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get focusTimeMet => $composableBuilder(
    column: $table.focusTimeMet,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DailyGoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyGoalsTable,
          DailyGoalRow,
          $$DailyGoalsTableFilterComposer,
          $$DailyGoalsTableOrderingComposer,
          $$DailyGoalsTableAnnotationComposer,
          $$DailyGoalsTableCreateCompanionBuilder,
          $$DailyGoalsTableUpdateCompanionBuilder,
          (
            DailyGoalRow,
            BaseReferences<_$AppDatabase, $DailyGoalsTable, DailyGoalRow>,
          ),
          DailyGoalRow,
          PrefetchHooks Function()
        > {
  $$DailyGoalsTableTableManager(_$AppDatabase db, $DailyGoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> date = const Value.absent(),
                Value<int> screenTimeGoalMs = const Value.absent(),
                Value<int> focusTimeGoalSec = const Value.absent(),
                Value<int> actualScreenTimeMs = const Value.absent(),
                Value<int> actualFocusTimeSec = const Value.absent(),
                Value<bool> screenTimeExceeded = const Value.absent(),
                Value<bool> focusTimeMet = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => DailyGoalsCompanion(
                id: id,
                date: date,
                screenTimeGoalMs: screenTimeGoalMs,
                focusTimeGoalSec: focusTimeGoalSec,
                actualScreenTimeMs: actualScreenTimeMs,
                actualFocusTimeSec: actualFocusTimeSec,
                screenTimeExceeded: screenTimeExceeded,
                focusTimeMet: focusTimeMet,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int date,
                required int screenTimeGoalMs,
                required int focusTimeGoalSec,
                Value<int> actualScreenTimeMs = const Value.absent(),
                Value<int> actualFocusTimeSec = const Value.absent(),
                Value<bool> screenTimeExceeded = const Value.absent(),
                Value<bool> focusTimeMet = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => DailyGoalsCompanion.insert(
                id: id,
                date: date,
                screenTimeGoalMs: screenTimeGoalMs,
                focusTimeGoalSec: focusTimeGoalSec,
                actualScreenTimeMs: actualScreenTimeMs,
                actualFocusTimeSec: actualFocusTimeSec,
                screenTimeExceeded: screenTimeExceeded,
                focusTimeMet: focusTimeMet,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyGoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyGoalsTable,
      DailyGoalRow,
      $$DailyGoalsTableFilterComposer,
      $$DailyGoalsTableOrderingComposer,
      $$DailyGoalsTableAnnotationComposer,
      $$DailyGoalsTableCreateCompanionBuilder,
      $$DailyGoalsTableUpdateCompanionBuilder,
      (
        DailyGoalRow,
        BaseReferences<_$AppDatabase, $DailyGoalsTable, DailyGoalRow>,
      ),
      DailyGoalRow,
      PrefetchHooks Function()
    >;
typedef $$FocusSchedulesTableCreateCompanionBuilder =
    FocusSchedulesCompanion Function({
      Value<int> id,
      required String name,
      required int startHour,
      required int startMinute,
      required int endHour,
      required int endMinute,
      required int duration,
      required String daysOfWeek,
      required String blockedAppPackages,
      Value<bool> isEnabled,
      Value<bool> isStrictMode,
      Value<bool> allowPause,
      required int createdAt,
      required int updatedAt,
    });
typedef $$FocusSchedulesTableUpdateCompanionBuilder =
    FocusSchedulesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> startHour,
      Value<int> startMinute,
      Value<int> endHour,
      Value<int> endMinute,
      Value<int> duration,
      Value<String> daysOfWeek,
      Value<String> blockedAppPackages,
      Value<bool> isEnabled,
      Value<bool> isStrictMode,
      Value<bool> allowPause,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $$FocusSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $FocusSchedulesTable> {
  $$FocusSchedulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startHour => $composableBuilder(
    column: $table.startHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endHour => $composableBuilder(
    column: $table.endHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMinute => $composableBuilder(
    column: $table.endMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get daysOfWeek => $composableBuilder(
    column: $table.daysOfWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blockedAppPackages => $composableBuilder(
    column: $table.blockedAppPackages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isStrictMode => $composableBuilder(
    column: $table.isStrictMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowPause => $composableBuilder(
    column: $table.allowPause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FocusSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $FocusSchedulesTable> {
  $$FocusSchedulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startHour => $composableBuilder(
    column: $table.startHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endHour => $composableBuilder(
    column: $table.endHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMinute => $composableBuilder(
    column: $table.endMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get daysOfWeek => $composableBuilder(
    column: $table.daysOfWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockedAppPackages => $composableBuilder(
    column: $table.blockedAppPackages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isStrictMode => $composableBuilder(
    column: $table.isStrictMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowPause => $composableBuilder(
    column: $table.allowPause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FocusSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FocusSchedulesTable> {
  $$FocusSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get startHour =>
      $composableBuilder(column: $table.startHour, builder: (column) => column);

  GeneratedColumn<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endHour =>
      $composableBuilder(column: $table.endHour, builder: (column) => column);

  GeneratedColumn<int> get endMinute =>
      $composableBuilder(column: $table.endMinute, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<String> get daysOfWeek => $composableBuilder(
    column: $table.daysOfWeek,
    builder: (column) => column,
  );

  GeneratedColumn<String> get blockedAppPackages => $composableBuilder(
    column: $table.blockedAppPackages,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<bool> get isStrictMode => $composableBuilder(
    column: $table.isStrictMode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowPause => $composableBuilder(
    column: $table.allowPause,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FocusSchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FocusSchedulesTable,
          FocusScheduleRow,
          $$FocusSchedulesTableFilterComposer,
          $$FocusSchedulesTableOrderingComposer,
          $$FocusSchedulesTableAnnotationComposer,
          $$FocusSchedulesTableCreateCompanionBuilder,
          $$FocusSchedulesTableUpdateCompanionBuilder,
          (
            FocusScheduleRow,
            BaseReferences<
              _$AppDatabase,
              $FocusSchedulesTable,
              FocusScheduleRow
            >,
          ),
          FocusScheduleRow,
          PrefetchHooks Function()
        > {
  $$FocusSchedulesTableTableManager(
    _$AppDatabase db,
    $FocusSchedulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusSchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusSchedulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> startHour = const Value.absent(),
                Value<int> startMinute = const Value.absent(),
                Value<int> endHour = const Value.absent(),
                Value<int> endMinute = const Value.absent(),
                Value<int> duration = const Value.absent(),
                Value<String> daysOfWeek = const Value.absent(),
                Value<String> blockedAppPackages = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<bool> isStrictMode = const Value.absent(),
                Value<bool> allowPause = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => FocusSchedulesCompanion(
                id: id,
                name: name,
                startHour: startHour,
                startMinute: startMinute,
                endHour: endHour,
                endMinute: endMinute,
                duration: duration,
                daysOfWeek: daysOfWeek,
                blockedAppPackages: blockedAppPackages,
                isEnabled: isEnabled,
                isStrictMode: isStrictMode,
                allowPause: allowPause,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int startHour,
                required int startMinute,
                required int endHour,
                required int endMinute,
                required int duration,
                required String daysOfWeek,
                required String blockedAppPackages,
                Value<bool> isEnabled = const Value.absent(),
                Value<bool> isStrictMode = const Value.absent(),
                Value<bool> allowPause = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => FocusSchedulesCompanion.insert(
                id: id,
                name: name,
                startHour: startHour,
                startMinute: startMinute,
                endHour: endHour,
                endMinute: endMinute,
                duration: duration,
                daysOfWeek: daysOfWeek,
                blockedAppPackages: blockedAppPackages,
                isEnabled: isEnabled,
                isStrictMode: isStrictMode,
                allowPause: allowPause,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FocusSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FocusSchedulesTable,
      FocusScheduleRow,
      $$FocusSchedulesTableFilterComposer,
      $$FocusSchedulesTableOrderingComposer,
      $$FocusSchedulesTableAnnotationComposer,
      $$FocusSchedulesTableCreateCompanionBuilder,
      $$FocusSchedulesTableUpdateCompanionBuilder,
      (
        FocusScheduleRow,
        BaseReferences<_$AppDatabase, $FocusSchedulesTable, FocusScheduleRow>,
      ),
      FocusScheduleRow,
      PrefetchHooks Function()
    >;
typedef $$DailyUsageCacheTableCreateCompanionBuilder =
    DailyUsageCacheCompanion Function({
      Value<int> date,
      required int totalScreenTime,
      required int totalAppLaunches,
      required String appUsageList,
      Value<int?> previousDayScreenTime,
      Value<double?> percentageChange,
    });
typedef $$DailyUsageCacheTableUpdateCompanionBuilder =
    DailyUsageCacheCompanion Function({
      Value<int> date,
      Value<int> totalScreenTime,
      Value<int> totalAppLaunches,
      Value<String> appUsageList,
      Value<int?> previousDayScreenTime,
      Value<double?> percentageChange,
    });

class $$DailyUsageCacheTableFilterComposer
    extends Composer<_$AppDatabase, $DailyUsageCacheTable> {
  $$DailyUsageCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalScreenTime => $composableBuilder(
    column: $table.totalScreenTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalAppLaunches => $composableBuilder(
    column: $table.totalAppLaunches,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appUsageList => $composableBuilder(
    column: $table.appUsageList,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get previousDayScreenTime => $composableBuilder(
    column: $table.previousDayScreenTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get percentageChange => $composableBuilder(
    column: $table.percentageChange,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyUsageCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyUsageCacheTable> {
  $$DailyUsageCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalScreenTime => $composableBuilder(
    column: $table.totalScreenTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalAppLaunches => $composableBuilder(
    column: $table.totalAppLaunches,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appUsageList => $composableBuilder(
    column: $table.appUsageList,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get previousDayScreenTime => $composableBuilder(
    column: $table.previousDayScreenTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get percentageChange => $composableBuilder(
    column: $table.percentageChange,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyUsageCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyUsageCacheTable> {
  $$DailyUsageCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get totalScreenTime => $composableBuilder(
    column: $table.totalScreenTime,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalAppLaunches => $composableBuilder(
    column: $table.totalAppLaunches,
    builder: (column) => column,
  );

  GeneratedColumn<String> get appUsageList => $composableBuilder(
    column: $table.appUsageList,
    builder: (column) => column,
  );

  GeneratedColumn<int> get previousDayScreenTime => $composableBuilder(
    column: $table.previousDayScreenTime,
    builder: (column) => column,
  );

  GeneratedColumn<double> get percentageChange => $composableBuilder(
    column: $table.percentageChange,
    builder: (column) => column,
  );
}

class $$DailyUsageCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyUsageCacheTable,
          DailyUsageCacheRow,
          $$DailyUsageCacheTableFilterComposer,
          $$DailyUsageCacheTableOrderingComposer,
          $$DailyUsageCacheTableAnnotationComposer,
          $$DailyUsageCacheTableCreateCompanionBuilder,
          $$DailyUsageCacheTableUpdateCompanionBuilder,
          (
            DailyUsageCacheRow,
            BaseReferences<
              _$AppDatabase,
              $DailyUsageCacheTable,
              DailyUsageCacheRow
            >,
          ),
          DailyUsageCacheRow,
          PrefetchHooks Function()
        > {
  $$DailyUsageCacheTableTableManager(
    _$AppDatabase db,
    $DailyUsageCacheTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyUsageCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyUsageCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyUsageCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> date = const Value.absent(),
                Value<int> totalScreenTime = const Value.absent(),
                Value<int> totalAppLaunches = const Value.absent(),
                Value<String> appUsageList = const Value.absent(),
                Value<int?> previousDayScreenTime = const Value.absent(),
                Value<double?> percentageChange = const Value.absent(),
              }) => DailyUsageCacheCompanion(
                date: date,
                totalScreenTime: totalScreenTime,
                totalAppLaunches: totalAppLaunches,
                appUsageList: appUsageList,
                previousDayScreenTime: previousDayScreenTime,
                percentageChange: percentageChange,
              ),
          createCompanionCallback:
              ({
                Value<int> date = const Value.absent(),
                required int totalScreenTime,
                required int totalAppLaunches,
                required String appUsageList,
                Value<int?> previousDayScreenTime = const Value.absent(),
                Value<double?> percentageChange = const Value.absent(),
              }) => DailyUsageCacheCompanion.insert(
                date: date,
                totalScreenTime: totalScreenTime,
                totalAppLaunches: totalAppLaunches,
                appUsageList: appUsageList,
                previousDayScreenTime: previousDayScreenTime,
                percentageChange: percentageChange,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyUsageCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyUsageCacheTable,
      DailyUsageCacheRow,
      $$DailyUsageCacheTableFilterComposer,
      $$DailyUsageCacheTableOrderingComposer,
      $$DailyUsageCacheTableAnnotationComposer,
      $$DailyUsageCacheTableCreateCompanionBuilder,
      $$DailyUsageCacheTableUpdateCompanionBuilder,
      (
        DailyUsageCacheRow,
        BaseReferences<
          _$AppDatabase,
          $DailyUsageCacheTable,
          DailyUsageCacheRow
        >,
      ),
      DailyUsageCacheRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FocusSessionsTableTableManager get focusSessions =>
      $$FocusSessionsTableTableManager(_db, _db.focusSessions);
  $$SelectedAppsTableTableManager get selectedApps =>
      $$SelectedAppsTableTableManager(_db, _db.selectedApps);
  $$SavedAppGroupsTableTableManager get savedAppGroups =>
      $$SavedAppGroupsTableTableManager(_db, _db.savedAppGroups);
  $$UserSettingsTableTableTableManager get userSettingsTable =>
      $$UserSettingsTableTableTableManager(_db, _db.userSettingsTable);
  $$DailyGoalsTableTableManager get dailyGoals =>
      $$DailyGoalsTableTableManager(_db, _db.dailyGoals);
  $$FocusSchedulesTableTableManager get focusSchedules =>
      $$FocusSchedulesTableTableManager(_db, _db.focusSchedules);
  $$DailyUsageCacheTableTableManager get dailyUsageCache =>
      $$DailyUsageCacheTableTableManager(_db, _db.dailyUsageCache);
}
