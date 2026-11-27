// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city_database.dart';

// ignore_for_file: type=lint
class $CitiesTable extends Cities with TableInfo<$CitiesTable, CityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _asciiMeta = const VerificationMeta('ascii');
  @override
  late final GeneratedColumn<String> ascii = GeneratedColumn<String>(
    'ascii',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameTaMeta = const VerificationMeta('nameTa');
  @override
  late final GeneratedColumn<String> nameTa = GeneratedColumn<String>(
    'name_ta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _admin1Meta = const VerificationMeta('admin1');
  @override
  late final GeneratedColumn<String> admin1 = GeneratedColumn<String>(
    'admin1',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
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
  static const VerificationMeta _tzMeta = const VerificationMeta('tz');
  @override
  late final GeneratedColumn<String> tz = GeneratedColumn<String>(
    'tz',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _populationMeta = const VerificationMeta(
    'population',
  );
  @override
  late final GeneratedColumn<int> population = GeneratedColumn<int>(
    'population',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _altMeta = const VerificationMeta('alt');
  @override
  late final GeneratedColumn<String> alt = GeneratedColumn<String>(
    'alt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    ascii,
    nameTa,
    admin1,
    country,
    lat,
    lon,
    tz,
    population,
    alt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cities';
  @override
  VerificationContext validateIntegrity(
    Insertable<CityRow> instance, {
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
    if (data.containsKey('ascii')) {
      context.handle(
        _asciiMeta,
        ascii.isAcceptableOrUnknown(data['ascii']!, _asciiMeta),
      );
    } else if (isInserting) {
      context.missing(_asciiMeta);
    }
    if (data.containsKey('name_ta')) {
      context.handle(
        _nameTaMeta,
        nameTa.isAcceptableOrUnknown(data['name_ta']!, _nameTaMeta),
      );
    }
    if (data.containsKey('admin1')) {
      context.handle(
        _admin1Meta,
        admin1.isAcceptableOrUnknown(data['admin1']!, _admin1Meta),
      );
    }
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    } else if (isInserting) {
      context.missing(_countryMeta);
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
    if (data.containsKey('tz')) {
      context.handle(_tzMeta, tz.isAcceptableOrUnknown(data['tz']!, _tzMeta));
    } else if (isInserting) {
      context.missing(_tzMeta);
    }
    if (data.containsKey('population')) {
      context.handle(
        _populationMeta,
        population.isAcceptableOrUnknown(data['population']!, _populationMeta),
      );
    } else if (isInserting) {
      context.missing(_populationMeta);
    }
    if (data.containsKey('alt')) {
      context.handle(
        _altMeta,
        alt.isAcceptableOrUnknown(data['alt']!, _altMeta),
      );
    } else if (isInserting) {
      context.missing(_altMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CityRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      ascii: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ascii'],
      )!,
      nameTa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ta'],
      ),
      admin1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}admin1'],
      ),
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lon'],
      )!,
      tz: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tz'],
      )!,
      population: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}population'],
      )!,
      alt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alt'],
      )!,
    );
  }

  @override
  $CitiesTable createAlias(String alias) {
    return $CitiesTable(attachedDatabase, alias);
  }
}

class CityRow extends DataClass implements Insertable<CityRow> {
  final int id;
  final String name;
  final String ascii;
  final String? nameTa;
  final String? admin1;
  final String country;
  final double lat;
  final double lon;
  final String tz;
  final int population;
  final String alt;
  const CityRow({
    required this.id,
    required this.name,
    required this.ascii,
    this.nameTa,
    this.admin1,
    required this.country,
    required this.lat,
    required this.lon,
    required this.tz,
    required this.population,
    required this.alt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['ascii'] = Variable<String>(ascii);
    if (!nullToAbsent || nameTa != null) {
      map['name_ta'] = Variable<String>(nameTa);
    }
    if (!nullToAbsent || admin1 != null) {
      map['admin1'] = Variable<String>(admin1);
    }
    map['country'] = Variable<String>(country);
    map['lat'] = Variable<double>(lat);
    map['lon'] = Variable<double>(lon);
    map['tz'] = Variable<String>(tz);
    map['population'] = Variable<int>(population);
    map['alt'] = Variable<String>(alt);
    return map;
  }

  CitiesCompanion toCompanion(bool nullToAbsent) {
    return CitiesCompanion(
      id: Value(id),
      name: Value(name),
      ascii: Value(ascii),
      nameTa: nameTa == null && nullToAbsent
          ? const Value.absent()
          : Value(nameTa),
      admin1: admin1 == null && nullToAbsent
          ? const Value.absent()
          : Value(admin1),
      country: Value(country),
      lat: Value(lat),
      lon: Value(lon),
      tz: Value(tz),
      population: Value(population),
      alt: Value(alt),
    );
  }

  factory CityRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CityRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      ascii: serializer.fromJson<String>(json['ascii']),
      nameTa: serializer.fromJson<String?>(json['nameTa']),
      admin1: serializer.fromJson<String?>(json['admin1']),
      country: serializer.fromJson<String>(json['country']),
      lat: serializer.fromJson<double>(json['lat']),
      lon: serializer.fromJson<double>(json['lon']),
      tz: serializer.fromJson<String>(json['tz']),
      population: serializer.fromJson<int>(json['population']),
      alt: serializer.fromJson<String>(json['alt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'ascii': serializer.toJson<String>(ascii),
      'nameTa': serializer.toJson<String?>(nameTa),
      'admin1': serializer.toJson<String?>(admin1),
      'country': serializer.toJson<String>(country),
      'lat': serializer.toJson<double>(lat),
      'lon': serializer.toJson<double>(lon),
      'tz': serializer.toJson<String>(tz),
      'population': serializer.toJson<int>(population),
      'alt': serializer.toJson<String>(alt),
    };
  }

  CityRow copyWith({
    int? id,
    String? name,
    String? ascii,
    Value<String?> nameTa = const Value.absent(),
    Value<String?> admin1 = const Value.absent(),
    String? country,
    double? lat,
    double? lon,
    String? tz,
    int? population,
    String? alt,
  }) => CityRow(
    id: id ?? this.id,
    name: name ?? this.name,
    ascii: ascii ?? this.ascii,
    nameTa: nameTa.present ? nameTa.value : this.nameTa,
    admin1: admin1.present ? admin1.value : this.admin1,
    country: country ?? this.country,
    lat: lat ?? this.lat,
    lon: lon ?? this.lon,
    tz: tz ?? this.tz,
    population: population ?? this.population,
    alt: alt ?? this.alt,
  );
  CityRow copyWithCompanion(CitiesCompanion data) {
    return CityRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      ascii: data.ascii.present ? data.ascii.value : this.ascii,
      nameTa: data.nameTa.present ? data.nameTa.value : this.nameTa,
      admin1: data.admin1.present ? data.admin1.value : this.admin1,
      country: data.country.present ? data.country.value : this.country,
      lat: data.lat.present ? data.lat.value : this.lat,
      lon: data.lon.present ? data.lon.value : this.lon,
      tz: data.tz.present ? data.tz.value : this.tz,
      population: data.population.present
          ? data.population.value
          : this.population,
      alt: data.alt.present ? data.alt.value : this.alt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CityRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('ascii: $ascii, ')
          ..write('nameTa: $nameTa, ')
          ..write('admin1: $admin1, ')
          ..write('country: $country, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('tz: $tz, ')
          ..write('population: $population, ')
          ..write('alt: $alt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    ascii,
    nameTa,
    admin1,
    country,
    lat,
    lon,
    tz,
    population,
    alt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CityRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.ascii == this.ascii &&
          other.nameTa == this.nameTa &&
          other.admin1 == this.admin1 &&
          other.country == this.country &&
          other.lat == this.lat &&
          other.lon == this.lon &&
          other.tz == this.tz &&
          other.population == this.population &&
          other.alt == this.alt);
}

class CitiesCompanion extends UpdateCompanion<CityRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> ascii;
  final Value<String?> nameTa;
  final Value<String?> admin1;
  final Value<String> country;
  final Value<double> lat;
  final Value<double> lon;
  final Value<String> tz;
  final Value<int> population;
  final Value<String> alt;
  const CitiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.ascii = const Value.absent(),
    this.nameTa = const Value.absent(),
    this.admin1 = const Value.absent(),
    this.country = const Value.absent(),
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
    this.tz = const Value.absent(),
    this.population = const Value.absent(),
    this.alt = const Value.absent(),
  });
  CitiesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String ascii,
    this.nameTa = const Value.absent(),
    this.admin1 = const Value.absent(),
    required String country,
    required double lat,
    required double lon,
    required String tz,
    required int population,
    required String alt,
  }) : name = Value(name),
       ascii = Value(ascii),
       country = Value(country),
       lat = Value(lat),
       lon = Value(lon),
       tz = Value(tz),
       population = Value(population),
       alt = Value(alt);
  static Insertable<CityRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? ascii,
    Expression<String>? nameTa,
    Expression<String>? admin1,
    Expression<String>? country,
    Expression<double>? lat,
    Expression<double>? lon,
    Expression<String>? tz,
    Expression<int>? population,
    Expression<String>? alt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (ascii != null) 'ascii': ascii,
      if (nameTa != null) 'name_ta': nameTa,
      if (admin1 != null) 'admin1': admin1,
      if (country != null) 'country': country,
      if (lat != null) 'lat': lat,
      if (lon != null) 'lon': lon,
      if (tz != null) 'tz': tz,
      if (population != null) 'population': population,
      if (alt != null) 'alt': alt,
    });
  }

  CitiesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? ascii,
    Value<String?>? nameTa,
    Value<String?>? admin1,
    Value<String>? country,
    Value<double>? lat,
    Value<double>? lon,
    Value<String>? tz,
    Value<int>? population,
    Value<String>? alt,
  }) {
    return CitiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      ascii: ascii ?? this.ascii,
      nameTa: nameTa ?? this.nameTa,
      admin1: admin1 ?? this.admin1,
      country: country ?? this.country,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      tz: tz ?? this.tz,
      population: population ?? this.population,
      alt: alt ?? this.alt,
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
    if (ascii.present) {
      map['ascii'] = Variable<String>(ascii.value);
    }
    if (nameTa.present) {
      map['name_ta'] = Variable<String>(nameTa.value);
    }
    if (admin1.present) {
      map['admin1'] = Variable<String>(admin1.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lon.present) {
      map['lon'] = Variable<double>(lon.value);
    }
    if (tz.present) {
      map['tz'] = Variable<String>(tz.value);
    }
    if (population.present) {
      map['population'] = Variable<int>(population.value);
    }
    if (alt.present) {
      map['alt'] = Variable<String>(alt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CitiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('ascii: $ascii, ')
          ..write('nameTa: $nameTa, ')
          ..write('admin1: $admin1, ')
          ..write('country: $country, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('tz: $tz, ')
          ..write('population: $population, ')
          ..write('alt: $alt')
          ..write(')'))
        .toString();
  }
}

abstract class _$CityDatabase extends GeneratedDatabase {
  _$CityDatabase(QueryExecutor e) : super(e);
  $CityDatabaseManager get managers => $CityDatabaseManager(this);
  late final $CitiesTable cities = $CitiesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cities];
}

typedef $$CitiesTableCreateCompanionBuilder = CitiesCompanion Function({
  Value<int> id,
  required String name,
  required String ascii,
  Value<String?> nameTa,
  Value<String?> admin1,
  required String country,
  required double lat,
  required double lon,
  required String tz,
  required int population,
  required String alt,
});
typedef $$CitiesTableUpdateCompanionBuilder = CitiesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> ascii,
  Value<String?> nameTa,
  Value<String?> admin1,
  Value<String> country,
  Value<double> lat,
  Value<double> lon,
  Value<String> tz,
  Value<int> population,
  Value<String> alt,
});

class $$CitiesTableFilterComposer
    extends Composer<_$CityDatabase, $CitiesTable> {
  $$CitiesTableFilterComposer({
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

  ColumnFilters<String> get ascii => $composableBuilder(
    column: $table.ascii,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameTa => $composableBuilder(
    column: $table.nameTa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get admin1 => $composableBuilder(
    column: $table.admin1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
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

  ColumnFilters<String> get tz => $composableBuilder(
    column: $table.tz,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get population => $composableBuilder(
    column: $table.population,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alt => $composableBuilder(
    column: $table.alt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CitiesTableOrderingComposer
    extends Composer<_$CityDatabase, $CitiesTable> {
  $$CitiesTableOrderingComposer({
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

  ColumnOrderings<String> get ascii => $composableBuilder(
    column: $table.ascii,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameTa => $composableBuilder(
    column: $table.nameTa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get admin1 => $composableBuilder(
    column: $table.admin1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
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

  ColumnOrderings<String> get tz => $composableBuilder(
    column: $table.tz,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get population => $composableBuilder(
    column: $table.population,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alt => $composableBuilder(
    column: $table.alt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CitiesTableAnnotationComposer
    extends Composer<_$CityDatabase, $CitiesTable> {
  $$CitiesTableAnnotationComposer({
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

  GeneratedColumn<String> get ascii =>
      $composableBuilder(column: $table.ascii, builder: (column) => column);

  GeneratedColumn<String> get nameTa =>
      $composableBuilder(column: $table.nameTa, builder: (column) => column);

  GeneratedColumn<String> get admin1 =>
      $composableBuilder(column: $table.admin1, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lon =>
      $composableBuilder(column: $table.lon, builder: (column) => column);

  GeneratedColumn<String> get tz =>
      $composableBuilder(column: $table.tz, builder: (column) => column);

  GeneratedColumn<int> get population => $composableBuilder(
    column: $table.population,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alt =>
      $composableBuilder(column: $table.alt, builder: (column) => column);
}

class $$CitiesTableTableManager
    extends
        RootTableManager<
          _$CityDatabase,
          $CitiesTable,
          CityRow,
          $$CitiesTableFilterComposer,
          $$CitiesTableOrderingComposer,
          $$CitiesTableAnnotationComposer,
          $$CitiesTableCreateCompanionBuilder,
          $$CitiesTableUpdateCompanionBuilder,
          (CityRow, BaseReferences<_$CityDatabase, $CitiesTable, CityRow>),
          CityRow,
          PrefetchHooks Function()
        > {
  $$CitiesTableTableManager(_$CityDatabase db, $CitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> ascii = const Value.absent(),
                Value<String?> nameTa = const Value.absent(),
                Value<String?> admin1 = const Value.absent(),
                Value<String> country = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lon = const Value.absent(),
                Value<String> tz = const Value.absent(),
                Value<int> population = const Value.absent(),
                Value<String> alt = const Value.absent(),
              }) => CitiesCompanion(
                id: id,
                name: name,
                ascii: ascii,
                nameTa: nameTa,
                admin1: admin1,
                country: country,
                lat: lat,
                lon: lon,
                tz: tz,
                population: population,
                alt: alt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String ascii,
                Value<String?> nameTa = const Value.absent(),
                Value<String?> admin1 = const Value.absent(),
                required String country,
                required double lat,
                required double lon,
                required String tz,
                required int population,
                required String alt,
              }) => CitiesCompanion.insert(
                id: id,
                name: name,
                ascii: ascii,
                nameTa: nameTa,
                admin1: admin1,
                country: country,
                lat: lat,
                lon: lon,
                tz: tz,
                population: population,
                alt: alt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CitiesTable, CityRow>(table),
                  BaseReferences<_$CityDatabase, $CitiesTable, CityRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$CityDatabase,
      $CitiesTable,
      CityRow,
      $$CitiesTableFilterComposer,
      $$CitiesTableOrderingComposer,
      $$CitiesTableAnnotationComposer,
      $$CitiesTableCreateCompanionBuilder,
      $$CitiesTableUpdateCompanionBuilder,
      (CityRow, BaseReferences<_$CityDatabase, $CitiesTable, CityRow>),
      CityRow,
      PrefetchHooks Function()
    >;

class $CityDatabaseManager {
  final _$CityDatabase _db;
  $CityDatabaseManager(this._db);
  $$CitiesTableTableManager get cities =>
      $$CitiesTableTableManager(_db, _db.cities);
}
