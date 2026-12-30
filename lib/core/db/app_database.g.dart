// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DiaryEntriesTable extends DiaryEntries
    with TableInfo<$DiaryEntriesTable, DiaryEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiaryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: _nowMs,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<int> timestamp = GeneratedColumn<int>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ingredientsJsonMeta = const VerificationMeta(
    'ingredientsJson',
  );
  @override
  late final GeneratedColumn<String> ingredientsJson = GeneratedColumn<String>(
    'ingredients_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    name,
    type,
    timestamp,
    normalizedName,
    imagePath,
    icon,
    status,
    description,
    durationMinutes,
    ingredientsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diary_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiaryEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('ingredients_json')) {
      context.handle(
        _ingredientsJsonMeta,
        ingredientsJson.isAcceptableOrUnknown(
          data['ingredients_json']!,
          _ingredientsJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DiaryEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiaryEntryRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}type'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp'],
      )!,
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      ),
      ingredientsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingredients_json'],
      ),
    );
  }

  @override
  $DiaryEntriesTable createAlias(String alias) {
    return $DiaryEntriesTable(attachedDatabase, alias);
  }
}

class DiaryEntryRow extends DataClass implements Insertable<DiaryEntryRow> {
  final int updatedAt;
  final String updatedBy;
  final int? deletedAt;
  final String id;
  final String name;
  final int type;
  final int timestamp;
  final String normalizedName;
  final String? imagePath;
  final String? icon;
  final int status;
  final String? description;
  final int? durationMinutes;
  final String? ingredientsJson;
  const DiaryEntryRow({
    required this.updatedAt,
    required this.updatedBy,
    this.deletedAt,
    required this.id,
    required this.name,
    required this.type,
    required this.timestamp,
    required this.normalizedName,
    this.imagePath,
    this.icon,
    required this.status,
    this.description,
    this.durationMinutes,
    this.ingredientsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<int>(updatedAt);
    map['updated_by'] = Variable<String>(updatedBy);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<int>(type);
    map['timestamp'] = Variable<int>(timestamp);
    map['normalized_name'] = Variable<String>(normalizedName);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || durationMinutes != null) {
      map['duration_minutes'] = Variable<int>(durationMinutes);
    }
    if (!nullToAbsent || ingredientsJson != null) {
      map['ingredients_json'] = Variable<String>(ingredientsJson);
    }
    return map;
  }

  DiaryEntriesCompanion toCompanion(bool nullToAbsent) {
    return DiaryEntriesCompanion(
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      name: Value(name),
      type: Value(type),
      timestamp: Value(timestamp),
      normalizedName: Value(normalizedName),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      status: Value(status),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      durationMinutes: durationMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMinutes),
      ingredientsJson: ingredientsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(ingredientsJson),
    );
  }

  factory DiaryEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiaryEntryRow(
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      updatedBy: serializer.fromJson<String>(json['updatedBy']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<int>(json['type']),
      timestamp: serializer.fromJson<int>(json['timestamp']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      icon: serializer.fromJson<String?>(json['icon']),
      status: serializer.fromJson<int>(json['status']),
      description: serializer.fromJson<String?>(json['description']),
      durationMinutes: serializer.fromJson<int?>(json['durationMinutes']),
      ingredientsJson: serializer.fromJson<String?>(json['ingredientsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<int>(updatedAt),
      'updatedBy': serializer.toJson<String>(updatedBy),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<int>(type),
      'timestamp': serializer.toJson<int>(timestamp),
      'normalizedName': serializer.toJson<String>(normalizedName),
      'imagePath': serializer.toJson<String?>(imagePath),
      'icon': serializer.toJson<String?>(icon),
      'status': serializer.toJson<int>(status),
      'description': serializer.toJson<String?>(description),
      'durationMinutes': serializer.toJson<int?>(durationMinutes),
      'ingredientsJson': serializer.toJson<String?>(ingredientsJson),
    };
  }

  DiaryEntryRow copyWith({
    int? updatedAt,
    String? updatedBy,
    Value<int?> deletedAt = const Value.absent(),
    String? id,
    String? name,
    int? type,
    int? timestamp,
    String? normalizedName,
    Value<String?> imagePath = const Value.absent(),
    Value<String?> icon = const Value.absent(),
    int? status,
    Value<String?> description = const Value.absent(),
    Value<int?> durationMinutes = const Value.absent(),
    Value<String?> ingredientsJson = const Value.absent(),
  }) => DiaryEntryRow(
    updatedAt: updatedAt ?? this.updatedAt,
    updatedBy: updatedBy ?? this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    timestamp: timestamp ?? this.timestamp,
    normalizedName: normalizedName ?? this.normalizedName,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    icon: icon.present ? icon.value : this.icon,
    status: status ?? this.status,
    description: description.present ? description.value : this.description,
    durationMinutes: durationMinutes.present
        ? durationMinutes.value
        : this.durationMinutes,
    ingredientsJson: ingredientsJson.present
        ? ingredientsJson.value
        : this.ingredientsJson,
  );
  DiaryEntryRow copyWithCompanion(DiaryEntriesCompanion data) {
    return DiaryEntryRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      icon: data.icon.present ? data.icon.value : this.icon,
      status: data.status.present ? data.status.value : this.status,
      description: data.description.present
          ? data.description.value
          : this.description,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      ingredientsJson: data.ingredientsJson.present
          ? data.ingredientsJson.value
          : this.ingredientsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiaryEntryRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('timestamp: $timestamp, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('imagePath: $imagePath, ')
          ..write('icon: $icon, ')
          ..write('status: $status, ')
          ..write('description: $description, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('ingredientsJson: $ingredientsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    name,
    type,
    timestamp,
    normalizedName,
    imagePath,
    icon,
    status,
    description,
    durationMinutes,
    ingredientsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiaryEntryRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.timestamp == this.timestamp &&
          other.normalizedName == this.normalizedName &&
          other.imagePath == this.imagePath &&
          other.icon == this.icon &&
          other.status == this.status &&
          other.description == this.description &&
          other.durationMinutes == this.durationMinutes &&
          other.ingredientsJson == this.ingredientsJson);
}

class DiaryEntriesCompanion extends UpdateCompanion<DiaryEntryRow> {
  final Value<int> updatedAt;
  final Value<String> updatedBy;
  final Value<int?> deletedAt;
  final Value<String> id;
  final Value<String> name;
  final Value<int> type;
  final Value<int> timestamp;
  final Value<String> normalizedName;
  final Value<String?> imagePath;
  final Value<String?> icon;
  final Value<int> status;
  final Value<String?> description;
  final Value<int?> durationMinutes;
  final Value<String?> ingredientsJson;
  final Value<int> rowid;
  const DiaryEntriesCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.icon = const Value.absent(),
    this.status = const Value.absent(),
    this.description = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.ingredientsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiaryEntriesCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required String name,
    required int type,
    required int timestamp,
    required String normalizedName,
    this.imagePath = const Value.absent(),
    this.icon = const Value.absent(),
    this.status = const Value.absent(),
    this.description = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.ingredientsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type),
       timestamp = Value(timestamp),
       normalizedName = Value(normalizedName);
  static Insertable<DiaryEntryRow> custom({
    Expression<int>? updatedAt,
    Expression<String>? updatedBy,
    Expression<int>? deletedAt,
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? type,
    Expression<int>? timestamp,
    Expression<String>? normalizedName,
    Expression<String>? imagePath,
    Expression<String>? icon,
    Expression<int>? status,
    Expression<String>? description,
    Expression<int>? durationMinutes,
    Expression<String>? ingredientsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (timestamp != null) 'timestamp': timestamp,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (imagePath != null) 'image_path': imagePath,
      if (icon != null) 'icon': icon,
      if (status != null) 'status': status,
      if (description != null) 'description': description,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (ingredientsJson != null) 'ingredients_json': ingredientsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiaryEntriesCompanion copyWith({
    Value<int>? updatedAt,
    Value<String>? updatedBy,
    Value<int?>? deletedAt,
    Value<String>? id,
    Value<String>? name,
    Value<int>? type,
    Value<int>? timestamp,
    Value<String>? normalizedName,
    Value<String?>? imagePath,
    Value<String?>? icon,
    Value<int>? status,
    Value<String?>? description,
    Value<int?>? durationMinutes,
    Value<String?>? ingredientsJson,
    Value<int>? rowid,
  }) {
    return DiaryEntriesCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      normalizedName: normalizedName ?? this.normalizedName,
      imagePath: imagePath ?? this.imagePath,
      icon: icon ?? this.icon,
      status: status ?? this.status,
      description: description ?? this.description,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      ingredientsJson: ingredientsJson ?? this.ingredientsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<int>(timestamp.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (ingredientsJson.present) {
      map['ingredients_json'] = Variable<String>(ingredientsJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiaryEntriesCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('timestamp: $timestamp, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('imagePath: $imagePath, ')
          ..write('icon: $icon, ')
          ..write('status: $status, ')
          ..write('description: $description, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('ingredientsJson: $ingredientsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EntryMetricsTable extends EntryMetrics
    with TableInfo<$EntryMetricsTable, EntryMetricRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EntryMetricsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [entryId, type, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entry_metrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<EntryMetricRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId, type};
  @override
  EntryMetricRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EntryMetricRow(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}type'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $EntryMetricsTable createAlias(String alias) {
    return $EntryMetricsTable(attachedDatabase, alias);
  }
}

class EntryMetricRow extends DataClass implements Insertable<EntryMetricRow> {
  final String entryId;
  final int type;
  final double value;
  const EntryMetricRow({
    required this.entryId,
    required this.type,
    required this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['type'] = Variable<int>(type);
    map['value'] = Variable<double>(value);
    return map;
  }

  EntryMetricsCompanion toCompanion(bool nullToAbsent) {
    return EntryMetricsCompanion(
      entryId: Value(entryId),
      type: Value(type),
      value: Value(value),
    );
  }

  factory EntryMetricRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EntryMetricRow(
      entryId: serializer.fromJson<String>(json['entryId']),
      type: serializer.fromJson<int>(json['type']),
      value: serializer.fromJson<double>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entryId': serializer.toJson<String>(entryId),
      'type': serializer.toJson<int>(type),
      'value': serializer.toJson<double>(value),
    };
  }

  EntryMetricRow copyWith({String? entryId, int? type, double? value}) =>
      EntryMetricRow(
        entryId: entryId ?? this.entryId,
        type: type ?? this.type,
        value: value ?? this.value,
      );
  EntryMetricRow copyWithCompanion(EntryMetricsCompanion data) {
    return EntryMetricRow(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      type: data.type.present ? data.type.value : this.type,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EntryMetricRow(')
          ..write('entryId: $entryId, ')
          ..write('type: $type, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(entryId, type, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EntryMetricRow &&
          other.entryId == this.entryId &&
          other.type == this.type &&
          other.value == this.value);
}

class EntryMetricsCompanion extends UpdateCompanion<EntryMetricRow> {
  final Value<String> entryId;
  final Value<int> type;
  final Value<double> value;
  final Value<int> rowid;
  const EntryMetricsCompanion({
    this.entryId = const Value.absent(),
    this.type = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EntryMetricsCompanion.insert({
    required String entryId,
    required int type,
    required double value,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       type = Value(type),
       value = Value(value);
  static Insertable<EntryMetricRow> custom({
    Expression<String>? entryId,
    Expression<int>? type,
    Expression<double>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (type != null) 'type': type,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EntryMetricsCompanion copyWith({
    Value<String>? entryId,
    Value<int>? type,
    Value<double>? value,
    Value<int>? rowid,
  }) {
    return EntryMetricsCompanion(
      entryId: entryId ?? this.entryId,
      type: type ?? this.type,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EntryMetricsCompanion(')
          ..write('entryId: $entryId, ')
          ..write('type: $type, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: _nowMs,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activityLevelMeta = const VerificationMeta(
    'activityLevel',
  );
  @override
  late final GeneratedColumn<String> activityLevel = GeneratedColumn<String>(
    'activity_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _homeMetricTypesMeta = const VerificationMeta(
    'homeMetricTypes',
  );
  @override
  late final GeneratedColumn<String> homeMetricTypes = GeneratedColumn<String>(
    'home_metric_types',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(_defaultHomeMetricTypes),
  );
  static const VerificationMeta _isConfiguredMeta = const VerificationMeta(
    'isConfigured',
  );
  @override
  late final GeneratedColumn<bool> isConfigured = GeneratedColumn<bool>(
    'is_configured',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_configured" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    age,
    weightKg,
    heightCm,
    gender,
    activityLevel,
    homeMetricTypes,
    isConfigured,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    } else if (isInserting) {
      context.missing(_ageMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    } else if (isInserting) {
      context.missing(_weightKgMeta);
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    } else if (isInserting) {
      context.missing(_heightCmMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('activity_level')) {
      context.handle(
        _activityLevelMeta,
        activityLevel.isAcceptableOrUnknown(
          data['activity_level']!,
          _activityLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activityLevelMeta);
    }
    if (data.containsKey('home_metric_types')) {
      context.handle(
        _homeMetricTypesMeta,
        homeMetricTypes.isAcceptableOrUnknown(
          data['home_metric_types']!,
          _homeMetricTypesMeta,
        ),
      );
    }
    if (data.containsKey('is_configured')) {
      context.handle(
        _isConfiguredMeta,
        isConfigured.isAcceptableOrUnknown(
          data['is_configured']!,
          _isConfiguredMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      )!,
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      activityLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_level'],
      )!,
      homeMetricTypes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}home_metric_types'],
      )!,
      isConfigured: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_configured'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfileRow extends DataClass implements Insertable<UserProfileRow> {
  final int updatedAt;
  final String updatedBy;
  final int? deletedAt;
  final int id;
  final int age;
  final double weightKg;
  final double heightCm;
  final String gender;
  final String activityLevel;
  final String homeMetricTypes;
  final bool isConfigured;
  const UserProfileRow({
    required this.updatedAt,
    required this.updatedBy,
    this.deletedAt,
    required this.id,
    required this.age,
    required this.weightKg,
    required this.heightCm,
    required this.gender,
    required this.activityLevel,
    required this.homeMetricTypes,
    required this.isConfigured,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<int>(updatedAt);
    map['updated_by'] = Variable<String>(updatedBy);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['id'] = Variable<int>(id);
    map['age'] = Variable<int>(age);
    map['weight_kg'] = Variable<double>(weightKg);
    map['height_cm'] = Variable<double>(heightCm);
    map['gender'] = Variable<String>(gender);
    map['activity_level'] = Variable<String>(activityLevel);
    map['home_metric_types'] = Variable<String>(homeMetricTypes);
    map['is_configured'] = Variable<bool>(isConfigured);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      age: Value(age),
      weightKg: Value(weightKg),
      heightCm: Value(heightCm),
      gender: Value(gender),
      activityLevel: Value(activityLevel),
      homeMetricTypes: Value(homeMetricTypes),
      isConfigured: Value(isConfigured),
    );
  }

  factory UserProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileRow(
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      updatedBy: serializer.fromJson<String>(json['updatedBy']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      id: serializer.fromJson<int>(json['id']),
      age: serializer.fromJson<int>(json['age']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      heightCm: serializer.fromJson<double>(json['heightCm']),
      gender: serializer.fromJson<String>(json['gender']),
      activityLevel: serializer.fromJson<String>(json['activityLevel']),
      homeMetricTypes: serializer.fromJson<String>(json['homeMetricTypes']),
      isConfigured: serializer.fromJson<bool>(json['isConfigured']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<int>(updatedAt),
      'updatedBy': serializer.toJson<String>(updatedBy),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'id': serializer.toJson<int>(id),
      'age': serializer.toJson<int>(age),
      'weightKg': serializer.toJson<double>(weightKg),
      'heightCm': serializer.toJson<double>(heightCm),
      'gender': serializer.toJson<String>(gender),
      'activityLevel': serializer.toJson<String>(activityLevel),
      'homeMetricTypes': serializer.toJson<String>(homeMetricTypes),
      'isConfigured': serializer.toJson<bool>(isConfigured),
    };
  }

  UserProfileRow copyWith({
    int? updatedAt,
    String? updatedBy,
    Value<int?> deletedAt = const Value.absent(),
    int? id,
    int? age,
    double? weightKg,
    double? heightCm,
    String? gender,
    String? activityLevel,
    String? homeMetricTypes,
    bool? isConfigured,
  }) => UserProfileRow(
    updatedAt: updatedAt ?? this.updatedAt,
    updatedBy: updatedBy ?? this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    age: age ?? this.age,
    weightKg: weightKg ?? this.weightKg,
    heightCm: heightCm ?? this.heightCm,
    gender: gender ?? this.gender,
    activityLevel: activityLevel ?? this.activityLevel,
    homeMetricTypes: homeMetricTypes ?? this.homeMetricTypes,
    isConfigured: isConfigured ?? this.isConfigured,
  );
  UserProfileRow copyWithCompanion(UserProfilesCompanion data) {
    return UserProfileRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      age: data.age.present ? data.age.value : this.age,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      gender: data.gender.present ? data.gender.value : this.gender,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      homeMetricTypes: data.homeMetricTypes.present
          ? data.homeMetricTypes.value
          : this.homeMetricTypes,
      isConfigured: data.isConfigured.present
          ? data.isConfigured.value
          : this.isConfigured,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('age: $age, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('gender: $gender, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('homeMetricTypes: $homeMetricTypes, ')
          ..write('isConfigured: $isConfigured')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    age,
    weightKg,
    heightCm,
    gender,
    activityLevel,
    homeMetricTypes,
    isConfigured,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.age == this.age &&
          other.weightKg == this.weightKg &&
          other.heightCm == this.heightCm &&
          other.gender == this.gender &&
          other.activityLevel == this.activityLevel &&
          other.homeMetricTypes == this.homeMetricTypes &&
          other.isConfigured == this.isConfigured);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfileRow> {
  final Value<int> updatedAt;
  final Value<String> updatedBy;
  final Value<int?> deletedAt;
  final Value<int> id;
  final Value<int> age;
  final Value<double> weightKg;
  final Value<double> heightCm;
  final Value<String> gender;
  final Value<String> activityLevel;
  final Value<String> homeMetricTypes;
  final Value<bool> isConfigured;
  const UserProfilesCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.age = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.gender = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.homeMetricTypes = const Value.absent(),
    this.isConfigured = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int age,
    required double weightKg,
    required double heightCm,
    required String gender,
    required String activityLevel,
    this.homeMetricTypes = const Value.absent(),
    this.isConfigured = const Value.absent(),
  }) : age = Value(age),
       weightKg = Value(weightKg),
       heightCm = Value(heightCm),
       gender = Value(gender),
       activityLevel = Value(activityLevel);
  static Insertable<UserProfileRow> custom({
    Expression<int>? updatedAt,
    Expression<String>? updatedBy,
    Expression<int>? deletedAt,
    Expression<int>? id,
    Expression<int>? age,
    Expression<double>? weightKg,
    Expression<double>? heightCm,
    Expression<String>? gender,
    Expression<String>? activityLevel,
    Expression<String>? homeMetricTypes,
    Expression<bool>? isConfigured,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (age != null) 'age': age,
      if (weightKg != null) 'weight_kg': weightKg,
      if (heightCm != null) 'height_cm': heightCm,
      if (gender != null) 'gender': gender,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (homeMetricTypes != null) 'home_metric_types': homeMetricTypes,
      if (isConfigured != null) 'is_configured': isConfigured,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? updatedAt,
    Value<String>? updatedBy,
    Value<int?>? deletedAt,
    Value<int>? id,
    Value<int>? age,
    Value<double>? weightKg,
    Value<double>? heightCm,
    Value<String>? gender,
    Value<String>? activityLevel,
    Value<String>? homeMetricTypes,
    Value<bool>? isConfigured,
  }) {
    return UserProfilesCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      age: age ?? this.age,
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      gender: gender ?? this.gender,
      activityLevel: activityLevel ?? this.activityLevel,
      homeMetricTypes: homeMetricTypes ?? this.homeMetricTypes,
      isConfigured: isConfigured ?? this.isConfigured,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (activityLevel.present) {
      map['activity_level'] = Variable<String>(activityLevel.value);
    }
    if (homeMetricTypes.present) {
      map['home_metric_types'] = Variable<String>(homeMetricTypes.value);
    }
    if (isConfigured.present) {
      map['is_configured'] = Variable<bool>(isConfigured.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('age: $age, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('gender: $gender, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('homeMetricTypes: $homeMetricTypes, ')
          ..write('isConfigured: $isConfigured')
          ..write(')'))
        .toString();
  }
}

class $MetricGoalsTable extends MetricGoals
    with TableInfo<$MetricGoalsTable, MetricGoalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MetricGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [profileId, type, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'metric_goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<MetricGoalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, type};
  @override
  MetricGoalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MetricGoalRow(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}type'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $MetricGoalsTable createAlias(String alias) {
    return $MetricGoalsTable(attachedDatabase, alias);
  }
}

class MetricGoalRow extends DataClass implements Insertable<MetricGoalRow> {
  final int profileId;
  final int type;
  final double value;
  const MetricGoalRow({
    required this.profileId,
    required this.type,
    required this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<int>(profileId);
    map['type'] = Variable<int>(type);
    map['value'] = Variable<double>(value);
    return map;
  }

  MetricGoalsCompanion toCompanion(bool nullToAbsent) {
    return MetricGoalsCompanion(
      profileId: Value(profileId),
      type: Value(type),
      value: Value(value),
    );
  }

  factory MetricGoalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MetricGoalRow(
      profileId: serializer.fromJson<int>(json['profileId']),
      type: serializer.fromJson<int>(json['type']),
      value: serializer.fromJson<double>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<int>(profileId),
      'type': serializer.toJson<int>(type),
      'value': serializer.toJson<double>(value),
    };
  }

  MetricGoalRow copyWith({int? profileId, int? type, double? value}) =>
      MetricGoalRow(
        profileId: profileId ?? this.profileId,
        type: type ?? this.type,
        value: value ?? this.value,
      );
  MetricGoalRow copyWithCompanion(MetricGoalsCompanion data) {
    return MetricGoalRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      type: data.type.present ? data.type.value : this.type,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MetricGoalRow(')
          ..write('profileId: $profileId, ')
          ..write('type: $type, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, type, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MetricGoalRow &&
          other.profileId == this.profileId &&
          other.type == this.type &&
          other.value == this.value);
}

class MetricGoalsCompanion extends UpdateCompanion<MetricGoalRow> {
  final Value<int> profileId;
  final Value<int> type;
  final Value<double> value;
  final Value<int> rowid;
  const MetricGoalsCompanion({
    this.profileId = const Value.absent(),
    this.type = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MetricGoalsCompanion.insert({
    required int profileId,
    required int type,
    required double value,
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       type = Value(type),
       value = Value(value);
  static Insertable<MetricGoalRow> custom({
    Expression<int>? profileId,
    Expression<int>? type,
    Expression<double>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (type != null) 'type': type,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MetricGoalsCompanion copyWith({
    Value<int>? profileId,
    Value<int>? type,
    Value<double>? value,
    Value<int>? rowid,
  }) {
    return MetricGoalsCompanion(
      profileId: profileId ?? this.profileId,
      type: type ?? this.type,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetricGoalsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('type: $type, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: _nowMs,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _apiKeyMeta = const VerificationMeta('apiKey');
  @override
  late final GeneratedColumn<String> apiKey = GeneratedColumn<String>(
    'api_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _aiModelMeta = const VerificationMeta(
    'aiModel',
  );
  @override
  late final GeneratedColumn<String> aiModel = GeneratedColumn<String>(
    'ai_model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('google/gemini-3-flash-preview'),
  );
  static const VerificationMeta _fallbackModelMeta = const VerificationMeta(
    'fallbackModel',
  );
  @override
  late final GeneratedColumn<String> fallbackModel = GeneratedColumn<String>(
    'fallback_model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('openrouter'),
  );
  static const VerificationMeta _customBaseUrlMeta = const VerificationMeta(
    'customBaseUrl',
  );
  @override
  late final GeneratedColumn<String> customBaseUrl = GeneratedColumn<String>(
    'custom_base_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restSecondsMeta = const VerificationMeta(
    'restSeconds',
  );
  @override
  late final GeneratedColumn<int> restSeconds = GeneratedColumn<int>(
    'rest_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(60),
  );
  static const VerificationMeta _restVibrationMeta = const VerificationMeta(
    'restVibration',
  );
  @override
  late final GeneratedColumn<bool> restVibration = GeneratedColumn<bool>(
    'rest_vibration',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("rest_vibration" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _restSoundMeta = const VerificationMeta(
    'restSound',
  );
  @override
  late final GeneratedColumn<String> restSound = GeneratedColumn<String>(
    'rest_sound',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('beep'),
  );
  static const VerificationMeta _workoutCategoryMeta = const VerificationMeta(
    'workoutCategory',
  );
  @override
  late final GeneratedColumn<String> workoutCategory = GeneratedColumn<String>(
    'workout_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('gym'),
  );
  static const VerificationMeta _healthSyncEnabledMeta = const VerificationMeta(
    'healthSyncEnabled',
  );
  @override
  late final GeneratedColumn<bool> healthSyncEnabled = GeneratedColumn<bool>(
    'health_sync_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("health_sync_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _healthLastSyncAtMeta = const VerificationMeta(
    'healthLastSyncAt',
  );
  @override
  late final GeneratedColumn<int> healthLastSyncAt = GeneratedColumn<int>(
    'health_last_sync_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _healthLastSyncErrorMeta =
      const VerificationMeta('healthLastSyncError');
  @override
  late final GeneratedColumn<String> healthLastSyncError =
      GeneratedColumn<String>(
        'health_last_sync_error',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nutritionistInstructionsMeta =
      const VerificationMeta('nutritionistInstructions');
  @override
  late final GeneratedColumn<String> nutritionistInstructions =
      GeneratedColumn<String>(
        'nutritionist_instructions',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _trainerInstructionsMeta =
      const VerificationMeta('trainerInstructions');
  @override
  late final GeneratedColumn<String> trainerInstructions =
      GeneratedColumn<String>(
        'trainer_instructions',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    apiKey,
    aiModel,
    fallbackModel,
    provider,
    customBaseUrl,
    language,
    restSeconds,
    restVibration,
    restSound,
    workoutCategory,
    healthSyncEnabled,
    healthLastSyncAt,
    healthLastSyncError,
    nutritionistInstructions,
    trainerInstructions,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('api_key')) {
      context.handle(
        _apiKeyMeta,
        apiKey.isAcceptableOrUnknown(data['api_key']!, _apiKeyMeta),
      );
    }
    if (data.containsKey('ai_model')) {
      context.handle(
        _aiModelMeta,
        aiModel.isAcceptableOrUnknown(data['ai_model']!, _aiModelMeta),
      );
    }
    if (data.containsKey('fallback_model')) {
      context.handle(
        _fallbackModelMeta,
        fallbackModel.isAcceptableOrUnknown(
          data['fallback_model']!,
          _fallbackModelMeta,
        ),
      );
    }
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
      );
    }
    if (data.containsKey('custom_base_url')) {
      context.handle(
        _customBaseUrlMeta,
        customBaseUrl.isAcceptableOrUnknown(
          data['custom_base_url']!,
          _customBaseUrlMeta,
        ),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('rest_seconds')) {
      context.handle(
        _restSecondsMeta,
        restSeconds.isAcceptableOrUnknown(
          data['rest_seconds']!,
          _restSecondsMeta,
        ),
      );
    }
    if (data.containsKey('rest_vibration')) {
      context.handle(
        _restVibrationMeta,
        restVibration.isAcceptableOrUnknown(
          data['rest_vibration']!,
          _restVibrationMeta,
        ),
      );
    }
    if (data.containsKey('rest_sound')) {
      context.handle(
        _restSoundMeta,
        restSound.isAcceptableOrUnknown(data['rest_sound']!, _restSoundMeta),
      );
    }
    if (data.containsKey('workout_category')) {
      context.handle(
        _workoutCategoryMeta,
        workoutCategory.isAcceptableOrUnknown(
          data['workout_category']!,
          _workoutCategoryMeta,
        ),
      );
    }
    if (data.containsKey('health_sync_enabled')) {
      context.handle(
        _healthSyncEnabledMeta,
        healthSyncEnabled.isAcceptableOrUnknown(
          data['health_sync_enabled']!,
          _healthSyncEnabledMeta,
        ),
      );
    }
    if (data.containsKey('health_last_sync_at')) {
      context.handle(
        _healthLastSyncAtMeta,
        healthLastSyncAt.isAcceptableOrUnknown(
          data['health_last_sync_at']!,
          _healthLastSyncAtMeta,
        ),
      );
    }
    if (data.containsKey('health_last_sync_error')) {
      context.handle(
        _healthLastSyncErrorMeta,
        healthLastSyncError.isAcceptableOrUnknown(
          data['health_last_sync_error']!,
          _healthLastSyncErrorMeta,
        ),
      );
    }
    if (data.containsKey('nutritionist_instructions')) {
      context.handle(
        _nutritionistInstructionsMeta,
        nutritionistInstructions.isAcceptableOrUnknown(
          data['nutritionist_instructions']!,
          _nutritionistInstructionsMeta,
        ),
      );
    }
    if (data.containsKey('trainer_instructions')) {
      context.handle(
        _trainerInstructionsMeta,
        trainerInstructions.isAcceptableOrUnknown(
          data['trainer_instructions']!,
          _trainerInstructionsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      apiKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}api_key'],
      ),
      aiModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ai_model'],
      )!,
      fallbackModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fallback_model'],
      ),
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      )!,
      customBaseUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_base_url'],
      ),
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      ),
      restSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_seconds'],
      )!,
      restVibration: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}rest_vibration'],
      )!,
      restSound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rest_sound'],
      )!,
      workoutCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_category'],
      )!,
      healthSyncEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}health_sync_enabled'],
      )!,
      healthLastSyncAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}health_last_sync_at'],
      ),
      healthLastSyncError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}health_last_sync_error'],
      ),
      nutritionistInstructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nutritionist_instructions'],
      ),
      trainerInstructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trainer_instructions'],
      ),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingsRow extends DataClass implements Insertable<AppSettingsRow> {
  final int updatedAt;
  final String updatedBy;
  final int? deletedAt;
  final int id;
  final String? apiKey;
  final String aiModel;
  final String? fallbackModel;
  final String provider;
  final String? customBaseUrl;

  /// UI language override ('en', 'pt'). Null means follow the system locale.
  final String? language;

  /// Default rest between workout sets, in seconds.
  final int restSeconds;

  /// Whether the rest-finished notification vibrates.
  final bool restVibration;

  /// Rest-finished notification sound key (none/beep/bell/system).
  final String restSound;

  /// Last workout category shown in the Treinos tab (gym/calisthenics).
  final String workoutCategory;

  /// Whether Health Connect data is synced automatically and shown.
  final bool healthSyncEnabled;

  /// Epoch milliseconds of the last successful Health Connect sync.
  final int? healthLastSyncAt;

  /// Last Health Connect sync error message, cleared on success.
  final String? healthLastSyncError;

  /// Optional user-supplied guidance appended on top of the built-in
  /// nutritionist (food analysis) instructions.  The default behaviour and the
  /// strict-JSON response contract stay hardcoded; this only adds extra
  /// instructional text.  Null / empty means "use the defaults only".
  final String? nutritionistInstructions;

  /// Optional user-supplied guidance appended on top of the built-in fitness
  /// trainer (exercise analysis) instructions.  The default behaviour and the
  /// strict-JSON response contract stay hardcoded; this only adds extra
  /// instructional text.  Null / empty means "use the defaults only".
  final String? trainerInstructions;
  const AppSettingsRow({
    required this.updatedAt,
    required this.updatedBy,
    this.deletedAt,
    required this.id,
    this.apiKey,
    required this.aiModel,
    this.fallbackModel,
    required this.provider,
    this.customBaseUrl,
    this.language,
    required this.restSeconds,
    required this.restVibration,
    required this.restSound,
    required this.workoutCategory,
    required this.healthSyncEnabled,
    this.healthLastSyncAt,
    this.healthLastSyncError,
    this.nutritionistInstructions,
    this.trainerInstructions,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<int>(updatedAt);
    map['updated_by'] = Variable<String>(updatedBy);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || apiKey != null) {
      map['api_key'] = Variable<String>(apiKey);
    }
    map['ai_model'] = Variable<String>(aiModel);
    if (!nullToAbsent || fallbackModel != null) {
      map['fallback_model'] = Variable<String>(fallbackModel);
    }
    map['provider'] = Variable<String>(provider);
    if (!nullToAbsent || customBaseUrl != null) {
      map['custom_base_url'] = Variable<String>(customBaseUrl);
    }
    if (!nullToAbsent || language != null) {
      map['language'] = Variable<String>(language);
    }
    map['rest_seconds'] = Variable<int>(restSeconds);
    map['rest_vibration'] = Variable<bool>(restVibration);
    map['rest_sound'] = Variable<String>(restSound);
    map['workout_category'] = Variable<String>(workoutCategory);
    map['health_sync_enabled'] = Variable<bool>(healthSyncEnabled);
    if (!nullToAbsent || healthLastSyncAt != null) {
      map['health_last_sync_at'] = Variable<int>(healthLastSyncAt);
    }
    if (!nullToAbsent || healthLastSyncError != null) {
      map['health_last_sync_error'] = Variable<String>(healthLastSyncError);
    }
    if (!nullToAbsent || nutritionistInstructions != null) {
      map['nutritionist_instructions'] = Variable<String>(
        nutritionistInstructions,
      );
    }
    if (!nullToAbsent || trainerInstructions != null) {
      map['trainer_instructions'] = Variable<String>(trainerInstructions);
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      apiKey: apiKey == null && nullToAbsent
          ? const Value.absent()
          : Value(apiKey),
      aiModel: Value(aiModel),
      fallbackModel: fallbackModel == null && nullToAbsent
          ? const Value.absent()
          : Value(fallbackModel),
      provider: Value(provider),
      customBaseUrl: customBaseUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(customBaseUrl),
      language: language == null && nullToAbsent
          ? const Value.absent()
          : Value(language),
      restSeconds: Value(restSeconds),
      restVibration: Value(restVibration),
      restSound: Value(restSound),
      workoutCategory: Value(workoutCategory),
      healthSyncEnabled: Value(healthSyncEnabled),
      healthLastSyncAt: healthLastSyncAt == null && nullToAbsent
          ? const Value.absent()
          : Value(healthLastSyncAt),
      healthLastSyncError: healthLastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(healthLastSyncError),
      nutritionistInstructions: nutritionistInstructions == null && nullToAbsent
          ? const Value.absent()
          : Value(nutritionistInstructions),
      trainerInstructions: trainerInstructions == null && nullToAbsent
          ? const Value.absent()
          : Value(trainerInstructions),
    );
  }

  factory AppSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsRow(
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      updatedBy: serializer.fromJson<String>(json['updatedBy']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      id: serializer.fromJson<int>(json['id']),
      apiKey: serializer.fromJson<String?>(json['apiKey']),
      aiModel: serializer.fromJson<String>(json['aiModel']),
      fallbackModel: serializer.fromJson<String?>(json['fallbackModel']),
      provider: serializer.fromJson<String>(json['provider']),
      customBaseUrl: serializer.fromJson<String?>(json['customBaseUrl']),
      language: serializer.fromJson<String?>(json['language']),
      restSeconds: serializer.fromJson<int>(json['restSeconds']),
      restVibration: serializer.fromJson<bool>(json['restVibration']),
      restSound: serializer.fromJson<String>(json['restSound']),
      workoutCategory: serializer.fromJson<String>(json['workoutCategory']),
      healthSyncEnabled: serializer.fromJson<bool>(json['healthSyncEnabled']),
      healthLastSyncAt: serializer.fromJson<int?>(json['healthLastSyncAt']),
      healthLastSyncError: serializer.fromJson<String?>(
        json['healthLastSyncError'],
      ),
      nutritionistInstructions: serializer.fromJson<String?>(
        json['nutritionistInstructions'],
      ),
      trainerInstructions: serializer.fromJson<String?>(
        json['trainerInstructions'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<int>(updatedAt),
      'updatedBy': serializer.toJson<String>(updatedBy),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'id': serializer.toJson<int>(id),
      'apiKey': serializer.toJson<String?>(apiKey),
      'aiModel': serializer.toJson<String>(aiModel),
      'fallbackModel': serializer.toJson<String?>(fallbackModel),
      'provider': serializer.toJson<String>(provider),
      'customBaseUrl': serializer.toJson<String?>(customBaseUrl),
      'language': serializer.toJson<String?>(language),
      'restSeconds': serializer.toJson<int>(restSeconds),
      'restVibration': serializer.toJson<bool>(restVibration),
      'restSound': serializer.toJson<String>(restSound),
      'workoutCategory': serializer.toJson<String>(workoutCategory),
      'healthSyncEnabled': serializer.toJson<bool>(healthSyncEnabled),
      'healthLastSyncAt': serializer.toJson<int?>(healthLastSyncAt),
      'healthLastSyncError': serializer.toJson<String?>(healthLastSyncError),
      'nutritionistInstructions': serializer.toJson<String?>(
        nutritionistInstructions,
      ),
      'trainerInstructions': serializer.toJson<String?>(trainerInstructions),
    };
  }

  AppSettingsRow copyWith({
    int? updatedAt,
    String? updatedBy,
    Value<int?> deletedAt = const Value.absent(),
    int? id,
    Value<String?> apiKey = const Value.absent(),
    String? aiModel,
    Value<String?> fallbackModel = const Value.absent(),
    String? provider,
    Value<String?> customBaseUrl = const Value.absent(),
    Value<String?> language = const Value.absent(),
    int? restSeconds,
    bool? restVibration,
    String? restSound,
    String? workoutCategory,
    bool? healthSyncEnabled,
    Value<int?> healthLastSyncAt = const Value.absent(),
    Value<String?> healthLastSyncError = const Value.absent(),
    Value<String?> nutritionistInstructions = const Value.absent(),
    Value<String?> trainerInstructions = const Value.absent(),
  }) => AppSettingsRow(
    updatedAt: updatedAt ?? this.updatedAt,
    updatedBy: updatedBy ?? this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    apiKey: apiKey.present ? apiKey.value : this.apiKey,
    aiModel: aiModel ?? this.aiModel,
    fallbackModel: fallbackModel.present
        ? fallbackModel.value
        : this.fallbackModel,
    provider: provider ?? this.provider,
    customBaseUrl: customBaseUrl.present
        ? customBaseUrl.value
        : this.customBaseUrl,
    language: language.present ? language.value : this.language,
    restSeconds: restSeconds ?? this.restSeconds,
    restVibration: restVibration ?? this.restVibration,
    restSound: restSound ?? this.restSound,
    workoutCategory: workoutCategory ?? this.workoutCategory,
    healthSyncEnabled: healthSyncEnabled ?? this.healthSyncEnabled,
    healthLastSyncAt: healthLastSyncAt.present
        ? healthLastSyncAt.value
        : this.healthLastSyncAt,
    healthLastSyncError: healthLastSyncError.present
        ? healthLastSyncError.value
        : this.healthLastSyncError,
    nutritionistInstructions: nutritionistInstructions.present
        ? nutritionistInstructions.value
        : this.nutritionistInstructions,
    trainerInstructions: trainerInstructions.present
        ? trainerInstructions.value
        : this.trainerInstructions,
  );
  AppSettingsRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingsRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      apiKey: data.apiKey.present ? data.apiKey.value : this.apiKey,
      aiModel: data.aiModel.present ? data.aiModel.value : this.aiModel,
      fallbackModel: data.fallbackModel.present
          ? data.fallbackModel.value
          : this.fallbackModel,
      provider: data.provider.present ? data.provider.value : this.provider,
      customBaseUrl: data.customBaseUrl.present
          ? data.customBaseUrl.value
          : this.customBaseUrl,
      language: data.language.present ? data.language.value : this.language,
      restSeconds: data.restSeconds.present
          ? data.restSeconds.value
          : this.restSeconds,
      restVibration: data.restVibration.present
          ? data.restVibration.value
          : this.restVibration,
      restSound: data.restSound.present ? data.restSound.value : this.restSound,
      workoutCategory: data.workoutCategory.present
          ? data.workoutCategory.value
          : this.workoutCategory,
      healthSyncEnabled: data.healthSyncEnabled.present
          ? data.healthSyncEnabled.value
          : this.healthSyncEnabled,
      healthLastSyncAt: data.healthLastSyncAt.present
          ? data.healthLastSyncAt.value
          : this.healthLastSyncAt,
      healthLastSyncError: data.healthLastSyncError.present
          ? data.healthLastSyncError.value
          : this.healthLastSyncError,
      nutritionistInstructions: data.nutritionistInstructions.present
          ? data.nutritionistInstructions.value
          : this.nutritionistInstructions,
      trainerInstructions: data.trainerInstructions.present
          ? data.trainerInstructions.value
          : this.trainerInstructions,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('apiKey: $apiKey, ')
          ..write('aiModel: $aiModel, ')
          ..write('fallbackModel: $fallbackModel, ')
          ..write('provider: $provider, ')
          ..write('customBaseUrl: $customBaseUrl, ')
          ..write('language: $language, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('restVibration: $restVibration, ')
          ..write('restSound: $restSound, ')
          ..write('workoutCategory: $workoutCategory, ')
          ..write('healthSyncEnabled: $healthSyncEnabled, ')
          ..write('healthLastSyncAt: $healthLastSyncAt, ')
          ..write('healthLastSyncError: $healthLastSyncError, ')
          ..write('nutritionistInstructions: $nutritionistInstructions, ')
          ..write('trainerInstructions: $trainerInstructions')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    apiKey,
    aiModel,
    fallbackModel,
    provider,
    customBaseUrl,
    language,
    restSeconds,
    restVibration,
    restSound,
    workoutCategory,
    healthSyncEnabled,
    healthLastSyncAt,
    healthLastSyncError,
    nutritionistInstructions,
    trainerInstructions,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.apiKey == this.apiKey &&
          other.aiModel == this.aiModel &&
          other.fallbackModel == this.fallbackModel &&
          other.provider == this.provider &&
          other.customBaseUrl == this.customBaseUrl &&
          other.language == this.language &&
          other.restSeconds == this.restSeconds &&
          other.restVibration == this.restVibration &&
          other.restSound == this.restSound &&
          other.workoutCategory == this.workoutCategory &&
          other.healthSyncEnabled == this.healthSyncEnabled &&
          other.healthLastSyncAt == this.healthLastSyncAt &&
          other.healthLastSyncError == this.healthLastSyncError &&
          other.nutritionistInstructions == this.nutritionistInstructions &&
          other.trainerInstructions == this.trainerInstructions);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingsRow> {
  final Value<int> updatedAt;
  final Value<String> updatedBy;
  final Value<int?> deletedAt;
  final Value<int> id;
  final Value<String?> apiKey;
  final Value<String> aiModel;
  final Value<String?> fallbackModel;
  final Value<String> provider;
  final Value<String?> customBaseUrl;
  final Value<String?> language;
  final Value<int> restSeconds;
  final Value<bool> restVibration;
  final Value<String> restSound;
  final Value<String> workoutCategory;
  final Value<bool> healthSyncEnabled;
  final Value<int?> healthLastSyncAt;
  final Value<String?> healthLastSyncError;
  final Value<String?> nutritionistInstructions;
  final Value<String?> trainerInstructions;
  const AppSettingsCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.apiKey = const Value.absent(),
    this.aiModel = const Value.absent(),
    this.fallbackModel = const Value.absent(),
    this.provider = const Value.absent(),
    this.customBaseUrl = const Value.absent(),
    this.language = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.restVibration = const Value.absent(),
    this.restSound = const Value.absent(),
    this.workoutCategory = const Value.absent(),
    this.healthSyncEnabled = const Value.absent(),
    this.healthLastSyncAt = const Value.absent(),
    this.healthLastSyncError = const Value.absent(),
    this.nutritionistInstructions = const Value.absent(),
    this.trainerInstructions = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.apiKey = const Value.absent(),
    this.aiModel = const Value.absent(),
    this.fallbackModel = const Value.absent(),
    this.provider = const Value.absent(),
    this.customBaseUrl = const Value.absent(),
    this.language = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.restVibration = const Value.absent(),
    this.restSound = const Value.absent(),
    this.workoutCategory = const Value.absent(),
    this.healthSyncEnabled = const Value.absent(),
    this.healthLastSyncAt = const Value.absent(),
    this.healthLastSyncError = const Value.absent(),
    this.nutritionistInstructions = const Value.absent(),
    this.trainerInstructions = const Value.absent(),
  });
  static Insertable<AppSettingsRow> custom({
    Expression<int>? updatedAt,
    Expression<String>? updatedBy,
    Expression<int>? deletedAt,
    Expression<int>? id,
    Expression<String>? apiKey,
    Expression<String>? aiModel,
    Expression<String>? fallbackModel,
    Expression<String>? provider,
    Expression<String>? customBaseUrl,
    Expression<String>? language,
    Expression<int>? restSeconds,
    Expression<bool>? restVibration,
    Expression<String>? restSound,
    Expression<String>? workoutCategory,
    Expression<bool>? healthSyncEnabled,
    Expression<int>? healthLastSyncAt,
    Expression<String>? healthLastSyncError,
    Expression<String>? nutritionistInstructions,
    Expression<String>? trainerInstructions,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (apiKey != null) 'api_key': apiKey,
      if (aiModel != null) 'ai_model': aiModel,
      if (fallbackModel != null) 'fallback_model': fallbackModel,
      if (provider != null) 'provider': provider,
      if (customBaseUrl != null) 'custom_base_url': customBaseUrl,
      if (language != null) 'language': language,
      if (restSeconds != null) 'rest_seconds': restSeconds,
      if (restVibration != null) 'rest_vibration': restVibration,
      if (restSound != null) 'rest_sound': restSound,
      if (workoutCategory != null) 'workout_category': workoutCategory,
      if (healthSyncEnabled != null) 'health_sync_enabled': healthSyncEnabled,
      if (healthLastSyncAt != null) 'health_last_sync_at': healthLastSyncAt,
      if (healthLastSyncError != null)
        'health_last_sync_error': healthLastSyncError,
      if (nutritionistInstructions != null)
        'nutritionist_instructions': nutritionistInstructions,
      if (trainerInstructions != null)
        'trainer_instructions': trainerInstructions,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? updatedAt,
    Value<String>? updatedBy,
    Value<int?>? deletedAt,
    Value<int>? id,
    Value<String?>? apiKey,
    Value<String>? aiModel,
    Value<String?>? fallbackModel,
    Value<String>? provider,
    Value<String?>? customBaseUrl,
    Value<String?>? language,
    Value<int>? restSeconds,
    Value<bool>? restVibration,
    Value<String>? restSound,
    Value<String>? workoutCategory,
    Value<bool>? healthSyncEnabled,
    Value<int?>? healthLastSyncAt,
    Value<String?>? healthLastSyncError,
    Value<String?>? nutritionistInstructions,
    Value<String?>? trainerInstructions,
  }) {
    return AppSettingsCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      apiKey: apiKey ?? this.apiKey,
      aiModel: aiModel ?? this.aiModel,
      fallbackModel: fallbackModel ?? this.fallbackModel,
      provider: provider ?? this.provider,
      customBaseUrl: customBaseUrl ?? this.customBaseUrl,
      language: language ?? this.language,
      restSeconds: restSeconds ?? this.restSeconds,
      restVibration: restVibration ?? this.restVibration,
      restSound: restSound ?? this.restSound,
      workoutCategory: workoutCategory ?? this.workoutCategory,
      healthSyncEnabled: healthSyncEnabled ?? this.healthSyncEnabled,
      healthLastSyncAt: healthLastSyncAt ?? this.healthLastSyncAt,
      healthLastSyncError: healthLastSyncError ?? this.healthLastSyncError,
      nutritionistInstructions:
          nutritionistInstructions ?? this.nutritionistInstructions,
      trainerInstructions: trainerInstructions ?? this.trainerInstructions,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (apiKey.present) {
      map['api_key'] = Variable<String>(apiKey.value);
    }
    if (aiModel.present) {
      map['ai_model'] = Variable<String>(aiModel.value);
    }
    if (fallbackModel.present) {
      map['fallback_model'] = Variable<String>(fallbackModel.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (customBaseUrl.present) {
      map['custom_base_url'] = Variable<String>(customBaseUrl.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (restSeconds.present) {
      map['rest_seconds'] = Variable<int>(restSeconds.value);
    }
    if (restVibration.present) {
      map['rest_vibration'] = Variable<bool>(restVibration.value);
    }
    if (restSound.present) {
      map['rest_sound'] = Variable<String>(restSound.value);
    }
    if (workoutCategory.present) {
      map['workout_category'] = Variable<String>(workoutCategory.value);
    }
    if (healthSyncEnabled.present) {
      map['health_sync_enabled'] = Variable<bool>(healthSyncEnabled.value);
    }
    if (healthLastSyncAt.present) {
      map['health_last_sync_at'] = Variable<int>(healthLastSyncAt.value);
    }
    if (healthLastSyncError.present) {
      map['health_last_sync_error'] = Variable<String>(
        healthLastSyncError.value,
      );
    }
    if (nutritionistInstructions.present) {
      map['nutritionist_instructions'] = Variable<String>(
        nutritionistInstructions.value,
      );
    }
    if (trainerInstructions.present) {
      map['trainer_instructions'] = Variable<String>(trainerInstructions.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('apiKey: $apiKey, ')
          ..write('aiModel: $aiModel, ')
          ..write('fallbackModel: $fallbackModel, ')
          ..write('provider: $provider, ')
          ..write('customBaseUrl: $customBaseUrl, ')
          ..write('language: $language, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('restVibration: $restVibration, ')
          ..write('restSound: $restSound, ')
          ..write('workoutCategory: $workoutCategory, ')
          ..write('healthSyncEnabled: $healthSyncEnabled, ')
          ..write('healthLastSyncAt: $healthLastSyncAt, ')
          ..write('healthLastSyncError: $healthLastSyncError, ')
          ..write('nutritionistInstructions: $nutritionistInstructions, ')
          ..write('trainerInstructions: $trainerInstructions')
          ..write(')'))
        .toString();
  }
}

class $LocalPrefsTable extends LocalPrefs
    with TableInfo<$LocalPrefsTable, LocalPrefRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPrefsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_prefs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPrefRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  LocalPrefRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPrefRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $LocalPrefsTable createAlias(String alias) {
    return $LocalPrefsTable(attachedDatabase, alias);
  }
}

class LocalPrefRow extends DataClass implements Insertable<LocalPrefRow> {
  final String key;
  final String value;
  const LocalPrefRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  LocalPrefsCompanion toCompanion(bool nullToAbsent) {
    return LocalPrefsCompanion(key: Value(key), value: Value(value));
  }

  factory LocalPrefRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPrefRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  LocalPrefRow copyWith({String? key, String? value}) =>
      LocalPrefRow(key: key ?? this.key, value: value ?? this.value);
  LocalPrefRow copyWithCompanion(LocalPrefsCompanion data) {
    return LocalPrefRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPrefRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPrefRow &&
          other.key == this.key &&
          other.value == this.value);
}

class LocalPrefsCompanion extends UpdateCompanion<LocalPrefRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const LocalPrefsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPrefsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<LocalPrefRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPrefsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return LocalPrefsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalPrefsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutPlansTable extends WorkoutPlans
    with TableInfo<$WorkoutPlansTable, WorkoutPlanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: _nowMs,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instructorMeta = const VerificationMeta(
    'instructor',
  );
  @override
  late final GeneratedColumn<String> instructor = GeneratedColumn<String>(
    'instructor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weekdaysMeta = const VerificationMeta(
    'weekdays',
  );
  @override
  late final GeneratedColumn<String> weekdays = GeneratedColumn<String>(
    'weekdays',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _coverAssetMeta = const VerificationMeta(
    'coverAsset',
  );
  @override
  late final GeneratedColumn<String> coverAsset = GeneratedColumn<String>(
    'cover_asset',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seedVersionMeta = const VerificationMeta(
    'seedVersion',
  );
  @override
  late final GeneratedColumn<int> seedVersion = GeneratedColumn<int>(
    'seed_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _focusMeta = const VerificationMeta('focus');
  @override
  late final GeneratedColumn<String> focus = GeneratedColumn<String>(
    'focus',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cardioMeta = const VerificationMeta('cardio');
  @override
  late final GeneratedColumn<String> cardio = GeneratedColumn<String>(
    'cardio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('gym'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    title,
    instructor,
    weekdays,
    coverAsset,
    seedVersion,
    focus,
    cardio,
    category,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutPlanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('instructor')) {
      context.handle(
        _instructorMeta,
        instructor.isAcceptableOrUnknown(data['instructor']!, _instructorMeta),
      );
    }
    if (data.containsKey('weekdays')) {
      context.handle(
        _weekdaysMeta,
        weekdays.isAcceptableOrUnknown(data['weekdays']!, _weekdaysMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdaysMeta);
    }
    if (data.containsKey('cover_asset')) {
      context.handle(
        _coverAssetMeta,
        coverAsset.isAcceptableOrUnknown(data['cover_asset']!, _coverAssetMeta),
      );
    }
    if (data.containsKey('seed_version')) {
      context.handle(
        _seedVersionMeta,
        seedVersion.isAcceptableOrUnknown(
          data['seed_version']!,
          _seedVersionMeta,
        ),
      );
    }
    if (data.containsKey('focus')) {
      context.handle(
        _focusMeta,
        focus.isAcceptableOrUnknown(data['focus']!, _focusMeta),
      );
    }
    if (data.containsKey('cardio')) {
      context.handle(
        _cardioMeta,
        cardio.isAcceptableOrUnknown(data['cardio']!, _cardioMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutPlanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutPlanRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      instructor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructor'],
      ),
      weekdays: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekdays'],
      )!,
      coverAsset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_asset'],
      ),
      seedVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seed_version'],
      )!,
      focus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}focus'],
      ),
      cardio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cardio'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
    );
  }

  @override
  $WorkoutPlansTable createAlias(String alias) {
    return $WorkoutPlansTable(attachedDatabase, alias);
  }
}

class WorkoutPlanRow extends DataClass implements Insertable<WorkoutPlanRow> {
  final int updatedAt;
  final String updatedBy;
  final int? deletedAt;
  final String id;
  final String title;
  final String? instructor;

  /// Comma-separated weekdays, 1 = Monday ... 7 = Sunday.
  final String weekdays;
  final String? coverAsset;
  final int seedVersion;
  final String? focus;
  final String? cardio;

  /// Routine the sheet belongs to: 'gym' or 'calisthenics'.
  final String category;
  const WorkoutPlanRow({
    required this.updatedAt,
    required this.updatedBy,
    this.deletedAt,
    required this.id,
    required this.title,
    this.instructor,
    required this.weekdays,
    this.coverAsset,
    required this.seedVersion,
    this.focus,
    this.cardio,
    required this.category,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<int>(updatedAt);
    map['updated_by'] = Variable<String>(updatedBy);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || instructor != null) {
      map['instructor'] = Variable<String>(instructor);
    }
    map['weekdays'] = Variable<String>(weekdays);
    if (!nullToAbsent || coverAsset != null) {
      map['cover_asset'] = Variable<String>(coverAsset);
    }
    map['seed_version'] = Variable<int>(seedVersion);
    if (!nullToAbsent || focus != null) {
      map['focus'] = Variable<String>(focus);
    }
    if (!nullToAbsent || cardio != null) {
      map['cardio'] = Variable<String>(cardio);
    }
    map['category'] = Variable<String>(category);
    return map;
  }

  WorkoutPlansCompanion toCompanion(bool nullToAbsent) {
    return WorkoutPlansCompanion(
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      title: Value(title),
      instructor: instructor == null && nullToAbsent
          ? const Value.absent()
          : Value(instructor),
      weekdays: Value(weekdays),
      coverAsset: coverAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(coverAsset),
      seedVersion: Value(seedVersion),
      focus: focus == null && nullToAbsent
          ? const Value.absent()
          : Value(focus),
      cardio: cardio == null && nullToAbsent
          ? const Value.absent()
          : Value(cardio),
      category: Value(category),
    );
  }

  factory WorkoutPlanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutPlanRow(
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      updatedBy: serializer.fromJson<String>(json['updatedBy']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      instructor: serializer.fromJson<String?>(json['instructor']),
      weekdays: serializer.fromJson<String>(json['weekdays']),
      coverAsset: serializer.fromJson<String?>(json['coverAsset']),
      seedVersion: serializer.fromJson<int>(json['seedVersion']),
      focus: serializer.fromJson<String?>(json['focus']),
      cardio: serializer.fromJson<String?>(json['cardio']),
      category: serializer.fromJson<String>(json['category']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<int>(updatedAt),
      'updatedBy': serializer.toJson<String>(updatedBy),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'instructor': serializer.toJson<String?>(instructor),
      'weekdays': serializer.toJson<String>(weekdays),
      'coverAsset': serializer.toJson<String?>(coverAsset),
      'seedVersion': serializer.toJson<int>(seedVersion),
      'focus': serializer.toJson<String?>(focus),
      'cardio': serializer.toJson<String?>(cardio),
      'category': serializer.toJson<String>(category),
    };
  }

  WorkoutPlanRow copyWith({
    int? updatedAt,
    String? updatedBy,
    Value<int?> deletedAt = const Value.absent(),
    String? id,
    String? title,
    Value<String?> instructor = const Value.absent(),
    String? weekdays,
    Value<String?> coverAsset = const Value.absent(),
    int? seedVersion,
    Value<String?> focus = const Value.absent(),
    Value<String?> cardio = const Value.absent(),
    String? category,
  }) => WorkoutPlanRow(
    updatedAt: updatedAt ?? this.updatedAt,
    updatedBy: updatedBy ?? this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    title: title ?? this.title,
    instructor: instructor.present ? instructor.value : this.instructor,
    weekdays: weekdays ?? this.weekdays,
    coverAsset: coverAsset.present ? coverAsset.value : this.coverAsset,
    seedVersion: seedVersion ?? this.seedVersion,
    focus: focus.present ? focus.value : this.focus,
    cardio: cardio.present ? cardio.value : this.cardio,
    category: category ?? this.category,
  );
  WorkoutPlanRow copyWithCompanion(WorkoutPlansCompanion data) {
    return WorkoutPlanRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      instructor: data.instructor.present
          ? data.instructor.value
          : this.instructor,
      weekdays: data.weekdays.present ? data.weekdays.value : this.weekdays,
      coverAsset: data.coverAsset.present
          ? data.coverAsset.value
          : this.coverAsset,
      seedVersion: data.seedVersion.present
          ? data.seedVersion.value
          : this.seedVersion,
      focus: data.focus.present ? data.focus.value : this.focus,
      cardio: data.cardio.present ? data.cardio.value : this.cardio,
      category: data.category.present ? data.category.value : this.category,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPlanRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('instructor: $instructor, ')
          ..write('weekdays: $weekdays, ')
          ..write('coverAsset: $coverAsset, ')
          ..write('seedVersion: $seedVersion, ')
          ..write('focus: $focus, ')
          ..write('cardio: $cardio, ')
          ..write('category: $category')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    title,
    instructor,
    weekdays,
    coverAsset,
    seedVersion,
    focus,
    cardio,
    category,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutPlanRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.title == this.title &&
          other.instructor == this.instructor &&
          other.weekdays == this.weekdays &&
          other.coverAsset == this.coverAsset &&
          other.seedVersion == this.seedVersion &&
          other.focus == this.focus &&
          other.cardio == this.cardio &&
          other.category == this.category);
}

class WorkoutPlansCompanion extends UpdateCompanion<WorkoutPlanRow> {
  final Value<int> updatedAt;
  final Value<String> updatedBy;
  final Value<int?> deletedAt;
  final Value<String> id;
  final Value<String> title;
  final Value<String?> instructor;
  final Value<String> weekdays;
  final Value<String?> coverAsset;
  final Value<int> seedVersion;
  final Value<String?> focus;
  final Value<String?> cardio;
  final Value<String> category;
  final Value<int> rowid;
  const WorkoutPlansCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.instructor = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.coverAsset = const Value.absent(),
    this.seedVersion = const Value.absent(),
    this.focus = const Value.absent(),
    this.cardio = const Value.absent(),
    this.category = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutPlansCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required String title,
    this.instructor = const Value.absent(),
    required String weekdays,
    this.coverAsset = const Value.absent(),
    this.seedVersion = const Value.absent(),
    this.focus = const Value.absent(),
    this.cardio = const Value.absent(),
    this.category = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       weekdays = Value(weekdays);
  static Insertable<WorkoutPlanRow> custom({
    Expression<int>? updatedAt,
    Expression<String>? updatedBy,
    Expression<int>? deletedAt,
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? instructor,
    Expression<String>? weekdays,
    Expression<String>? coverAsset,
    Expression<int>? seedVersion,
    Expression<String>? focus,
    Expression<String>? cardio,
    Expression<String>? category,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (instructor != null) 'instructor': instructor,
      if (weekdays != null) 'weekdays': weekdays,
      if (coverAsset != null) 'cover_asset': coverAsset,
      if (seedVersion != null) 'seed_version': seedVersion,
      if (focus != null) 'focus': focus,
      if (cardio != null) 'cardio': cardio,
      if (category != null) 'category': category,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutPlansCompanion copyWith({
    Value<int>? updatedAt,
    Value<String>? updatedBy,
    Value<int?>? deletedAt,
    Value<String>? id,
    Value<String>? title,
    Value<String?>? instructor,
    Value<String>? weekdays,
    Value<String?>? coverAsset,
    Value<int>? seedVersion,
    Value<String?>? focus,
    Value<String?>? cardio,
    Value<String>? category,
    Value<int>? rowid,
  }) {
    return WorkoutPlansCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      title: title ?? this.title,
      instructor: instructor ?? this.instructor,
      weekdays: weekdays ?? this.weekdays,
      coverAsset: coverAsset ?? this.coverAsset,
      seedVersion: seedVersion ?? this.seedVersion,
      focus: focus ?? this.focus,
      cardio: cardio ?? this.cardio,
      category: category ?? this.category,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (instructor.present) {
      map['instructor'] = Variable<String>(instructor.value);
    }
    if (weekdays.present) {
      map['weekdays'] = Variable<String>(weekdays.value);
    }
    if (coverAsset.present) {
      map['cover_asset'] = Variable<String>(coverAsset.value);
    }
    if (seedVersion.present) {
      map['seed_version'] = Variable<int>(seedVersion.value);
    }
    if (focus.present) {
      map['focus'] = Variable<String>(focus.value);
    }
    if (cardio.present) {
      map['cardio'] = Variable<String>(cardio.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPlansCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('instructor: $instructor, ')
          ..write('weekdays: $weekdays, ')
          ..write('coverAsset: $coverAsset, ')
          ..write('seedVersion: $seedVersion, ')
          ..write('focus: $focus, ')
          ..write('cardio: $cardio, ')
          ..write('category: $category, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutExercisesTable extends WorkoutExercises
    with TableInfo<$WorkoutExercisesTable, WorkoutExerciseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: _nowMs,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _muscleGroupMeta = const VerificationMeta(
    'muscleGroup',
  );
  @override
  late final GeneratedColumn<String> muscleGroup = GeneratedColumn<String>(
    'muscle_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoAssetMeta = const VerificationMeta(
    'photoAsset',
  );
  @override
  late final GeneratedColumn<String> photoAsset = GeneratedColumn<String>(
    'photo_asset',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _previewAssetMeta = const VerificationMeta(
    'previewAsset',
  );
  @override
  late final GeneratedColumn<String> previewAsset = GeneratedColumn<String>(
    'preview_asset',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restSecondsMeta = const VerificationMeta(
    'restSeconds',
  );
  @override
  late final GeneratedColumn<int> restSeconds = GeneratedColumn<int>(
    'rest_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metMeta = const VerificationMeta('met');
  @override
  late final GeneratedColumn<double> met = GeneratedColumn<double>(
    'met',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    planId,
    position,
    name,
    muscleGroup,
    photoAsset,
    previewAsset,
    restSeconds,
    met,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutExerciseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('muscle_group')) {
      context.handle(
        _muscleGroupMeta,
        muscleGroup.isAcceptableOrUnknown(
          data['muscle_group']!,
          _muscleGroupMeta,
        ),
      );
    }
    if (data.containsKey('photo_asset')) {
      context.handle(
        _photoAssetMeta,
        photoAsset.isAcceptableOrUnknown(data['photo_asset']!, _photoAssetMeta),
      );
    }
    if (data.containsKey('preview_asset')) {
      context.handle(
        _previewAssetMeta,
        previewAsset.isAcceptableOrUnknown(
          data['preview_asset']!,
          _previewAssetMeta,
        ),
      );
    }
    if (data.containsKey('rest_seconds')) {
      context.handle(
        _restSecondsMeta,
        restSeconds.isAcceptableOrUnknown(
          data['rest_seconds']!,
          _restSecondsMeta,
        ),
      );
    }
    if (data.containsKey('met')) {
      context.handle(
        _metMeta,
        met.isAcceptableOrUnknown(data['met']!, _metMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutExerciseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutExerciseRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      muscleGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}muscle_group'],
      ),
      photoAsset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_asset'],
      ),
      previewAsset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preview_asset'],
      ),
      restSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_seconds'],
      ),
      met: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}met'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $WorkoutExercisesTable createAlias(String alias) {
    return $WorkoutExercisesTable(attachedDatabase, alias);
  }
}

class WorkoutExerciseRow extends DataClass
    implements Insertable<WorkoutExerciseRow> {
  final int updatedAt;
  final String updatedBy;
  final int? deletedAt;
  final String id;
  final String planId;
  final int position;
  final String name;
  final String? muscleGroup;
  final String? photoAsset;
  final String? previewAsset;

  /// Null means "use the default from settings".
  final int? restSeconds;
  final double? met;
  final String? notes;
  const WorkoutExerciseRow({
    required this.updatedAt,
    required this.updatedBy,
    this.deletedAt,
    required this.id,
    required this.planId,
    required this.position,
    required this.name,
    this.muscleGroup,
    this.photoAsset,
    this.previewAsset,
    this.restSeconds,
    this.met,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<int>(updatedAt);
    map['updated_by'] = Variable<String>(updatedBy);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['plan_id'] = Variable<String>(planId);
    map['position'] = Variable<int>(position);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || muscleGroup != null) {
      map['muscle_group'] = Variable<String>(muscleGroup);
    }
    if (!nullToAbsent || photoAsset != null) {
      map['photo_asset'] = Variable<String>(photoAsset);
    }
    if (!nullToAbsent || previewAsset != null) {
      map['preview_asset'] = Variable<String>(previewAsset);
    }
    if (!nullToAbsent || restSeconds != null) {
      map['rest_seconds'] = Variable<int>(restSeconds);
    }
    if (!nullToAbsent || met != null) {
      map['met'] = Variable<double>(met);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  WorkoutExercisesCompanion toCompanion(bool nullToAbsent) {
    return WorkoutExercisesCompanion(
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      planId: Value(planId),
      position: Value(position),
      name: Value(name),
      muscleGroup: muscleGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(muscleGroup),
      photoAsset: photoAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(photoAsset),
      previewAsset: previewAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(previewAsset),
      restSeconds: restSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(restSeconds),
      met: met == null && nullToAbsent ? const Value.absent() : Value(met),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory WorkoutExerciseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutExerciseRow(
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      updatedBy: serializer.fromJson<String>(json['updatedBy']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      planId: serializer.fromJson<String>(json['planId']),
      position: serializer.fromJson<int>(json['position']),
      name: serializer.fromJson<String>(json['name']),
      muscleGroup: serializer.fromJson<String?>(json['muscleGroup']),
      photoAsset: serializer.fromJson<String?>(json['photoAsset']),
      previewAsset: serializer.fromJson<String?>(json['previewAsset']),
      restSeconds: serializer.fromJson<int?>(json['restSeconds']),
      met: serializer.fromJson<double?>(json['met']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<int>(updatedAt),
      'updatedBy': serializer.toJson<String>(updatedBy),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'planId': serializer.toJson<String>(planId),
      'position': serializer.toJson<int>(position),
      'name': serializer.toJson<String>(name),
      'muscleGroup': serializer.toJson<String?>(muscleGroup),
      'photoAsset': serializer.toJson<String?>(photoAsset),
      'previewAsset': serializer.toJson<String?>(previewAsset),
      'restSeconds': serializer.toJson<int?>(restSeconds),
      'met': serializer.toJson<double?>(met),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  WorkoutExerciseRow copyWith({
    int? updatedAt,
    String? updatedBy,
    Value<int?> deletedAt = const Value.absent(),
    String? id,
    String? planId,
    int? position,
    String? name,
    Value<String?> muscleGroup = const Value.absent(),
    Value<String?> photoAsset = const Value.absent(),
    Value<String?> previewAsset = const Value.absent(),
    Value<int?> restSeconds = const Value.absent(),
    Value<double?> met = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => WorkoutExerciseRow(
    updatedAt: updatedAt ?? this.updatedAt,
    updatedBy: updatedBy ?? this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    planId: planId ?? this.planId,
    position: position ?? this.position,
    name: name ?? this.name,
    muscleGroup: muscleGroup.present ? muscleGroup.value : this.muscleGroup,
    photoAsset: photoAsset.present ? photoAsset.value : this.photoAsset,
    previewAsset: previewAsset.present ? previewAsset.value : this.previewAsset,
    restSeconds: restSeconds.present ? restSeconds.value : this.restSeconds,
    met: met.present ? met.value : this.met,
    notes: notes.present ? notes.value : this.notes,
  );
  WorkoutExerciseRow copyWithCompanion(WorkoutExercisesCompanion data) {
    return WorkoutExerciseRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      position: data.position.present ? data.position.value : this.position,
      name: data.name.present ? data.name.value : this.name,
      muscleGroup: data.muscleGroup.present
          ? data.muscleGroup.value
          : this.muscleGroup,
      photoAsset: data.photoAsset.present
          ? data.photoAsset.value
          : this.photoAsset,
      previewAsset: data.previewAsset.present
          ? data.previewAsset.value
          : this.previewAsset,
      restSeconds: data.restSeconds.present
          ? data.restSeconds.value
          : this.restSeconds,
      met: data.met.present ? data.met.value : this.met,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExerciseRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('muscleGroup: $muscleGroup, ')
          ..write('photoAsset: $photoAsset, ')
          ..write('previewAsset: $previewAsset, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('met: $met, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    planId,
    position,
    name,
    muscleGroup,
    photoAsset,
    previewAsset,
    restSeconds,
    met,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutExerciseRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.position == this.position &&
          other.name == this.name &&
          other.muscleGroup == this.muscleGroup &&
          other.photoAsset == this.photoAsset &&
          other.previewAsset == this.previewAsset &&
          other.restSeconds == this.restSeconds &&
          other.met == this.met &&
          other.notes == this.notes);
}

class WorkoutExercisesCompanion extends UpdateCompanion<WorkoutExerciseRow> {
  final Value<int> updatedAt;
  final Value<String> updatedBy;
  final Value<int?> deletedAt;
  final Value<String> id;
  final Value<String> planId;
  final Value<int> position;
  final Value<String> name;
  final Value<String?> muscleGroup;
  final Value<String?> photoAsset;
  final Value<String?> previewAsset;
  final Value<int?> restSeconds;
  final Value<double?> met;
  final Value<String?> notes;
  final Value<int> rowid;
  const WorkoutExercisesCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.position = const Value.absent(),
    this.name = const Value.absent(),
    this.muscleGroup = const Value.absent(),
    this.photoAsset = const Value.absent(),
    this.previewAsset = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.met = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutExercisesCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required String planId,
    required int position,
    required String name,
    this.muscleGroup = const Value.absent(),
    this.photoAsset = const Value.absent(),
    this.previewAsset = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.met = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       planId = Value(planId),
       position = Value(position),
       name = Value(name);
  static Insertable<WorkoutExerciseRow> custom({
    Expression<int>? updatedAt,
    Expression<String>? updatedBy,
    Expression<int>? deletedAt,
    Expression<String>? id,
    Expression<String>? planId,
    Expression<int>? position,
    Expression<String>? name,
    Expression<String>? muscleGroup,
    Expression<String>? photoAsset,
    Expression<String>? previewAsset,
    Expression<int>? restSeconds,
    Expression<double>? met,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (position != null) 'position': position,
      if (name != null) 'name': name,
      if (muscleGroup != null) 'muscle_group': muscleGroup,
      if (photoAsset != null) 'photo_asset': photoAsset,
      if (previewAsset != null) 'preview_asset': previewAsset,
      if (restSeconds != null) 'rest_seconds': restSeconds,
      if (met != null) 'met': met,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutExercisesCompanion copyWith({
    Value<int>? updatedAt,
    Value<String>? updatedBy,
    Value<int?>? deletedAt,
    Value<String>? id,
    Value<String>? planId,
    Value<int>? position,
    Value<String>? name,
    Value<String?>? muscleGroup,
    Value<String?>? photoAsset,
    Value<String?>? previewAsset,
    Value<int?>? restSeconds,
    Value<double?>? met,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return WorkoutExercisesCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      planId: planId ?? this.planId,
      position: position ?? this.position,
      name: name ?? this.name,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      photoAsset: photoAsset ?? this.photoAsset,
      previewAsset: previewAsset ?? this.previewAsset,
      restSeconds: restSeconds ?? this.restSeconds,
      met: met ?? this.met,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (muscleGroup.present) {
      map['muscle_group'] = Variable<String>(muscleGroup.value);
    }
    if (photoAsset.present) {
      map['photo_asset'] = Variable<String>(photoAsset.value);
    }
    if (previewAsset.present) {
      map['preview_asset'] = Variable<String>(previewAsset.value);
    }
    if (restSeconds.present) {
      map['rest_seconds'] = Variable<int>(restSeconds.value);
    }
    if (met.present) {
      map['met'] = Variable<double>(met.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExercisesCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('muscleGroup: $muscleGroup, ')
          ..write('photoAsset: $photoAsset, ')
          ..write('previewAsset: $previewAsset, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('met: $met, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutExerciseSetsTable extends WorkoutExerciseSets
    with TableInfo<$WorkoutExerciseSetsTable, WorkoutExerciseSetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutExerciseSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seedRepsMeta = const VerificationMeta(
    'seedReps',
  );
  @override
  late final GeneratedColumn<int> seedReps = GeneratedColumn<int>(
    'seed_reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seedWeightKgMeta = const VerificationMeta(
    'seedWeightKg',
  );
  @override
  late final GeneratedColumn<double> seedWeightKg = GeneratedColumn<double>(
    'seed_weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastRepsMeta = const VerificationMeta(
    'lastReps',
  );
  @override
  late final GeneratedColumn<int> lastReps = GeneratedColumn<int>(
    'last_reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastWeightKgMeta = const VerificationMeta(
    'lastWeightKg',
  );
  @override
  late final GeneratedColumn<double> lastWeightKg = GeneratedColumn<double>(
    'last_weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    exerciseId,
    position,
    seedReps,
    seedWeightKg,
    lastReps,
    lastWeightKg,
    durationSeconds,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_exercise_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutExerciseSetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('seed_reps')) {
      context.handle(
        _seedRepsMeta,
        seedReps.isAcceptableOrUnknown(data['seed_reps']!, _seedRepsMeta),
      );
    } else if (isInserting) {
      context.missing(_seedRepsMeta);
    }
    if (data.containsKey('seed_weight_kg')) {
      context.handle(
        _seedWeightKgMeta,
        seedWeightKg.isAcceptableOrUnknown(
          data['seed_weight_kg']!,
          _seedWeightKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_seedWeightKgMeta);
    }
    if (data.containsKey('last_reps')) {
      context.handle(
        _lastRepsMeta,
        lastReps.isAcceptableOrUnknown(data['last_reps']!, _lastRepsMeta),
      );
    } else if (isInserting) {
      context.missing(_lastRepsMeta);
    }
    if (data.containsKey('last_weight_kg')) {
      context.handle(
        _lastWeightKgMeta,
        lastWeightKg.isAcceptableOrUnknown(
          data['last_weight_kg']!,
          _lastWeightKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastWeightKgMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutExerciseSetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutExerciseSetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      seedReps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seed_reps'],
      )!,
      seedWeightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}seed_weight_kg'],
      )!,
      lastReps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_reps'],
      )!,
      lastWeightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}last_weight_kg'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
    );
  }

  @override
  $WorkoutExerciseSetsTable createAlias(String alias) {
    return $WorkoutExerciseSetsTable(attachedDatabase, alias);
  }
}

class WorkoutExerciseSetRow extends DataClass
    implements Insertable<WorkoutExerciseSetRow> {
  final String id;
  final String exerciseId;
  final int position;
  final int seedReps;
  final double seedWeightKg;
  final int lastReps;
  final double lastWeightKg;
  final int? durationSeconds;
  const WorkoutExerciseSetRow({
    required this.id,
    required this.exerciseId,
    required this.position,
    required this.seedReps,
    required this.seedWeightKg,
    required this.lastReps,
    required this.lastWeightKg,
    this.durationSeconds,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['position'] = Variable<int>(position);
    map['seed_reps'] = Variable<int>(seedReps);
    map['seed_weight_kg'] = Variable<double>(seedWeightKg);
    map['last_reps'] = Variable<int>(lastReps);
    map['last_weight_kg'] = Variable<double>(lastWeightKg);
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    return map;
  }

  WorkoutExerciseSetsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutExerciseSetsCompanion(
      id: Value(id),
      exerciseId: Value(exerciseId),
      position: Value(position),
      seedReps: Value(seedReps),
      seedWeightKg: Value(seedWeightKg),
      lastReps: Value(lastReps),
      lastWeightKg: Value(lastWeightKg),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
    );
  }

  factory WorkoutExerciseSetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutExerciseSetRow(
      id: serializer.fromJson<String>(json['id']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      position: serializer.fromJson<int>(json['position']),
      seedReps: serializer.fromJson<int>(json['seedReps']),
      seedWeightKg: serializer.fromJson<double>(json['seedWeightKg']),
      lastReps: serializer.fromJson<int>(json['lastReps']),
      lastWeightKg: serializer.fromJson<double>(json['lastWeightKg']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'position': serializer.toJson<int>(position),
      'seedReps': serializer.toJson<int>(seedReps),
      'seedWeightKg': serializer.toJson<double>(seedWeightKg),
      'lastReps': serializer.toJson<int>(lastReps),
      'lastWeightKg': serializer.toJson<double>(lastWeightKg),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
    };
  }

  WorkoutExerciseSetRow copyWith({
    String? id,
    String? exerciseId,
    int? position,
    int? seedReps,
    double? seedWeightKg,
    int? lastReps,
    double? lastWeightKg,
    Value<int?> durationSeconds = const Value.absent(),
  }) => WorkoutExerciseSetRow(
    id: id ?? this.id,
    exerciseId: exerciseId ?? this.exerciseId,
    position: position ?? this.position,
    seedReps: seedReps ?? this.seedReps,
    seedWeightKg: seedWeightKg ?? this.seedWeightKg,
    lastReps: lastReps ?? this.lastReps,
    lastWeightKg: lastWeightKg ?? this.lastWeightKg,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
  );
  WorkoutExerciseSetRow copyWithCompanion(WorkoutExerciseSetsCompanion data) {
    return WorkoutExerciseSetRow(
      id: data.id.present ? data.id.value : this.id,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      position: data.position.present ? data.position.value : this.position,
      seedReps: data.seedReps.present ? data.seedReps.value : this.seedReps,
      seedWeightKg: data.seedWeightKg.present
          ? data.seedWeightKg.value
          : this.seedWeightKg,
      lastReps: data.lastReps.present ? data.lastReps.value : this.lastReps,
      lastWeightKg: data.lastWeightKg.present
          ? data.lastWeightKg.value
          : this.lastWeightKg,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExerciseSetRow(')
          ..write('id: $id, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('seedReps: $seedReps, ')
          ..write('seedWeightKg: $seedWeightKg, ')
          ..write('lastReps: $lastReps, ')
          ..write('lastWeightKg: $lastWeightKg, ')
          ..write('durationSeconds: $durationSeconds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    exerciseId,
    position,
    seedReps,
    seedWeightKg,
    lastReps,
    lastWeightKg,
    durationSeconds,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutExerciseSetRow &&
          other.id == this.id &&
          other.exerciseId == this.exerciseId &&
          other.position == this.position &&
          other.seedReps == this.seedReps &&
          other.seedWeightKg == this.seedWeightKg &&
          other.lastReps == this.lastReps &&
          other.lastWeightKg == this.lastWeightKg &&
          other.durationSeconds == this.durationSeconds);
}

class WorkoutExerciseSetsCompanion
    extends UpdateCompanion<WorkoutExerciseSetRow> {
  final Value<String> id;
  final Value<String> exerciseId;
  final Value<int> position;
  final Value<int> seedReps;
  final Value<double> seedWeightKg;
  final Value<int> lastReps;
  final Value<double> lastWeightKg;
  final Value<int?> durationSeconds;
  final Value<int> rowid;
  const WorkoutExerciseSetsCompanion({
    this.id = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.position = const Value.absent(),
    this.seedReps = const Value.absent(),
    this.seedWeightKg = const Value.absent(),
    this.lastReps = const Value.absent(),
    this.lastWeightKg = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutExerciseSetsCompanion.insert({
    required String id,
    required String exerciseId,
    required int position,
    required int seedReps,
    required double seedWeightKg,
    required int lastReps,
    required double lastWeightKg,
    this.durationSeconds = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       exerciseId = Value(exerciseId),
       position = Value(position),
       seedReps = Value(seedReps),
       seedWeightKg = Value(seedWeightKg),
       lastReps = Value(lastReps),
       lastWeightKg = Value(lastWeightKg);
  static Insertable<WorkoutExerciseSetRow> custom({
    Expression<String>? id,
    Expression<String>? exerciseId,
    Expression<int>? position,
    Expression<int>? seedReps,
    Expression<double>? seedWeightKg,
    Expression<int>? lastReps,
    Expression<double>? lastWeightKg,
    Expression<int>? durationSeconds,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (position != null) 'position': position,
      if (seedReps != null) 'seed_reps': seedReps,
      if (seedWeightKg != null) 'seed_weight_kg': seedWeightKg,
      if (lastReps != null) 'last_reps': lastReps,
      if (lastWeightKg != null) 'last_weight_kg': lastWeightKg,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutExerciseSetsCompanion copyWith({
    Value<String>? id,
    Value<String>? exerciseId,
    Value<int>? position,
    Value<int>? seedReps,
    Value<double>? seedWeightKg,
    Value<int>? lastReps,
    Value<double>? lastWeightKg,
    Value<int?>? durationSeconds,
    Value<int>? rowid,
  }) {
    return WorkoutExerciseSetsCompanion(
      id: id ?? this.id,
      exerciseId: exerciseId ?? this.exerciseId,
      position: position ?? this.position,
      seedReps: seedReps ?? this.seedReps,
      seedWeightKg: seedWeightKg ?? this.seedWeightKg,
      lastReps: lastReps ?? this.lastReps,
      lastWeightKg: lastWeightKg ?? this.lastWeightKg,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (seedReps.present) {
      map['seed_reps'] = Variable<int>(seedReps.value);
    }
    if (seedWeightKg.present) {
      map['seed_weight_kg'] = Variable<double>(seedWeightKg.value);
    }
    if (lastReps.present) {
      map['last_reps'] = Variable<int>(lastReps.value);
    }
    if (lastWeightKg.present) {
      map['last_weight_kg'] = Variable<double>(lastWeightKg.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExerciseSetsCompanion(')
          ..write('id: $id, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('seedReps: $seedReps, ')
          ..write('seedWeightKg: $seedWeightKg, ')
          ..write('lastReps: $lastReps, ')
          ..write('lastWeightKg: $lastWeightKg, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSessionsTable extends WorkoutSessions
    with TableInfo<$WorkoutSessionsTable, WorkoutSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: _nowMs,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishedAtMeta = const VerificationMeta(
    'finishedAt',
  );
  @override
  late final GeneratedColumn<int> finishedAt = GeneratedColumn<int>(
    'finished_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diaryEntryIdMeta = const VerificationMeta(
    'diaryEntryId',
  );
  @override
  late final GeneratedColumn<String> diaryEntryId = GeneratedColumn<String>(
    'diary_entry_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    planId,
    startedAt,
    finishedAt,
    status,
    diaryEntryId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('finished_at')) {
      context.handle(
        _finishedAtMeta,
        finishedAt.isAcceptableOrUnknown(data['finished_at']!, _finishedAtMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('diary_entry_id')) {
      context.handle(
        _diaryEntryIdMeta,
        diaryEntryId.isAcceptableOrUnknown(
          data['diary_entry_id']!,
          _diaryEntryIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSessionRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at'],
      )!,
      finishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}finished_at'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      diaryEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diary_entry_id'],
      ),
    );
  }

  @override
  $WorkoutSessionsTable createAlias(String alias) {
    return $WorkoutSessionsTable(attachedDatabase, alias);
  }
}

class WorkoutSessionRow extends DataClass
    implements Insertable<WorkoutSessionRow> {
  final int updatedAt;
  final String updatedBy;
  final int? deletedAt;
  final String id;
  final String planId;
  final int startedAt;
  final int? finishedAt;

  /// WorkoutSessionStatus.index
  final int status;
  final String? diaryEntryId;
  const WorkoutSessionRow({
    required this.updatedAt,
    required this.updatedBy,
    this.deletedAt,
    required this.id,
    required this.planId,
    required this.startedAt,
    this.finishedAt,
    required this.status,
    this.diaryEntryId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<int>(updatedAt);
    map['updated_by'] = Variable<String>(updatedBy);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['plan_id'] = Variable<String>(planId);
    map['started_at'] = Variable<int>(startedAt);
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<int>(finishedAt);
    }
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || diaryEntryId != null) {
      map['diary_entry_id'] = Variable<String>(diaryEntryId);
    }
    return map;
  }

  WorkoutSessionsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSessionsCompanion(
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      planId: Value(planId),
      startedAt: Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
      status: Value(status),
      diaryEntryId: diaryEntryId == null && nullToAbsent
          ? const Value.absent()
          : Value(diaryEntryId),
    );
  }

  factory WorkoutSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSessionRow(
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      updatedBy: serializer.fromJson<String>(json['updatedBy']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      planId: serializer.fromJson<String>(json['planId']),
      startedAt: serializer.fromJson<int>(json['startedAt']),
      finishedAt: serializer.fromJson<int?>(json['finishedAt']),
      status: serializer.fromJson<int>(json['status']),
      diaryEntryId: serializer.fromJson<String?>(json['diaryEntryId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<int>(updatedAt),
      'updatedBy': serializer.toJson<String>(updatedBy),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'planId': serializer.toJson<String>(planId),
      'startedAt': serializer.toJson<int>(startedAt),
      'finishedAt': serializer.toJson<int?>(finishedAt),
      'status': serializer.toJson<int>(status),
      'diaryEntryId': serializer.toJson<String?>(diaryEntryId),
    };
  }

  WorkoutSessionRow copyWith({
    int? updatedAt,
    String? updatedBy,
    Value<int?> deletedAt = const Value.absent(),
    String? id,
    String? planId,
    int? startedAt,
    Value<int?> finishedAt = const Value.absent(),
    int? status,
    Value<String?> diaryEntryId = const Value.absent(),
  }) => WorkoutSessionRow(
    updatedAt: updatedAt ?? this.updatedAt,
    updatedBy: updatedBy ?? this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    planId: planId ?? this.planId,
    startedAt: startedAt ?? this.startedAt,
    finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
    status: status ?? this.status,
    diaryEntryId: diaryEntryId.present ? diaryEntryId.value : this.diaryEntryId,
  );
  WorkoutSessionRow copyWithCompanion(WorkoutSessionsCompanion data) {
    return WorkoutSessionRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
      status: data.status.present ? data.status.value : this.status,
      diaryEntryId: data.diaryEntryId.present
          ? data.diaryEntryId.value
          : this.diaryEntryId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('status: $status, ')
          ..write('diaryEntryId: $diaryEntryId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    planId,
    startedAt,
    finishedAt,
    status,
    diaryEntryId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSessionRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt &&
          other.status == this.status &&
          other.diaryEntryId == this.diaryEntryId);
}

class WorkoutSessionsCompanion extends UpdateCompanion<WorkoutSessionRow> {
  final Value<int> updatedAt;
  final Value<String> updatedBy;
  final Value<int?> deletedAt;
  final Value<String> id;
  final Value<String> planId;
  final Value<int> startedAt;
  final Value<int?> finishedAt;
  final Value<int> status;
  final Value<String?> diaryEntryId;
  final Value<int> rowid;
  const WorkoutSessionsCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.diaryEntryId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSessionsCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required String planId,
    required int startedAt,
    this.finishedAt = const Value.absent(),
    required int status,
    this.diaryEntryId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       planId = Value(planId),
       startedAt = Value(startedAt),
       status = Value(status);
  static Insertable<WorkoutSessionRow> custom({
    Expression<int>? updatedAt,
    Expression<String>? updatedBy,
    Expression<int>? deletedAt,
    Expression<String>? id,
    Expression<String>? planId,
    Expression<int>? startedAt,
    Expression<int>? finishedAt,
    Expression<int>? status,
    Expression<String>? diaryEntryId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (status != null) 'status': status,
      if (diaryEntryId != null) 'diary_entry_id': diaryEntryId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSessionsCompanion copyWith({
    Value<int>? updatedAt,
    Value<String>? updatedBy,
    Value<int?>? deletedAt,
    Value<String>? id,
    Value<String>? planId,
    Value<int>? startedAt,
    Value<int?>? finishedAt,
    Value<int>? status,
    Value<String?>? diaryEntryId,
    Value<int>? rowid,
  }) {
    return WorkoutSessionsCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      planId: planId ?? this.planId,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      status: status ?? this.status,
      diaryEntryId: diaryEntryId ?? this.diaryEntryId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<int>(finishedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (diaryEntryId.present) {
      map['diary_entry_id'] = Variable<String>(diaryEntryId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('status: $status, ')
          ..write('diaryEntryId: $diaryEntryId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSetRecordsTable extends WorkoutSetRecords
    with TableInfo<$WorkoutSetRecordsTable, WorkoutSetRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSetRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setPositionMeta = const VerificationMeta(
    'setPosition',
  );
  @override
  late final GeneratedColumn<int> setPosition = GeneratedColumn<int>(
    'set_position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<int> completedAt = GeneratedColumn<int>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    exerciseId,
    setPosition,
    reps,
    weightKg,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_set_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSetRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('set_position')) {
      context.handle(
        _setPositionMeta,
        setPosition.isAcceptableOrUnknown(
          data['set_position']!,
          _setPositionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_setPositionMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    } else if (isInserting) {
      context.missing(_weightKgMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSetRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSetRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      setPosition: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_position'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $WorkoutSetRecordsTable createAlias(String alias) {
    return $WorkoutSetRecordsTable(attachedDatabase, alias);
  }
}

class WorkoutSetRecordRow extends DataClass
    implements Insertable<WorkoutSetRecordRow> {
  final String id;
  final String sessionId;
  final String exerciseId;
  final int setPosition;
  final int reps;
  final double weightKg;
  final int completedAt;
  const WorkoutSetRecordRow({
    required this.id,
    required this.sessionId,
    required this.exerciseId,
    required this.setPosition,
    required this.reps,
    required this.weightKg,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['set_position'] = Variable<int>(setPosition);
    map['reps'] = Variable<int>(reps);
    map['weight_kg'] = Variable<double>(weightKg);
    map['completed_at'] = Variable<int>(completedAt);
    return map;
  }

  WorkoutSetRecordsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSetRecordsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      exerciseId: Value(exerciseId),
      setPosition: Value(setPosition),
      reps: Value(reps),
      weightKg: Value(weightKg),
      completedAt: Value(completedAt),
    );
  }

  factory WorkoutSetRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSetRecordRow(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      setPosition: serializer.fromJson<int>(json['setPosition']),
      reps: serializer.fromJson<int>(json['reps']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      completedAt: serializer.fromJson<int>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'setPosition': serializer.toJson<int>(setPosition),
      'reps': serializer.toJson<int>(reps),
      'weightKg': serializer.toJson<double>(weightKg),
      'completedAt': serializer.toJson<int>(completedAt),
    };
  }

  WorkoutSetRecordRow copyWith({
    String? id,
    String? sessionId,
    String? exerciseId,
    int? setPosition,
    int? reps,
    double? weightKg,
    int? completedAt,
  }) => WorkoutSetRecordRow(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    exerciseId: exerciseId ?? this.exerciseId,
    setPosition: setPosition ?? this.setPosition,
    reps: reps ?? this.reps,
    weightKg: weightKg ?? this.weightKg,
    completedAt: completedAt ?? this.completedAt,
  );
  WorkoutSetRecordRow copyWithCompanion(WorkoutSetRecordsCompanion data) {
    return WorkoutSetRecordRow(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      setPosition: data.setPosition.present
          ? data.setPosition.value
          : this.setPosition,
      reps: data.reps.present ? data.reps.value : this.reps,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetRecordRow(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setPosition: $setPosition, ')
          ..write('reps: $reps, ')
          ..write('weightKg: $weightKg, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    exerciseId,
    setPosition,
    reps,
    weightKg,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSetRecordRow &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.exerciseId == this.exerciseId &&
          other.setPosition == this.setPosition &&
          other.reps == this.reps &&
          other.weightKg == this.weightKg &&
          other.completedAt == this.completedAt);
}

class WorkoutSetRecordsCompanion extends UpdateCompanion<WorkoutSetRecordRow> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> exerciseId;
  final Value<int> setPosition;
  final Value<int> reps;
  final Value<double> weightKg;
  final Value<int> completedAt;
  final Value<int> rowid;
  const WorkoutSetRecordsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.setPosition = const Value.absent(),
    this.reps = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSetRecordsCompanion.insert({
    required String id,
    required String sessionId,
    required String exerciseId,
    required int setPosition,
    required int reps,
    required double weightKg,
    required int completedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       exerciseId = Value(exerciseId),
       setPosition = Value(setPosition),
       reps = Value(reps),
       weightKg = Value(weightKg),
       completedAt = Value(completedAt);
  static Insertable<WorkoutSetRecordRow> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? exerciseId,
    Expression<int>? setPosition,
    Expression<int>? reps,
    Expression<double>? weightKg,
    Expression<int>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (setPosition != null) 'set_position': setPosition,
      if (reps != null) 'reps': reps,
      if (weightKg != null) 'weight_kg': weightKg,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSetRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? exerciseId,
    Value<int>? setPosition,
    Value<int>? reps,
    Value<double>? weightKg,
    Value<int>? completedAt,
    Value<int>? rowid,
  }) {
    return WorkoutSetRecordsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      setPosition: setPosition ?? this.setPosition,
      reps: reps ?? this.reps,
      weightKg: weightKg ?? this.weightKg,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (setPosition.present) {
      map['set_position'] = Variable<int>(setPosition.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<int>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetRecordsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setPosition: $setPosition, ')
          ..write('reps: $reps, ')
          ..write('weightKg: $weightKg, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutRestStatesTable extends WorkoutRestStates
    with TableInfo<$WorkoutRestStatesTable, WorkoutRestStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutRestStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setPositionMeta = const VerificationMeta(
    'setPosition',
  );
  @override
  late final GeneratedColumn<int> setPosition = GeneratedColumn<int>(
    'set_position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endsAtMeta = const VerificationMeta('endsAt');
  @override
  late final GeneratedColumn<int> endsAt = GeneratedColumn<int>(
    'ends_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  @override
  late final GeneratedColumn<String> channelId = GeneratedColumn<String>(
    'channel_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sessionId,
    exerciseId,
    setPosition,
    endsAt,
    channelId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_rest_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutRestStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('set_position')) {
      context.handle(
        _setPositionMeta,
        setPosition.isAcceptableOrUnknown(
          data['set_position']!,
          _setPositionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_setPositionMeta);
    }
    if (data.containsKey('ends_at')) {
      context.handle(
        _endsAtMeta,
        endsAt.isAcceptableOrUnknown(data['ends_at']!, _endsAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endsAtMeta);
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_channelIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId};
  @override
  WorkoutRestStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutRestStateRow(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      setPosition: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_position'],
      )!,
      endsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ends_at'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_id'],
      )!,
    );
  }

  @override
  $WorkoutRestStatesTable createAlias(String alias) {
    return $WorkoutRestStatesTable(attachedDatabase, alias);
  }
}

class WorkoutRestStateRow extends DataClass
    implements Insertable<WorkoutRestStateRow> {
  final String sessionId;
  final String exerciseId;
  final int setPosition;
  final int endsAt;
  final String channelId;
  const WorkoutRestStateRow({
    required this.sessionId,
    required this.exerciseId,
    required this.setPosition,
    required this.endsAt,
    required this.channelId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['set_position'] = Variable<int>(setPosition);
    map['ends_at'] = Variable<int>(endsAt);
    map['channel_id'] = Variable<String>(channelId);
    return map;
  }

  WorkoutRestStatesCompanion toCompanion(bool nullToAbsent) {
    return WorkoutRestStatesCompanion(
      sessionId: Value(sessionId),
      exerciseId: Value(exerciseId),
      setPosition: Value(setPosition),
      endsAt: Value(endsAt),
      channelId: Value(channelId),
    );
  }

  factory WorkoutRestStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutRestStateRow(
      sessionId: serializer.fromJson<String>(json['sessionId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      setPosition: serializer.fromJson<int>(json['setPosition']),
      endsAt: serializer.fromJson<int>(json['endsAt']),
      channelId: serializer.fromJson<String>(json['channelId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sessionId': serializer.toJson<String>(sessionId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'setPosition': serializer.toJson<int>(setPosition),
      'endsAt': serializer.toJson<int>(endsAt),
      'channelId': serializer.toJson<String>(channelId),
    };
  }

  WorkoutRestStateRow copyWith({
    String? sessionId,
    String? exerciseId,
    int? setPosition,
    int? endsAt,
    String? channelId,
  }) => WorkoutRestStateRow(
    sessionId: sessionId ?? this.sessionId,
    exerciseId: exerciseId ?? this.exerciseId,
    setPosition: setPosition ?? this.setPosition,
    endsAt: endsAt ?? this.endsAt,
    channelId: channelId ?? this.channelId,
  );
  WorkoutRestStateRow copyWithCompanion(WorkoutRestStatesCompanion data) {
    return WorkoutRestStateRow(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      setPosition: data.setPosition.present
          ? data.setPosition.value
          : this.setPosition,
      endsAt: data.endsAt.present ? data.endsAt.value : this.endsAt,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRestStateRow(')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setPosition: $setPosition, ')
          ..write('endsAt: $endsAt, ')
          ..write('channelId: $channelId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(sessionId, exerciseId, setPosition, endsAt, channelId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutRestStateRow &&
          other.sessionId == this.sessionId &&
          other.exerciseId == this.exerciseId &&
          other.setPosition == this.setPosition &&
          other.endsAt == this.endsAt &&
          other.channelId == this.channelId);
}

class WorkoutRestStatesCompanion extends UpdateCompanion<WorkoutRestStateRow> {
  final Value<String> sessionId;
  final Value<String> exerciseId;
  final Value<int> setPosition;
  final Value<int> endsAt;
  final Value<String> channelId;
  final Value<int> rowid;
  const WorkoutRestStatesCompanion({
    this.sessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.setPosition = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.channelId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutRestStatesCompanion.insert({
    required String sessionId,
    required String exerciseId,
    required int setPosition,
    required int endsAt,
    required String channelId,
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       exerciseId = Value(exerciseId),
       setPosition = Value(setPosition),
       endsAt = Value(endsAt),
       channelId = Value(channelId);
  static Insertable<WorkoutRestStateRow> custom({
    Expression<String>? sessionId,
    Expression<String>? exerciseId,
    Expression<int>? setPosition,
    Expression<int>? endsAt,
    Expression<String>? channelId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (setPosition != null) 'set_position': setPosition,
      if (endsAt != null) 'ends_at': endsAt,
      if (channelId != null) 'channel_id': channelId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutRestStatesCompanion copyWith({
    Value<String>? sessionId,
    Value<String>? exerciseId,
    Value<int>? setPosition,
    Value<int>? endsAt,
    Value<String>? channelId,
    Value<int>? rowid,
  }) {
    return WorkoutRestStatesCompanion(
      sessionId: sessionId ?? this.sessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      setPosition: setPosition ?? this.setPosition,
      endsAt: endsAt ?? this.endsAt,
      channelId: channelId ?? this.channelId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (setPosition.present) {
      map['set_position'] = Variable<int>(setPosition.value);
    }
    if (endsAt.present) {
      map['ends_at'] = Variable<int>(endsAt.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<String>(channelId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRestStatesCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setPosition: $setPosition, ')
          ..write('endsAt: $endsAt, ')
          ..write('channelId: $channelId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthDaysTable extends HealthDays
    with TableInfo<$HealthDaysTable, HealthDayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: _nowMs,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeCaloriesMeta = const VerificationMeta(
    'activeCalories',
  );
  @override
  late final GeneratedColumn<double> activeCalories = GeneratedColumn<double>(
    'active_calories',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _basalCaloriesMeta = const VerificationMeta(
    'basalCalories',
  );
  @override
  late final GeneratedColumn<double> basalCalories = GeneratedColumn<double>(
    'basal_calories',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalCaloriesMeta = const VerificationMeta(
    'totalCalories',
  );
  @override
  late final GeneratedColumn<double> totalCalories = GeneratedColumn<double>(
    'total_calories',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avgHeartRateMeta = const VerificationMeta(
    'avgHeartRate',
  );
  @override
  late final GeneratedColumn<double> avgHeartRate = GeneratedColumn<double>(
    'avg_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restingHeartRateMeta = const VerificationMeta(
    'restingHeartRate',
  );
  @override
  late final GeneratedColumn<double> restingHeartRate = GeneratedColumn<double>(
    'resting_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sleepMinutesMeta = const VerificationMeta(
    'sleepMinutes',
  );
  @override
  late final GeneratedColumn<int> sleepMinutes = GeneratedColumn<int>(
    'sleep_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    activeCalories,
    basalCalories,
    totalCalories,
    steps,
    avgHeartRate,
    restingHeartRate,
    sleepMinutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthDayRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('active_calories')) {
      context.handle(
        _activeCaloriesMeta,
        activeCalories.isAcceptableOrUnknown(
          data['active_calories']!,
          _activeCaloriesMeta,
        ),
      );
    }
    if (data.containsKey('basal_calories')) {
      context.handle(
        _basalCaloriesMeta,
        basalCalories.isAcceptableOrUnknown(
          data['basal_calories']!,
          _basalCaloriesMeta,
        ),
      );
    }
    if (data.containsKey('total_calories')) {
      context.handle(
        _totalCaloriesMeta,
        totalCalories.isAcceptableOrUnknown(
          data['total_calories']!,
          _totalCaloriesMeta,
        ),
      );
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    }
    if (data.containsKey('avg_heart_rate')) {
      context.handle(
        _avgHeartRateMeta,
        avgHeartRate.isAcceptableOrUnknown(
          data['avg_heart_rate']!,
          _avgHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('resting_heart_rate')) {
      context.handle(
        _restingHeartRateMeta,
        restingHeartRate.isAcceptableOrUnknown(
          data['resting_heart_rate']!,
          _restingHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('sleep_minutes')) {
      context.handle(
        _sleepMinutesMeta,
        sleepMinutes.isAcceptableOrUnknown(
          data['sleep_minutes']!,
          _sleepMinutesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthDayRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthDayRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      activeCalories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}active_calories'],
      ),
      basalCalories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}basal_calories'],
      ),
      totalCalories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_calories'],
      ),
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      ),
      avgHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_heart_rate'],
      ),
      restingHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}resting_heart_rate'],
      ),
      sleepMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_minutes'],
      ),
    );
  }

  @override
  $HealthDaysTable createAlias(String alias) {
    return $HealthDaysTable(attachedDatabase, alias);
  }
}

class HealthDayRow extends DataClass implements Insertable<HealthDayRow> {
  final int updatedAt;
  final String updatedBy;
  final int? deletedAt;

  /// Local day key in `yyyy-MM-dd` format.
  final String id;
  final double? activeCalories;
  final double? basalCalories;
  final double? totalCalories;
  final int? steps;
  final double? avgHeartRate;
  final double? restingHeartRate;
  final int? sleepMinutes;
  const HealthDayRow({
    required this.updatedAt,
    required this.updatedBy,
    this.deletedAt,
    required this.id,
    this.activeCalories,
    this.basalCalories,
    this.totalCalories,
    this.steps,
    this.avgHeartRate,
    this.restingHeartRate,
    this.sleepMinutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<int>(updatedAt);
    map['updated_by'] = Variable<String>(updatedBy);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || activeCalories != null) {
      map['active_calories'] = Variable<double>(activeCalories);
    }
    if (!nullToAbsent || basalCalories != null) {
      map['basal_calories'] = Variable<double>(basalCalories);
    }
    if (!nullToAbsent || totalCalories != null) {
      map['total_calories'] = Variable<double>(totalCalories);
    }
    if (!nullToAbsent || steps != null) {
      map['steps'] = Variable<int>(steps);
    }
    if (!nullToAbsent || avgHeartRate != null) {
      map['avg_heart_rate'] = Variable<double>(avgHeartRate);
    }
    if (!nullToAbsent || restingHeartRate != null) {
      map['resting_heart_rate'] = Variable<double>(restingHeartRate);
    }
    if (!nullToAbsent || sleepMinutes != null) {
      map['sleep_minutes'] = Variable<int>(sleepMinutes);
    }
    return map;
  }

  HealthDaysCompanion toCompanion(bool nullToAbsent) {
    return HealthDaysCompanion(
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      activeCalories: activeCalories == null && nullToAbsent
          ? const Value.absent()
          : Value(activeCalories),
      basalCalories: basalCalories == null && nullToAbsent
          ? const Value.absent()
          : Value(basalCalories),
      totalCalories: totalCalories == null && nullToAbsent
          ? const Value.absent()
          : Value(totalCalories),
      steps: steps == null && nullToAbsent
          ? const Value.absent()
          : Value(steps),
      avgHeartRate: avgHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(avgHeartRate),
      restingHeartRate: restingHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(restingHeartRate),
      sleepMinutes: sleepMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepMinutes),
    );
  }

  factory HealthDayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthDayRow(
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      updatedBy: serializer.fromJson<String>(json['updatedBy']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      activeCalories: serializer.fromJson<double?>(json['activeCalories']),
      basalCalories: serializer.fromJson<double?>(json['basalCalories']),
      totalCalories: serializer.fromJson<double?>(json['totalCalories']),
      steps: serializer.fromJson<int?>(json['steps']),
      avgHeartRate: serializer.fromJson<double?>(json['avgHeartRate']),
      restingHeartRate: serializer.fromJson<double?>(json['restingHeartRate']),
      sleepMinutes: serializer.fromJson<int?>(json['sleepMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<int>(updatedAt),
      'updatedBy': serializer.toJson<String>(updatedBy),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'activeCalories': serializer.toJson<double?>(activeCalories),
      'basalCalories': serializer.toJson<double?>(basalCalories),
      'totalCalories': serializer.toJson<double?>(totalCalories),
      'steps': serializer.toJson<int?>(steps),
      'avgHeartRate': serializer.toJson<double?>(avgHeartRate),
      'restingHeartRate': serializer.toJson<double?>(restingHeartRate),
      'sleepMinutes': serializer.toJson<int?>(sleepMinutes),
    };
  }

  HealthDayRow copyWith({
    int? updatedAt,
    String? updatedBy,
    Value<int?> deletedAt = const Value.absent(),
    String? id,
    Value<double?> activeCalories = const Value.absent(),
    Value<double?> basalCalories = const Value.absent(),
    Value<double?> totalCalories = const Value.absent(),
    Value<int?> steps = const Value.absent(),
    Value<double?> avgHeartRate = const Value.absent(),
    Value<double?> restingHeartRate = const Value.absent(),
    Value<int?> sleepMinutes = const Value.absent(),
  }) => HealthDayRow(
    updatedAt: updatedAt ?? this.updatedAt,
    updatedBy: updatedBy ?? this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    activeCalories: activeCalories.present
        ? activeCalories.value
        : this.activeCalories,
    basalCalories: basalCalories.present
        ? basalCalories.value
        : this.basalCalories,
    totalCalories: totalCalories.present
        ? totalCalories.value
        : this.totalCalories,
    steps: steps.present ? steps.value : this.steps,
    avgHeartRate: avgHeartRate.present ? avgHeartRate.value : this.avgHeartRate,
    restingHeartRate: restingHeartRate.present
        ? restingHeartRate.value
        : this.restingHeartRate,
    sleepMinutes: sleepMinutes.present ? sleepMinutes.value : this.sleepMinutes,
  );
  HealthDayRow copyWithCompanion(HealthDaysCompanion data) {
    return HealthDayRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      activeCalories: data.activeCalories.present
          ? data.activeCalories.value
          : this.activeCalories,
      basalCalories: data.basalCalories.present
          ? data.basalCalories.value
          : this.basalCalories,
      totalCalories: data.totalCalories.present
          ? data.totalCalories.value
          : this.totalCalories,
      steps: data.steps.present ? data.steps.value : this.steps,
      avgHeartRate: data.avgHeartRate.present
          ? data.avgHeartRate.value
          : this.avgHeartRate,
      restingHeartRate: data.restingHeartRate.present
          ? data.restingHeartRate.value
          : this.restingHeartRate,
      sleepMinutes: data.sleepMinutes.present
          ? data.sleepMinutes.value
          : this.sleepMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthDayRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('activeCalories: $activeCalories, ')
          ..write('basalCalories: $basalCalories, ')
          ..write('totalCalories: $totalCalories, ')
          ..write('steps: $steps, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('restingHeartRate: $restingHeartRate, ')
          ..write('sleepMinutes: $sleepMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    updatedBy,
    deletedAt,
    id,
    activeCalories,
    basalCalories,
    totalCalories,
    steps,
    avgHeartRate,
    restingHeartRate,
    sleepMinutes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthDayRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.activeCalories == this.activeCalories &&
          other.basalCalories == this.basalCalories &&
          other.totalCalories == this.totalCalories &&
          other.steps == this.steps &&
          other.avgHeartRate == this.avgHeartRate &&
          other.restingHeartRate == this.restingHeartRate &&
          other.sleepMinutes == this.sleepMinutes);
}

class HealthDaysCompanion extends UpdateCompanion<HealthDayRow> {
  final Value<int> updatedAt;
  final Value<String> updatedBy;
  final Value<int?> deletedAt;
  final Value<String> id;
  final Value<double?> activeCalories;
  final Value<double?> basalCalories;
  final Value<double?> totalCalories;
  final Value<int?> steps;
  final Value<double?> avgHeartRate;
  final Value<double?> restingHeartRate;
  final Value<int?> sleepMinutes;
  final Value<int> rowid;
  const HealthDaysCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.activeCalories = const Value.absent(),
    this.basalCalories = const Value.absent(),
    this.totalCalories = const Value.absent(),
    this.steps = const Value.absent(),
    this.avgHeartRate = const Value.absent(),
    this.restingHeartRate = const Value.absent(),
    this.sleepMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthDaysCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    this.activeCalories = const Value.absent(),
    this.basalCalories = const Value.absent(),
    this.totalCalories = const Value.absent(),
    this.steps = const Value.absent(),
    this.avgHeartRate = const Value.absent(),
    this.restingHeartRate = const Value.absent(),
    this.sleepMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<HealthDayRow> custom({
    Expression<int>? updatedAt,
    Expression<String>? updatedBy,
    Expression<int>? deletedAt,
    Expression<String>? id,
    Expression<double>? activeCalories,
    Expression<double>? basalCalories,
    Expression<double>? totalCalories,
    Expression<int>? steps,
    Expression<double>? avgHeartRate,
    Expression<double>? restingHeartRate,
    Expression<int>? sleepMinutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (activeCalories != null) 'active_calories': activeCalories,
      if (basalCalories != null) 'basal_calories': basalCalories,
      if (totalCalories != null) 'total_calories': totalCalories,
      if (steps != null) 'steps': steps,
      if (avgHeartRate != null) 'avg_heart_rate': avgHeartRate,
      if (restingHeartRate != null) 'resting_heart_rate': restingHeartRate,
      if (sleepMinutes != null) 'sleep_minutes': sleepMinutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthDaysCompanion copyWith({
    Value<int>? updatedAt,
    Value<String>? updatedBy,
    Value<int?>? deletedAt,
    Value<String>? id,
    Value<double?>? activeCalories,
    Value<double?>? basalCalories,
    Value<double?>? totalCalories,
    Value<int?>? steps,
    Value<double?>? avgHeartRate,
    Value<double?>? restingHeartRate,
    Value<int?>? sleepMinutes,
    Value<int>? rowid,
  }) {
    return HealthDaysCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      activeCalories: activeCalories ?? this.activeCalories,
      basalCalories: basalCalories ?? this.basalCalories,
      totalCalories: totalCalories ?? this.totalCalories,
      steps: steps ?? this.steps,
      avgHeartRate: avgHeartRate ?? this.avgHeartRate,
      restingHeartRate: restingHeartRate ?? this.restingHeartRate,
      sleepMinutes: sleepMinutes ?? this.sleepMinutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (activeCalories.present) {
      map['active_calories'] = Variable<double>(activeCalories.value);
    }
    if (basalCalories.present) {
      map['basal_calories'] = Variable<double>(basalCalories.value);
    }
    if (totalCalories.present) {
      map['total_calories'] = Variable<double>(totalCalories.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (avgHeartRate.present) {
      map['avg_heart_rate'] = Variable<double>(avgHeartRate.value);
    }
    if (restingHeartRate.present) {
      map['resting_heart_rate'] = Variable<double>(restingHeartRate.value);
    }
    if (sleepMinutes.present) {
      map['sleep_minutes'] = Variable<int>(sleepMinutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthDaysCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('activeCalories: $activeCalories, ')
          ..write('basalCalories: $basalCalories, ')
          ..write('totalCalories: $totalCalories, ')
          ..write('steps: $steps, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('restingHeartRate: $restingHeartRate, ')
          ..write('sleepMinutes: $sleepMinutes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DiaryEntriesTable diaryEntries = $DiaryEntriesTable(this);
  late final $EntryMetricsTable entryMetrics = $EntryMetricsTable(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $MetricGoalsTable metricGoals = $MetricGoalsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $LocalPrefsTable localPrefs = $LocalPrefsTable(this);
  late final $WorkoutPlansTable workoutPlans = $WorkoutPlansTable(this);
  late final $WorkoutExercisesTable workoutExercises = $WorkoutExercisesTable(
    this,
  );
  late final $WorkoutExerciseSetsTable workoutExerciseSets =
      $WorkoutExerciseSetsTable(this);
  late final $WorkoutSessionsTable workoutSessions = $WorkoutSessionsTable(
    this,
  );
  late final $WorkoutSetRecordsTable workoutSetRecords =
      $WorkoutSetRecordsTable(this);
  late final $WorkoutRestStatesTable workoutRestStates =
      $WorkoutRestStatesTable(this);
  late final $HealthDaysTable healthDays = $HealthDaysTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    diaryEntries,
    entryMetrics,
    userProfiles,
    metricGoals,
    appSettings,
    localPrefs,
    workoutPlans,
    workoutExercises,
    workoutExerciseSets,
    workoutSessions,
    workoutSetRecords,
    workoutRestStates,
    healthDays,
  ];
}

typedef $$DiaryEntriesTableCreateCompanionBuilder =
    DiaryEntriesCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      required String id,
      required String name,
      required int type,
      required int timestamp,
      required String normalizedName,
      Value<String?> imagePath,
      Value<String?> icon,
      Value<int> status,
      Value<String?> description,
      Value<int?> durationMinutes,
      Value<String?> ingredientsJson,
      Value<int> rowid,
    });
typedef $$DiaryEntriesTableUpdateCompanionBuilder =
    DiaryEntriesCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      Value<String> id,
      Value<String> name,
      Value<int> type,
      Value<int> timestamp,
      Value<String> normalizedName,
      Value<String?> imagePath,
      Value<String?> icon,
      Value<int> status,
      Value<String?> description,
      Value<int?> durationMinutes,
      Value<String?> ingredientsJson,
      Value<int> rowid,
    });

class $$DiaryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DiaryEntriesTable> {
  $$DiaryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ingredientsJson => $composableBuilder(
    column: $table.ingredientsJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DiaryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DiaryEntriesTable> {
  $$DiaryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ingredientsJson => $composableBuilder(
    column: $table.ingredientsJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DiaryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiaryEntriesTable> {
  $$DiaryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ingredientsJson => $composableBuilder(
    column: $table.ingredientsJson,
    builder: (column) => column,
  );
}

class $$DiaryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiaryEntriesTable,
          DiaryEntryRow,
          $$DiaryEntriesTableFilterComposer,
          $$DiaryEntriesTableOrderingComposer,
          $$DiaryEntriesTableAnnotationComposer,
          $$DiaryEntriesTableCreateCompanionBuilder,
          $$DiaryEntriesTableUpdateCompanionBuilder,
          (
            DiaryEntryRow,
            BaseReferences<_$AppDatabase, $DiaryEntriesTable, DiaryEntryRow>,
          ),
          DiaryEntryRow,
          PrefetchHooks Function()
        > {
  $$DiaryEntriesTableTableManager(_$AppDatabase db, $DiaryEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiaryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiaryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiaryEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> type = const Value.absent(),
                Value<int> timestamp = const Value.absent(),
                Value<String> normalizedName = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<String?> ingredientsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiaryEntriesCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                name: name,
                type: type,
                timestamp: timestamp,
                normalizedName: normalizedName,
                imagePath: imagePath,
                icon: icon,
                status: status,
                description: description,
                durationMinutes: durationMinutes,
                ingredientsJson: ingredientsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                required String id,
                required String name,
                required int type,
                required int timestamp,
                required String normalizedName,
                Value<String?> imagePath = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<String?> ingredientsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiaryEntriesCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                name: name,
                type: type,
                timestamp: timestamp,
                normalizedName: normalizedName,
                imagePath: imagePath,
                icon: icon,
                status: status,
                description: description,
                durationMinutes: durationMinutes,
                ingredientsJson: ingredientsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DiaryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiaryEntriesTable,
      DiaryEntryRow,
      $$DiaryEntriesTableFilterComposer,
      $$DiaryEntriesTableOrderingComposer,
      $$DiaryEntriesTableAnnotationComposer,
      $$DiaryEntriesTableCreateCompanionBuilder,
      $$DiaryEntriesTableUpdateCompanionBuilder,
      (
        DiaryEntryRow,
        BaseReferences<_$AppDatabase, $DiaryEntriesTable, DiaryEntryRow>,
      ),
      DiaryEntryRow,
      PrefetchHooks Function()
    >;
typedef $$EntryMetricsTableCreateCompanionBuilder =
    EntryMetricsCompanion Function({
      required String entryId,
      required int type,
      required double value,
      Value<int> rowid,
    });
typedef $$EntryMetricsTableUpdateCompanionBuilder =
    EntryMetricsCompanion Function({
      Value<String> entryId,
      Value<int> type,
      Value<double> value,
      Value<int> rowid,
    });

class $$EntryMetricsTableFilterComposer
    extends Composer<_$AppDatabase, $EntryMetricsTable> {
  $$EntryMetricsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get entryId => $composableBuilder(
    column: $table.entryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EntryMetricsTableOrderingComposer
    extends Composer<_$AppDatabase, $EntryMetricsTable> {
  $$EntryMetricsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get entryId => $composableBuilder(
    column: $table.entryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EntryMetricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EntryMetricsTable> {
  $$EntryMetricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get entryId =>
      $composableBuilder(column: $table.entryId, builder: (column) => column);

  GeneratedColumn<int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$EntryMetricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EntryMetricsTable,
          EntryMetricRow,
          $$EntryMetricsTableFilterComposer,
          $$EntryMetricsTableOrderingComposer,
          $$EntryMetricsTableAnnotationComposer,
          $$EntryMetricsTableCreateCompanionBuilder,
          $$EntryMetricsTableUpdateCompanionBuilder,
          (
            EntryMetricRow,
            BaseReferences<_$AppDatabase, $EntryMetricsTable, EntryMetricRow>,
          ),
          EntryMetricRow,
          PrefetchHooks Function()
        > {
  $$EntryMetricsTableTableManager(_$AppDatabase db, $EntryMetricsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EntryMetricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EntryMetricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EntryMetricsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<int> type = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EntryMetricsCompanion(
                entryId: entryId,
                type: type,
                value: value,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required int type,
                required double value,
                Value<int> rowid = const Value.absent(),
              }) => EntryMetricsCompanion.insert(
                entryId: entryId,
                type: type,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EntryMetricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EntryMetricsTable,
      EntryMetricRow,
      $$EntryMetricsTableFilterComposer,
      $$EntryMetricsTableOrderingComposer,
      $$EntryMetricsTableAnnotationComposer,
      $$EntryMetricsTableCreateCompanionBuilder,
      $$EntryMetricsTableUpdateCompanionBuilder,
      (
        EntryMetricRow,
        BaseReferences<_$AppDatabase, $EntryMetricsTable, EntryMetricRow>,
      ),
      EntryMetricRow,
      PrefetchHooks Function()
    >;
typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      Value<int> id,
      required int age,
      required double weightKg,
      required double heightCm,
      required String gender,
      required String activityLevel,
      Value<String> homeMetricTypes,
      Value<bool> isConfigured,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      Value<int> id,
      Value<int> age,
      Value<double> weightKg,
      Value<double> heightCm,
      Value<String> gender,
      Value<String> activityLevel,
      Value<String> homeMetricTypes,
      Value<bool> isConfigured,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get homeMetricTypes => $composableBuilder(
    column: $table.homeMetricTypes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isConfigured => $composableBuilder(
    column: $table.isConfigured,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get homeMetricTypes => $composableBuilder(
    column: $table.homeMetricTypes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isConfigured => $composableBuilder(
    column: $table.isConfigured,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get homeMetricTypes => $composableBuilder(
    column: $table.homeMetricTypes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isConfigured => $composableBuilder(
    column: $table.isConfigured,
    builder: (column) => column,
  );
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfileRow,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfileRow,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfileRow>,
          ),
          UserProfileRow,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> age = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<double> heightCm = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String> activityLevel = const Value.absent(),
                Value<String> homeMetricTypes = const Value.absent(),
                Value<bool> isConfigured = const Value.absent(),
              }) => UserProfilesCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                age: age,
                weightKg: weightKg,
                heightCm: heightCm,
                gender: gender,
                activityLevel: activityLevel,
                homeMetricTypes: homeMetricTypes,
                isConfigured: isConfigured,
              ),
          createCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int age,
                required double weightKg,
                required double heightCm,
                required String gender,
                required String activityLevel,
                Value<String> homeMetricTypes = const Value.absent(),
                Value<bool> isConfigured = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                age: age,
                weightKg: weightKg,
                heightCm: heightCm,
                gender: gender,
                activityLevel: activityLevel,
                homeMetricTypes: homeMetricTypes,
                isConfigured: isConfigured,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfileRow,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfileRow,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfileRow>,
      ),
      UserProfileRow,
      PrefetchHooks Function()
    >;
typedef $$MetricGoalsTableCreateCompanionBuilder =
    MetricGoalsCompanion Function({
      required int profileId,
      required int type,
      required double value,
      Value<int> rowid,
    });
typedef $$MetricGoalsTableUpdateCompanionBuilder =
    MetricGoalsCompanion Function({
      Value<int> profileId,
      Value<int> type,
      Value<double> value,
      Value<int> rowid,
    });

class $$MetricGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $MetricGoalsTable> {
  $$MetricGoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MetricGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $MetricGoalsTable> {
  $$MetricGoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MetricGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MetricGoalsTable> {
  $$MetricGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$MetricGoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MetricGoalsTable,
          MetricGoalRow,
          $$MetricGoalsTableFilterComposer,
          $$MetricGoalsTableOrderingComposer,
          $$MetricGoalsTableAnnotationComposer,
          $$MetricGoalsTableCreateCompanionBuilder,
          $$MetricGoalsTableUpdateCompanionBuilder,
          (
            MetricGoalRow,
            BaseReferences<_$AppDatabase, $MetricGoalsTable, MetricGoalRow>,
          ),
          MetricGoalRow,
          PrefetchHooks Function()
        > {
  $$MetricGoalsTableTableManager(_$AppDatabase db, $MetricGoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MetricGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MetricGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MetricGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> profileId = const Value.absent(),
                Value<int> type = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MetricGoalsCompanion(
                profileId: profileId,
                type: type,
                value: value,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int profileId,
                required int type,
                required double value,
                Value<int> rowid = const Value.absent(),
              }) => MetricGoalsCompanion.insert(
                profileId: profileId,
                type: type,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MetricGoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MetricGoalsTable,
      MetricGoalRow,
      $$MetricGoalsTableFilterComposer,
      $$MetricGoalsTableOrderingComposer,
      $$MetricGoalsTableAnnotationComposer,
      $$MetricGoalsTableCreateCompanionBuilder,
      $$MetricGoalsTableUpdateCompanionBuilder,
      (
        MetricGoalRow,
        BaseReferences<_$AppDatabase, $MetricGoalsTable, MetricGoalRow>,
      ),
      MetricGoalRow,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      Value<int> id,
      Value<String?> apiKey,
      Value<String> aiModel,
      Value<String?> fallbackModel,
      Value<String> provider,
      Value<String?> customBaseUrl,
      Value<String?> language,
      Value<int> restSeconds,
      Value<bool> restVibration,
      Value<String> restSound,
      Value<String> workoutCategory,
      Value<bool> healthSyncEnabled,
      Value<int?> healthLastSyncAt,
      Value<String?> healthLastSyncError,
      Value<String?> nutritionistInstructions,
      Value<String?> trainerInstructions,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      Value<int> id,
      Value<String?> apiKey,
      Value<String> aiModel,
      Value<String?> fallbackModel,
      Value<String> provider,
      Value<String?> customBaseUrl,
      Value<String?> language,
      Value<int> restSeconds,
      Value<bool> restVibration,
      Value<String> restSound,
      Value<String> workoutCategory,
      Value<bool> healthSyncEnabled,
      Value<int?> healthLastSyncAt,
      Value<String?> healthLastSyncError,
      Value<String?> nutritionistInstructions,
      Value<String?> trainerInstructions,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get apiKey => $composableBuilder(
    column: $table.apiKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aiModel => $composableBuilder(
    column: $table.aiModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fallbackModel => $composableBuilder(
    column: $table.fallbackModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customBaseUrl => $composableBuilder(
    column: $table.customBaseUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get restVibration => $composableBuilder(
    column: $table.restVibration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restSound => $composableBuilder(
    column: $table.restSound,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workoutCategory => $composableBuilder(
    column: $table.workoutCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get healthSyncEnabled => $composableBuilder(
    column: $table.healthSyncEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get healthLastSyncAt => $composableBuilder(
    column: $table.healthLastSyncAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthLastSyncError => $composableBuilder(
    column: $table.healthLastSyncError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nutritionistInstructions => $composableBuilder(
    column: $table.nutritionistInstructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trainerInstructions => $composableBuilder(
    column: $table.trainerInstructions,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get apiKey => $composableBuilder(
    column: $table.apiKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aiModel => $composableBuilder(
    column: $table.aiModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fallbackModel => $composableBuilder(
    column: $table.fallbackModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customBaseUrl => $composableBuilder(
    column: $table.customBaseUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get restVibration => $composableBuilder(
    column: $table.restVibration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restSound => $composableBuilder(
    column: $table.restSound,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workoutCategory => $composableBuilder(
    column: $table.workoutCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get healthSyncEnabled => $composableBuilder(
    column: $table.healthSyncEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get healthLastSyncAt => $composableBuilder(
    column: $table.healthLastSyncAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthLastSyncError => $composableBuilder(
    column: $table.healthLastSyncError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nutritionistInstructions => $composableBuilder(
    column: $table.nutritionistInstructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trainerInstructions => $composableBuilder(
    column: $table.trainerInstructions,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get apiKey =>
      $composableBuilder(column: $table.apiKey, builder: (column) => column);

  GeneratedColumn<String> get aiModel =>
      $composableBuilder(column: $table.aiModel, builder: (column) => column);

  GeneratedColumn<String> get fallbackModel => $composableBuilder(
    column: $table.fallbackModel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumn<String> get customBaseUrl => $composableBuilder(
    column: $table.customBaseUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get restVibration => $composableBuilder(
    column: $table.restVibration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get restSound =>
      $composableBuilder(column: $table.restSound, builder: (column) => column);

  GeneratedColumn<String> get workoutCategory => $composableBuilder(
    column: $table.workoutCategory,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get healthSyncEnabled => $composableBuilder(
    column: $table.healthSyncEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get healthLastSyncAt => $composableBuilder(
    column: $table.healthLastSyncAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get healthLastSyncError => $composableBuilder(
    column: $table.healthLastSyncError,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nutritionistInstructions => $composableBuilder(
    column: $table.nutritionistInstructions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trainerInstructions => $composableBuilder(
    column: $table.trainerInstructions,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingsRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingsRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingsRow>,
          ),
          AppSettingsRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String?> apiKey = const Value.absent(),
                Value<String> aiModel = const Value.absent(),
                Value<String?> fallbackModel = const Value.absent(),
                Value<String> provider = const Value.absent(),
                Value<String?> customBaseUrl = const Value.absent(),
                Value<String?> language = const Value.absent(),
                Value<int> restSeconds = const Value.absent(),
                Value<bool> restVibration = const Value.absent(),
                Value<String> restSound = const Value.absent(),
                Value<String> workoutCategory = const Value.absent(),
                Value<bool> healthSyncEnabled = const Value.absent(),
                Value<int?> healthLastSyncAt = const Value.absent(),
                Value<String?> healthLastSyncError = const Value.absent(),
                Value<String?> nutritionistInstructions = const Value.absent(),
                Value<String?> trainerInstructions = const Value.absent(),
              }) => AppSettingsCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                apiKey: apiKey,
                aiModel: aiModel,
                fallbackModel: fallbackModel,
                provider: provider,
                customBaseUrl: customBaseUrl,
                language: language,
                restSeconds: restSeconds,
                restVibration: restVibration,
                restSound: restSound,
                workoutCategory: workoutCategory,
                healthSyncEnabled: healthSyncEnabled,
                healthLastSyncAt: healthLastSyncAt,
                healthLastSyncError: healthLastSyncError,
                nutritionistInstructions: nutritionistInstructions,
                trainerInstructions: trainerInstructions,
              ),
          createCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String?> apiKey = const Value.absent(),
                Value<String> aiModel = const Value.absent(),
                Value<String?> fallbackModel = const Value.absent(),
                Value<String> provider = const Value.absent(),
                Value<String?> customBaseUrl = const Value.absent(),
                Value<String?> language = const Value.absent(),
                Value<int> restSeconds = const Value.absent(),
                Value<bool> restVibration = const Value.absent(),
                Value<String> restSound = const Value.absent(),
                Value<String> workoutCategory = const Value.absent(),
                Value<bool> healthSyncEnabled = const Value.absent(),
                Value<int?> healthLastSyncAt = const Value.absent(),
                Value<String?> healthLastSyncError = const Value.absent(),
                Value<String?> nutritionistInstructions = const Value.absent(),
                Value<String?> trainerInstructions = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                apiKey: apiKey,
                aiModel: aiModel,
                fallbackModel: fallbackModel,
                provider: provider,
                customBaseUrl: customBaseUrl,
                language: language,
                restSeconds: restSeconds,
                restVibration: restVibration,
                restSound: restSound,
                workoutCategory: workoutCategory,
                healthSyncEnabled: healthSyncEnabled,
                healthLastSyncAt: healthLastSyncAt,
                healthLastSyncError: healthLastSyncError,
                nutritionistInstructions: nutritionistInstructions,
                trainerInstructions: trainerInstructions,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSettingsRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingsRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingsRow>,
      ),
      AppSettingsRow,
      PrefetchHooks Function()
    >;
typedef $$LocalPrefsTableCreateCompanionBuilder =
    LocalPrefsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$LocalPrefsTableUpdateCompanionBuilder =
    LocalPrefsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$LocalPrefsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalPrefsTable> {
  $$LocalPrefsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPrefsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalPrefsTable> {
  $$LocalPrefsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPrefsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalPrefsTable> {
  $$LocalPrefsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$LocalPrefsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalPrefsTable,
          LocalPrefRow,
          $$LocalPrefsTableFilterComposer,
          $$LocalPrefsTableOrderingComposer,
          $$LocalPrefsTableAnnotationComposer,
          $$LocalPrefsTableCreateCompanionBuilder,
          $$LocalPrefsTableUpdateCompanionBuilder,
          (
            LocalPrefRow,
            BaseReferences<_$AppDatabase, $LocalPrefsTable, LocalPrefRow>,
          ),
          LocalPrefRow,
          PrefetchHooks Function()
        > {
  $$LocalPrefsTableTableManager(_$AppDatabase db, $LocalPrefsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPrefsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalPrefsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalPrefsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPrefsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => LocalPrefsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalPrefsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalPrefsTable,
      LocalPrefRow,
      $$LocalPrefsTableFilterComposer,
      $$LocalPrefsTableOrderingComposer,
      $$LocalPrefsTableAnnotationComposer,
      $$LocalPrefsTableCreateCompanionBuilder,
      $$LocalPrefsTableUpdateCompanionBuilder,
      (
        LocalPrefRow,
        BaseReferences<_$AppDatabase, $LocalPrefsTable, LocalPrefRow>,
      ),
      LocalPrefRow,
      PrefetchHooks Function()
    >;
typedef $$WorkoutPlansTableCreateCompanionBuilder =
    WorkoutPlansCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      required String id,
      required String title,
      Value<String?> instructor,
      required String weekdays,
      Value<String?> coverAsset,
      Value<int> seedVersion,
      Value<String?> focus,
      Value<String?> cardio,
      Value<String> category,
      Value<int> rowid,
    });
typedef $$WorkoutPlansTableUpdateCompanionBuilder =
    WorkoutPlansCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      Value<String> id,
      Value<String> title,
      Value<String?> instructor,
      Value<String> weekdays,
      Value<String?> coverAsset,
      Value<int> seedVersion,
      Value<String?> focus,
      Value<String?> cardio,
      Value<String> category,
      Value<int> rowid,
    });

class $$WorkoutPlansTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutPlansTable> {
  $$WorkoutPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructor => $composableBuilder(
    column: $table.instructor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverAsset => $composableBuilder(
    column: $table.coverAsset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seedVersion => $composableBuilder(
    column: $table.seedVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get focus => $composableBuilder(
    column: $table.focus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardio => $composableBuilder(
    column: $table.cardio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkoutPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutPlansTable> {
  $$WorkoutPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructor => $composableBuilder(
    column: $table.instructor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverAsset => $composableBuilder(
    column: $table.coverAsset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seedVersion => $composableBuilder(
    column: $table.seedVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get focus => $composableBuilder(
    column: $table.focus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardio => $composableBuilder(
    column: $table.cardio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutPlansTable> {
  $$WorkoutPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get instructor => $composableBuilder(
    column: $table.instructor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weekdays =>
      $composableBuilder(column: $table.weekdays, builder: (column) => column);

  GeneratedColumn<String> get coverAsset => $composableBuilder(
    column: $table.coverAsset,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seedVersion => $composableBuilder(
    column: $table.seedVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get focus =>
      $composableBuilder(column: $table.focus, builder: (column) => column);

  GeneratedColumn<String> get cardio =>
      $composableBuilder(column: $table.cardio, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);
}

class $$WorkoutPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutPlansTable,
          WorkoutPlanRow,
          $$WorkoutPlansTableFilterComposer,
          $$WorkoutPlansTableOrderingComposer,
          $$WorkoutPlansTableAnnotationComposer,
          $$WorkoutPlansTableCreateCompanionBuilder,
          $$WorkoutPlansTableUpdateCompanionBuilder,
          (
            WorkoutPlanRow,
            BaseReferences<_$AppDatabase, $WorkoutPlansTable, WorkoutPlanRow>,
          ),
          WorkoutPlanRow,
          PrefetchHooks Function()
        > {
  $$WorkoutPlansTableTableManager(_$AppDatabase db, $WorkoutPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> instructor = const Value.absent(),
                Value<String> weekdays = const Value.absent(),
                Value<String?> coverAsset = const Value.absent(),
                Value<int> seedVersion = const Value.absent(),
                Value<String?> focus = const Value.absent(),
                Value<String?> cardio = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutPlansCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                title: title,
                instructor: instructor,
                weekdays: weekdays,
                coverAsset: coverAsset,
                seedVersion: seedVersion,
                focus: focus,
                cardio: cardio,
                category: category,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                required String id,
                required String title,
                Value<String?> instructor = const Value.absent(),
                required String weekdays,
                Value<String?> coverAsset = const Value.absent(),
                Value<int> seedVersion = const Value.absent(),
                Value<String?> focus = const Value.absent(),
                Value<String?> cardio = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutPlansCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                title: title,
                instructor: instructor,
                weekdays: weekdays,
                coverAsset: coverAsset,
                seedVersion: seedVersion,
                focus: focus,
                cardio: cardio,
                category: category,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutPlansTable,
      WorkoutPlanRow,
      $$WorkoutPlansTableFilterComposer,
      $$WorkoutPlansTableOrderingComposer,
      $$WorkoutPlansTableAnnotationComposer,
      $$WorkoutPlansTableCreateCompanionBuilder,
      $$WorkoutPlansTableUpdateCompanionBuilder,
      (
        WorkoutPlanRow,
        BaseReferences<_$AppDatabase, $WorkoutPlansTable, WorkoutPlanRow>,
      ),
      WorkoutPlanRow,
      PrefetchHooks Function()
    >;
typedef $$WorkoutExercisesTableCreateCompanionBuilder =
    WorkoutExercisesCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      required String id,
      required String planId,
      required int position,
      required String name,
      Value<String?> muscleGroup,
      Value<String?> photoAsset,
      Value<String?> previewAsset,
      Value<int?> restSeconds,
      Value<double?> met,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$WorkoutExercisesTableUpdateCompanionBuilder =
    WorkoutExercisesCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      Value<String> id,
      Value<String> planId,
      Value<int> position,
      Value<String> name,
      Value<String?> muscleGroup,
      Value<String?> photoAsset,
      Value<String?> previewAsset,
      Value<int?> restSeconds,
      Value<double?> met,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$WorkoutExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get muscleGroup => $composableBuilder(
    column: $table.muscleGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoAsset => $composableBuilder(
    column: $table.photoAsset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previewAsset => $composableBuilder(
    column: $table.previewAsset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get met => $composableBuilder(
    column: $table.met,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkoutExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get muscleGroup => $composableBuilder(
    column: $table.muscleGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoAsset => $composableBuilder(
    column: $table.photoAsset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previewAsset => $composableBuilder(
    column: $table.previewAsset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get met => $composableBuilder(
    column: $table.met,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get planId =>
      $composableBuilder(column: $table.planId, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get muscleGroup => $composableBuilder(
    column: $table.muscleGroup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoAsset => $composableBuilder(
    column: $table.photoAsset,
    builder: (column) => column,
  );

  GeneratedColumn<String> get previewAsset => $composableBuilder(
    column: $table.previewAsset,
    builder: (column) => column,
  );

  GeneratedColumn<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<double> get met =>
      $composableBuilder(column: $table.met, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$WorkoutExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutExercisesTable,
          WorkoutExerciseRow,
          $$WorkoutExercisesTableFilterComposer,
          $$WorkoutExercisesTableOrderingComposer,
          $$WorkoutExercisesTableAnnotationComposer,
          $$WorkoutExercisesTableCreateCompanionBuilder,
          $$WorkoutExercisesTableUpdateCompanionBuilder,
          (
            WorkoutExerciseRow,
            BaseReferences<
              _$AppDatabase,
              $WorkoutExercisesTable,
              WorkoutExerciseRow
            >,
          ),
          WorkoutExerciseRow,
          PrefetchHooks Function()
        > {
  $$WorkoutExercisesTableTableManager(
    _$AppDatabase db,
    $WorkoutExercisesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> planId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> muscleGroup = const Value.absent(),
                Value<String?> photoAsset = const Value.absent(),
                Value<String?> previewAsset = const Value.absent(),
                Value<int?> restSeconds = const Value.absent(),
                Value<double?> met = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutExercisesCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                planId: planId,
                position: position,
                name: name,
                muscleGroup: muscleGroup,
                photoAsset: photoAsset,
                previewAsset: previewAsset,
                restSeconds: restSeconds,
                met: met,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                required String id,
                required String planId,
                required int position,
                required String name,
                Value<String?> muscleGroup = const Value.absent(),
                Value<String?> photoAsset = const Value.absent(),
                Value<String?> previewAsset = const Value.absent(),
                Value<int?> restSeconds = const Value.absent(),
                Value<double?> met = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutExercisesCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                planId: planId,
                position: position,
                name: name,
                muscleGroup: muscleGroup,
                photoAsset: photoAsset,
                previewAsset: previewAsset,
                restSeconds: restSeconds,
                met: met,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutExercisesTable,
      WorkoutExerciseRow,
      $$WorkoutExercisesTableFilterComposer,
      $$WorkoutExercisesTableOrderingComposer,
      $$WorkoutExercisesTableAnnotationComposer,
      $$WorkoutExercisesTableCreateCompanionBuilder,
      $$WorkoutExercisesTableUpdateCompanionBuilder,
      (
        WorkoutExerciseRow,
        BaseReferences<
          _$AppDatabase,
          $WorkoutExercisesTable,
          WorkoutExerciseRow
        >,
      ),
      WorkoutExerciseRow,
      PrefetchHooks Function()
    >;
typedef $$WorkoutExerciseSetsTableCreateCompanionBuilder =
    WorkoutExerciseSetsCompanion Function({
      required String id,
      required String exerciseId,
      required int position,
      required int seedReps,
      required double seedWeightKg,
      required int lastReps,
      required double lastWeightKg,
      Value<int?> durationSeconds,
      Value<int> rowid,
    });
typedef $$WorkoutExerciseSetsTableUpdateCompanionBuilder =
    WorkoutExerciseSetsCompanion Function({
      Value<String> id,
      Value<String> exerciseId,
      Value<int> position,
      Value<int> seedReps,
      Value<double> seedWeightKg,
      Value<int> lastReps,
      Value<double> lastWeightKg,
      Value<int?> durationSeconds,
      Value<int> rowid,
    });

class $$WorkoutExerciseSetsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutExerciseSetsTable> {
  $$WorkoutExerciseSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seedReps => $composableBuilder(
    column: $table.seedReps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seedWeightKg => $composableBuilder(
    column: $table.seedWeightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastReps => $composableBuilder(
    column: $table.lastReps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lastWeightKg => $composableBuilder(
    column: $table.lastWeightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkoutExerciseSetsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutExerciseSetsTable> {
  $$WorkoutExerciseSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seedReps => $composableBuilder(
    column: $table.seedReps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seedWeightKg => $composableBuilder(
    column: $table.seedWeightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastReps => $composableBuilder(
    column: $table.lastReps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lastWeightKg => $composableBuilder(
    column: $table.lastWeightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutExerciseSetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutExerciseSetsTable> {
  $$WorkoutExerciseSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get seedReps =>
      $composableBuilder(column: $table.seedReps, builder: (column) => column);

  GeneratedColumn<double> get seedWeightKg => $composableBuilder(
    column: $table.seedWeightKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastReps =>
      $composableBuilder(column: $table.lastReps, builder: (column) => column);

  GeneratedColumn<double> get lastWeightKg => $composableBuilder(
    column: $table.lastWeightKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );
}

class $$WorkoutExerciseSetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutExerciseSetsTable,
          WorkoutExerciseSetRow,
          $$WorkoutExerciseSetsTableFilterComposer,
          $$WorkoutExerciseSetsTableOrderingComposer,
          $$WorkoutExerciseSetsTableAnnotationComposer,
          $$WorkoutExerciseSetsTableCreateCompanionBuilder,
          $$WorkoutExerciseSetsTableUpdateCompanionBuilder,
          (
            WorkoutExerciseSetRow,
            BaseReferences<
              _$AppDatabase,
              $WorkoutExerciseSetsTable,
              WorkoutExerciseSetRow
            >,
          ),
          WorkoutExerciseSetRow,
          PrefetchHooks Function()
        > {
  $$WorkoutExerciseSetsTableTableManager(
    _$AppDatabase db,
    $WorkoutExerciseSetsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutExerciseSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutExerciseSetsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$WorkoutExerciseSetsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> seedReps = const Value.absent(),
                Value<double> seedWeightKg = const Value.absent(),
                Value<int> lastReps = const Value.absent(),
                Value<double> lastWeightKg = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutExerciseSetsCompanion(
                id: id,
                exerciseId: exerciseId,
                position: position,
                seedReps: seedReps,
                seedWeightKg: seedWeightKg,
                lastReps: lastReps,
                lastWeightKg: lastWeightKg,
                durationSeconds: durationSeconds,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String exerciseId,
                required int position,
                required int seedReps,
                required double seedWeightKg,
                required int lastReps,
                required double lastWeightKg,
                Value<int?> durationSeconds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutExerciseSetsCompanion.insert(
                id: id,
                exerciseId: exerciseId,
                position: position,
                seedReps: seedReps,
                seedWeightKg: seedWeightKg,
                lastReps: lastReps,
                lastWeightKg: lastWeightKg,
                durationSeconds: durationSeconds,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutExerciseSetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutExerciseSetsTable,
      WorkoutExerciseSetRow,
      $$WorkoutExerciseSetsTableFilterComposer,
      $$WorkoutExerciseSetsTableOrderingComposer,
      $$WorkoutExerciseSetsTableAnnotationComposer,
      $$WorkoutExerciseSetsTableCreateCompanionBuilder,
      $$WorkoutExerciseSetsTableUpdateCompanionBuilder,
      (
        WorkoutExerciseSetRow,
        BaseReferences<
          _$AppDatabase,
          $WorkoutExerciseSetsTable,
          WorkoutExerciseSetRow
        >,
      ),
      WorkoutExerciseSetRow,
      PrefetchHooks Function()
    >;
typedef $$WorkoutSessionsTableCreateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      required String id,
      required String planId,
      required int startedAt,
      Value<int?> finishedAt,
      required int status,
      Value<String?> diaryEntryId,
      Value<int> rowid,
    });
typedef $$WorkoutSessionsTableUpdateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      Value<String> id,
      Value<String> planId,
      Value<int> startedAt,
      Value<int?> finishedAt,
      Value<int> status,
      Value<String?> diaryEntryId,
      Value<int> rowid,
    });

class $$WorkoutSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diaryEntryId => $composableBuilder(
    column: $table.diaryEntryId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkoutSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diaryEntryId => $composableBuilder(
    column: $table.diaryEntryId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get planId =>
      $composableBuilder(column: $table.planId, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get diaryEntryId => $composableBuilder(
    column: $table.diaryEntryId,
    builder: (column) => column,
  );
}

class $$WorkoutSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutSessionsTable,
          WorkoutSessionRow,
          $$WorkoutSessionsTableFilterComposer,
          $$WorkoutSessionsTableOrderingComposer,
          $$WorkoutSessionsTableAnnotationComposer,
          $$WorkoutSessionsTableCreateCompanionBuilder,
          $$WorkoutSessionsTableUpdateCompanionBuilder,
          (
            WorkoutSessionRow,
            BaseReferences<
              _$AppDatabase,
              $WorkoutSessionsTable,
              WorkoutSessionRow
            >,
          ),
          WorkoutSessionRow,
          PrefetchHooks Function()
        > {
  $$WorkoutSessionsTableTableManager(
    _$AppDatabase db,
    $WorkoutSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> planId = const Value.absent(),
                Value<int> startedAt = const Value.absent(),
                Value<int?> finishedAt = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String?> diaryEntryId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                planId: planId,
                startedAt: startedAt,
                finishedAt: finishedAt,
                status: status,
                diaryEntryId: diaryEntryId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                required String id,
                required String planId,
                required int startedAt,
                Value<int?> finishedAt = const Value.absent(),
                required int status,
                Value<String?> diaryEntryId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                planId: planId,
                startedAt: startedAt,
                finishedAt: finishedAt,
                status: status,
                diaryEntryId: diaryEntryId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutSessionsTable,
      WorkoutSessionRow,
      $$WorkoutSessionsTableFilterComposer,
      $$WorkoutSessionsTableOrderingComposer,
      $$WorkoutSessionsTableAnnotationComposer,
      $$WorkoutSessionsTableCreateCompanionBuilder,
      $$WorkoutSessionsTableUpdateCompanionBuilder,
      (
        WorkoutSessionRow,
        BaseReferences<_$AppDatabase, $WorkoutSessionsTable, WorkoutSessionRow>,
      ),
      WorkoutSessionRow,
      PrefetchHooks Function()
    >;
typedef $$WorkoutSetRecordsTableCreateCompanionBuilder =
    WorkoutSetRecordsCompanion Function({
      required String id,
      required String sessionId,
      required String exerciseId,
      required int setPosition,
      required int reps,
      required double weightKg,
      required int completedAt,
      Value<int> rowid,
    });
typedef $$WorkoutSetRecordsTableUpdateCompanionBuilder =
    WorkoutSetRecordsCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String> exerciseId,
      Value<int> setPosition,
      Value<int> reps,
      Value<double> weightKg,
      Value<int> completedAt,
      Value<int> rowid,
    });

class $$WorkoutSetRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSetRecordsTable> {
  $$WorkoutSetRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setPosition => $composableBuilder(
    column: $table.setPosition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkoutSetRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSetRecordsTable> {
  $$WorkoutSetRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setPosition => $composableBuilder(
    column: $table.setPosition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutSetRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSetRecordsTable> {
  $$WorkoutSetRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get setPosition => $composableBuilder(
    column: $table.setPosition,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$WorkoutSetRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutSetRecordsTable,
          WorkoutSetRecordRow,
          $$WorkoutSetRecordsTableFilterComposer,
          $$WorkoutSetRecordsTableOrderingComposer,
          $$WorkoutSetRecordsTableAnnotationComposer,
          $$WorkoutSetRecordsTableCreateCompanionBuilder,
          $$WorkoutSetRecordsTableUpdateCompanionBuilder,
          (
            WorkoutSetRecordRow,
            BaseReferences<
              _$AppDatabase,
              $WorkoutSetRecordsTable,
              WorkoutSetRecordRow
            >,
          ),
          WorkoutSetRecordRow,
          PrefetchHooks Function()
        > {
  $$WorkoutSetRecordsTableTableManager(
    _$AppDatabase db,
    $WorkoutSetRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSetRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSetRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSetRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> setPosition = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<int> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSetRecordsCompanion(
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                setPosition: setPosition,
                reps: reps,
                weightKg: weightKg,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required String exerciseId,
                required int setPosition,
                required int reps,
                required double weightKg,
                required int completedAt,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSetRecordsCompanion.insert(
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                setPosition: setPosition,
                reps: reps,
                weightKg: weightKg,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutSetRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutSetRecordsTable,
      WorkoutSetRecordRow,
      $$WorkoutSetRecordsTableFilterComposer,
      $$WorkoutSetRecordsTableOrderingComposer,
      $$WorkoutSetRecordsTableAnnotationComposer,
      $$WorkoutSetRecordsTableCreateCompanionBuilder,
      $$WorkoutSetRecordsTableUpdateCompanionBuilder,
      (
        WorkoutSetRecordRow,
        BaseReferences<
          _$AppDatabase,
          $WorkoutSetRecordsTable,
          WorkoutSetRecordRow
        >,
      ),
      WorkoutSetRecordRow,
      PrefetchHooks Function()
    >;
typedef $$WorkoutRestStatesTableCreateCompanionBuilder =
    WorkoutRestStatesCompanion Function({
      required String sessionId,
      required String exerciseId,
      required int setPosition,
      required int endsAt,
      required String channelId,
      Value<int> rowid,
    });
typedef $$WorkoutRestStatesTableUpdateCompanionBuilder =
    WorkoutRestStatesCompanion Function({
      Value<String> sessionId,
      Value<String> exerciseId,
      Value<int> setPosition,
      Value<int> endsAt,
      Value<String> channelId,
      Value<int> rowid,
    });

class $$WorkoutRestStatesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutRestStatesTable> {
  $$WorkoutRestStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setPosition => $composableBuilder(
    column: $table.setPosition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkoutRestStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutRestStatesTable> {
  $$WorkoutRestStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setPosition => $composableBuilder(
    column: $table.setPosition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutRestStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutRestStatesTable> {
  $$WorkoutRestStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get setPosition => $composableBuilder(
    column: $table.setPosition,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endsAt =>
      $composableBuilder(column: $table.endsAt, builder: (column) => column);

  GeneratedColumn<String> get channelId =>
      $composableBuilder(column: $table.channelId, builder: (column) => column);
}

class $$WorkoutRestStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutRestStatesTable,
          WorkoutRestStateRow,
          $$WorkoutRestStatesTableFilterComposer,
          $$WorkoutRestStatesTableOrderingComposer,
          $$WorkoutRestStatesTableAnnotationComposer,
          $$WorkoutRestStatesTableCreateCompanionBuilder,
          $$WorkoutRestStatesTableUpdateCompanionBuilder,
          (
            WorkoutRestStateRow,
            BaseReferences<
              _$AppDatabase,
              $WorkoutRestStatesTable,
              WorkoutRestStateRow
            >,
          ),
          WorkoutRestStateRow,
          PrefetchHooks Function()
        > {
  $$WorkoutRestStatesTableTableManager(
    _$AppDatabase db,
    $WorkoutRestStatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutRestStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutRestStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutRestStatesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> setPosition = const Value.absent(),
                Value<int> endsAt = const Value.absent(),
                Value<String> channelId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutRestStatesCompanion(
                sessionId: sessionId,
                exerciseId: exerciseId,
                setPosition: setPosition,
                endsAt: endsAt,
                channelId: channelId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sessionId,
                required String exerciseId,
                required int setPosition,
                required int endsAt,
                required String channelId,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutRestStatesCompanion.insert(
                sessionId: sessionId,
                exerciseId: exerciseId,
                setPosition: setPosition,
                endsAt: endsAt,
                channelId: channelId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutRestStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutRestStatesTable,
      WorkoutRestStateRow,
      $$WorkoutRestStatesTableFilterComposer,
      $$WorkoutRestStatesTableOrderingComposer,
      $$WorkoutRestStatesTableAnnotationComposer,
      $$WorkoutRestStatesTableCreateCompanionBuilder,
      $$WorkoutRestStatesTableUpdateCompanionBuilder,
      (
        WorkoutRestStateRow,
        BaseReferences<
          _$AppDatabase,
          $WorkoutRestStatesTable,
          WorkoutRestStateRow
        >,
      ),
      WorkoutRestStateRow,
      PrefetchHooks Function()
    >;
typedef $$HealthDaysTableCreateCompanionBuilder =
    HealthDaysCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      required String id,
      Value<double?> activeCalories,
      Value<double?> basalCalories,
      Value<double?> totalCalories,
      Value<int?> steps,
      Value<double?> avgHeartRate,
      Value<double?> restingHeartRate,
      Value<int?> sleepMinutes,
      Value<int> rowid,
    });
typedef $$HealthDaysTableUpdateCompanionBuilder =
    HealthDaysCompanion Function({
      Value<int> updatedAt,
      Value<String> updatedBy,
      Value<int?> deletedAt,
      Value<String> id,
      Value<double?> activeCalories,
      Value<double?> basalCalories,
      Value<double?> totalCalories,
      Value<int?> steps,
      Value<double?> avgHeartRate,
      Value<double?> restingHeartRate,
      Value<int?> sleepMinutes,
      Value<int> rowid,
    });

class $$HealthDaysTableFilterComposer
    extends Composer<_$AppDatabase, $HealthDaysTable> {
  $$HealthDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get activeCalories => $composableBuilder(
    column: $table.activeCalories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get basalCalories => $composableBuilder(
    column: $table.basalCalories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalCalories => $composableBuilder(
    column: $table.totalCalories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get restingHeartRate => $composableBuilder(
    column: $table.restingHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepMinutes => $composableBuilder(
    column: $table.sleepMinutes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthDaysTable> {
  $$HealthDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get activeCalories => $composableBuilder(
    column: $table.activeCalories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get basalCalories => $composableBuilder(
    column: $table.basalCalories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalCalories => $composableBuilder(
    column: $table.totalCalories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get restingHeartRate => $composableBuilder(
    column: $table.restingHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepMinutes => $composableBuilder(
    column: $table.sleepMinutes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthDaysTable> {
  $$HealthDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get activeCalories => $composableBuilder(
    column: $table.activeCalories,
    builder: (column) => column,
  );

  GeneratedColumn<double> get basalCalories => $composableBuilder(
    column: $table.basalCalories,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalCalories => $composableBuilder(
    column: $table.totalCalories,
    builder: (column) => column,
  );

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<double> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get restingHeartRate => $composableBuilder(
    column: $table.restingHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepMinutes => $composableBuilder(
    column: $table.sleepMinutes,
    builder: (column) => column,
  );
}

class $$HealthDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthDaysTable,
          HealthDayRow,
          $$HealthDaysTableFilterComposer,
          $$HealthDaysTableOrderingComposer,
          $$HealthDaysTableAnnotationComposer,
          $$HealthDaysTableCreateCompanionBuilder,
          $$HealthDaysTableUpdateCompanionBuilder,
          (
            HealthDayRow,
            BaseReferences<_$AppDatabase, $HealthDaysTable, HealthDayRow>,
          ),
          HealthDayRow,
          PrefetchHooks Function()
        > {
  $$HealthDaysTableTableManager(_$AppDatabase db, $HealthDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<double?> activeCalories = const Value.absent(),
                Value<double?> basalCalories = const Value.absent(),
                Value<double?> totalCalories = const Value.absent(),
                Value<int?> steps = const Value.absent(),
                Value<double?> avgHeartRate = const Value.absent(),
                Value<double?> restingHeartRate = const Value.absent(),
                Value<int?> sleepMinutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthDaysCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                activeCalories: activeCalories,
                basalCalories: basalCalories,
                totalCalories: totalCalories,
                steps: steps,
                avgHeartRate: avgHeartRate,
                restingHeartRate: restingHeartRate,
                sleepMinutes: sleepMinutes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> updatedAt = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                required String id,
                Value<double?> activeCalories = const Value.absent(),
                Value<double?> basalCalories = const Value.absent(),
                Value<double?> totalCalories = const Value.absent(),
                Value<int?> steps = const Value.absent(),
                Value<double?> avgHeartRate = const Value.absent(),
                Value<double?> restingHeartRate = const Value.absent(),
                Value<int?> sleepMinutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthDaysCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                id: id,
                activeCalories: activeCalories,
                basalCalories: basalCalories,
                totalCalories: totalCalories,
                steps: steps,
                avgHeartRate: avgHeartRate,
                restingHeartRate: restingHeartRate,
                sleepMinutes: sleepMinutes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthDaysTable,
      HealthDayRow,
      $$HealthDaysTableFilterComposer,
      $$HealthDaysTableOrderingComposer,
      $$HealthDaysTableAnnotationComposer,
      $$HealthDaysTableCreateCompanionBuilder,
      $$HealthDaysTableUpdateCompanionBuilder,
      (
        HealthDayRow,
        BaseReferences<_$AppDatabase, $HealthDaysTable, HealthDayRow>,
      ),
      HealthDayRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DiaryEntriesTableTableManager get diaryEntries =>
      $$DiaryEntriesTableTableManager(_db, _db.diaryEntries);
  $$EntryMetricsTableTableManager get entryMetrics =>
      $$EntryMetricsTableTableManager(_db, _db.entryMetrics);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$MetricGoalsTableTableManager get metricGoals =>
      $$MetricGoalsTableTableManager(_db, _db.metricGoals);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$LocalPrefsTableTableManager get localPrefs =>
      $$LocalPrefsTableTableManager(_db, _db.localPrefs);
  $$WorkoutPlansTableTableManager get workoutPlans =>
      $$WorkoutPlansTableTableManager(_db, _db.workoutPlans);
  $$WorkoutExercisesTableTableManager get workoutExercises =>
      $$WorkoutExercisesTableTableManager(_db, _db.workoutExercises);
  $$WorkoutExerciseSetsTableTableManager get workoutExerciseSets =>
      $$WorkoutExerciseSetsTableTableManager(_db, _db.workoutExerciseSets);
  $$WorkoutSessionsTableTableManager get workoutSessions =>
      $$WorkoutSessionsTableTableManager(_db, _db.workoutSessions);
  $$WorkoutSetRecordsTableTableManager get workoutSetRecords =>
      $$WorkoutSetRecordsTableTableManager(_db, _db.workoutSetRecords);
  $$WorkoutRestStatesTableTableManager get workoutRestStates =>
      $$WorkoutRestStatesTableTableManager(_db, _db.workoutRestStates);
  $$HealthDaysTableTableManager get healthDays =>
      $$HealthDaysTableTableManager(_db, _db.healthDays);
}
