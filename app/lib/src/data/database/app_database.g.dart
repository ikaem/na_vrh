// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ExpeditionsTable extends Expeditions
    with TableInfo<$ExpeditionsTable, ExpeditionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpeditionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _coverPhotoIdMeta = const VerificationMeta(
    'coverPhotoId',
  );
  @override
  late final GeneratedColumn<String> coverPhotoId = GeneratedColumn<String>(
    'cover_photo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    coverPhotoId,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expeditions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpeditionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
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
    if (data.containsKey('cover_photo_id')) {
      context.handle(
        _coverPhotoIdMeta,
        coverPhotoId.isAcceptableOrUnknown(
          data['cover_photo_id']!,
          _coverPhotoIdMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpeditionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpeditionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      coverPhotoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_photo_id'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ExpeditionsTable createAlias(String alias) {
    return $ExpeditionsTable(attachedDatabase, alias);
  }
}

class ExpeditionRow extends DataClass implements Insertable<ExpeditionRow> {
  /// Client-generated UUID, supplied by the caller.
  final String id;
  final String name;

  /// Plain column, not a foreign key: expeditions and photos point at each
  /// other, and the app keeps this consistent (the photos epic clears it when
  /// the cover photo is deleted).
  final String? coverPhotoId;
  final String? notes;

  /// Stored as UTC ISO-8601 text (see `build.yaml`).
  final DateTime createdAt;
  const ExpeditionRow({
    required this.id,
    required this.name,
    this.coverPhotoId,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || coverPhotoId != null) {
      map['cover_photo_id'] = Variable<String>(coverPhotoId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ExpeditionsCompanion toCompanion(bool nullToAbsent) {
    return ExpeditionsCompanion(
      id: Value(id),
      name: Value(name),
      coverPhotoId: coverPhotoId == null && nullToAbsent
          ? const Value.absent()
          : Value(coverPhotoId),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory ExpeditionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpeditionRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      coverPhotoId: serializer.fromJson<String?>(json['coverPhotoId']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'coverPhotoId': serializer.toJson<String?>(coverPhotoId),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ExpeditionRow copyWith({
    String? id,
    String? name,
    Value<String?> coverPhotoId = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => ExpeditionRow(
    id: id ?? this.id,
    name: name ?? this.name,
    coverPhotoId: coverPhotoId.present ? coverPhotoId.value : this.coverPhotoId,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  ExpeditionRow copyWithCompanion(ExpeditionsCompanion data) {
    return ExpeditionRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      coverPhotoId: data.coverPhotoId.present
          ? data.coverPhotoId.value
          : this.coverPhotoId,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpeditionRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('coverPhotoId: $coverPhotoId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, coverPhotoId, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpeditionRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.coverPhotoId == this.coverPhotoId &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class ExpeditionsCompanion extends UpdateCompanion<ExpeditionRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> coverPhotoId;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ExpeditionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.coverPhotoId = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpeditionsCompanion.insert({
    required String id,
    required String name,
    this.coverPhotoId = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<ExpeditionRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? coverPhotoId,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (coverPhotoId != null) 'cover_photo_id': coverPhotoId,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpeditionsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? coverPhotoId,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ExpeditionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      coverPhotoId: coverPhotoId ?? this.coverPhotoId,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (coverPhotoId.present) {
      map['cover_photo_id'] = Variable<String>(coverPhotoId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpeditionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('coverPhotoId: $coverPhotoId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoutesTable extends Routes with TableInfo<$RoutesTable, RouteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expeditionIdMeta = const VerificationMeta(
    'expeditionId',
  );
  @override
  late final GeneratedColumn<String> expeditionId = GeneratedColumn<String>(
    'expedition_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES expeditions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _peakOsmIdMeta = const VerificationMeta(
    'peakOsmId',
  );
  @override
  late final GeneratedColumn<int> peakOsmId = GeneratedColumn<int>(
    'peak_osm_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peakNameMeta = const VerificationMeta(
    'peakName',
  );
  @override
  late final GeneratedColumn<String> peakName = GeneratedColumn<String>(
    'peak_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peakLatMeta = const VerificationMeta(
    'peakLat',
  );
  @override
  late final GeneratedColumn<double> peakLat = GeneratedColumn<double>(
    'peak_lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peakLonMeta = const VerificationMeta(
    'peakLon',
  );
  @override
  late final GeneratedColumn<double> peakLon = GeneratedColumn<double>(
    'peak_lon',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peakElevationMeta = const VerificationMeta(
    'peakElevation',
  );
  @override
  late final GeneratedColumn<double> peakElevation = GeneratedColumn<double>(
    'peak_elevation',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<RouteState, String> state =
      GeneratedColumn<String>(
        'state',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<RouteState>($RoutesTable.$converterstate);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startLatMeta = const VerificationMeta(
    'startLat',
  );
  @override
  late final GeneratedColumn<double> startLat = GeneratedColumn<double>(
    'start_lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startLonMeta = const VerificationMeta(
    'startLon',
  );
  @override
  late final GeneratedColumn<double> startLon = GeneratedColumn<double>(
    'start_lon',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startAccuracyMMeta = const VerificationMeta(
    'startAccuracyM',
  );
  @override
  late final GeneratedColumn<double> startAccuracyM = GeneratedColumn<double>(
    'start_accuracy_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _climbedAtMeta = const VerificationMeta(
    'climbedAt',
  );
  @override
  late final GeneratedColumn<DateTime> climbedAt = GeneratedColumn<DateTime>(
    'climbed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSMeta = const VerificationMeta(
    'durationS',
  );
  @override
  late final GeneratedColumn<int> durationS = GeneratedColumn<int>(
    'duration_s',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<RouteSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<RouteSource>($RoutesTable.$convertersource);
  static const VerificationMeta _toleranceMMeta = const VerificationMeta(
    'toleranceM',
  );
  @override
  late final GeneratedColumn<double> toleranceM = GeneratedColumn<double>(
    'tolerance_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedLatMeta = const VerificationMeta(
    'estimatedLat',
  );
  @override
  late final GeneratedColumn<double> estimatedLat = GeneratedColumn<double>(
    'estimated_lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedLonMeta = const VerificationMeta(
    'estimatedLon',
  );
  @override
  late final GeneratedColumn<double> estimatedLon = GeneratedColumn<double>(
    'estimated_lon',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceMMeta = const VerificationMeta(
    'distanceM',
  );
  @override
  late final GeneratedColumn<double> distanceM = GeneratedColumn<double>(
    'distance_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EstimationMethod?, String>
  estimationMethod = GeneratedColumn<String>(
    'estimation_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<EstimationMethod?>($RoutesTable.$converterestimationMethodn);
  static const VerificationMeta _coverPhotoIdMeta = const VerificationMeta(
    'coverPhotoId',
  );
  @override
  late final GeneratedColumn<String> coverPhotoId = GeneratedColumn<String>(
    'cover_photo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
    id,
    expeditionId,
    peakOsmId,
    peakName,
    peakLat,
    peakLon,
    peakElevation,
    state,
    createdAt,
    startedAt,
    startLat,
    startLon,
    startAccuracyM,
    climbedAt,
    durationS,
    source,
    toleranceM,
    estimatedLat,
    estimatedLon,
    distanceM,
    estimationMethod,
    coverPhotoId,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routes';
  @override
  VerificationContext validateIntegrity(
    Insertable<RouteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('expedition_id')) {
      context.handle(
        _expeditionIdMeta,
        expeditionId.isAcceptableOrUnknown(
          data['expedition_id']!,
          _expeditionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expeditionIdMeta);
    }
    if (data.containsKey('peak_osm_id')) {
      context.handle(
        _peakOsmIdMeta,
        peakOsmId.isAcceptableOrUnknown(data['peak_osm_id']!, _peakOsmIdMeta),
      );
    } else if (isInserting) {
      context.missing(_peakOsmIdMeta);
    }
    if (data.containsKey('peak_name')) {
      context.handle(
        _peakNameMeta,
        peakName.isAcceptableOrUnknown(data['peak_name']!, _peakNameMeta),
      );
    } else if (isInserting) {
      context.missing(_peakNameMeta);
    }
    if (data.containsKey('peak_lat')) {
      context.handle(
        _peakLatMeta,
        peakLat.isAcceptableOrUnknown(data['peak_lat']!, _peakLatMeta),
      );
    } else if (isInserting) {
      context.missing(_peakLatMeta);
    }
    if (data.containsKey('peak_lon')) {
      context.handle(
        _peakLonMeta,
        peakLon.isAcceptableOrUnknown(data['peak_lon']!, _peakLonMeta),
      );
    } else if (isInserting) {
      context.missing(_peakLonMeta);
    }
    if (data.containsKey('peak_elevation')) {
      context.handle(
        _peakElevationMeta,
        peakElevation.isAcceptableOrUnknown(
          data['peak_elevation']!,
          _peakElevationMeta,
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
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('start_lat')) {
      context.handle(
        _startLatMeta,
        startLat.isAcceptableOrUnknown(data['start_lat']!, _startLatMeta),
      );
    }
    if (data.containsKey('start_lon')) {
      context.handle(
        _startLonMeta,
        startLon.isAcceptableOrUnknown(data['start_lon']!, _startLonMeta),
      );
    }
    if (data.containsKey('start_accuracy_m')) {
      context.handle(
        _startAccuracyMMeta,
        startAccuracyM.isAcceptableOrUnknown(
          data['start_accuracy_m']!,
          _startAccuracyMMeta,
        ),
      );
    }
    if (data.containsKey('climbed_at')) {
      context.handle(
        _climbedAtMeta,
        climbedAt.isAcceptableOrUnknown(data['climbed_at']!, _climbedAtMeta),
      );
    }
    if (data.containsKey('duration_s')) {
      context.handle(
        _durationSMeta,
        durationS.isAcceptableOrUnknown(data['duration_s']!, _durationSMeta),
      );
    }
    if (data.containsKey('tolerance_m')) {
      context.handle(
        _toleranceMMeta,
        toleranceM.isAcceptableOrUnknown(data['tolerance_m']!, _toleranceMMeta),
      );
    }
    if (data.containsKey('estimated_lat')) {
      context.handle(
        _estimatedLatMeta,
        estimatedLat.isAcceptableOrUnknown(
          data['estimated_lat']!,
          _estimatedLatMeta,
        ),
      );
    }
    if (data.containsKey('estimated_lon')) {
      context.handle(
        _estimatedLonMeta,
        estimatedLon.isAcceptableOrUnknown(
          data['estimated_lon']!,
          _estimatedLonMeta,
        ),
      );
    }
    if (data.containsKey('distance_m')) {
      context.handle(
        _distanceMMeta,
        distanceM.isAcceptableOrUnknown(data['distance_m']!, _distanceMMeta),
      );
    }
    if (data.containsKey('cover_photo_id')) {
      context.handle(
        _coverPhotoIdMeta,
        coverPhotoId.isAcceptableOrUnknown(
          data['cover_photo_id']!,
          _coverPhotoIdMeta,
        ),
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
  RouteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RouteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      expeditionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expedition_id'],
      )!,
      peakOsmId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}peak_osm_id'],
      )!,
      peakName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peak_name'],
      )!,
      peakLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peak_lat'],
      )!,
      peakLon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peak_lon'],
      )!,
      peakElevation: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peak_elevation'],
      ),
      state: $RoutesTable.$converterstate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}state'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      ),
      startLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}start_lat'],
      ),
      startLon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}start_lon'],
      ),
      startAccuracyM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}start_accuracy_m'],
      ),
      climbedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}climbed_at'],
      ),
      durationS: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_s'],
      ),
      source: $RoutesTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      toleranceM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tolerance_m'],
      ),
      estimatedLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}estimated_lat'],
      ),
      estimatedLon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}estimated_lon'],
      ),
      distanceM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_m'],
      ),
      estimationMethod: $RoutesTable.$converterestimationMethodn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}estimation_method'],
        ),
      ),
      coverPhotoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_photo_id'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $RoutesTable createAlias(String alias) {
    return $RoutesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RouteState, String, String> $converterstate =
      const EnumNameConverter<RouteState>(RouteState.values);
  static JsonTypeConverter2<RouteSource, String, String> $convertersource =
      const EnumNameConverter<RouteSource>(RouteSource.values);
  static JsonTypeConverter2<EstimationMethod, String, String>
  $converterestimationMethod = const EnumNameConverter<EstimationMethod>(
    EstimationMethod.values,
  );
  static JsonTypeConverter2<EstimationMethod?, String?, String?>
  $converterestimationMethodn = JsonTypeConverter2.asNullable(
    $converterestimationMethod,
  );
}

class RouteRow extends DataClass implements Insertable<RouteRow> {
  /// Client-generated UUID, supplied by the caller.
  final String id;

  /// Deleting the expedition deletes its routes.
  final String expeditionId;

  /// OSM IDs are large integers.
  final int peakOsmId;
  final String peakName;
  final double peakLat;
  final double peakLon;

  /// Elevation can be missing in the source data.
  final double? peakElevation;
  final RouteState state;

  /// Stored as UTC ISO-8601 text (see `build.yaml`).
  final DateTime createdAt;
  final DateTime? startedAt;
  final double? startLat;
  final double? startLon;
  final double? startAccuracyM;

  /// GPS timestamp of the summit reading.
  final DateTime? climbedAt;
  final int? durationS;
  final RouteSource source;

  /// The tolerance used at detection.
  final double? toleranceM;
  final double? estimatedLat;
  final double? estimatedLon;
  final double? distanceM;
  final EstimationMethod? estimationMethod;

  /// Plain column, not a foreign key: routes and photos point at each other,
  /// and the app keeps this consistent.
  final String? coverPhotoId;
  final String? notes;
  const RouteRow({
    required this.id,
    required this.expeditionId,
    required this.peakOsmId,
    required this.peakName,
    required this.peakLat,
    required this.peakLon,
    this.peakElevation,
    required this.state,
    required this.createdAt,
    this.startedAt,
    this.startLat,
    this.startLon,
    this.startAccuracyM,
    this.climbedAt,
    this.durationS,
    required this.source,
    this.toleranceM,
    this.estimatedLat,
    this.estimatedLon,
    this.distanceM,
    this.estimationMethod,
    this.coverPhotoId,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['expedition_id'] = Variable<String>(expeditionId);
    map['peak_osm_id'] = Variable<int>(peakOsmId);
    map['peak_name'] = Variable<String>(peakName);
    map['peak_lat'] = Variable<double>(peakLat);
    map['peak_lon'] = Variable<double>(peakLon);
    if (!nullToAbsent || peakElevation != null) {
      map['peak_elevation'] = Variable<double>(peakElevation);
    }
    {
      map['state'] = Variable<String>(
        $RoutesTable.$converterstate.toSql(state),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || startLat != null) {
      map['start_lat'] = Variable<double>(startLat);
    }
    if (!nullToAbsent || startLon != null) {
      map['start_lon'] = Variable<double>(startLon);
    }
    if (!nullToAbsent || startAccuracyM != null) {
      map['start_accuracy_m'] = Variable<double>(startAccuracyM);
    }
    if (!nullToAbsent || climbedAt != null) {
      map['climbed_at'] = Variable<DateTime>(climbedAt);
    }
    if (!nullToAbsent || durationS != null) {
      map['duration_s'] = Variable<int>(durationS);
    }
    {
      map['source'] = Variable<String>(
        $RoutesTable.$convertersource.toSql(source),
      );
    }
    if (!nullToAbsent || toleranceM != null) {
      map['tolerance_m'] = Variable<double>(toleranceM);
    }
    if (!nullToAbsent || estimatedLat != null) {
      map['estimated_lat'] = Variable<double>(estimatedLat);
    }
    if (!nullToAbsent || estimatedLon != null) {
      map['estimated_lon'] = Variable<double>(estimatedLon);
    }
    if (!nullToAbsent || distanceM != null) {
      map['distance_m'] = Variable<double>(distanceM);
    }
    if (!nullToAbsent || estimationMethod != null) {
      map['estimation_method'] = Variable<String>(
        $RoutesTable.$converterestimationMethodn.toSql(estimationMethod),
      );
    }
    if (!nullToAbsent || coverPhotoId != null) {
      map['cover_photo_id'] = Variable<String>(coverPhotoId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  RoutesCompanion toCompanion(bool nullToAbsent) {
    return RoutesCompanion(
      id: Value(id),
      expeditionId: Value(expeditionId),
      peakOsmId: Value(peakOsmId),
      peakName: Value(peakName),
      peakLat: Value(peakLat),
      peakLon: Value(peakLon),
      peakElevation: peakElevation == null && nullToAbsent
          ? const Value.absent()
          : Value(peakElevation),
      state: Value(state),
      createdAt: Value(createdAt),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      startLat: startLat == null && nullToAbsent
          ? const Value.absent()
          : Value(startLat),
      startLon: startLon == null && nullToAbsent
          ? const Value.absent()
          : Value(startLon),
      startAccuracyM: startAccuracyM == null && nullToAbsent
          ? const Value.absent()
          : Value(startAccuracyM),
      climbedAt: climbedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(climbedAt),
      durationS: durationS == null && nullToAbsent
          ? const Value.absent()
          : Value(durationS),
      source: Value(source),
      toleranceM: toleranceM == null && nullToAbsent
          ? const Value.absent()
          : Value(toleranceM),
      estimatedLat: estimatedLat == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedLat),
      estimatedLon: estimatedLon == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedLon),
      distanceM: distanceM == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceM),
      estimationMethod: estimationMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(estimationMethod),
      coverPhotoId: coverPhotoId == null && nullToAbsent
          ? const Value.absent()
          : Value(coverPhotoId),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory RouteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RouteRow(
      id: serializer.fromJson<String>(json['id']),
      expeditionId: serializer.fromJson<String>(json['expeditionId']),
      peakOsmId: serializer.fromJson<int>(json['peakOsmId']),
      peakName: serializer.fromJson<String>(json['peakName']),
      peakLat: serializer.fromJson<double>(json['peakLat']),
      peakLon: serializer.fromJson<double>(json['peakLon']),
      peakElevation: serializer.fromJson<double?>(json['peakElevation']),
      state: $RoutesTable.$converterstate.fromJson(
        serializer.fromJson<String>(json['state']),
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      startLat: serializer.fromJson<double?>(json['startLat']),
      startLon: serializer.fromJson<double?>(json['startLon']),
      startAccuracyM: serializer.fromJson<double?>(json['startAccuracyM']),
      climbedAt: serializer.fromJson<DateTime?>(json['climbedAt']),
      durationS: serializer.fromJson<int?>(json['durationS']),
      source: $RoutesTable.$convertersource.fromJson(
        serializer.fromJson<String>(json['source']),
      ),
      toleranceM: serializer.fromJson<double?>(json['toleranceM']),
      estimatedLat: serializer.fromJson<double?>(json['estimatedLat']),
      estimatedLon: serializer.fromJson<double?>(json['estimatedLon']),
      distanceM: serializer.fromJson<double?>(json['distanceM']),
      estimationMethod: $RoutesTable.$converterestimationMethodn.fromJson(
        serializer.fromJson<String?>(json['estimationMethod']),
      ),
      coverPhotoId: serializer.fromJson<String?>(json['coverPhotoId']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'expeditionId': serializer.toJson<String>(expeditionId),
      'peakOsmId': serializer.toJson<int>(peakOsmId),
      'peakName': serializer.toJson<String>(peakName),
      'peakLat': serializer.toJson<double>(peakLat),
      'peakLon': serializer.toJson<double>(peakLon),
      'peakElevation': serializer.toJson<double?>(peakElevation),
      'state': serializer.toJson<String>(
        $RoutesTable.$converterstate.toJson(state),
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'startLat': serializer.toJson<double?>(startLat),
      'startLon': serializer.toJson<double?>(startLon),
      'startAccuracyM': serializer.toJson<double?>(startAccuracyM),
      'climbedAt': serializer.toJson<DateTime?>(climbedAt),
      'durationS': serializer.toJson<int?>(durationS),
      'source': serializer.toJson<String>(
        $RoutesTable.$convertersource.toJson(source),
      ),
      'toleranceM': serializer.toJson<double?>(toleranceM),
      'estimatedLat': serializer.toJson<double?>(estimatedLat),
      'estimatedLon': serializer.toJson<double?>(estimatedLon),
      'distanceM': serializer.toJson<double?>(distanceM),
      'estimationMethod': serializer.toJson<String?>(
        $RoutesTable.$converterestimationMethodn.toJson(estimationMethod),
      ),
      'coverPhotoId': serializer.toJson<String?>(coverPhotoId),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  RouteRow copyWith({
    String? id,
    String? expeditionId,
    int? peakOsmId,
    String? peakName,
    double? peakLat,
    double? peakLon,
    Value<double?> peakElevation = const Value.absent(),
    RouteState? state,
    DateTime? createdAt,
    Value<DateTime?> startedAt = const Value.absent(),
    Value<double?> startLat = const Value.absent(),
    Value<double?> startLon = const Value.absent(),
    Value<double?> startAccuracyM = const Value.absent(),
    Value<DateTime?> climbedAt = const Value.absent(),
    Value<int?> durationS = const Value.absent(),
    RouteSource? source,
    Value<double?> toleranceM = const Value.absent(),
    Value<double?> estimatedLat = const Value.absent(),
    Value<double?> estimatedLon = const Value.absent(),
    Value<double?> distanceM = const Value.absent(),
    Value<EstimationMethod?> estimationMethod = const Value.absent(),
    Value<String?> coverPhotoId = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => RouteRow(
    id: id ?? this.id,
    expeditionId: expeditionId ?? this.expeditionId,
    peakOsmId: peakOsmId ?? this.peakOsmId,
    peakName: peakName ?? this.peakName,
    peakLat: peakLat ?? this.peakLat,
    peakLon: peakLon ?? this.peakLon,
    peakElevation: peakElevation.present
        ? peakElevation.value
        : this.peakElevation,
    state: state ?? this.state,
    createdAt: createdAt ?? this.createdAt,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    startLat: startLat.present ? startLat.value : this.startLat,
    startLon: startLon.present ? startLon.value : this.startLon,
    startAccuracyM: startAccuracyM.present
        ? startAccuracyM.value
        : this.startAccuracyM,
    climbedAt: climbedAt.present ? climbedAt.value : this.climbedAt,
    durationS: durationS.present ? durationS.value : this.durationS,
    source: source ?? this.source,
    toleranceM: toleranceM.present ? toleranceM.value : this.toleranceM,
    estimatedLat: estimatedLat.present ? estimatedLat.value : this.estimatedLat,
    estimatedLon: estimatedLon.present ? estimatedLon.value : this.estimatedLon,
    distanceM: distanceM.present ? distanceM.value : this.distanceM,
    estimationMethod: estimationMethod.present
        ? estimationMethod.value
        : this.estimationMethod,
    coverPhotoId: coverPhotoId.present ? coverPhotoId.value : this.coverPhotoId,
    notes: notes.present ? notes.value : this.notes,
  );
  RouteRow copyWithCompanion(RoutesCompanion data) {
    return RouteRow(
      id: data.id.present ? data.id.value : this.id,
      expeditionId: data.expeditionId.present
          ? data.expeditionId.value
          : this.expeditionId,
      peakOsmId: data.peakOsmId.present ? data.peakOsmId.value : this.peakOsmId,
      peakName: data.peakName.present ? data.peakName.value : this.peakName,
      peakLat: data.peakLat.present ? data.peakLat.value : this.peakLat,
      peakLon: data.peakLon.present ? data.peakLon.value : this.peakLon,
      peakElevation: data.peakElevation.present
          ? data.peakElevation.value
          : this.peakElevation,
      state: data.state.present ? data.state.value : this.state,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      startLat: data.startLat.present ? data.startLat.value : this.startLat,
      startLon: data.startLon.present ? data.startLon.value : this.startLon,
      startAccuracyM: data.startAccuracyM.present
          ? data.startAccuracyM.value
          : this.startAccuracyM,
      climbedAt: data.climbedAt.present ? data.climbedAt.value : this.climbedAt,
      durationS: data.durationS.present ? data.durationS.value : this.durationS,
      source: data.source.present ? data.source.value : this.source,
      toleranceM: data.toleranceM.present
          ? data.toleranceM.value
          : this.toleranceM,
      estimatedLat: data.estimatedLat.present
          ? data.estimatedLat.value
          : this.estimatedLat,
      estimatedLon: data.estimatedLon.present
          ? data.estimatedLon.value
          : this.estimatedLon,
      distanceM: data.distanceM.present ? data.distanceM.value : this.distanceM,
      estimationMethod: data.estimationMethod.present
          ? data.estimationMethod.value
          : this.estimationMethod,
      coverPhotoId: data.coverPhotoId.present
          ? data.coverPhotoId.value
          : this.coverPhotoId,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RouteRow(')
          ..write('id: $id, ')
          ..write('expeditionId: $expeditionId, ')
          ..write('peakOsmId: $peakOsmId, ')
          ..write('peakName: $peakName, ')
          ..write('peakLat: $peakLat, ')
          ..write('peakLon: $peakLon, ')
          ..write('peakElevation: $peakElevation, ')
          ..write('state: $state, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('startLat: $startLat, ')
          ..write('startLon: $startLon, ')
          ..write('startAccuracyM: $startAccuracyM, ')
          ..write('climbedAt: $climbedAt, ')
          ..write('durationS: $durationS, ')
          ..write('source: $source, ')
          ..write('toleranceM: $toleranceM, ')
          ..write('estimatedLat: $estimatedLat, ')
          ..write('estimatedLon: $estimatedLon, ')
          ..write('distanceM: $distanceM, ')
          ..write('estimationMethod: $estimationMethod, ')
          ..write('coverPhotoId: $coverPhotoId, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    expeditionId,
    peakOsmId,
    peakName,
    peakLat,
    peakLon,
    peakElevation,
    state,
    createdAt,
    startedAt,
    startLat,
    startLon,
    startAccuracyM,
    climbedAt,
    durationS,
    source,
    toleranceM,
    estimatedLat,
    estimatedLon,
    distanceM,
    estimationMethod,
    coverPhotoId,
    notes,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RouteRow &&
          other.id == this.id &&
          other.expeditionId == this.expeditionId &&
          other.peakOsmId == this.peakOsmId &&
          other.peakName == this.peakName &&
          other.peakLat == this.peakLat &&
          other.peakLon == this.peakLon &&
          other.peakElevation == this.peakElevation &&
          other.state == this.state &&
          other.createdAt == this.createdAt &&
          other.startedAt == this.startedAt &&
          other.startLat == this.startLat &&
          other.startLon == this.startLon &&
          other.startAccuracyM == this.startAccuracyM &&
          other.climbedAt == this.climbedAt &&
          other.durationS == this.durationS &&
          other.source == this.source &&
          other.toleranceM == this.toleranceM &&
          other.estimatedLat == this.estimatedLat &&
          other.estimatedLon == this.estimatedLon &&
          other.distanceM == this.distanceM &&
          other.estimationMethod == this.estimationMethod &&
          other.coverPhotoId == this.coverPhotoId &&
          other.notes == this.notes);
}

class RoutesCompanion extends UpdateCompanion<RouteRow> {
  final Value<String> id;
  final Value<String> expeditionId;
  final Value<int> peakOsmId;
  final Value<String> peakName;
  final Value<double> peakLat;
  final Value<double> peakLon;
  final Value<double?> peakElevation;
  final Value<RouteState> state;
  final Value<DateTime> createdAt;
  final Value<DateTime?> startedAt;
  final Value<double?> startLat;
  final Value<double?> startLon;
  final Value<double?> startAccuracyM;
  final Value<DateTime?> climbedAt;
  final Value<int?> durationS;
  final Value<RouteSource> source;
  final Value<double?> toleranceM;
  final Value<double?> estimatedLat;
  final Value<double?> estimatedLon;
  final Value<double?> distanceM;
  final Value<EstimationMethod?> estimationMethod;
  final Value<String?> coverPhotoId;
  final Value<String?> notes;
  final Value<int> rowid;
  const RoutesCompanion({
    this.id = const Value.absent(),
    this.expeditionId = const Value.absent(),
    this.peakOsmId = const Value.absent(),
    this.peakName = const Value.absent(),
    this.peakLat = const Value.absent(),
    this.peakLon = const Value.absent(),
    this.peakElevation = const Value.absent(),
    this.state = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.startLat = const Value.absent(),
    this.startLon = const Value.absent(),
    this.startAccuracyM = const Value.absent(),
    this.climbedAt = const Value.absent(),
    this.durationS = const Value.absent(),
    this.source = const Value.absent(),
    this.toleranceM = const Value.absent(),
    this.estimatedLat = const Value.absent(),
    this.estimatedLon = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.estimationMethod = const Value.absent(),
    this.coverPhotoId = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutesCompanion.insert({
    required String id,
    required String expeditionId,
    required int peakOsmId,
    required String peakName,
    required double peakLat,
    required double peakLon,
    this.peakElevation = const Value.absent(),
    required RouteState state,
    required DateTime createdAt,
    this.startedAt = const Value.absent(),
    this.startLat = const Value.absent(),
    this.startLon = const Value.absent(),
    this.startAccuracyM = const Value.absent(),
    this.climbedAt = const Value.absent(),
    this.durationS = const Value.absent(),
    required RouteSource source,
    this.toleranceM = const Value.absent(),
    this.estimatedLat = const Value.absent(),
    this.estimatedLon = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.estimationMethod = const Value.absent(),
    this.coverPhotoId = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       expeditionId = Value(expeditionId),
       peakOsmId = Value(peakOsmId),
       peakName = Value(peakName),
       peakLat = Value(peakLat),
       peakLon = Value(peakLon),
       state = Value(state),
       createdAt = Value(createdAt),
       source = Value(source);
  static Insertable<RouteRow> custom({
    Expression<String>? id,
    Expression<String>? expeditionId,
    Expression<int>? peakOsmId,
    Expression<String>? peakName,
    Expression<double>? peakLat,
    Expression<double>? peakLon,
    Expression<double>? peakElevation,
    Expression<String>? state,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? startedAt,
    Expression<double>? startLat,
    Expression<double>? startLon,
    Expression<double>? startAccuracyM,
    Expression<DateTime>? climbedAt,
    Expression<int>? durationS,
    Expression<String>? source,
    Expression<double>? toleranceM,
    Expression<double>? estimatedLat,
    Expression<double>? estimatedLon,
    Expression<double>? distanceM,
    Expression<String>? estimationMethod,
    Expression<String>? coverPhotoId,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (expeditionId != null) 'expedition_id': expeditionId,
      if (peakOsmId != null) 'peak_osm_id': peakOsmId,
      if (peakName != null) 'peak_name': peakName,
      if (peakLat != null) 'peak_lat': peakLat,
      if (peakLon != null) 'peak_lon': peakLon,
      if (peakElevation != null) 'peak_elevation': peakElevation,
      if (state != null) 'state': state,
      if (createdAt != null) 'created_at': createdAt,
      if (startedAt != null) 'started_at': startedAt,
      if (startLat != null) 'start_lat': startLat,
      if (startLon != null) 'start_lon': startLon,
      if (startAccuracyM != null) 'start_accuracy_m': startAccuracyM,
      if (climbedAt != null) 'climbed_at': climbedAt,
      if (durationS != null) 'duration_s': durationS,
      if (source != null) 'source': source,
      if (toleranceM != null) 'tolerance_m': toleranceM,
      if (estimatedLat != null) 'estimated_lat': estimatedLat,
      if (estimatedLon != null) 'estimated_lon': estimatedLon,
      if (distanceM != null) 'distance_m': distanceM,
      if (estimationMethod != null) 'estimation_method': estimationMethod,
      if (coverPhotoId != null) 'cover_photo_id': coverPhotoId,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutesCompanion copyWith({
    Value<String>? id,
    Value<String>? expeditionId,
    Value<int>? peakOsmId,
    Value<String>? peakName,
    Value<double>? peakLat,
    Value<double>? peakLon,
    Value<double?>? peakElevation,
    Value<RouteState>? state,
    Value<DateTime>? createdAt,
    Value<DateTime?>? startedAt,
    Value<double?>? startLat,
    Value<double?>? startLon,
    Value<double?>? startAccuracyM,
    Value<DateTime?>? climbedAt,
    Value<int?>? durationS,
    Value<RouteSource>? source,
    Value<double?>? toleranceM,
    Value<double?>? estimatedLat,
    Value<double?>? estimatedLon,
    Value<double?>? distanceM,
    Value<EstimationMethod?>? estimationMethod,
    Value<String?>? coverPhotoId,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return RoutesCompanion(
      id: id ?? this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      peakOsmId: peakOsmId ?? this.peakOsmId,
      peakName: peakName ?? this.peakName,
      peakLat: peakLat ?? this.peakLat,
      peakLon: peakLon ?? this.peakLon,
      peakElevation: peakElevation ?? this.peakElevation,
      state: state ?? this.state,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      startLat: startLat ?? this.startLat,
      startLon: startLon ?? this.startLon,
      startAccuracyM: startAccuracyM ?? this.startAccuracyM,
      climbedAt: climbedAt ?? this.climbedAt,
      durationS: durationS ?? this.durationS,
      source: source ?? this.source,
      toleranceM: toleranceM ?? this.toleranceM,
      estimatedLat: estimatedLat ?? this.estimatedLat,
      estimatedLon: estimatedLon ?? this.estimatedLon,
      distanceM: distanceM ?? this.distanceM,
      estimationMethod: estimationMethod ?? this.estimationMethod,
      coverPhotoId: coverPhotoId ?? this.coverPhotoId,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (expeditionId.present) {
      map['expedition_id'] = Variable<String>(expeditionId.value);
    }
    if (peakOsmId.present) {
      map['peak_osm_id'] = Variable<int>(peakOsmId.value);
    }
    if (peakName.present) {
      map['peak_name'] = Variable<String>(peakName.value);
    }
    if (peakLat.present) {
      map['peak_lat'] = Variable<double>(peakLat.value);
    }
    if (peakLon.present) {
      map['peak_lon'] = Variable<double>(peakLon.value);
    }
    if (peakElevation.present) {
      map['peak_elevation'] = Variable<double>(peakElevation.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(
        $RoutesTable.$converterstate.toSql(state.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (startLat.present) {
      map['start_lat'] = Variable<double>(startLat.value);
    }
    if (startLon.present) {
      map['start_lon'] = Variable<double>(startLon.value);
    }
    if (startAccuracyM.present) {
      map['start_accuracy_m'] = Variable<double>(startAccuracyM.value);
    }
    if (climbedAt.present) {
      map['climbed_at'] = Variable<DateTime>(climbedAt.value);
    }
    if (durationS.present) {
      map['duration_s'] = Variable<int>(durationS.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $RoutesTable.$convertersource.toSql(source.value),
      );
    }
    if (toleranceM.present) {
      map['tolerance_m'] = Variable<double>(toleranceM.value);
    }
    if (estimatedLat.present) {
      map['estimated_lat'] = Variable<double>(estimatedLat.value);
    }
    if (estimatedLon.present) {
      map['estimated_lon'] = Variable<double>(estimatedLon.value);
    }
    if (distanceM.present) {
      map['distance_m'] = Variable<double>(distanceM.value);
    }
    if (estimationMethod.present) {
      map['estimation_method'] = Variable<String>(
        $RoutesTable.$converterestimationMethodn.toSql(estimationMethod.value),
      );
    }
    if (coverPhotoId.present) {
      map['cover_photo_id'] = Variable<String>(coverPhotoId.value);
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
    return (StringBuffer('RoutesCompanion(')
          ..write('id: $id, ')
          ..write('expeditionId: $expeditionId, ')
          ..write('peakOsmId: $peakOsmId, ')
          ..write('peakName: $peakName, ')
          ..write('peakLat: $peakLat, ')
          ..write('peakLon: $peakLon, ')
          ..write('peakElevation: $peakElevation, ')
          ..write('state: $state, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('startLat: $startLat, ')
          ..write('startLon: $startLon, ')
          ..write('startAccuracyM: $startAccuracyM, ')
          ..write('climbedAt: $climbedAt, ')
          ..write('durationS: $durationS, ')
          ..write('source: $source, ')
          ..write('toleranceM: $toleranceM, ')
          ..write('estimatedLat: $estimatedLat, ')
          ..write('estimatedLon: $estimatedLon, ')
          ..write('distanceM: $distanceM, ')
          ..write('estimationMethod: $estimationMethod, ')
          ..write('coverPhotoId: $coverPhotoId, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReadingsTable extends Readings
    with TableInfo<$ReadingsTable, ReadingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routeIdMeta = const VerificationMeta(
    'routeId',
  );
  @override
  late final GeneratedColumn<String> routeId = GeneratedColumn<String>(
    'route_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _attemptIdMeta = const VerificationMeta(
    'attemptId',
  );
  @override
  late final GeneratedColumn<String> attemptId = GeneratedColumn<String>(
    'attempt_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lonMeta = const VerificationMeta('lon');
  @override
  late final GeneratedColumn<double> lon = GeneratedColumn<double>(
    'lon',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accuracyMMeta = const VerificationMeta(
    'accuracyM',
  );
  @override
  late final GeneratedColumn<double> accuracyM = GeneratedColumn<double>(
    'accuracy_m',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gpsTimestampMeta = const VerificationMeta(
    'gpsTimestamp',
  );
  @override
  late final GeneratedColumn<DateTime> gpsTimestamp = GeneratedColumn<DateTime>(
    'gps_timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    routeId,
    attemptId,
    lat,
    lon,
    accuracyM,
    gpsTimestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('route_id')) {
      context.handle(
        _routeIdMeta,
        routeId.isAcceptableOrUnknown(data['route_id']!, _routeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_routeIdMeta);
    }
    if (data.containsKey('attempt_id')) {
      context.handle(
        _attemptIdMeta,
        attemptId.isAcceptableOrUnknown(data['attempt_id']!, _attemptIdMeta),
      );
    } else if (isInserting) {
      context.missing(_attemptIdMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lon')) {
      context.handle(
        _lonMeta,
        lon.isAcceptableOrUnknown(data['lon']!, _lonMeta),
      );
    } else if (isInserting) {
      context.missing(_lonMeta);
    }
    if (data.containsKey('accuracy_m')) {
      context.handle(
        _accuracyMMeta,
        accuracyM.isAcceptableOrUnknown(data['accuracy_m']!, _accuracyMMeta),
      );
    } else if (isInserting) {
      context.missing(_accuracyMMeta);
    }
    if (data.containsKey('gps_timestamp')) {
      context.handle(
        _gpsTimestampMeta,
        gpsTimestamp.isAcceptableOrUnknown(
          data['gps_timestamp']!,
          _gpsTimestampMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gpsTimestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReadingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      routeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route_id'],
      )!,
      attemptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attempt_id'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lon'],
      )!,
      accuracyM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy_m'],
      )!,
      gpsTimestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}gps_timestamp'],
      )!,
    );
  }

  @override
  $ReadingsTable createAlias(String alias) {
    return $ReadingsTable(attachedDatabase, alias);
  }
}

class ReadingRow extends DataClass implements Insertable<ReadingRow> {
  /// Client-generated UUID, supplied by the caller.
  final String id;

  /// Deleting the route deletes its readings.
  final String routeId;

  /// Groups the readings from one Detect tap (a UUID). Not unique per route,
  /// since several attempts can exist for one route.
  final String attemptId;
  final double lat;
  final double lon;

  /// The accuracy radius reported by the GPS fix.
  final double accuracyM;

  /// The time from the GPS fix, not the device clock. Stored as UTC
  /// ISO-8601 text (see `build.yaml`).
  final DateTime gpsTimestamp;
  const ReadingRow({
    required this.id,
    required this.routeId,
    required this.attemptId,
    required this.lat,
    required this.lon,
    required this.accuracyM,
    required this.gpsTimestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['route_id'] = Variable<String>(routeId);
    map['attempt_id'] = Variable<String>(attemptId);
    map['lat'] = Variable<double>(lat);
    map['lon'] = Variable<double>(lon);
    map['accuracy_m'] = Variable<double>(accuracyM);
    map['gps_timestamp'] = Variable<DateTime>(gpsTimestamp);
    return map;
  }

  ReadingsCompanion toCompanion(bool nullToAbsent) {
    return ReadingsCompanion(
      id: Value(id),
      routeId: Value(routeId),
      attemptId: Value(attemptId),
      lat: Value(lat),
      lon: Value(lon),
      accuracyM: Value(accuracyM),
      gpsTimestamp: Value(gpsTimestamp),
    );
  }

  factory ReadingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadingRow(
      id: serializer.fromJson<String>(json['id']),
      routeId: serializer.fromJson<String>(json['routeId']),
      attemptId: serializer.fromJson<String>(json['attemptId']),
      lat: serializer.fromJson<double>(json['lat']),
      lon: serializer.fromJson<double>(json['lon']),
      accuracyM: serializer.fromJson<double>(json['accuracyM']),
      gpsTimestamp: serializer.fromJson<DateTime>(json['gpsTimestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'routeId': serializer.toJson<String>(routeId),
      'attemptId': serializer.toJson<String>(attemptId),
      'lat': serializer.toJson<double>(lat),
      'lon': serializer.toJson<double>(lon),
      'accuracyM': serializer.toJson<double>(accuracyM),
      'gpsTimestamp': serializer.toJson<DateTime>(gpsTimestamp),
    };
  }

  ReadingRow copyWith({
    String? id,
    String? routeId,
    String? attemptId,
    double? lat,
    double? lon,
    double? accuracyM,
    DateTime? gpsTimestamp,
  }) => ReadingRow(
    id: id ?? this.id,
    routeId: routeId ?? this.routeId,
    attemptId: attemptId ?? this.attemptId,
    lat: lat ?? this.lat,
    lon: lon ?? this.lon,
    accuracyM: accuracyM ?? this.accuracyM,
    gpsTimestamp: gpsTimestamp ?? this.gpsTimestamp,
  );
  ReadingRow copyWithCompanion(ReadingsCompanion data) {
    return ReadingRow(
      id: data.id.present ? data.id.value : this.id,
      routeId: data.routeId.present ? data.routeId.value : this.routeId,
      attemptId: data.attemptId.present ? data.attemptId.value : this.attemptId,
      lat: data.lat.present ? data.lat.value : this.lat,
      lon: data.lon.present ? data.lon.value : this.lon,
      accuracyM: data.accuracyM.present ? data.accuracyM.value : this.accuracyM,
      gpsTimestamp: data.gpsTimestamp.present
          ? data.gpsTimestamp.value
          : this.gpsTimestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadingRow(')
          ..write('id: $id, ')
          ..write('routeId: $routeId, ')
          ..write('attemptId: $attemptId, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('accuracyM: $accuracyM, ')
          ..write('gpsTimestamp: $gpsTimestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, routeId, attemptId, lat, lon, accuracyM, gpsTimestamp);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadingRow &&
          other.id == this.id &&
          other.routeId == this.routeId &&
          other.attemptId == this.attemptId &&
          other.lat == this.lat &&
          other.lon == this.lon &&
          other.accuracyM == this.accuracyM &&
          other.gpsTimestamp == this.gpsTimestamp);
}

class ReadingsCompanion extends UpdateCompanion<ReadingRow> {
  final Value<String> id;
  final Value<String> routeId;
  final Value<String> attemptId;
  final Value<double> lat;
  final Value<double> lon;
  final Value<double> accuracyM;
  final Value<DateTime> gpsTimestamp;
  final Value<int> rowid;
  const ReadingsCompanion({
    this.id = const Value.absent(),
    this.routeId = const Value.absent(),
    this.attemptId = const Value.absent(),
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
    this.accuracyM = const Value.absent(),
    this.gpsTimestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReadingsCompanion.insert({
    required String id,
    required String routeId,
    required String attemptId,
    required double lat,
    required double lon,
    required double accuracyM,
    required DateTime gpsTimestamp,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       routeId = Value(routeId),
       attemptId = Value(attemptId),
       lat = Value(lat),
       lon = Value(lon),
       accuracyM = Value(accuracyM),
       gpsTimestamp = Value(gpsTimestamp);
  static Insertable<ReadingRow> custom({
    Expression<String>? id,
    Expression<String>? routeId,
    Expression<String>? attemptId,
    Expression<double>? lat,
    Expression<double>? lon,
    Expression<double>? accuracyM,
    Expression<DateTime>? gpsTimestamp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routeId != null) 'route_id': routeId,
      if (attemptId != null) 'attempt_id': attemptId,
      if (lat != null) 'lat': lat,
      if (lon != null) 'lon': lon,
      if (accuracyM != null) 'accuracy_m': accuracyM,
      if (gpsTimestamp != null) 'gps_timestamp': gpsTimestamp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReadingsCompanion copyWith({
    Value<String>? id,
    Value<String>? routeId,
    Value<String>? attemptId,
    Value<double>? lat,
    Value<double>? lon,
    Value<double>? accuracyM,
    Value<DateTime>? gpsTimestamp,
    Value<int>? rowid,
  }) {
    return ReadingsCompanion(
      id: id ?? this.id,
      routeId: routeId ?? this.routeId,
      attemptId: attemptId ?? this.attemptId,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      accuracyM: accuracyM ?? this.accuracyM,
      gpsTimestamp: gpsTimestamp ?? this.gpsTimestamp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (routeId.present) {
      map['route_id'] = Variable<String>(routeId.value);
    }
    if (attemptId.present) {
      map['attempt_id'] = Variable<String>(attemptId.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lon.present) {
      map['lon'] = Variable<double>(lon.value);
    }
    if (accuracyM.present) {
      map['accuracy_m'] = Variable<double>(accuracyM.value);
    }
    if (gpsTimestamp.present) {
      map['gps_timestamp'] = Variable<DateTime>(gpsTimestamp.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadingsCompanion(')
          ..write('id: $id, ')
          ..write('routeId: $routeId, ')
          ..write('attemptId: $attemptId, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('accuracyM: $accuracyM, ')
          ..write('gpsTimestamp: $gpsTimestamp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhotosTable extends Photos with TableInfo<$PhotosTable, PhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expeditionIdMeta = const VerificationMeta(
    'expeditionId',
  );
  @override
  late final GeneratedColumn<String> expeditionId = GeneratedColumn<String>(
    'expedition_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES expeditions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _routeIdMeta = const VerificationMeta(
    'routeId',
  );
  @override
  late final GeneratedColumn<String> routeId = GeneratedColumn<String>(
    'route_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routes (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    expeditionId,
    routeId,
    filePath,
    takenAt,
    caption,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('expedition_id')) {
      context.handle(
        _expeditionIdMeta,
        expeditionId.isAcceptableOrUnknown(
          data['expedition_id']!,
          _expeditionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expeditionIdMeta);
    }
    if (data.containsKey('route_id')) {
      context.handle(
        _routeIdMeta,
        routeId.isAcceptableOrUnknown(data['route_id']!, _routeIdMeta),
      );
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      expeditionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expedition_id'],
      )!,
      routeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route_id'],
      ),
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      ),
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      ),
    );
  }

  @override
  $PhotosTable createAlias(String alias) {
    return $PhotosTable(attachedDatabase, alias);
  }
}

class PhotoRow extends DataClass implements Insertable<PhotoRow> {
  /// Client-generated UUID, supplied by the caller.
  final String id;

  /// Deleting the expedition deletes its photos.
  final String expeditionId;

  /// Null means an expedition-level photo. Deleting the route keeps the photo
  /// and clears this column, so the photo moves up to the expedition.
  final String? routeId;

  /// Path relative to the app's photo folder, not an absolute path, so it
  /// survives a restore or a changed storage location.
  final String filePath;

  /// Stored as UTC ISO-8601 text (see `build.yaml`).
  final DateTime? takenAt;

  /// Unused in v1.
  final String? caption;
  const PhotoRow({
    required this.id,
    required this.expeditionId,
    this.routeId,
    required this.filePath,
    this.takenAt,
    this.caption,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['expedition_id'] = Variable<String>(expeditionId);
    if (!nullToAbsent || routeId != null) {
      map['route_id'] = Variable<String>(routeId);
    }
    map['file_path'] = Variable<String>(filePath);
    if (!nullToAbsent || takenAt != null) {
      map['taken_at'] = Variable<DateTime>(takenAt);
    }
    if (!nullToAbsent || caption != null) {
      map['caption'] = Variable<String>(caption);
    }
    return map;
  }

  PhotosCompanion toCompanion(bool nullToAbsent) {
    return PhotosCompanion(
      id: Value(id),
      expeditionId: Value(expeditionId),
      routeId: routeId == null && nullToAbsent
          ? const Value.absent()
          : Value(routeId),
      filePath: Value(filePath),
      takenAt: takenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(takenAt),
      caption: caption == null && nullToAbsent
          ? const Value.absent()
          : Value(caption),
    );
  }

  factory PhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhotoRow(
      id: serializer.fromJson<String>(json['id']),
      expeditionId: serializer.fromJson<String>(json['expeditionId']),
      routeId: serializer.fromJson<String?>(json['routeId']),
      filePath: serializer.fromJson<String>(json['filePath']),
      takenAt: serializer.fromJson<DateTime?>(json['takenAt']),
      caption: serializer.fromJson<String?>(json['caption']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'expeditionId': serializer.toJson<String>(expeditionId),
      'routeId': serializer.toJson<String?>(routeId),
      'filePath': serializer.toJson<String>(filePath),
      'takenAt': serializer.toJson<DateTime?>(takenAt),
      'caption': serializer.toJson<String?>(caption),
    };
  }

  PhotoRow copyWith({
    String? id,
    String? expeditionId,
    Value<String?> routeId = const Value.absent(),
    String? filePath,
    Value<DateTime?> takenAt = const Value.absent(),
    Value<String?> caption = const Value.absent(),
  }) => PhotoRow(
    id: id ?? this.id,
    expeditionId: expeditionId ?? this.expeditionId,
    routeId: routeId.present ? routeId.value : this.routeId,
    filePath: filePath ?? this.filePath,
    takenAt: takenAt.present ? takenAt.value : this.takenAt,
    caption: caption.present ? caption.value : this.caption,
  );
  PhotoRow copyWithCompanion(PhotosCompanion data) {
    return PhotoRow(
      id: data.id.present ? data.id.value : this.id,
      expeditionId: data.expeditionId.present
          ? data.expeditionId.value
          : this.expeditionId,
      routeId: data.routeId.present ? data.routeId.value : this.routeId,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      caption: data.caption.present ? data.caption.value : this.caption,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhotoRow(')
          ..write('id: $id, ')
          ..write('expeditionId: $expeditionId, ')
          ..write('routeId: $routeId, ')
          ..write('filePath: $filePath, ')
          ..write('takenAt: $takenAt, ')
          ..write('caption: $caption')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, expeditionId, routeId, filePath, takenAt, caption);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhotoRow &&
          other.id == this.id &&
          other.expeditionId == this.expeditionId &&
          other.routeId == this.routeId &&
          other.filePath == this.filePath &&
          other.takenAt == this.takenAt &&
          other.caption == this.caption);
}

class PhotosCompanion extends UpdateCompanion<PhotoRow> {
  final Value<String> id;
  final Value<String> expeditionId;
  final Value<String?> routeId;
  final Value<String> filePath;
  final Value<DateTime?> takenAt;
  final Value<String?> caption;
  final Value<int> rowid;
  const PhotosCompanion({
    this.id = const Value.absent(),
    this.expeditionId = const Value.absent(),
    this.routeId = const Value.absent(),
    this.filePath = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.caption = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhotosCompanion.insert({
    required String id,
    required String expeditionId,
    this.routeId = const Value.absent(),
    required String filePath,
    this.takenAt = const Value.absent(),
    this.caption = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       expeditionId = Value(expeditionId),
       filePath = Value(filePath);
  static Insertable<PhotoRow> custom({
    Expression<String>? id,
    Expression<String>? expeditionId,
    Expression<String>? routeId,
    Expression<String>? filePath,
    Expression<DateTime>? takenAt,
    Expression<String>? caption,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (expeditionId != null) 'expedition_id': expeditionId,
      if (routeId != null) 'route_id': routeId,
      if (filePath != null) 'file_path': filePath,
      if (takenAt != null) 'taken_at': takenAt,
      if (caption != null) 'caption': caption,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhotosCompanion copyWith({
    Value<String>? id,
    Value<String>? expeditionId,
    Value<String?>? routeId,
    Value<String>? filePath,
    Value<DateTime?>? takenAt,
    Value<String?>? caption,
    Value<int>? rowid,
  }) {
    return PhotosCompanion(
      id: id ?? this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      routeId: routeId ?? this.routeId,
      filePath: filePath ?? this.filePath,
      takenAt: takenAt ?? this.takenAt,
      caption: caption ?? this.caption,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (expeditionId.present) {
      map['expedition_id'] = Variable<String>(expeditionId.value);
    }
    if (routeId.present) {
      map['route_id'] = Variable<String>(routeId.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotosCompanion(')
          ..write('id: $id, ')
          ..write('expeditionId: $expeditionId, ')
          ..write('routeId: $routeId, ')
          ..write('filePath: $filePath, ')
          ..write('takenAt: $takenAt, ')
          ..write('caption: $caption, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ExpeditionsTable expeditions = $ExpeditionsTable(this);
  late final $RoutesTable routes = $RoutesTable(this);
  late final $ReadingsTable readings = $ReadingsTable(this);
  late final $PhotosTable photos = $PhotosTable(this);
  late final Index routesExpeditionId = Index(
    'routes_expedition_id',
    'CREATE INDEX routes_expedition_id ON routes (expedition_id)',
  );
  late final Index readingsRouteId = Index(
    'readings_route_id',
    'CREATE INDEX readings_route_id ON readings (route_id)',
  );
  late final Index photosExpeditionId = Index(
    'photos_expedition_id',
    'CREATE INDEX photos_expedition_id ON photos (expedition_id)',
  );
  late final Index photosRouteId = Index(
    'photos_route_id',
    'CREATE INDEX photos_route_id ON photos (route_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    expeditions,
    routes,
    readings,
    photos,
    routesExpeditionId,
    readingsRouteId,
    photosExpeditionId,
    photosRouteId,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'expeditions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('readings', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'expeditions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('photos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('photos', kind: UpdateKind.update)],
    ),
  ]);
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$ExpeditionsTableCreateCompanionBuilder =
    ExpeditionsCompanion Function({
      required String id,
      required String name,
      Value<String?> coverPhotoId,
      Value<String?> notes,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ExpeditionsTableUpdateCompanionBuilder =
    ExpeditionsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> coverPhotoId,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ExpeditionsTableReferences
    extends BaseReferences<_$AppDatabase, $ExpeditionsTable, ExpeditionRow> {
  $$ExpeditionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RoutesTable, List<RouteRow>> _routesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.routes,
    aliasName: 'expeditions__id__routes__expedition_id',
  );

  $$RoutesTableProcessedTableManager get routesRefs {
    final manager = $$RoutesTableTableManager(
      $_db,
      $_db.routes,
    ).filter((f) => f.expeditionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_routesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PhotosTable, List<PhotoRow>> _photosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.photos,
    aliasName: 'expeditions__id__photos__expedition_id',
  );

  $$PhotosTableProcessedTableManager get photosRefs {
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.expeditionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExpeditionsTableFilterComposer
    extends Composer<_$AppDatabase, $ExpeditionsTable> {
  $$ExpeditionsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverPhotoId => $composableBuilder(
    column: $table.coverPhotoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> routesRefs(
    Expression<bool> Function($$RoutesTableFilterComposer f) f,
  ) {
    final $$RoutesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.expeditionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableFilterComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> photosRefs(
    Expression<bool> Function($$PhotosTableFilterComposer f) f,
  ) {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.expeditionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExpeditionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpeditionsTable> {
  $$ExpeditionsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverPhotoId => $composableBuilder(
    column: $table.coverPhotoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExpeditionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpeditionsTable> {
  $$ExpeditionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get coverPhotoId => $composableBuilder(
    column: $table.coverPhotoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> routesRefs<T extends Object>(
    Expression<T> Function($$RoutesTableAnnotationComposer a) f,
  ) {
    final $$RoutesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.expeditionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableAnnotationComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> photosRefs<T extends Object>(
    Expression<T> Function($$PhotosTableAnnotationComposer a) f,
  ) {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.expeditionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExpeditionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpeditionsTable,
          ExpeditionRow,
          $$ExpeditionsTableFilterComposer,
          $$ExpeditionsTableOrderingComposer,
          $$ExpeditionsTableAnnotationComposer,
          $$ExpeditionsTableCreateCompanionBuilder,
          $$ExpeditionsTableUpdateCompanionBuilder,
          (ExpeditionRow, $$ExpeditionsTableReferences),
          ExpeditionRow,
          PrefetchHooks Function({bool routesRefs, bool photosRefs})
        > {
  $$ExpeditionsTableTableManager(_$AppDatabase db, $ExpeditionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpeditionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpeditionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpeditionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> coverPhotoId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpeditionsCompanion(
                id: id,
                name: name,
                coverPhotoId: coverPhotoId,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> coverPhotoId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ExpeditionsCompanion.insert(
                id: id,
                name: name,
                coverPhotoId: coverPhotoId,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExpeditionsTable, ExpeditionRow>(table),
                  $$ExpeditionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routesRefs = false, photosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (routesRefs) db.routes,
                if (photosRefs) db.photos,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (routesRefs)
                    await $_getPrefetchedDataByColumns<
                      ExpeditionRow,
                      $ExpeditionsTable,
                      RouteRow,
                      $RoutesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ExpeditionsTableReferences
                          ._routesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ExpeditionsTableReferences(
                            db,
                            table,
                            p0,
                          ).routesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'expedition_id',
                      typedResults: items,
                    ),
                  if (photosRefs)
                    await $_getPrefetchedDataByColumns<
                      ExpeditionRow,
                      $ExpeditionsTable,
                      PhotoRow,
                      $PhotosTable
                    >(
                      currentTable: table,
                      referencedTable: $$ExpeditionsTableReferences
                          ._photosRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ExpeditionsTableReferences(
                            db,
                            table,
                            p0,
                          ).photosRefs,
                      currentColumn: 'id',
                      referencedColumn: 'expedition_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ExpeditionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpeditionsTable,
      ExpeditionRow,
      $$ExpeditionsTableFilterComposer,
      $$ExpeditionsTableOrderingComposer,
      $$ExpeditionsTableAnnotationComposer,
      $$ExpeditionsTableCreateCompanionBuilder,
      $$ExpeditionsTableUpdateCompanionBuilder,
      (ExpeditionRow, $$ExpeditionsTableReferences),
      ExpeditionRow,
      PrefetchHooks Function({bool routesRefs, bool photosRefs})
    >;
typedef $$RoutesTableCreateCompanionBuilder = RoutesCompanion Function({
  required String id,
  required String expeditionId,
  required int peakOsmId,
  required String peakName,
  required double peakLat,
  required double peakLon,
  Value<double?> peakElevation,
  required RouteState state,
  required DateTime createdAt,
  Value<DateTime?> startedAt,
  Value<double?> startLat,
  Value<double?> startLon,
  Value<double?> startAccuracyM,
  Value<DateTime?> climbedAt,
  Value<int?> durationS,
  required RouteSource source,
  Value<double?> toleranceM,
  Value<double?> estimatedLat,
  Value<double?> estimatedLon,
  Value<double?> distanceM,
  Value<EstimationMethod?> estimationMethod,
  Value<String?> coverPhotoId,
  Value<String?> notes,
  Value<int> rowid,
});
typedef $$RoutesTableUpdateCompanionBuilder = RoutesCompanion Function({
  Value<String> id,
  Value<String> expeditionId,
  Value<int> peakOsmId,
  Value<String> peakName,
  Value<double> peakLat,
  Value<double> peakLon,
  Value<double?> peakElevation,
  Value<RouteState> state,
  Value<DateTime> createdAt,
  Value<DateTime?> startedAt,
  Value<double?> startLat,
  Value<double?> startLon,
  Value<double?> startAccuracyM,
  Value<DateTime?> climbedAt,
  Value<int?> durationS,
  Value<RouteSource> source,
  Value<double?> toleranceM,
  Value<double?> estimatedLat,
  Value<double?> estimatedLon,
  Value<double?> distanceM,
  Value<EstimationMethod?> estimationMethod,
  Value<String?> coverPhotoId,
  Value<String?> notes,
  Value<int> rowid,
});

final class $$RoutesTableReferences
    extends BaseReferences<_$AppDatabase, $RoutesTable, RouteRow> {
  $$RoutesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExpeditionsTable _expeditionIdTable(_$AppDatabase db) =>
      db.expeditions.createAlias('routes__expedition_id__expeditions__id');

  $$ExpeditionsTableProcessedTableManager get expeditionId {
    final $_column = $_itemColumn<String>('expedition_id')!;

    final manager = $$ExpeditionsTableTableManager(
      $_db,
      $_db.expeditions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_expeditionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ReadingsTable, List<ReadingRow>>
  _readingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.readings,
    aliasName: 'routes__id__readings__route_id',
  );

  $$ReadingsTableProcessedTableManager get readingsRefs {
    final manager = $$ReadingsTableTableManager(
      $_db,
      $_db.readings,
    ).filter((f) => f.routeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_readingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PhotosTable, List<PhotoRow>> _photosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.photos,
    aliasName: 'routes__id__photos__route_id',
  );

  $$PhotosTableProcessedTableManager get photosRefs {
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.routeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoutesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutesTable> {
  $$RoutesTableFilterComposer({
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

  ColumnFilters<int> get peakOsmId => $composableBuilder(
    column: $table.peakOsmId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peakName => $composableBuilder(
    column: $table.peakName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peakLat => $composableBuilder(
    column: $table.peakLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peakLon => $composableBuilder(
    column: $table.peakLon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peakElevation => $composableBuilder(
    column: $table.peakElevation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<RouteState, RouteState, String> get state =>
      $composableBuilder(
        column: $table.state,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startLat => $composableBuilder(
    column: $table.startLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startLon => $composableBuilder(
    column: $table.startLon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startAccuracyM => $composableBuilder(
    column: $table.startAccuracyM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get climbedAt => $composableBuilder(
    column: $table.climbedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationS => $composableBuilder(
    column: $table.durationS,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<RouteSource, RouteSource, String> get source =>
      $composableBuilder(
        column: $table.source,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get toleranceM => $composableBuilder(
    column: $table.toleranceM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get estimatedLat => $composableBuilder(
    column: $table.estimatedLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get estimatedLon => $composableBuilder(
    column: $table.estimatedLon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EstimationMethod?, EstimationMethod, String>
  get estimationMethod => $composableBuilder(
    column: $table.estimationMethod,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get coverPhotoId => $composableBuilder(
    column: $table.coverPhotoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$ExpeditionsTableFilterComposer get expeditionId {
    final $$ExpeditionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.expeditionId,
      referencedTable: $db.expeditions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpeditionsTableFilterComposer(
            $db: $db,
            $table: $db.expeditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> readingsRefs(
    Expression<bool> Function($$ReadingsTableFilterComposer f) f,
  ) {
    final $$ReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.readings,
      getReferencedColumn: (t) => t.routeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReadingsTableFilterComposer(
            $db: $db,
            $table: $db.readings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> photosRefs(
    Expression<bool> Function($$PhotosTableFilterComposer f) f,
  ) {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.routeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutesTable> {
  $$RoutesTableOrderingComposer({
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

  ColumnOrderings<int> get peakOsmId => $composableBuilder(
    column: $table.peakOsmId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peakName => $composableBuilder(
    column: $table.peakName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peakLat => $composableBuilder(
    column: $table.peakLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peakLon => $composableBuilder(
    column: $table.peakLon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peakElevation => $composableBuilder(
    column: $table.peakElevation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startLat => $composableBuilder(
    column: $table.startLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startLon => $composableBuilder(
    column: $table.startLon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startAccuracyM => $composableBuilder(
    column: $table.startAccuracyM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get climbedAt => $composableBuilder(
    column: $table.climbedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationS => $composableBuilder(
    column: $table.durationS,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get toleranceM => $composableBuilder(
    column: $table.toleranceM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get estimatedLat => $composableBuilder(
    column: $table.estimatedLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get estimatedLon => $composableBuilder(
    column: $table.estimatedLon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estimationMethod => $composableBuilder(
    column: $table.estimationMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverPhotoId => $composableBuilder(
    column: $table.coverPhotoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExpeditionsTableOrderingComposer get expeditionId {
    final $$ExpeditionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.expeditionId,
      referencedTable: $db.expeditions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpeditionsTableOrderingComposer(
            $db: $db,
            $table: $db.expeditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutesTable> {
  $$RoutesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get peakOsmId =>
      $composableBuilder(column: $table.peakOsmId, builder: (column) => column);

  GeneratedColumn<String> get peakName =>
      $composableBuilder(column: $table.peakName, builder: (column) => column);

  GeneratedColumn<double> get peakLat =>
      $composableBuilder(column: $table.peakLat, builder: (column) => column);

  GeneratedColumn<double> get peakLon =>
      $composableBuilder(column: $table.peakLon, builder: (column) => column);

  GeneratedColumn<double> get peakElevation => $composableBuilder(
    column: $table.peakElevation,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<RouteState, String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<double> get startLat =>
      $composableBuilder(column: $table.startLat, builder: (column) => column);

  GeneratedColumn<double> get startLon =>
      $composableBuilder(column: $table.startLon, builder: (column) => column);

  GeneratedColumn<double> get startAccuracyM => $composableBuilder(
    column: $table.startAccuracyM,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get climbedAt =>
      $composableBuilder(column: $table.climbedAt, builder: (column) => column);

  GeneratedColumn<int> get durationS =>
      $composableBuilder(column: $table.durationS, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RouteSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<double> get toleranceM => $composableBuilder(
    column: $table.toleranceM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get estimatedLat => $composableBuilder(
    column: $table.estimatedLat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get estimatedLon => $composableBuilder(
    column: $table.estimatedLon,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceM =>
      $composableBuilder(column: $table.distanceM, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EstimationMethod?, String>
  get estimationMethod => $composableBuilder(
    column: $table.estimationMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coverPhotoId => $composableBuilder(
    column: $table.coverPhotoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$ExpeditionsTableAnnotationComposer get expeditionId {
    final $$ExpeditionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.expeditionId,
      referencedTable: $db.expeditions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpeditionsTableAnnotationComposer(
            $db: $db,
            $table: $db.expeditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> readingsRefs<T extends Object>(
    Expression<T> Function($$ReadingsTableAnnotationComposer a) f,
  ) {
    final $$ReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.readings,
      getReferencedColumn: (t) => t.routeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.readings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> photosRefs<T extends Object>(
    Expression<T> Function($$PhotosTableAnnotationComposer a) f,
  ) {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.routeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutesTable,
          RouteRow,
          $$RoutesTableFilterComposer,
          $$RoutesTableOrderingComposer,
          $$RoutesTableAnnotationComposer,
          $$RoutesTableCreateCompanionBuilder,
          $$RoutesTableUpdateCompanionBuilder,
          (RouteRow, $$RoutesTableReferences),
          RouteRow,
          PrefetchHooks Function({
            bool expeditionId,
            bool readingsRefs,
            bool photosRefs,
          })
        > {
  $$RoutesTableTableManager(_$AppDatabase db, $RoutesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> expeditionId = const Value.absent(),
                Value<int> peakOsmId = const Value.absent(),
                Value<String> peakName = const Value.absent(),
                Value<double> peakLat = const Value.absent(),
                Value<double> peakLon = const Value.absent(),
                Value<double?> peakElevation = const Value.absent(),
                Value<RouteState> state = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<double?> startLat = const Value.absent(),
                Value<double?> startLon = const Value.absent(),
                Value<double?> startAccuracyM = const Value.absent(),
                Value<DateTime?> climbedAt = const Value.absent(),
                Value<int?> durationS = const Value.absent(),
                Value<RouteSource> source = const Value.absent(),
                Value<double?> toleranceM = const Value.absent(),
                Value<double?> estimatedLat = const Value.absent(),
                Value<double?> estimatedLon = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<EstimationMethod?> estimationMethod =
                    const Value.absent(),
                Value<String?> coverPhotoId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutesCompanion(
                id: id,
                expeditionId: expeditionId,
                peakOsmId: peakOsmId,
                peakName: peakName,
                peakLat: peakLat,
                peakLon: peakLon,
                peakElevation: peakElevation,
                state: state,
                createdAt: createdAt,
                startedAt: startedAt,
                startLat: startLat,
                startLon: startLon,
                startAccuracyM: startAccuracyM,
                climbedAt: climbedAt,
                durationS: durationS,
                source: source,
                toleranceM: toleranceM,
                estimatedLat: estimatedLat,
                estimatedLon: estimatedLon,
                distanceM: distanceM,
                estimationMethod: estimationMethod,
                coverPhotoId: coverPhotoId,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String expeditionId,
                required int peakOsmId,
                required String peakName,
                required double peakLat,
                required double peakLon,
                Value<double?> peakElevation = const Value.absent(),
                required RouteState state,
                required DateTime createdAt,
                Value<DateTime?> startedAt = const Value.absent(),
                Value<double?> startLat = const Value.absent(),
                Value<double?> startLon = const Value.absent(),
                Value<double?> startAccuracyM = const Value.absent(),
                Value<DateTime?> climbedAt = const Value.absent(),
                Value<int?> durationS = const Value.absent(),
                required RouteSource source,
                Value<double?> toleranceM = const Value.absent(),
                Value<double?> estimatedLat = const Value.absent(),
                Value<double?> estimatedLon = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<EstimationMethod?> estimationMethod =
                    const Value.absent(),
                Value<String?> coverPhotoId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutesCompanion.insert(
                id: id,
                expeditionId: expeditionId,
                peakOsmId: peakOsmId,
                peakName: peakName,
                peakLat: peakLat,
                peakLon: peakLon,
                peakElevation: peakElevation,
                state: state,
                createdAt: createdAt,
                startedAt: startedAt,
                startLat: startLat,
                startLon: startLon,
                startAccuracyM: startAccuracyM,
                climbedAt: climbedAt,
                durationS: durationS,
                source: source,
                toleranceM: toleranceM,
                estimatedLat: estimatedLat,
                estimatedLon: estimatedLon,
                distanceM: distanceM,
                estimationMethod: estimationMethod,
                coverPhotoId: coverPhotoId,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoutesTable, RouteRow>(table),
                  $$RoutesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                expeditionId = false,
                readingsRefs = false,
                photosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (readingsRefs) db.readings,
                    if (photosRefs) db.photos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (expeditionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.expeditionId,
                            referencedTable: $$RoutesTableReferences
                                ._expeditionIdTable(db),
                            referencedColumn: $$RoutesTableReferences
                                ._expeditionIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (readingsRefs)
                        await $_getPrefetchedDataByColumns<
                          RouteRow,
                          $RoutesTable,
                          ReadingRow,
                          $ReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoutesTableReferences
                              ._readingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoutesTableReferences(
                                db,
                                table,
                                p0,
                              ).readingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'route_id',
                          typedResults: items,
                        ),
                      if (photosRefs)
                        await $_getPrefetchedDataByColumns<
                          RouteRow,
                          $RoutesTable,
                          PhotoRow,
                          $PhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoutesTableReferences
                              ._photosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoutesTableReferences(db, table, p0).photosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'route_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RoutesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutesTable,
      RouteRow,
      $$RoutesTableFilterComposer,
      $$RoutesTableOrderingComposer,
      $$RoutesTableAnnotationComposer,
      $$RoutesTableCreateCompanionBuilder,
      $$RoutesTableUpdateCompanionBuilder,
      (RouteRow, $$RoutesTableReferences),
      RouteRow,
      PrefetchHooks Function({
        bool expeditionId,
        bool readingsRefs,
        bool photosRefs,
      })
    >;
typedef $$ReadingsTableCreateCompanionBuilder = ReadingsCompanion Function({
  required String id,
  required String routeId,
  required String attemptId,
  required double lat,
  required double lon,
  required double accuracyM,
  required DateTime gpsTimestamp,
  Value<int> rowid,
});
typedef $$ReadingsTableUpdateCompanionBuilder = ReadingsCompanion Function({
  Value<String> id,
  Value<String> routeId,
  Value<String> attemptId,
  Value<double> lat,
  Value<double> lon,
  Value<double> accuracyM,
  Value<DateTime> gpsTimestamp,
  Value<int> rowid,
});

final class $$ReadingsTableReferences
    extends BaseReferences<_$AppDatabase, $ReadingsTable, ReadingRow> {
  $$ReadingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoutesTable _routeIdTable(_$AppDatabase db) =>
      db.routes.createAlias('readings__route_id__routes__id');

  $$RoutesTableProcessedTableManager get routeId {
    final $_column = $_itemColumn<String>('route_id')!;

    final manager = $$RoutesTableTableManager(
      $_db,
      $_db.routes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $ReadingsTable> {
  $$ReadingsTableFilterComposer({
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

  ColumnFilters<String> get attemptId => $composableBuilder(
    column: $table.attemptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracyM => $composableBuilder(
    column: $table.accuracyM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get gpsTimestamp => $composableBuilder(
    column: $table.gpsTimestamp,
    builder: (column) => ColumnFilters(column),
  );

  $$RoutesTableFilterComposer get routeId {
    final $$RoutesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routeId,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableFilterComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReadingsTable> {
  $$ReadingsTableOrderingComposer({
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

  ColumnOrderings<String> get attemptId => $composableBuilder(
    column: $table.attemptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracyM => $composableBuilder(
    column: $table.accuracyM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get gpsTimestamp => $composableBuilder(
    column: $table.gpsTimestamp,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoutesTableOrderingComposer get routeId {
    final $$RoutesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routeId,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableOrderingComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReadingsTable> {
  $$ReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get attemptId =>
      $composableBuilder(column: $table.attemptId, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lon =>
      $composableBuilder(column: $table.lon, builder: (column) => column);

  GeneratedColumn<double> get accuracyM =>
      $composableBuilder(column: $table.accuracyM, builder: (column) => column);

  GeneratedColumn<DateTime> get gpsTimestamp => $composableBuilder(
    column: $table.gpsTimestamp,
    builder: (column) => column,
  );

  $$RoutesTableAnnotationComposer get routeId {
    final $$RoutesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routeId,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableAnnotationComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReadingsTable,
          ReadingRow,
          $$ReadingsTableFilterComposer,
          $$ReadingsTableOrderingComposer,
          $$ReadingsTableAnnotationComposer,
          $$ReadingsTableCreateCompanionBuilder,
          $$ReadingsTableUpdateCompanionBuilder,
          (ReadingRow, $$ReadingsTableReferences),
          ReadingRow,
          PrefetchHooks Function({bool routeId})
        > {
  $$ReadingsTableTableManager(_$AppDatabase db, $ReadingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> routeId = const Value.absent(),
                Value<String> attemptId = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lon = const Value.absent(),
                Value<double> accuracyM = const Value.absent(),
                Value<DateTime> gpsTimestamp = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadingsCompanion(
                id: id,
                routeId: routeId,
                attemptId: attemptId,
                lat: lat,
                lon: lon,
                accuracyM: accuracyM,
                gpsTimestamp: gpsTimestamp,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String routeId,
                required String attemptId,
                required double lat,
                required double lon,
                required double accuracyM,
                required DateTime gpsTimestamp,
                Value<int> rowid = const Value.absent(),
              }) => ReadingsCompanion.insert(
                id: id,
                routeId: routeId,
                attemptId: attemptId,
                lat: lat,
                lon: lon,
                accuracyM: accuracyM,
                gpsTimestamp: gpsTimestamp,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReadingsTable, ReadingRow>(table),
                  $$ReadingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (routeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.routeId,
                        referencedTable: $$ReadingsTableReferences
                            ._routeIdTable(db),
                        referencedColumn: $$ReadingsTableReferences
                            ._routeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReadingsTable,
      ReadingRow,
      $$ReadingsTableFilterComposer,
      $$ReadingsTableOrderingComposer,
      $$ReadingsTableAnnotationComposer,
      $$ReadingsTableCreateCompanionBuilder,
      $$ReadingsTableUpdateCompanionBuilder,
      (ReadingRow, $$ReadingsTableReferences),
      ReadingRow,
      PrefetchHooks Function({bool routeId})
    >;
typedef $$PhotosTableCreateCompanionBuilder = PhotosCompanion Function({
  required String id,
  required String expeditionId,
  Value<String?> routeId,
  required String filePath,
  Value<DateTime?> takenAt,
  Value<String?> caption,
  Value<int> rowid,
});
typedef $$PhotosTableUpdateCompanionBuilder = PhotosCompanion Function({
  Value<String> id,
  Value<String> expeditionId,
  Value<String?> routeId,
  Value<String> filePath,
  Value<DateTime?> takenAt,
  Value<String?> caption,
  Value<int> rowid,
});

final class $$PhotosTableReferences
    extends BaseReferences<_$AppDatabase, $PhotosTable, PhotoRow> {
  $$PhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExpeditionsTable _expeditionIdTable(_$AppDatabase db) =>
      db.expeditions.createAlias('photos__expedition_id__expeditions__id');

  $$ExpeditionsTableProcessedTableManager get expeditionId {
    final $_column = $_itemColumn<String>('expedition_id')!;

    final manager = $$ExpeditionsTableTableManager(
      $_db,
      $_db.expeditions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_expeditionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RoutesTable _routeIdTable(_$AppDatabase db) =>
      db.routes.createAlias('photos__route_id__routes__id');

  $$RoutesTableProcessedTableManager? get routeId {
    final $_column = $_itemColumn<String>('route_id');
    if ($_column == null) return null;
    final manager = $$RoutesTableTableManager(
      $_db,
      $_db.routes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PhotosTableFilterComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableFilterComposer({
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

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  $$ExpeditionsTableFilterComposer get expeditionId {
    final $$ExpeditionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.expeditionId,
      referencedTable: $db.expeditions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpeditionsTableFilterComposer(
            $db: $db,
            $table: $db.expeditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutesTableFilterComposer get routeId {
    final $$RoutesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routeId,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableFilterComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableOrderingComposer({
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

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExpeditionsTableOrderingComposer get expeditionId {
    final $$ExpeditionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.expeditionId,
      referencedTable: $db.expeditions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpeditionsTableOrderingComposer(
            $db: $db,
            $table: $db.expeditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutesTableOrderingComposer get routeId {
    final $$RoutesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routeId,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableOrderingComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  $$ExpeditionsTableAnnotationComposer get expeditionId {
    final $$ExpeditionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.expeditionId,
      referencedTable: $db.expeditions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpeditionsTableAnnotationComposer(
            $db: $db,
            $table: $db.expeditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutesTableAnnotationComposer get routeId {
    final $$RoutesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routeId,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableAnnotationComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhotosTable,
          PhotoRow,
          $$PhotosTableFilterComposer,
          $$PhotosTableOrderingComposer,
          $$PhotosTableAnnotationComposer,
          $$PhotosTableCreateCompanionBuilder,
          $$PhotosTableUpdateCompanionBuilder,
          (PhotoRow, $$PhotosTableReferences),
          PhotoRow,
          PrefetchHooks Function({bool expeditionId, bool routeId})
        > {
  $$PhotosTableTableManager(_$AppDatabase db, $PhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> expeditionId = const Value.absent(),
                Value<String?> routeId = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<DateTime?> takenAt = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion(
                id: id,
                expeditionId: expeditionId,
                routeId: routeId,
                filePath: filePath,
                takenAt: takenAt,
                caption: caption,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String expeditionId,
                Value<String?> routeId = const Value.absent(),
                required String filePath,
                Value<DateTime?> takenAt = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion.insert(
                id: id,
                expeditionId: expeditionId,
                routeId: routeId,
                filePath: filePath,
                takenAt: takenAt,
                caption: caption,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhotosTable, PhotoRow>(table),
                  $$PhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({expeditionId = false, routeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (expeditionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.expeditionId,
                        referencedTable: $$PhotosTableReferences
                            ._expeditionIdTable(db),
                        referencedColumn: $$PhotosTableReferences
                            ._expeditionIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (routeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.routeId,
                        referencedTable: $$PhotosTableReferences._routeIdTable(
                          db,
                        ),
                        referencedColumn: $$PhotosTableReferences
                            ._routeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhotosTable,
      PhotoRow,
      $$PhotosTableFilterComposer,
      $$PhotosTableOrderingComposer,
      $$PhotosTableAnnotationComposer,
      $$PhotosTableCreateCompanionBuilder,
      $$PhotosTableUpdateCompanionBuilder,
      (PhotoRow, $$PhotosTableReferences),
      PhotoRow,
      PrefetchHooks Function({bool expeditionId, bool routeId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ExpeditionsTableTableManager get expeditions =>
      $$ExpeditionsTableTableManager(_db, _db.expeditions);
  $$RoutesTableTableManager get routes =>
      $$RoutesTableTableManager(_db, _db.routes);
  $$ReadingsTableTableManager get readings =>
      $$ReadingsTableTableManager(_db, _db.readings);
  $$PhotosTableTableManager get photos =>
      $$PhotosTableTableManager(_db, _db.photos);
}
