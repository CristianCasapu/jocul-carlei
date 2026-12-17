// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baza.dart';

// ignore_for_file: type=lint
class $ProfiluriTable extends Profiluri with TableInfo<$ProfiluriTable, Profil> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfiluriTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _numeMeta = const VerificationMeta('nume');
  @override
  late final GeneratedColumn<String> nume = GeneratedColumn<String>(
    'nume',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 20),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genMeta = const VerificationMeta('gen');
  @override
  late final GeneratedColumn<String> gen = GeneratedColumn<String>(
    'gen',
    aliasedName,
    false,
    check: () => gen.isIn(const ['baiat', 'fata']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _varstaDeclarataMeta = const VerificationMeta('varstaDeclarata');
  @override
  late final GeneratedColumn<int> varstaDeclarata = GeneratedColumn<int>(
    'varsta_declarata',
    aliasedName,
    false,
    check: () => ComparableExpr(varstaDeclarata).isBetweenValues(3, 6),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _declaratLaMeta = const VerificationMeta('declaratLa');
  @override
  late final GeneratedColumn<DateTime> declaratLa = GeneratedColumn<DateTime>(
    'declarat_la',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataNasteriiMeta = const VerificationMeta('dataNasterii');
  @override
  late final GeneratedColumn<DateTime> dataNasterii = GeneratedColumn<DateTime>(
    'data_nasterii',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avatarMeta = const VerificationMeta('avatar');
  @override
  late final GeneratedColumn<String> avatar = GeneratedColumn<String>(
    'avatar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _culoareMeta = const VerificationMeta('culoare');
  @override
  late final GeneratedColumn<int> culoare = GeneratedColumn<int>(
    'culoare',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numeEducatoareMeta = const VerificationMeta('numeEducatoare');
  @override
  late final GeneratedColumn<String> numeEducatoare = GeneratedColumn<String>(
    'nume_educatoare',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _infatisareEducatoareMeta = const VerificationMeta('infatisareEducatoare');
  @override
  late final GeneratedColumn<String> infatisareEducatoare = GeneratedColumn<String>(
    'infatisare_educatoare',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setSuneteMeta = const VerificationMeta('setSunete');
  @override
  late final GeneratedColumn<String> setSunete = GeneratedColumn<String>(
    'set_sunete',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ordineMeta = const VerificationMeta('ordine');
  @override
  late final GeneratedColumn<int> ordine = GeneratedColumn<int>(
    'ordine',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creatLaMeta = const VerificationMeta('creatLa');
  @override
  late final GeneratedColumn<DateTime> creatLa = GeneratedColumn<DateTime>(
    'creat_la',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nume,
    gen,
    varstaDeclarata,
    declaratLa,
    dataNasterii,
    avatar,
    culoare,
    numeEducatoare,
    infatisareEducatoare,
    setSunete,
    ordine,
    creatLa,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiluri';
  @override
  VerificationContext validateIntegrity(Insertable<Profil> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nume')) {
      context.handle(_numeMeta, nume.isAcceptableOrUnknown(data['nume']!, _numeMeta));
    } else if (isInserting) {
      context.missing(_numeMeta);
    }
    if (data.containsKey('gen')) {
      context.handle(_genMeta, gen.isAcceptableOrUnknown(data['gen']!, _genMeta));
    } else if (isInserting) {
      context.missing(_genMeta);
    }
    if (data.containsKey('varsta_declarata')) {
      context.handle(
        _varstaDeclarataMeta,
        varstaDeclarata.isAcceptableOrUnknown(data['varsta_declarata']!, _varstaDeclarataMeta),
      );
    } else if (isInserting) {
      context.missing(_varstaDeclarataMeta);
    }
    if (data.containsKey('declarat_la')) {
      context.handle(_declaratLaMeta, declaratLa.isAcceptableOrUnknown(data['declarat_la']!, _declaratLaMeta));
    } else if (isInserting) {
      context.missing(_declaratLaMeta);
    }
    if (data.containsKey('data_nasterii')) {
      context.handle(_dataNasteriiMeta, dataNasterii.isAcceptableOrUnknown(data['data_nasterii']!, _dataNasteriiMeta));
    }
    if (data.containsKey('avatar')) {
      context.handle(_avatarMeta, avatar.isAcceptableOrUnknown(data['avatar']!, _avatarMeta));
    } else if (isInserting) {
      context.missing(_avatarMeta);
    }
    if (data.containsKey('culoare')) {
      context.handle(_culoareMeta, culoare.isAcceptableOrUnknown(data['culoare']!, _culoareMeta));
    } else if (isInserting) {
      context.missing(_culoareMeta);
    }
    if (data.containsKey('nume_educatoare')) {
      context.handle(
        _numeEducatoareMeta,
        numeEducatoare.isAcceptableOrUnknown(data['nume_educatoare']!, _numeEducatoareMeta),
      );
    } else if (isInserting) {
      context.missing(_numeEducatoareMeta);
    }
    if (data.containsKey('infatisare_educatoare')) {
      context.handle(
        _infatisareEducatoareMeta,
        infatisareEducatoare.isAcceptableOrUnknown(data['infatisare_educatoare']!, _infatisareEducatoareMeta),
      );
    } else if (isInserting) {
      context.missing(_infatisareEducatoareMeta);
    }
    if (data.containsKey('set_sunete')) {
      context.handle(_setSuneteMeta, setSunete.isAcceptableOrUnknown(data['set_sunete']!, _setSuneteMeta));
    } else if (isInserting) {
      context.missing(_setSuneteMeta);
    }
    if (data.containsKey('ordine')) {
      context.handle(_ordineMeta, ordine.isAcceptableOrUnknown(data['ordine']!, _ordineMeta));
    } else if (isInserting) {
      context.missing(_ordineMeta);
    }
    if (data.containsKey('creat_la')) {
      context.handle(_creatLaMeta, creatLa.isAcceptableOrUnknown(data['creat_la']!, _creatLaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profil map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profil(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nume: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nume'])!,
      gen: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}gen'])!,
      varstaDeclarata: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}varsta_declarata'])!,
      declaratLa: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}declarat_la'])!,
      dataNasterii: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}data_nasterii']),
      avatar: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}avatar'])!,
      culoare: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}culoare'])!,
      numeEducatoare: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nume_educatoare'],
      )!,
      infatisareEducatoare: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}infatisare_educatoare'],
      )!,
      setSunete: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}set_sunete'])!,
      ordine: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}ordine'])!,
      creatLa: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}creat_la'])!,
    );
  }

  @override
  $ProfiluriTable createAlias(String alias) {
    return $ProfiluriTable(attachedDatabase, alias);
  }
}

class Profil extends DataClass implements Insertable<Profil> {
  final int id;
  final String nume;
  final String gen;
  final int varstaDeclarata;
  final DateTime declaratLa;
  final DateTime? dataNasterii;
  final String avatar;
  final int culoare;
  final String numeEducatoare;
  final String infatisareEducatoare;
  final String setSunete;
  final int ordine;
  final DateTime creatLa;
  const Profil({
    required this.id,
    required this.nume,
    required this.gen,
    required this.varstaDeclarata,
    required this.declaratLa,
    this.dataNasterii,
    required this.avatar,
    required this.culoare,
    required this.numeEducatoare,
    required this.infatisareEducatoare,
    required this.setSunete,
    required this.ordine,
    required this.creatLa,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nume'] = Variable<String>(nume);
    map['gen'] = Variable<String>(gen);
    map['varsta_declarata'] = Variable<int>(varstaDeclarata);
    map['declarat_la'] = Variable<DateTime>(declaratLa);
    if (!nullToAbsent || dataNasterii != null) {
      map['data_nasterii'] = Variable<DateTime>(dataNasterii);
    }
    map['avatar'] = Variable<String>(avatar);
    map['culoare'] = Variable<int>(culoare);
    map['nume_educatoare'] = Variable<String>(numeEducatoare);
    map['infatisare_educatoare'] = Variable<String>(infatisareEducatoare);
    map['set_sunete'] = Variable<String>(setSunete);
    map['ordine'] = Variable<int>(ordine);
    map['creat_la'] = Variable<DateTime>(creatLa);
    return map;
  }

  ProfiluriCompanion toCompanion(bool nullToAbsent) {
    return ProfiluriCompanion(
      id: Value(id),
      nume: Value(nume),
      gen: Value(gen),
      varstaDeclarata: Value(varstaDeclarata),
      declaratLa: Value(declaratLa),
      dataNasterii: dataNasterii == null && nullToAbsent ? const Value.absent() : Value(dataNasterii),
      avatar: Value(avatar),
      culoare: Value(culoare),
      numeEducatoare: Value(numeEducatoare),
      infatisareEducatoare: Value(infatisareEducatoare),
      setSunete: Value(setSunete),
      ordine: Value(ordine),
      creatLa: Value(creatLa),
    );
  }

  factory Profil.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profil(
      id: serializer.fromJson<int>(json['id']),
      nume: serializer.fromJson<String>(json['nume']),
      gen: serializer.fromJson<String>(json['gen']),
      varstaDeclarata: serializer.fromJson<int>(json['varstaDeclarata']),
      declaratLa: serializer.fromJson<DateTime>(json['declaratLa']),
      dataNasterii: serializer.fromJson<DateTime?>(json['dataNasterii']),
      avatar: serializer.fromJson<String>(json['avatar']),
      culoare: serializer.fromJson<int>(json['culoare']),
      numeEducatoare: serializer.fromJson<String>(json['numeEducatoare']),
      infatisareEducatoare: serializer.fromJson<String>(json['infatisareEducatoare']),
      setSunete: serializer.fromJson<String>(json['setSunete']),
      ordine: serializer.fromJson<int>(json['ordine']),
      creatLa: serializer.fromJson<DateTime>(json['creatLa']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nume': serializer.toJson<String>(nume),
      'gen': serializer.toJson<String>(gen),
      'varstaDeclarata': serializer.toJson<int>(varstaDeclarata),
      'declaratLa': serializer.toJson<DateTime>(declaratLa),
      'dataNasterii': serializer.toJson<DateTime?>(dataNasterii),
      'avatar': serializer.toJson<String>(avatar),
      'culoare': serializer.toJson<int>(culoare),
      'numeEducatoare': serializer.toJson<String>(numeEducatoare),
      'infatisareEducatoare': serializer.toJson<String>(infatisareEducatoare),
      'setSunete': serializer.toJson<String>(setSunete),
      'ordine': serializer.toJson<int>(ordine),
      'creatLa': serializer.toJson<DateTime>(creatLa),
    };
  }

  Profil copyWith({
    int? id,
    String? nume,
    String? gen,
    int? varstaDeclarata,
    DateTime? declaratLa,
    Value<DateTime?> dataNasterii = const Value.absent(),
    String? avatar,
    int? culoare,
    String? numeEducatoare,
    String? infatisareEducatoare,
    String? setSunete,
    int? ordine,
    DateTime? creatLa,
  }) => Profil(
    id: id ?? this.id,
    nume: nume ?? this.nume,
    gen: gen ?? this.gen,
    varstaDeclarata: varstaDeclarata ?? this.varstaDeclarata,
    declaratLa: declaratLa ?? this.declaratLa,
    dataNasterii: dataNasterii.present ? dataNasterii.value : this.dataNasterii,
    avatar: avatar ?? this.avatar,
    culoare: culoare ?? this.culoare,
    numeEducatoare: numeEducatoare ?? this.numeEducatoare,
    infatisareEducatoare: infatisareEducatoare ?? this.infatisareEducatoare,
    setSunete: setSunete ?? this.setSunete,
    ordine: ordine ?? this.ordine,
    creatLa: creatLa ?? this.creatLa,
  );
  Profil copyWithCompanion(ProfiluriCompanion data) {
    return Profil(
      id: data.id.present ? data.id.value : this.id,
      nume: data.nume.present ? data.nume.value : this.nume,
      gen: data.gen.present ? data.gen.value : this.gen,
      varstaDeclarata: data.varstaDeclarata.present ? data.varstaDeclarata.value : this.varstaDeclarata,
      declaratLa: data.declaratLa.present ? data.declaratLa.value : this.declaratLa,
      dataNasterii: data.dataNasterii.present ? data.dataNasterii.value : this.dataNasterii,
      avatar: data.avatar.present ? data.avatar.value : this.avatar,
      culoare: data.culoare.present ? data.culoare.value : this.culoare,
      numeEducatoare: data.numeEducatoare.present ? data.numeEducatoare.value : this.numeEducatoare,
      infatisareEducatoare: data.infatisareEducatoare.present
          ? data.infatisareEducatoare.value
          : this.infatisareEducatoare,
      setSunete: data.setSunete.present ? data.setSunete.value : this.setSunete,
      ordine: data.ordine.present ? data.ordine.value : this.ordine,
      creatLa: data.creatLa.present ? data.creatLa.value : this.creatLa,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profil(')
          ..write('id: $id, ')
          ..write('nume: $nume, ')
          ..write('gen: $gen, ')
          ..write('varstaDeclarata: $varstaDeclarata, ')
          ..write('declaratLa: $declaratLa, ')
          ..write('dataNasterii: $dataNasterii, ')
          ..write('avatar: $avatar, ')
          ..write('culoare: $culoare, ')
          ..write('numeEducatoare: $numeEducatoare, ')
          ..write('infatisareEducatoare: $infatisareEducatoare, ')
          ..write('setSunete: $setSunete, ')
          ..write('ordine: $ordine, ')
          ..write('creatLa: $creatLa')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nume,
    gen,
    varstaDeclarata,
    declaratLa,
    dataNasterii,
    avatar,
    culoare,
    numeEducatoare,
    infatisareEducatoare,
    setSunete,
    ordine,
    creatLa,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profil &&
          other.id == this.id &&
          other.nume == this.nume &&
          other.gen == this.gen &&
          other.varstaDeclarata == this.varstaDeclarata &&
          other.declaratLa == this.declaratLa &&
          other.dataNasterii == this.dataNasterii &&
          other.avatar == this.avatar &&
          other.culoare == this.culoare &&
          other.numeEducatoare == this.numeEducatoare &&
          other.infatisareEducatoare == this.infatisareEducatoare &&
          other.setSunete == this.setSunete &&
          other.ordine == this.ordine &&
          other.creatLa == this.creatLa);
}

class ProfiluriCompanion extends UpdateCompanion<Profil> {
  final Value<int> id;
  final Value<String> nume;
  final Value<String> gen;
  final Value<int> varstaDeclarata;
  final Value<DateTime> declaratLa;
  final Value<DateTime?> dataNasterii;
  final Value<String> avatar;
  final Value<int> culoare;
  final Value<String> numeEducatoare;
  final Value<String> infatisareEducatoare;
  final Value<String> setSunete;
  final Value<int> ordine;
  final Value<DateTime> creatLa;
  const ProfiluriCompanion({
    this.id = const Value.absent(),
    this.nume = const Value.absent(),
    this.gen = const Value.absent(),
    this.varstaDeclarata = const Value.absent(),
    this.declaratLa = const Value.absent(),
    this.dataNasterii = const Value.absent(),
    this.avatar = const Value.absent(),
    this.culoare = const Value.absent(),
    this.numeEducatoare = const Value.absent(),
    this.infatisareEducatoare = const Value.absent(),
    this.setSunete = const Value.absent(),
    this.ordine = const Value.absent(),
    this.creatLa = const Value.absent(),
  });
  ProfiluriCompanion.insert({
    this.id = const Value.absent(),
    required String nume,
    required String gen,
    required int varstaDeclarata,
    required DateTime declaratLa,
    this.dataNasterii = const Value.absent(),
    required String avatar,
    required int culoare,
    required String numeEducatoare,
    required String infatisareEducatoare,
    required String setSunete,
    required int ordine,
    this.creatLa = const Value.absent(),
  }) : nume = Value(nume),
       gen = Value(gen),
       varstaDeclarata = Value(varstaDeclarata),
       declaratLa = Value(declaratLa),
       avatar = Value(avatar),
       culoare = Value(culoare),
       numeEducatoare = Value(numeEducatoare),
       infatisareEducatoare = Value(infatisareEducatoare),
       setSunete = Value(setSunete),
       ordine = Value(ordine);
  static Insertable<Profil> custom({
    Expression<int>? id,
    Expression<String>? nume,
    Expression<String>? gen,
    Expression<int>? varstaDeclarata,
    Expression<DateTime>? declaratLa,
    Expression<DateTime>? dataNasterii,
    Expression<String>? avatar,
    Expression<int>? culoare,
    Expression<String>? numeEducatoare,
    Expression<String>? infatisareEducatoare,
    Expression<String>? setSunete,
    Expression<int>? ordine,
    Expression<DateTime>? creatLa,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nume != null) 'nume': nume,
      if (gen != null) 'gen': gen,
      if (varstaDeclarata != null) 'varsta_declarata': varstaDeclarata,
      if (declaratLa != null) 'declarat_la': declaratLa,
      if (dataNasterii != null) 'data_nasterii': dataNasterii,
      if (avatar != null) 'avatar': avatar,
      if (culoare != null) 'culoare': culoare,
      if (numeEducatoare != null) 'nume_educatoare': numeEducatoare,
      if (infatisareEducatoare != null) 'infatisare_educatoare': infatisareEducatoare,
      if (setSunete != null) 'set_sunete': setSunete,
      if (ordine != null) 'ordine': ordine,
      if (creatLa != null) 'creat_la': creatLa,
    });
  }

  ProfiluriCompanion copyWith({
    Value<int>? id,
    Value<String>? nume,
    Value<String>? gen,
    Value<int>? varstaDeclarata,
    Value<DateTime>? declaratLa,
    Value<DateTime?>? dataNasterii,
    Value<String>? avatar,
    Value<int>? culoare,
    Value<String>? numeEducatoare,
    Value<String>? infatisareEducatoare,
    Value<String>? setSunete,
    Value<int>? ordine,
    Value<DateTime>? creatLa,
  }) {
    return ProfiluriCompanion(
      id: id ?? this.id,
      nume: nume ?? this.nume,
      gen: gen ?? this.gen,
      varstaDeclarata: varstaDeclarata ?? this.varstaDeclarata,
      declaratLa: declaratLa ?? this.declaratLa,
      dataNasterii: dataNasterii ?? this.dataNasterii,
      avatar: avatar ?? this.avatar,
      culoare: culoare ?? this.culoare,
      numeEducatoare: numeEducatoare ?? this.numeEducatoare,
      infatisareEducatoare: infatisareEducatoare ?? this.infatisareEducatoare,
      setSunete: setSunete ?? this.setSunete,
      ordine: ordine ?? this.ordine,
      creatLa: creatLa ?? this.creatLa,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nume.present) {
      map['nume'] = Variable<String>(nume.value);
    }
    if (gen.present) {
      map['gen'] = Variable<String>(gen.value);
    }
    if (varstaDeclarata.present) {
      map['varsta_declarata'] = Variable<int>(varstaDeclarata.value);
    }
    if (declaratLa.present) {
      map['declarat_la'] = Variable<DateTime>(declaratLa.value);
    }
    if (dataNasterii.present) {
      map['data_nasterii'] = Variable<DateTime>(dataNasterii.value);
    }
    if (avatar.present) {
      map['avatar'] = Variable<String>(avatar.value);
    }
    if (culoare.present) {
      map['culoare'] = Variable<int>(culoare.value);
    }
    if (numeEducatoare.present) {
      map['nume_educatoare'] = Variable<String>(numeEducatoare.value);
    }
    if (infatisareEducatoare.present) {
      map['infatisare_educatoare'] = Variable<String>(infatisareEducatoare.value);
    }
    if (setSunete.present) {
      map['set_sunete'] = Variable<String>(setSunete.value);
    }
    if (ordine.present) {
      map['ordine'] = Variable<int>(ordine.value);
    }
    if (creatLa.present) {
      map['creat_la'] = Variable<DateTime>(creatLa.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfiluriCompanion(')
          ..write('id: $id, ')
          ..write('nume: $nume, ')
          ..write('gen: $gen, ')
          ..write('varstaDeclarata: $varstaDeclarata, ')
          ..write('declaratLa: $declaratLa, ')
          ..write('dataNasterii: $dataNasterii, ')
          ..write('avatar: $avatar, ')
          ..write('culoare: $culoare, ')
          ..write('numeEducatoare: $numeEducatoare, ')
          ..write('infatisareEducatoare: $infatisareEducatoare, ')
          ..write('setSunete: $setSunete, ')
          ..write('ordine: $ordine, ')
          ..write('creatLa: $creatLa')
          ..write(')'))
        .toString();
  }
}

class $SetariTable extends Setari with TableInfo<$SetariTable, Setare> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SetariTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cheieMeta = const VerificationMeta('cheie');
  @override
  late final GeneratedColumn<String> cheie = GeneratedColumn<String>(
    'cheie',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valoareMeta = const VerificationMeta('valoare');
  @override
  late final GeneratedColumn<String> valoare = GeneratedColumn<String>(
    'valoare',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [cheie, valoare];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'setari';
  @override
  VerificationContext validateIntegrity(Insertable<Setare> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cheie')) {
      context.handle(_cheieMeta, cheie.isAcceptableOrUnknown(data['cheie']!, _cheieMeta));
    } else if (isInserting) {
      context.missing(_cheieMeta);
    }
    if (data.containsKey('valoare')) {
      context.handle(_valoareMeta, valoare.isAcceptableOrUnknown(data['valoare']!, _valoareMeta));
    } else if (isInserting) {
      context.missing(_valoareMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cheie};
  @override
  Setare map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setare(
      cheie: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}cheie'])!,
      valoare: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}valoare'])!,
    );
  }

  @override
  $SetariTable createAlias(String alias) {
    return $SetariTable(attachedDatabase, alias);
  }
}

class Setare extends DataClass implements Insertable<Setare> {
  final String cheie;
  final String valoare;
  const Setare({required this.cheie, required this.valoare});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['cheie'] = Variable<String>(cheie);
    map['valoare'] = Variable<String>(valoare);
    return map;
  }

  SetariCompanion toCompanion(bool nullToAbsent) {
    return SetariCompanion(cheie: Value(cheie), valoare: Value(valoare));
  }

  factory Setare.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setare(
      cheie: serializer.fromJson<String>(json['cheie']),
      valoare: serializer.fromJson<String>(json['valoare']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'cheie': serializer.toJson<String>(cheie), 'valoare': serializer.toJson<String>(valoare)};
  }

  Setare copyWith({String? cheie, String? valoare}) =>
      Setare(cheie: cheie ?? this.cheie, valoare: valoare ?? this.valoare);
  Setare copyWithCompanion(SetariCompanion data) {
    return Setare(
      cheie: data.cheie.present ? data.cheie.value : this.cheie,
      valoare: data.valoare.present ? data.valoare.value : this.valoare,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setare(')
          ..write('cheie: $cheie, ')
          ..write('valoare: $valoare')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cheie, valoare);
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Setare && other.cheie == this.cheie && other.valoare == this.valoare);
}

class SetariCompanion extends UpdateCompanion<Setare> {
  final Value<String> cheie;
  final Value<String> valoare;
  final Value<int> rowid;
  const SetariCompanion({
    this.cheie = const Value.absent(),
    this.valoare = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SetariCompanion.insert({required String cheie, required String valoare, this.rowid = const Value.absent()})
    : cheie = Value(cheie),
      valoare = Value(valoare);
  static Insertable<Setare> custom({Expression<String>? cheie, Expression<String>? valoare, Expression<int>? rowid}) {
    return RawValuesInsertable({
      if (cheie != null) 'cheie': cheie,
      if (valoare != null) 'valoare': valoare,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SetariCompanion copyWith({Value<String>? cheie, Value<String>? valoare, Value<int>? rowid}) {
    return SetariCompanion(cheie: cheie ?? this.cheie, valoare: valoare ?? this.valoare, rowid: rowid ?? this.rowid);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cheie.present) {
      map['cheie'] = Variable<String>(cheie.value);
    }
    if (valoare.present) {
      map['valoare'] = Variable<String>(valoare.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SetariCompanion(')
          ..write('cheie: $cheie, ')
          ..write('valoare: $valoare, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StariAbilitatiTable extends StariAbilitati with TableInfo<$StariAbilitatiTable, StariAbilitatiData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StariAbilitatiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profilIdMeta = const VerificationMeta('profilId');
  @override
  late final GeneratedColumn<int> profilId = GeneratedColumn<int>(
    'profil_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES profiluri (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _abilitateMeta = const VerificationMeta('abilitate');
  @override
  late final GeneratedColumn<String> abilitate = GeneratedColumn<String>(
    'abilitate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thetaMeta = const VerificationMeta('theta');
  @override
  late final GeneratedColumn<double> theta = GeneratedColumn<double>(
    'theta',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nMeta = const VerificationMeta('n');
  @override
  late final GeneratedColumn<int> n = GeneratedColumn<int>(
    'n',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ultimaDataMeta = const VerificationMeta('ultimaData');
  @override
  late final GeneratedColumn<DateTime> ultimaData = GeneratedColumn<DateTime>(
    'ultima_data',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cutieMeta = const VerificationMeta('cutie');
  @override
  late final GeneratedColumn<int> cutie = GeneratedColumn<int>(
    'cutie',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _scadentaMeta = const VerificationMeta('scadenta');
  @override
  late final GeneratedColumn<DateTime> scadenta = GeneratedColumn<DateTime>(
    'scadenta',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [profilId, abilitate, theta, n, ultimaData, cutie, scadenta];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stari_abilitati';
  @override
  VerificationContext validateIntegrity(Insertable<StariAbilitatiData> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profil_id')) {
      context.handle(_profilIdMeta, profilId.isAcceptableOrUnknown(data['profil_id']!, _profilIdMeta));
    } else if (isInserting) {
      context.missing(_profilIdMeta);
    }
    if (data.containsKey('abilitate')) {
      context.handle(_abilitateMeta, abilitate.isAcceptableOrUnknown(data['abilitate']!, _abilitateMeta));
    } else if (isInserting) {
      context.missing(_abilitateMeta);
    }
    if (data.containsKey('theta')) {
      context.handle(_thetaMeta, theta.isAcceptableOrUnknown(data['theta']!, _thetaMeta));
    } else if (isInserting) {
      context.missing(_thetaMeta);
    }
    if (data.containsKey('n')) {
      context.handle(_nMeta, n.isAcceptableOrUnknown(data['n']!, _nMeta));
    }
    if (data.containsKey('ultima_data')) {
      context.handle(_ultimaDataMeta, ultimaData.isAcceptableOrUnknown(data['ultima_data']!, _ultimaDataMeta));
    }
    if (data.containsKey('cutie')) {
      context.handle(_cutieMeta, cutie.isAcceptableOrUnknown(data['cutie']!, _cutieMeta));
    }
    if (data.containsKey('scadenta')) {
      context.handle(_scadentaMeta, scadenta.isAcceptableOrUnknown(data['scadenta']!, _scadentaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profilId, abilitate};
  @override
  StariAbilitatiData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StariAbilitatiData(
      profilId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}profil_id'])!,
      abilitate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}abilitate'])!,
      theta: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}theta'])!,
      n: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}n'])!,
      ultimaData: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}ultima_data']),
      cutie: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}cutie'])!,
      scadenta: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}scadenta']),
    );
  }

  @override
  $StariAbilitatiTable createAlias(String alias) {
    return $StariAbilitatiTable(attachedDatabase, alias);
  }
}

class StariAbilitatiData extends DataClass implements Insertable<StariAbilitatiData> {
  final int profilId;
  final String abilitate;
  final double theta;
  final int n;
  final DateTime? ultimaData;
  final int cutie;
  final DateTime? scadenta;
  const StariAbilitatiData({
    required this.profilId,
    required this.abilitate,
    required this.theta,
    required this.n,
    this.ultimaData,
    required this.cutie,
    this.scadenta,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profil_id'] = Variable<int>(profilId);
    map['abilitate'] = Variable<String>(abilitate);
    map['theta'] = Variable<double>(theta);
    map['n'] = Variable<int>(n);
    if (!nullToAbsent || ultimaData != null) {
      map['ultima_data'] = Variable<DateTime>(ultimaData);
    }
    map['cutie'] = Variable<int>(cutie);
    if (!nullToAbsent || scadenta != null) {
      map['scadenta'] = Variable<DateTime>(scadenta);
    }
    return map;
  }

  StariAbilitatiCompanion toCompanion(bool nullToAbsent) {
    return StariAbilitatiCompanion(
      profilId: Value(profilId),
      abilitate: Value(abilitate),
      theta: Value(theta),
      n: Value(n),
      ultimaData: ultimaData == null && nullToAbsent ? const Value.absent() : Value(ultimaData),
      cutie: Value(cutie),
      scadenta: scadenta == null && nullToAbsent ? const Value.absent() : Value(scadenta),
    );
  }

  factory StariAbilitatiData.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StariAbilitatiData(
      profilId: serializer.fromJson<int>(json['profilId']),
      abilitate: serializer.fromJson<String>(json['abilitate']),
      theta: serializer.fromJson<double>(json['theta']),
      n: serializer.fromJson<int>(json['n']),
      ultimaData: serializer.fromJson<DateTime?>(json['ultimaData']),
      cutie: serializer.fromJson<int>(json['cutie']),
      scadenta: serializer.fromJson<DateTime?>(json['scadenta']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profilId': serializer.toJson<int>(profilId),
      'abilitate': serializer.toJson<String>(abilitate),
      'theta': serializer.toJson<double>(theta),
      'n': serializer.toJson<int>(n),
      'ultimaData': serializer.toJson<DateTime?>(ultimaData),
      'cutie': serializer.toJson<int>(cutie),
      'scadenta': serializer.toJson<DateTime?>(scadenta),
    };
  }

  StariAbilitatiData copyWith({
    int? profilId,
    String? abilitate,
    double? theta,
    int? n,
    Value<DateTime?> ultimaData = const Value.absent(),
    int? cutie,
    Value<DateTime?> scadenta = const Value.absent(),
  }) => StariAbilitatiData(
    profilId: profilId ?? this.profilId,
    abilitate: abilitate ?? this.abilitate,
    theta: theta ?? this.theta,
    n: n ?? this.n,
    ultimaData: ultimaData.present ? ultimaData.value : this.ultimaData,
    cutie: cutie ?? this.cutie,
    scadenta: scadenta.present ? scadenta.value : this.scadenta,
  );
  StariAbilitatiData copyWithCompanion(StariAbilitatiCompanion data) {
    return StariAbilitatiData(
      profilId: data.profilId.present ? data.profilId.value : this.profilId,
      abilitate: data.abilitate.present ? data.abilitate.value : this.abilitate,
      theta: data.theta.present ? data.theta.value : this.theta,
      n: data.n.present ? data.n.value : this.n,
      ultimaData: data.ultimaData.present ? data.ultimaData.value : this.ultimaData,
      cutie: data.cutie.present ? data.cutie.value : this.cutie,
      scadenta: data.scadenta.present ? data.scadenta.value : this.scadenta,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StariAbilitatiData(')
          ..write('profilId: $profilId, ')
          ..write('abilitate: $abilitate, ')
          ..write('theta: $theta, ')
          ..write('n: $n, ')
          ..write('ultimaData: $ultimaData, ')
          ..write('cutie: $cutie, ')
          ..write('scadenta: $scadenta')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profilId, abilitate, theta, n, ultimaData, cutie, scadenta);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StariAbilitatiData &&
          other.profilId == this.profilId &&
          other.abilitate == this.abilitate &&
          other.theta == this.theta &&
          other.n == this.n &&
          other.ultimaData == this.ultimaData &&
          other.cutie == this.cutie &&
          other.scadenta == this.scadenta);
}

class StariAbilitatiCompanion extends UpdateCompanion<StariAbilitatiData> {
  final Value<int> profilId;
  final Value<String> abilitate;
  final Value<double> theta;
  final Value<int> n;
  final Value<DateTime?> ultimaData;
  final Value<int> cutie;
  final Value<DateTime?> scadenta;
  final Value<int> rowid;
  const StariAbilitatiCompanion({
    this.profilId = const Value.absent(),
    this.abilitate = const Value.absent(),
    this.theta = const Value.absent(),
    this.n = const Value.absent(),
    this.ultimaData = const Value.absent(),
    this.cutie = const Value.absent(),
    this.scadenta = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StariAbilitatiCompanion.insert({
    required int profilId,
    required String abilitate,
    required double theta,
    this.n = const Value.absent(),
    this.ultimaData = const Value.absent(),
    this.cutie = const Value.absent(),
    this.scadenta = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : profilId = Value(profilId),
       abilitate = Value(abilitate),
       theta = Value(theta);
  static Insertable<StariAbilitatiData> custom({
    Expression<int>? profilId,
    Expression<String>? abilitate,
    Expression<double>? theta,
    Expression<int>? n,
    Expression<DateTime>? ultimaData,
    Expression<int>? cutie,
    Expression<DateTime>? scadenta,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profilId != null) 'profil_id': profilId,
      if (abilitate != null) 'abilitate': abilitate,
      if (theta != null) 'theta': theta,
      if (n != null) 'n': n,
      if (ultimaData != null) 'ultima_data': ultimaData,
      if (cutie != null) 'cutie': cutie,
      if (scadenta != null) 'scadenta': scadenta,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StariAbilitatiCompanion copyWith({
    Value<int>? profilId,
    Value<String>? abilitate,
    Value<double>? theta,
    Value<int>? n,
    Value<DateTime?>? ultimaData,
    Value<int>? cutie,
    Value<DateTime?>? scadenta,
    Value<int>? rowid,
  }) {
    return StariAbilitatiCompanion(
      profilId: profilId ?? this.profilId,
      abilitate: abilitate ?? this.abilitate,
      theta: theta ?? this.theta,
      n: n ?? this.n,
      ultimaData: ultimaData ?? this.ultimaData,
      cutie: cutie ?? this.cutie,
      scadenta: scadenta ?? this.scadenta,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profilId.present) {
      map['profil_id'] = Variable<int>(profilId.value);
    }
    if (abilitate.present) {
      map['abilitate'] = Variable<String>(abilitate.value);
    }
    if (theta.present) {
      map['theta'] = Variable<double>(theta.value);
    }
    if (n.present) {
      map['n'] = Variable<int>(n.value);
    }
    if (ultimaData.present) {
      map['ultima_data'] = Variable<DateTime>(ultimaData.value);
    }
    if (cutie.present) {
      map['cutie'] = Variable<int>(cutie.value);
    }
    if (scadenta.present) {
      map['scadenta'] = Variable<DateTime>(scadenta.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StariAbilitatiCompanion(')
          ..write('profilId: $profilId, ')
          ..write('abilitate: $abilitate, ')
          ..write('theta: $theta, ')
          ..write('n: $n, ')
          ..write('ultimaData: $ultimaData, ')
          ..write('cutie: $cutie, ')
          ..write('scadenta: $scadenta, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RaspunsuriTable extends Raspunsuri with TableInfo<$RaspunsuriTable, RaspunsuriData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RaspunsuriTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _profilIdMeta = const VerificationMeta('profilId');
  @override
  late final GeneratedColumn<int> profilId = GeneratedColumn<int>(
    'profil_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES profiluri (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _abilitateMeta = const VerificationMeta('abilitate');
  @override
  late final GeneratedColumn<String> abilitate = GeneratedColumn<String>(
    'abilitate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _generatorMeta = const VerificationMeta('generator');
  @override
  late final GeneratedColumn<String> generator = GeneratedColumn<String>(
    'generator',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nivelMeta = const VerificationMeta('nivel');
  @override
  late final GeneratedColumn<int> nivel = GeneratedColumn<int>(
    'nivel',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dMeta = const VerificationMeta('d');
  @override
  late final GeneratedColumn<double> d = GeneratedColumn<double>(
    'd',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scorMeta = const VerificationMeta('scor');
  @override
  late final GeneratedColumn<double> scor = GeneratedColumn<double>(
    'scor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ajutoareMeta = const VerificationMeta('ajutoare');
  @override
  late final GeneratedColumn<int> ajutoare = GeneratedColumn<int>(
    'ajutoare',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filtratMeta = const VerificationMeta('filtrat');
  @override
  late final GeneratedColumn<bool> filtrat = GeneratedColumn<bool>(
    'filtrat',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("filtrat" IN (0, 1))'),
  );
  static const VerificationMeta _laMeta = const VerificationMeta('la');
  @override
  late final GeneratedColumn<DateTime> la = GeneratedColumn<DateTime>(
    'la',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, profilId, abilitate, generator, nivel, d, scor, ajutoare, filtrat, la];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'raspunsuri';
  @override
  VerificationContext validateIntegrity(Insertable<RaspunsuriData> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profil_id')) {
      context.handle(_profilIdMeta, profilId.isAcceptableOrUnknown(data['profil_id']!, _profilIdMeta));
    } else if (isInserting) {
      context.missing(_profilIdMeta);
    }
    if (data.containsKey('abilitate')) {
      context.handle(_abilitateMeta, abilitate.isAcceptableOrUnknown(data['abilitate']!, _abilitateMeta));
    } else if (isInserting) {
      context.missing(_abilitateMeta);
    }
    if (data.containsKey('generator')) {
      context.handle(_generatorMeta, generator.isAcceptableOrUnknown(data['generator']!, _generatorMeta));
    } else if (isInserting) {
      context.missing(_generatorMeta);
    }
    if (data.containsKey('nivel')) {
      context.handle(_nivelMeta, nivel.isAcceptableOrUnknown(data['nivel']!, _nivelMeta));
    } else if (isInserting) {
      context.missing(_nivelMeta);
    }
    if (data.containsKey('d')) {
      context.handle(_dMeta, d.isAcceptableOrUnknown(data['d']!, _dMeta));
    } else if (isInserting) {
      context.missing(_dMeta);
    }
    if (data.containsKey('scor')) {
      context.handle(_scorMeta, scor.isAcceptableOrUnknown(data['scor']!, _scorMeta));
    } else if (isInserting) {
      context.missing(_scorMeta);
    }
    if (data.containsKey('ajutoare')) {
      context.handle(_ajutoareMeta, ajutoare.isAcceptableOrUnknown(data['ajutoare']!, _ajutoareMeta));
    } else if (isInserting) {
      context.missing(_ajutoareMeta);
    }
    if (data.containsKey('filtrat')) {
      context.handle(_filtratMeta, filtrat.isAcceptableOrUnknown(data['filtrat']!, _filtratMeta));
    } else if (isInserting) {
      context.missing(_filtratMeta);
    }
    if (data.containsKey('la')) {
      context.handle(_laMeta, la.isAcceptableOrUnknown(data['la']!, _laMeta));
    } else if (isInserting) {
      context.missing(_laMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RaspunsuriData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RaspunsuriData(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      profilId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}profil_id'])!,
      abilitate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}abilitate'])!,
      generator: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}generator'])!,
      nivel: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}nivel'])!,
      d: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}d'])!,
      scor: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}scor'])!,
      ajutoare: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}ajutoare'])!,
      filtrat: attachedDatabase.typeMapping.read(DriftSqlType.bool, data['${effectivePrefix}filtrat'])!,
      la: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}la'])!,
    );
  }

  @override
  $RaspunsuriTable createAlias(String alias) {
    return $RaspunsuriTable(attachedDatabase, alias);
  }
}

class RaspunsuriData extends DataClass implements Insertable<RaspunsuriData> {
  final int id;
  final int profilId;
  final String abilitate;
  final String generator;
  final int nivel;
  final double d;
  final double scor;
  final int ajutoare;
  final bool filtrat;
  final DateTime la;
  const RaspunsuriData({
    required this.id,
    required this.profilId,
    required this.abilitate,
    required this.generator,
    required this.nivel,
    required this.d,
    required this.scor,
    required this.ajutoare,
    required this.filtrat,
    required this.la,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profil_id'] = Variable<int>(profilId);
    map['abilitate'] = Variable<String>(abilitate);
    map['generator'] = Variable<String>(generator);
    map['nivel'] = Variable<int>(nivel);
    map['d'] = Variable<double>(d);
    map['scor'] = Variable<double>(scor);
    map['ajutoare'] = Variable<int>(ajutoare);
    map['filtrat'] = Variable<bool>(filtrat);
    map['la'] = Variable<DateTime>(la);
    return map;
  }

  RaspunsuriCompanion toCompanion(bool nullToAbsent) {
    return RaspunsuriCompanion(
      id: Value(id),
      profilId: Value(profilId),
      abilitate: Value(abilitate),
      generator: Value(generator),
      nivel: Value(nivel),
      d: Value(d),
      scor: Value(scor),
      ajutoare: Value(ajutoare),
      filtrat: Value(filtrat),
      la: Value(la),
    );
  }

  factory RaspunsuriData.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RaspunsuriData(
      id: serializer.fromJson<int>(json['id']),
      profilId: serializer.fromJson<int>(json['profilId']),
      abilitate: serializer.fromJson<String>(json['abilitate']),
      generator: serializer.fromJson<String>(json['generator']),
      nivel: serializer.fromJson<int>(json['nivel']),
      d: serializer.fromJson<double>(json['d']),
      scor: serializer.fromJson<double>(json['scor']),
      ajutoare: serializer.fromJson<int>(json['ajutoare']),
      filtrat: serializer.fromJson<bool>(json['filtrat']),
      la: serializer.fromJson<DateTime>(json['la']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profilId': serializer.toJson<int>(profilId),
      'abilitate': serializer.toJson<String>(abilitate),
      'generator': serializer.toJson<String>(generator),
      'nivel': serializer.toJson<int>(nivel),
      'd': serializer.toJson<double>(d),
      'scor': serializer.toJson<double>(scor),
      'ajutoare': serializer.toJson<int>(ajutoare),
      'filtrat': serializer.toJson<bool>(filtrat),
      'la': serializer.toJson<DateTime>(la),
    };
  }

  RaspunsuriData copyWith({
    int? id,
    int? profilId,
    String? abilitate,
    String? generator,
    int? nivel,
    double? d,
    double? scor,
    int? ajutoare,
    bool? filtrat,
    DateTime? la,
  }) => RaspunsuriData(
    id: id ?? this.id,
    profilId: profilId ?? this.profilId,
    abilitate: abilitate ?? this.abilitate,
    generator: generator ?? this.generator,
    nivel: nivel ?? this.nivel,
    d: d ?? this.d,
    scor: scor ?? this.scor,
    ajutoare: ajutoare ?? this.ajutoare,
    filtrat: filtrat ?? this.filtrat,
    la: la ?? this.la,
  );
  RaspunsuriData copyWithCompanion(RaspunsuriCompanion data) {
    return RaspunsuriData(
      id: data.id.present ? data.id.value : this.id,
      profilId: data.profilId.present ? data.profilId.value : this.profilId,
      abilitate: data.abilitate.present ? data.abilitate.value : this.abilitate,
      generator: data.generator.present ? data.generator.value : this.generator,
      nivel: data.nivel.present ? data.nivel.value : this.nivel,
      d: data.d.present ? data.d.value : this.d,
      scor: data.scor.present ? data.scor.value : this.scor,
      ajutoare: data.ajutoare.present ? data.ajutoare.value : this.ajutoare,
      filtrat: data.filtrat.present ? data.filtrat.value : this.filtrat,
      la: data.la.present ? data.la.value : this.la,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RaspunsuriData(')
          ..write('id: $id, ')
          ..write('profilId: $profilId, ')
          ..write('abilitate: $abilitate, ')
          ..write('generator: $generator, ')
          ..write('nivel: $nivel, ')
          ..write('d: $d, ')
          ..write('scor: $scor, ')
          ..write('ajutoare: $ajutoare, ')
          ..write('filtrat: $filtrat, ')
          ..write('la: $la')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, profilId, abilitate, generator, nivel, d, scor, ajutoare, filtrat, la);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RaspunsuriData &&
          other.id == this.id &&
          other.profilId == this.profilId &&
          other.abilitate == this.abilitate &&
          other.generator == this.generator &&
          other.nivel == this.nivel &&
          other.d == this.d &&
          other.scor == this.scor &&
          other.ajutoare == this.ajutoare &&
          other.filtrat == this.filtrat &&
          other.la == this.la);
}

class RaspunsuriCompanion extends UpdateCompanion<RaspunsuriData> {
  final Value<int> id;
  final Value<int> profilId;
  final Value<String> abilitate;
  final Value<String> generator;
  final Value<int> nivel;
  final Value<double> d;
  final Value<double> scor;
  final Value<int> ajutoare;
  final Value<bool> filtrat;
  final Value<DateTime> la;
  const RaspunsuriCompanion({
    this.id = const Value.absent(),
    this.profilId = const Value.absent(),
    this.abilitate = const Value.absent(),
    this.generator = const Value.absent(),
    this.nivel = const Value.absent(),
    this.d = const Value.absent(),
    this.scor = const Value.absent(),
    this.ajutoare = const Value.absent(),
    this.filtrat = const Value.absent(),
    this.la = const Value.absent(),
  });
  RaspunsuriCompanion.insert({
    this.id = const Value.absent(),
    required int profilId,
    required String abilitate,
    required String generator,
    required int nivel,
    required double d,
    required double scor,
    required int ajutoare,
    required bool filtrat,
    required DateTime la,
  }) : profilId = Value(profilId),
       abilitate = Value(abilitate),
       generator = Value(generator),
       nivel = Value(nivel),
       d = Value(d),
       scor = Value(scor),
       ajutoare = Value(ajutoare),
       filtrat = Value(filtrat),
       la = Value(la);
  static Insertable<RaspunsuriData> custom({
    Expression<int>? id,
    Expression<int>? profilId,
    Expression<String>? abilitate,
    Expression<String>? generator,
    Expression<int>? nivel,
    Expression<double>? d,
    Expression<double>? scor,
    Expression<int>? ajutoare,
    Expression<bool>? filtrat,
    Expression<DateTime>? la,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profilId != null) 'profil_id': profilId,
      if (abilitate != null) 'abilitate': abilitate,
      if (generator != null) 'generator': generator,
      if (nivel != null) 'nivel': nivel,
      if (d != null) 'd': d,
      if (scor != null) 'scor': scor,
      if (ajutoare != null) 'ajutoare': ajutoare,
      if (filtrat != null) 'filtrat': filtrat,
      if (la != null) 'la': la,
    });
  }

  RaspunsuriCompanion copyWith({
    Value<int>? id,
    Value<int>? profilId,
    Value<String>? abilitate,
    Value<String>? generator,
    Value<int>? nivel,
    Value<double>? d,
    Value<double>? scor,
    Value<int>? ajutoare,
    Value<bool>? filtrat,
    Value<DateTime>? la,
  }) {
    return RaspunsuriCompanion(
      id: id ?? this.id,
      profilId: profilId ?? this.profilId,
      abilitate: abilitate ?? this.abilitate,
      generator: generator ?? this.generator,
      nivel: nivel ?? this.nivel,
      d: d ?? this.d,
      scor: scor ?? this.scor,
      ajutoare: ajutoare ?? this.ajutoare,
      filtrat: filtrat ?? this.filtrat,
      la: la ?? this.la,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profilId.present) {
      map['profil_id'] = Variable<int>(profilId.value);
    }
    if (abilitate.present) {
      map['abilitate'] = Variable<String>(abilitate.value);
    }
    if (generator.present) {
      map['generator'] = Variable<String>(generator.value);
    }
    if (nivel.present) {
      map['nivel'] = Variable<int>(nivel.value);
    }
    if (d.present) {
      map['d'] = Variable<double>(d.value);
    }
    if (scor.present) {
      map['scor'] = Variable<double>(scor.value);
    }
    if (ajutoare.present) {
      map['ajutoare'] = Variable<int>(ajutoare.value);
    }
    if (filtrat.present) {
      map['filtrat'] = Variable<bool>(filtrat.value);
    }
    if (la.present) {
      map['la'] = Variable<DateTime>(la.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RaspunsuriCompanion(')
          ..write('id: $id, ')
          ..write('profilId: $profilId, ')
          ..write('abilitate: $abilitate, ')
          ..write('generator: $generator, ')
          ..write('nivel: $nivel, ')
          ..write('d: $d, ')
          ..write('scor: $scor, ')
          ..write('ajutoare: $ajutoare, ')
          ..write('filtrat: $filtrat, ')
          ..write('la: $la')
          ..write(')'))
        .toString();
  }
}

class $SeturiZilniceTable extends SeturiZilnice with TableInfo<$SeturiZilniceTable, SeturiZilniceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SeturiZilniceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profilIdMeta = const VerificationMeta('profilId');
  @override
  late final GeneratedColumn<int> profilId = GeneratedColumn<int>(
    'profil_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES profiluri (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _ziMeta = const VerificationMeta('zi');
  @override
  late final GeneratedColumn<String> zi = GeneratedColumn<String>(
    'zi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _temaIdMeta = const VerificationMeta('temaId');
  @override
  late final GeneratedColumn<String> temaId = GeneratedColumn<String>(
    'tema_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemiMeta = const VerificationMeta('itemi');
  @override
  late final GeneratedColumn<String> itemi = GeneratedColumn<String>(
    'itemi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _progresMeta = const VerificationMeta('progres');
  @override
  late final GeneratedColumn<int> progres = GeneratedColumn<int>(
    'progres',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _autoevaluareMeta = const VerificationMeta('autoevaluare');
  @override
  late final GeneratedColumn<int> autoevaluare = GeneratedColumn<int>(
    'autoevaluare',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stickerIdMeta = const VerificationMeta('stickerId');
  @override
  late final GeneratedColumn<String> stickerId = GeneratedColumn<String>(
    'sticker_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [profilId, zi, temaId, itemi, progres, autoevaluare, stickerId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'seturi_zilnice';
  @override
  VerificationContext validateIntegrity(Insertable<SeturiZilniceData> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profil_id')) {
      context.handle(_profilIdMeta, profilId.isAcceptableOrUnknown(data['profil_id']!, _profilIdMeta));
    } else if (isInserting) {
      context.missing(_profilIdMeta);
    }
    if (data.containsKey('zi')) {
      context.handle(_ziMeta, zi.isAcceptableOrUnknown(data['zi']!, _ziMeta));
    } else if (isInserting) {
      context.missing(_ziMeta);
    }
    if (data.containsKey('tema_id')) {
      context.handle(_temaIdMeta, temaId.isAcceptableOrUnknown(data['tema_id']!, _temaIdMeta));
    } else if (isInserting) {
      context.missing(_temaIdMeta);
    }
    if (data.containsKey('itemi')) {
      context.handle(_itemiMeta, itemi.isAcceptableOrUnknown(data['itemi']!, _itemiMeta));
    } else if (isInserting) {
      context.missing(_itemiMeta);
    }
    if (data.containsKey('progres')) {
      context.handle(_progresMeta, progres.isAcceptableOrUnknown(data['progres']!, _progresMeta));
    }
    if (data.containsKey('autoevaluare')) {
      context.handle(_autoevaluareMeta, autoevaluare.isAcceptableOrUnknown(data['autoevaluare']!, _autoevaluareMeta));
    }
    if (data.containsKey('sticker_id')) {
      context.handle(_stickerIdMeta, stickerId.isAcceptableOrUnknown(data['sticker_id']!, _stickerIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profilId, zi};
  @override
  SeturiZilniceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SeturiZilniceData(
      profilId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}profil_id'])!,
      zi: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}zi'])!,
      temaId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}tema_id'])!,
      itemi: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}itemi'])!,
      progres: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}progres'])!,
      autoevaluare: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}autoevaluare']),
      stickerId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}sticker_id']),
    );
  }

  @override
  $SeturiZilniceTable createAlias(String alias) {
    return $SeturiZilniceTable(attachedDatabase, alias);
  }
}

class SeturiZilniceData extends DataClass implements Insertable<SeturiZilniceData> {
  final int profilId;
  final String zi;
  final String temaId;
  final String itemi;
  final int progres;
  final int? autoevaluare;
  final String? stickerId;
  const SeturiZilniceData({
    required this.profilId,
    required this.zi,
    required this.temaId,
    required this.itemi,
    required this.progres,
    this.autoevaluare,
    this.stickerId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profil_id'] = Variable<int>(profilId);
    map['zi'] = Variable<String>(zi);
    map['tema_id'] = Variable<String>(temaId);
    map['itemi'] = Variable<String>(itemi);
    map['progres'] = Variable<int>(progres);
    if (!nullToAbsent || autoevaluare != null) {
      map['autoevaluare'] = Variable<int>(autoevaluare);
    }
    if (!nullToAbsent || stickerId != null) {
      map['sticker_id'] = Variable<String>(stickerId);
    }
    return map;
  }

  SeturiZilniceCompanion toCompanion(bool nullToAbsent) {
    return SeturiZilniceCompanion(
      profilId: Value(profilId),
      zi: Value(zi),
      temaId: Value(temaId),
      itemi: Value(itemi),
      progres: Value(progres),
      autoevaluare: autoevaluare == null && nullToAbsent ? const Value.absent() : Value(autoevaluare),
      stickerId: stickerId == null && nullToAbsent ? const Value.absent() : Value(stickerId),
    );
  }

  factory SeturiZilniceData.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SeturiZilniceData(
      profilId: serializer.fromJson<int>(json['profilId']),
      zi: serializer.fromJson<String>(json['zi']),
      temaId: serializer.fromJson<String>(json['temaId']),
      itemi: serializer.fromJson<String>(json['itemi']),
      progres: serializer.fromJson<int>(json['progres']),
      autoevaluare: serializer.fromJson<int?>(json['autoevaluare']),
      stickerId: serializer.fromJson<String?>(json['stickerId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profilId': serializer.toJson<int>(profilId),
      'zi': serializer.toJson<String>(zi),
      'temaId': serializer.toJson<String>(temaId),
      'itemi': serializer.toJson<String>(itemi),
      'progres': serializer.toJson<int>(progres),
      'autoevaluare': serializer.toJson<int?>(autoevaluare),
      'stickerId': serializer.toJson<String?>(stickerId),
    };
  }

  SeturiZilniceData copyWith({
    int? profilId,
    String? zi,
    String? temaId,
    String? itemi,
    int? progres,
    Value<int?> autoevaluare = const Value.absent(),
    Value<String?> stickerId = const Value.absent(),
  }) => SeturiZilniceData(
    profilId: profilId ?? this.profilId,
    zi: zi ?? this.zi,
    temaId: temaId ?? this.temaId,
    itemi: itemi ?? this.itemi,
    progres: progres ?? this.progres,
    autoevaluare: autoevaluare.present ? autoevaluare.value : this.autoevaluare,
    stickerId: stickerId.present ? stickerId.value : this.stickerId,
  );
  SeturiZilniceData copyWithCompanion(SeturiZilniceCompanion data) {
    return SeturiZilniceData(
      profilId: data.profilId.present ? data.profilId.value : this.profilId,
      zi: data.zi.present ? data.zi.value : this.zi,
      temaId: data.temaId.present ? data.temaId.value : this.temaId,
      itemi: data.itemi.present ? data.itemi.value : this.itemi,
      progres: data.progres.present ? data.progres.value : this.progres,
      autoevaluare: data.autoevaluare.present ? data.autoevaluare.value : this.autoevaluare,
      stickerId: data.stickerId.present ? data.stickerId.value : this.stickerId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SeturiZilniceData(')
          ..write('profilId: $profilId, ')
          ..write('zi: $zi, ')
          ..write('temaId: $temaId, ')
          ..write('itemi: $itemi, ')
          ..write('progres: $progres, ')
          ..write('autoevaluare: $autoevaluare, ')
          ..write('stickerId: $stickerId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profilId, zi, temaId, itemi, progres, autoevaluare, stickerId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SeturiZilniceData &&
          other.profilId == this.profilId &&
          other.zi == this.zi &&
          other.temaId == this.temaId &&
          other.itemi == this.itemi &&
          other.progres == this.progres &&
          other.autoevaluare == this.autoevaluare &&
          other.stickerId == this.stickerId);
}

class SeturiZilniceCompanion extends UpdateCompanion<SeturiZilniceData> {
  final Value<int> profilId;
  final Value<String> zi;
  final Value<String> temaId;
  final Value<String> itemi;
  final Value<int> progres;
  final Value<int?> autoevaluare;
  final Value<String?> stickerId;
  final Value<int> rowid;
  const SeturiZilniceCompanion({
    this.profilId = const Value.absent(),
    this.zi = const Value.absent(),
    this.temaId = const Value.absent(),
    this.itemi = const Value.absent(),
    this.progres = const Value.absent(),
    this.autoevaluare = const Value.absent(),
    this.stickerId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SeturiZilniceCompanion.insert({
    required int profilId,
    required String zi,
    required String temaId,
    required String itemi,
    this.progres = const Value.absent(),
    this.autoevaluare = const Value.absent(),
    this.stickerId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : profilId = Value(profilId),
       zi = Value(zi),
       temaId = Value(temaId),
       itemi = Value(itemi);
  static Insertable<SeturiZilniceData> custom({
    Expression<int>? profilId,
    Expression<String>? zi,
    Expression<String>? temaId,
    Expression<String>? itemi,
    Expression<int>? progres,
    Expression<int>? autoevaluare,
    Expression<String>? stickerId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profilId != null) 'profil_id': profilId,
      if (zi != null) 'zi': zi,
      if (temaId != null) 'tema_id': temaId,
      if (itemi != null) 'itemi': itemi,
      if (progres != null) 'progres': progres,
      if (autoevaluare != null) 'autoevaluare': autoevaluare,
      if (stickerId != null) 'sticker_id': stickerId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SeturiZilniceCompanion copyWith({
    Value<int>? profilId,
    Value<String>? zi,
    Value<String>? temaId,
    Value<String>? itemi,
    Value<int>? progres,
    Value<int?>? autoevaluare,
    Value<String?>? stickerId,
    Value<int>? rowid,
  }) {
    return SeturiZilniceCompanion(
      profilId: profilId ?? this.profilId,
      zi: zi ?? this.zi,
      temaId: temaId ?? this.temaId,
      itemi: itemi ?? this.itemi,
      progres: progres ?? this.progres,
      autoevaluare: autoevaluare ?? this.autoevaluare,
      stickerId: stickerId ?? this.stickerId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profilId.present) {
      map['profil_id'] = Variable<int>(profilId.value);
    }
    if (zi.present) {
      map['zi'] = Variable<String>(zi.value);
    }
    if (temaId.present) {
      map['tema_id'] = Variable<String>(temaId.value);
    }
    if (itemi.present) {
      map['itemi'] = Variable<String>(itemi.value);
    }
    if (progres.present) {
      map['progres'] = Variable<int>(progres.value);
    }
    if (autoevaluare.present) {
      map['autoevaluare'] = Variable<int>(autoevaluare.value);
    }
    if (stickerId.present) {
      map['sticker_id'] = Variable<String>(stickerId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeturiZilniceCompanion(')
          ..write('profilId: $profilId, ')
          ..write('zi: $zi, ')
          ..write('temaId: $temaId, ')
          ..write('itemi: $itemi, ')
          ..write('progres: $progres, ')
          ..write('autoevaluare: $autoevaluare, ')
          ..write('stickerId: $stickerId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StickereTable extends Stickere with TableInfo<$StickereTable, StickereData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StickereTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profilIdMeta = const VerificationMeta('profilId');
  @override
  late final GeneratedColumn<int> profilId = GeneratedColumn<int>(
    'profil_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES profiluri (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _stickerIdMeta = const VerificationMeta('stickerId');
  @override
  late final GeneratedColumn<String> stickerId = GeneratedColumn<String>(
    'sticker_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _obtinutLaMeta = const VerificationMeta('obtinutLa');
  @override
  late final GeneratedColumn<DateTime> obtinutLa = GeneratedColumn<DateTime>(
    'obtinut_la',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [profilId, stickerId, obtinutLa];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stickere';
  @override
  VerificationContext validateIntegrity(Insertable<StickereData> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profil_id')) {
      context.handle(_profilIdMeta, profilId.isAcceptableOrUnknown(data['profil_id']!, _profilIdMeta));
    } else if (isInserting) {
      context.missing(_profilIdMeta);
    }
    if (data.containsKey('sticker_id')) {
      context.handle(_stickerIdMeta, stickerId.isAcceptableOrUnknown(data['sticker_id']!, _stickerIdMeta));
    } else if (isInserting) {
      context.missing(_stickerIdMeta);
    }
    if (data.containsKey('obtinut_la')) {
      context.handle(_obtinutLaMeta, obtinutLa.isAcceptableOrUnknown(data['obtinut_la']!, _obtinutLaMeta));
    } else if (isInserting) {
      context.missing(_obtinutLaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profilId, stickerId};
  @override
  StickereData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StickereData(
      profilId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}profil_id'])!,
      stickerId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}sticker_id'])!,
      obtinutLa: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}obtinut_la'])!,
    );
  }

  @override
  $StickereTable createAlias(String alias) {
    return $StickereTable(attachedDatabase, alias);
  }
}

class StickereData extends DataClass implements Insertable<StickereData> {
  final int profilId;
  final String stickerId;
  final DateTime obtinutLa;
  const StickereData({required this.profilId, required this.stickerId, required this.obtinutLa});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profil_id'] = Variable<int>(profilId);
    map['sticker_id'] = Variable<String>(stickerId);
    map['obtinut_la'] = Variable<DateTime>(obtinutLa);
    return map;
  }

  StickereCompanion toCompanion(bool nullToAbsent) {
    return StickereCompanion(profilId: Value(profilId), stickerId: Value(stickerId), obtinutLa: Value(obtinutLa));
  }

  factory StickereData.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StickereData(
      profilId: serializer.fromJson<int>(json['profilId']),
      stickerId: serializer.fromJson<String>(json['stickerId']),
      obtinutLa: serializer.fromJson<DateTime>(json['obtinutLa']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profilId': serializer.toJson<int>(profilId),
      'stickerId': serializer.toJson<String>(stickerId),
      'obtinutLa': serializer.toJson<DateTime>(obtinutLa),
    };
  }

  StickereData copyWith({int? profilId, String? stickerId, DateTime? obtinutLa}) => StickereData(
    profilId: profilId ?? this.profilId,
    stickerId: stickerId ?? this.stickerId,
    obtinutLa: obtinutLa ?? this.obtinutLa,
  );
  StickereData copyWithCompanion(StickereCompanion data) {
    return StickereData(
      profilId: data.profilId.present ? data.profilId.value : this.profilId,
      stickerId: data.stickerId.present ? data.stickerId.value : this.stickerId,
      obtinutLa: data.obtinutLa.present ? data.obtinutLa.value : this.obtinutLa,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StickereData(')
          ..write('profilId: $profilId, ')
          ..write('stickerId: $stickerId, ')
          ..write('obtinutLa: $obtinutLa')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profilId, stickerId, obtinutLa);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StickereData &&
          other.profilId == this.profilId &&
          other.stickerId == this.stickerId &&
          other.obtinutLa == this.obtinutLa);
}

class StickereCompanion extends UpdateCompanion<StickereData> {
  final Value<int> profilId;
  final Value<String> stickerId;
  final Value<DateTime> obtinutLa;
  final Value<int> rowid;
  const StickereCompanion({
    this.profilId = const Value.absent(),
    this.stickerId = const Value.absent(),
    this.obtinutLa = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StickereCompanion.insert({
    required int profilId,
    required String stickerId,
    required DateTime obtinutLa,
    this.rowid = const Value.absent(),
  }) : profilId = Value(profilId),
       stickerId = Value(stickerId),
       obtinutLa = Value(obtinutLa);
  static Insertable<StickereData> custom({
    Expression<int>? profilId,
    Expression<String>? stickerId,
    Expression<DateTime>? obtinutLa,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profilId != null) 'profil_id': profilId,
      if (stickerId != null) 'sticker_id': stickerId,
      if (obtinutLa != null) 'obtinut_la': obtinutLa,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StickereCompanion copyWith({
    Value<int>? profilId,
    Value<String>? stickerId,
    Value<DateTime>? obtinutLa,
    Value<int>? rowid,
  }) {
    return StickereCompanion(
      profilId: profilId ?? this.profilId,
      stickerId: stickerId ?? this.stickerId,
      obtinutLa: obtinutLa ?? this.obtinutLa,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profilId.present) {
      map['profil_id'] = Variable<int>(profilId.value);
    }
    if (stickerId.present) {
      map['sticker_id'] = Variable<String>(stickerId.value);
    }
    if (obtinutLa.present) {
      map['obtinut_la'] = Variable<DateTime>(obtinutLa.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StickereCompanion(')
          ..write('profilId: $profilId, ')
          ..write('stickerId: $stickerId, ')
          ..write('obtinutLa: $obtinutLa, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$BazaJoc extends GeneratedDatabase {
  _$BazaJoc(QueryExecutor e) : super(e);
  $BazaJocManager get managers => $BazaJocManager(this);
  late final $ProfiluriTable profiluri = $ProfiluriTable(this);
  late final $SetariTable setari = $SetariTable(this);
  late final $StariAbilitatiTable stariAbilitati = $StariAbilitatiTable(this);
  late final $RaspunsuriTable raspunsuri = $RaspunsuriTable(this);
  late final $SeturiZilniceTable seturiZilnice = $SeturiZilniceTable(this);
  late final $StickereTable stickere = $StickereTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiluri,
    setari,
    stariAbilitati,
    raspunsuri,
    seturiZilnice,
    stickere,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName('profiluri', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('stari_abilitati', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('profiluri', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('raspunsuri', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('profiluri', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('seturi_zilnice', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('profiluri', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('stickere', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ProfiluriTableCreateCompanionBuilder = ProfiluriCompanion Function({
  Value<int> id,
  required String nume,
  required String gen,
  required int varstaDeclarata,
  required DateTime declaratLa,
  Value<DateTime?> dataNasterii,
  required String avatar,
  required int culoare,
  required String numeEducatoare,
  required String infatisareEducatoare,
  required String setSunete,
  required int ordine,
  Value<DateTime> creatLa,
});
typedef $$ProfiluriTableUpdateCompanionBuilder = ProfiluriCompanion Function({
  Value<int> id,
  Value<String> nume,
  Value<String> gen,
  Value<int> varstaDeclarata,
  Value<DateTime> declaratLa,
  Value<DateTime?> dataNasterii,
  Value<String> avatar,
  Value<int> culoare,
  Value<String> numeEducatoare,
  Value<String> infatisareEducatoare,
  Value<String> setSunete,
  Value<int> ordine,
  Value<DateTime> creatLa,
});

final class $$ProfiluriTableReferences extends BaseReferences<_$BazaJoc, $ProfiluriTable, Profil> {
  $$ProfiluriTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$StariAbilitatiTable, List<StariAbilitatiData>> _stariAbilitatiRefsTable(_$BazaJoc db) =>
      MultiTypedResultKey.fromTable(db.stariAbilitati, aliasName: 'profiluri__id__stari_abilitati__profil_id');

  $$StariAbilitatiTableProcessedTableManager get stariAbilitatiRefs {
    final manager = $$StariAbilitatiTableTableManager(
      $_db,
      $_db.stariAbilitati,
    ).filter((f) => f.profilId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_stariAbilitatiRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$RaspunsuriTable, List<RaspunsuriData>> _raspunsuriRefsTable(_$BazaJoc db) =>
      MultiTypedResultKey.fromTable(db.raspunsuri, aliasName: 'profiluri__id__raspunsuri__profil_id');

  $$RaspunsuriTableProcessedTableManager get raspunsuriRefs {
    final manager = $$RaspunsuriTableTableManager(
      $_db,
      $_db.raspunsuri,
    ).filter((f) => f.profilId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_raspunsuriRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$SeturiZilniceTable, List<SeturiZilniceData>> _seturiZilniceRefsTable(_$BazaJoc db) =>
      MultiTypedResultKey.fromTable(db.seturiZilnice, aliasName: 'profiluri__id__seturi_zilnice__profil_id');

  $$SeturiZilniceTableProcessedTableManager get seturiZilniceRefs {
    final manager = $$SeturiZilniceTableTableManager(
      $_db,
      $_db.seturiZilnice,
    ).filter((f) => f.profilId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_seturiZilniceRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$StickereTable, List<StickereData>> _stickereRefsTable(_$BazaJoc db) =>
      MultiTypedResultKey.fromTable(db.stickere, aliasName: 'profiluri__id__stickere__profil_id');

  $$StickereTableProcessedTableManager get stickereRefs {
    final manager = $$StickereTableTableManager(
      $_db,
      $_db.stickere,
    ).filter((f) => f.profilId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_stickereRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ProfiluriTableFilterComposer extends Composer<_$BazaJoc, $ProfiluriTable> {
  $$ProfiluriTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nume => $composableBuilder(column: $table.nume, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gen => $composableBuilder(column: $table.gen, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get varstaDeclarata =>
      $composableBuilder(column: $table.varstaDeclarata, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get declaratLa =>
      $composableBuilder(column: $table.declaratLa, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dataNasterii =>
      $composableBuilder(column: $table.dataNasterii, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get culoare =>
      $composableBuilder(column: $table.culoare, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get numeEducatoare =>
      $composableBuilder(column: $table.numeEducatoare, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get infatisareEducatoare =>
      $composableBuilder(column: $table.infatisareEducatoare, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get setSunete =>
      $composableBuilder(column: $table.setSunete, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ordine =>
      $composableBuilder(column: $table.ordine, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get creatLa =>
      $composableBuilder(column: $table.creatLa, builder: (column) => ColumnFilters(column));

  Expression<bool> stariAbilitatiRefs(Expression<bool> Function($$StariAbilitatiTableFilterComposer f) f) {
    final $$StariAbilitatiTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stariAbilitati,
      getReferencedColumn: (t) => t.profilId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$StariAbilitatiTableFilterComposer(
            $db: $db,
            $table: $db.stariAbilitati,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> raspunsuriRefs(Expression<bool> Function($$RaspunsuriTableFilterComposer f) f) {
    final $$RaspunsuriTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.raspunsuri,
      getReferencedColumn: (t) => t.profilId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RaspunsuriTableFilterComposer(
            $db: $db,
            $table: $db.raspunsuri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> seturiZilniceRefs(Expression<bool> Function($$SeturiZilniceTableFilterComposer f) f) {
    final $$SeturiZilniceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seturiZilnice,
      getReferencedColumn: (t) => t.profilId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$SeturiZilniceTableFilterComposer(
            $db: $db,
            $table: $db.seturiZilnice,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> stickereRefs(Expression<bool> Function($$StickereTableFilterComposer f) f) {
    final $$StickereTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stickere,
      getReferencedColumn: (t) => t.profilId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$StickereTableFilterComposer(
            $db: $db,
            $table: $db.stickere,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProfiluriTableOrderingComposer extends Composer<_$BazaJoc, $ProfiluriTable> {
  $$ProfiluriTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nume =>
      $composableBuilder(column: $table.nume, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gen =>
      $composableBuilder(column: $table.gen, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get varstaDeclarata =>
      $composableBuilder(column: $table.varstaDeclarata, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get declaratLa =>
      $composableBuilder(column: $table.declaratLa, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dataNasterii =>
      $composableBuilder(column: $table.dataNasterii, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get culoare =>
      $composableBuilder(column: $table.culoare, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get numeEducatoare =>
      $composableBuilder(column: $table.numeEducatoare, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get infatisareEducatoare =>
      $composableBuilder(column: $table.infatisareEducatoare, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get setSunete =>
      $composableBuilder(column: $table.setSunete, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ordine =>
      $composableBuilder(column: $table.ordine, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get creatLa =>
      $composableBuilder(column: $table.creatLa, builder: (column) => ColumnOrderings(column));
}

class $$ProfiluriTableAnnotationComposer extends Composer<_$BazaJoc, $ProfiluriTable> {
  $$ProfiluriTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nume => $composableBuilder(column: $table.nume, builder: (column) => column);

  GeneratedColumn<String> get gen => $composableBuilder(column: $table.gen, builder: (column) => column);

  GeneratedColumn<int> get varstaDeclarata =>
      $composableBuilder(column: $table.varstaDeclarata, builder: (column) => column);

  GeneratedColumn<DateTime> get declaratLa =>
      $composableBuilder(column: $table.declaratLa, builder: (column) => column);

  GeneratedColumn<DateTime> get dataNasterii =>
      $composableBuilder(column: $table.dataNasterii, builder: (column) => column);

  GeneratedColumn<String> get avatar => $composableBuilder(column: $table.avatar, builder: (column) => column);

  GeneratedColumn<int> get culoare => $composableBuilder(column: $table.culoare, builder: (column) => column);

  GeneratedColumn<String> get numeEducatoare =>
      $composableBuilder(column: $table.numeEducatoare, builder: (column) => column);

  GeneratedColumn<String> get infatisareEducatoare =>
      $composableBuilder(column: $table.infatisareEducatoare, builder: (column) => column);

  GeneratedColumn<String> get setSunete => $composableBuilder(column: $table.setSunete, builder: (column) => column);

  GeneratedColumn<int> get ordine => $composableBuilder(column: $table.ordine, builder: (column) => column);

  GeneratedColumn<DateTime> get creatLa => $composableBuilder(column: $table.creatLa, builder: (column) => column);

  Expression<T> stariAbilitatiRefs<T extends Object>(
    Expression<T> Function($$StariAbilitatiTableAnnotationComposer a) f,
  ) {
    final $$StariAbilitatiTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stariAbilitati,
      getReferencedColumn: (t) => t.profilId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$StariAbilitatiTableAnnotationComposer(
            $db: $db,
            $table: $db.stariAbilitati,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> raspunsuriRefs<T extends Object>(Expression<T> Function($$RaspunsuriTableAnnotationComposer a) f) {
    final $$RaspunsuriTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.raspunsuri,
      getReferencedColumn: (t) => t.profilId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RaspunsuriTableAnnotationComposer(
            $db: $db,
            $table: $db.raspunsuri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> seturiZilniceRefs<T extends Object>(
    Expression<T> Function($$SeturiZilniceTableAnnotationComposer a) f,
  ) {
    final $$SeturiZilniceTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seturiZilnice,
      getReferencedColumn: (t) => t.profilId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$SeturiZilniceTableAnnotationComposer(
            $db: $db,
            $table: $db.seturiZilnice,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> stickereRefs<T extends Object>(Expression<T> Function($$StickereTableAnnotationComposer a) f) {
    final $$StickereTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stickere,
      getReferencedColumn: (t) => t.profilId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$StickereTableAnnotationComposer(
            $db: $db,
            $table: $db.stickere,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProfiluriTableTableManager
    extends
        RootTableManager<
          _$BazaJoc,
          $ProfiluriTable,
          Profil,
          $$ProfiluriTableFilterComposer,
          $$ProfiluriTableOrderingComposer,
          $$ProfiluriTableAnnotationComposer,
          $$ProfiluriTableCreateCompanionBuilder,
          $$ProfiluriTableUpdateCompanionBuilder,
          (Profil, $$ProfiluriTableReferences),
          Profil,
          PrefetchHooks Function({
            bool stariAbilitatiRefs,
            bool raspunsuriRefs,
            bool seturiZilniceRefs,
            bool stickereRefs,
          })
        > {
  $$ProfiluriTableTableManager(_$BazaJoc db, $ProfiluriTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ProfiluriTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ProfiluriTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ProfiluriTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nume = const Value.absent(),
                Value<String> gen = const Value.absent(),
                Value<int> varstaDeclarata = const Value.absent(),
                Value<DateTime> declaratLa = const Value.absent(),
                Value<DateTime?> dataNasterii = const Value.absent(),
                Value<String> avatar = const Value.absent(),
                Value<int> culoare = const Value.absent(),
                Value<String> numeEducatoare = const Value.absent(),
                Value<String> infatisareEducatoare = const Value.absent(),
                Value<String> setSunete = const Value.absent(),
                Value<int> ordine = const Value.absent(),
                Value<DateTime> creatLa = const Value.absent(),
              }) => ProfiluriCompanion(
                id: id,
                nume: nume,
                gen: gen,
                varstaDeclarata: varstaDeclarata,
                declaratLa: declaratLa,
                dataNasterii: dataNasterii,
                avatar: avatar,
                culoare: culoare,
                numeEducatoare: numeEducatoare,
                infatisareEducatoare: infatisareEducatoare,
                setSunete: setSunete,
                ordine: ordine,
                creatLa: creatLa,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nume,
                required String gen,
                required int varstaDeclarata,
                required DateTime declaratLa,
                Value<DateTime?> dataNasterii = const Value.absent(),
                required String avatar,
                required int culoare,
                required String numeEducatoare,
                required String infatisareEducatoare,
                required String setSunete,
                required int ordine,
                Value<DateTime> creatLa = const Value.absent(),
              }) => ProfiluriCompanion.insert(
                id: id,
                nume: nume,
                gen: gen,
                varstaDeclarata: varstaDeclarata,
                declaratLa: declaratLa,
                dataNasterii: dataNasterii,
                avatar: avatar,
                culoare: culoare,
                numeEducatoare: numeEducatoare,
                infatisareEducatoare: infatisareEducatoare,
                setSunete: setSunete,
                ordine: ordine,
                creatLa: creatLa,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$ProfiluriTable, Profil>(table), $$ProfiluriTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback:
              ({stariAbilitatiRefs = false, raspunsuriRefs = false, seturiZilniceRefs = false, stickereRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (stariAbilitatiRefs) db.stariAbilitati,
                    if (raspunsuriRefs) db.raspunsuri,
                    if (seturiZilniceRefs) db.seturiZilnice,
                    if (stickereRefs) db.stickere,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (stariAbilitatiRefs)
                        await $_getPrefetchedDataByColumns<
                          Profil,
                          $ProfiluriTable,
                          StariAbilitatiData,
                          $StariAbilitatiTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfiluriTableReferences._stariAbilitatiRefsTable(db),
                          managerFromTypedResult: (p0) => $$ProfiluriTableReferences(db, table, p0).stariAbilitatiRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profil_id',
                          typedResults: items,
                        ),
                      if (raspunsuriRefs)
                        await $_getPrefetchedDataByColumns<Profil, $ProfiluriTable, RaspunsuriData, $RaspunsuriTable>(
                          currentTable: table,
                          referencedTable: $$ProfiluriTableReferences._raspunsuriRefsTable(db),
                          managerFromTypedResult: (p0) => $$ProfiluriTableReferences(db, table, p0).raspunsuriRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profil_id',
                          typedResults: items,
                        ),
                      if (seturiZilniceRefs)
                        await $_getPrefetchedDataByColumns<
                          Profil,
                          $ProfiluriTable,
                          SeturiZilniceData,
                          $SeturiZilniceTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfiluriTableReferences._seturiZilniceRefsTable(db),
                          managerFromTypedResult: (p0) => $$ProfiluriTableReferences(db, table, p0).seturiZilniceRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profil_id',
                          typedResults: items,
                        ),
                      if (stickereRefs)
                        await $_getPrefetchedDataByColumns<Profil, $ProfiluriTable, StickereData, $StickereTable>(
                          currentTable: table,
                          referencedTable: $$ProfiluriTableReferences._stickereRefsTable(db),
                          managerFromTypedResult: (p0) => $$ProfiluriTableReferences(db, table, p0).stickereRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profil_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProfiluriTableProcessedTableManager =
    ProcessedTableManager<
      _$BazaJoc,
      $ProfiluriTable,
      Profil,
      $$ProfiluriTableFilterComposer,
      $$ProfiluriTableOrderingComposer,
      $$ProfiluriTableAnnotationComposer,
      $$ProfiluriTableCreateCompanionBuilder,
      $$ProfiluriTableUpdateCompanionBuilder,
      (Profil, $$ProfiluriTableReferences),
      Profil,
      PrefetchHooks Function({bool stariAbilitatiRefs, bool raspunsuriRefs, bool seturiZilniceRefs, bool stickereRefs})
    >;
typedef $$SetariTableCreateCompanionBuilder = SetariCompanion Function({
  required String cheie,
  required String valoare,
  Value<int> rowid,
});
typedef $$SetariTableUpdateCompanionBuilder = SetariCompanion Function({
  Value<String> cheie,
  Value<String> valoare,
  Value<int> rowid,
});

class $$SetariTableFilterComposer extends Composer<_$BazaJoc, $SetariTable> {
  $$SetariTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cheie =>
      $composableBuilder(column: $table.cheie, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get valoare =>
      $composableBuilder(column: $table.valoare, builder: (column) => ColumnFilters(column));
}

class $$SetariTableOrderingComposer extends Composer<_$BazaJoc, $SetariTable> {
  $$SetariTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cheie =>
      $composableBuilder(column: $table.cheie, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get valoare =>
      $composableBuilder(column: $table.valoare, builder: (column) => ColumnOrderings(column));
}

class $$SetariTableAnnotationComposer extends Composer<_$BazaJoc, $SetariTable> {
  $$SetariTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cheie => $composableBuilder(column: $table.cheie, builder: (column) => column);

  GeneratedColumn<String> get valoare => $composableBuilder(column: $table.valoare, builder: (column) => column);
}

class $$SetariTableTableManager
    extends
        RootTableManager<
          _$BazaJoc,
          $SetariTable,
          Setare,
          $$SetariTableFilterComposer,
          $$SetariTableOrderingComposer,
          $$SetariTableAnnotationComposer,
          $$SetariTableCreateCompanionBuilder,
          $$SetariTableUpdateCompanionBuilder,
          (Setare, BaseReferences<_$BazaJoc, $SetariTable, Setare>),
          Setare,
          PrefetchHooks Function()
        > {
  $$SetariTableTableManager(_$BazaJoc db, $SetariTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SetariTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$SetariTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$SetariTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> cheie = const Value.absent(),
            Value<String> valoare = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SetariCompanion(cheie: cheie, valoare: valoare, rowid: rowid),
          createCompanionCallback: ({
            required String cheie,
            required String valoare,
            Value<int> rowid = const Value.absent(),
          }) => SetariCompanion.insert(cheie: cheie, valoare: valoare, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SetariTable, Setare>(table),
                  BaseReferences<_$BazaJoc, $SetariTable, Setare>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SetariTableProcessedTableManager =
    ProcessedTableManager<
      _$BazaJoc,
      $SetariTable,
      Setare,
      $$SetariTableFilterComposer,
      $$SetariTableOrderingComposer,
      $$SetariTableAnnotationComposer,
      $$SetariTableCreateCompanionBuilder,
      $$SetariTableUpdateCompanionBuilder,
      (Setare, BaseReferences<_$BazaJoc, $SetariTable, Setare>),
      Setare,
      PrefetchHooks Function()
    >;
typedef $$StariAbilitatiTableCreateCompanionBuilder = StariAbilitatiCompanion Function({
  required int profilId,
  required String abilitate,
  required double theta,
  Value<int> n,
  Value<DateTime?> ultimaData,
  Value<int> cutie,
  Value<DateTime?> scadenta,
  Value<int> rowid,
});
typedef $$StariAbilitatiTableUpdateCompanionBuilder = StariAbilitatiCompanion Function({
  Value<int> profilId,
  Value<String> abilitate,
  Value<double> theta,
  Value<int> n,
  Value<DateTime?> ultimaData,
  Value<int> cutie,
  Value<DateTime?> scadenta,
  Value<int> rowid,
});

final class $$StariAbilitatiTableReferences
    extends BaseReferences<_$BazaJoc, $StariAbilitatiTable, StariAbilitatiData> {
  $$StariAbilitatiTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfiluriTable _profilIdTable(_$BazaJoc db) =>
      db.profiluri.createAlias('stari_abilitati__profil_id__profiluri__id');

  $$ProfiluriTableProcessedTableManager get profilId {
    final $_column = $_itemColumn<int>('profil_id')!;

    final manager = $$ProfiluriTableTableManager($_db, $_db.profiluri).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profilIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$StariAbilitatiTableFilterComposer extends Composer<_$BazaJoc, $StariAbilitatiTable> {
  $$StariAbilitatiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get abilitate =>
      $composableBuilder(column: $table.abilitate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get theta =>
      $composableBuilder(column: $table.theta, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get n => $composableBuilder(column: $table.n, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get ultimaData =>
      $composableBuilder(column: $table.ultimaData, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cutie => $composableBuilder(column: $table.cutie, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scadenta =>
      $composableBuilder(column: $table.scadenta, builder: (column) => ColumnFilters(column));

  $$ProfiluriTableFilterComposer get profilId {
    final $$ProfiluriTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableFilterComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StariAbilitatiTableOrderingComposer extends Composer<_$BazaJoc, $StariAbilitatiTable> {
  $$StariAbilitatiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get abilitate =>
      $composableBuilder(column: $table.abilitate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get theta =>
      $composableBuilder(column: $table.theta, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get n => $composableBuilder(column: $table.n, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get ultimaData =>
      $composableBuilder(column: $table.ultimaData, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cutie =>
      $composableBuilder(column: $table.cutie, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scadenta =>
      $composableBuilder(column: $table.scadenta, builder: (column) => ColumnOrderings(column));

  $$ProfiluriTableOrderingComposer get profilId {
    final $$ProfiluriTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableOrderingComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StariAbilitatiTableAnnotationComposer extends Composer<_$BazaJoc, $StariAbilitatiTable> {
  $$StariAbilitatiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get abilitate => $composableBuilder(column: $table.abilitate, builder: (column) => column);

  GeneratedColumn<double> get theta => $composableBuilder(column: $table.theta, builder: (column) => column);

  GeneratedColumn<int> get n => $composableBuilder(column: $table.n, builder: (column) => column);

  GeneratedColumn<DateTime> get ultimaData =>
      $composableBuilder(column: $table.ultimaData, builder: (column) => column);

  GeneratedColumn<int> get cutie => $composableBuilder(column: $table.cutie, builder: (column) => column);

  GeneratedColumn<DateTime> get scadenta => $composableBuilder(column: $table.scadenta, builder: (column) => column);

  $$ProfiluriTableAnnotationComposer get profilId {
    final $$ProfiluriTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableAnnotationComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StariAbilitatiTableTableManager
    extends
        RootTableManager<
          _$BazaJoc,
          $StariAbilitatiTable,
          StariAbilitatiData,
          $$StariAbilitatiTableFilterComposer,
          $$StariAbilitatiTableOrderingComposer,
          $$StariAbilitatiTableAnnotationComposer,
          $$StariAbilitatiTableCreateCompanionBuilder,
          $$StariAbilitatiTableUpdateCompanionBuilder,
          (StariAbilitatiData, $$StariAbilitatiTableReferences),
          StariAbilitatiData,
          PrefetchHooks Function({bool profilId})
        > {
  $$StariAbilitatiTableTableManager(_$BazaJoc db, $StariAbilitatiTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$StariAbilitatiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$StariAbilitatiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$StariAbilitatiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> profilId = const Value.absent(),
                Value<String> abilitate = const Value.absent(),
                Value<double> theta = const Value.absent(),
                Value<int> n = const Value.absent(),
                Value<DateTime?> ultimaData = const Value.absent(),
                Value<int> cutie = const Value.absent(),
                Value<DateTime?> scadenta = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StariAbilitatiCompanion(
                profilId: profilId,
                abilitate: abilitate,
                theta: theta,
                n: n,
                ultimaData: ultimaData,
                cutie: cutie,
                scadenta: scadenta,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int profilId,
                required String abilitate,
                required double theta,
                Value<int> n = const Value.absent(),
                Value<DateTime?> ultimaData = const Value.absent(),
                Value<int> cutie = const Value.absent(),
                Value<DateTime?> scadenta = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StariAbilitatiCompanion.insert(
                profilId: profilId,
                abilitate: abilitate,
                theta: theta,
                n: n,
                ultimaData: ultimaData,
                cutie: cutie,
                scadenta: scadenta,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StariAbilitatiTable, StariAbilitatiData>(table),
                  $$StariAbilitatiTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profilId = false}) {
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
                    if (profilId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profilId,
                        referencedTable: $$StariAbilitatiTableReferences._profilIdTable(db),
                        referencedColumn: $$StariAbilitatiTableReferences._profilIdTable(db).id,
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

typedef $$StariAbilitatiTableProcessedTableManager =
    ProcessedTableManager<
      _$BazaJoc,
      $StariAbilitatiTable,
      StariAbilitatiData,
      $$StariAbilitatiTableFilterComposer,
      $$StariAbilitatiTableOrderingComposer,
      $$StariAbilitatiTableAnnotationComposer,
      $$StariAbilitatiTableCreateCompanionBuilder,
      $$StariAbilitatiTableUpdateCompanionBuilder,
      (StariAbilitatiData, $$StariAbilitatiTableReferences),
      StariAbilitatiData,
      PrefetchHooks Function({bool profilId})
    >;
typedef $$RaspunsuriTableCreateCompanionBuilder = RaspunsuriCompanion Function({
  Value<int> id,
  required int profilId,
  required String abilitate,
  required String generator,
  required int nivel,
  required double d,
  required double scor,
  required int ajutoare,
  required bool filtrat,
  required DateTime la,
});
typedef $$RaspunsuriTableUpdateCompanionBuilder = RaspunsuriCompanion Function({
  Value<int> id,
  Value<int> profilId,
  Value<String> abilitate,
  Value<String> generator,
  Value<int> nivel,
  Value<double> d,
  Value<double> scor,
  Value<int> ajutoare,
  Value<bool> filtrat,
  Value<DateTime> la,
});

final class $$RaspunsuriTableReferences extends BaseReferences<_$BazaJoc, $RaspunsuriTable, RaspunsuriData> {
  $$RaspunsuriTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfiluriTable _profilIdTable(_$BazaJoc db) =>
      db.profiluri.createAlias('raspunsuri__profil_id__profiluri__id');

  $$ProfiluriTableProcessedTableManager get profilId {
    final $_column = $_itemColumn<int>('profil_id')!;

    final manager = $$ProfiluriTableTableManager($_db, $_db.profiluri).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profilIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RaspunsuriTableFilterComposer extends Composer<_$BazaJoc, $RaspunsuriTable> {
  $$RaspunsuriTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get abilitate =>
      $composableBuilder(column: $table.abilitate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get generator =>
      $composableBuilder(column: $table.generator, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get nivel => $composableBuilder(column: $table.nivel, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get d => $composableBuilder(column: $table.d, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get scor => $composableBuilder(column: $table.scor, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ajutoare =>
      $composableBuilder(column: $table.ajutoare, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get filtrat =>
      $composableBuilder(column: $table.filtrat, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get la => $composableBuilder(column: $table.la, builder: (column) => ColumnFilters(column));

  $$ProfiluriTableFilterComposer get profilId {
    final $$ProfiluriTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableFilterComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RaspunsuriTableOrderingComposer extends Composer<_$BazaJoc, $RaspunsuriTable> {
  $$RaspunsuriTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get abilitate =>
      $composableBuilder(column: $table.abilitate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get generator =>
      $composableBuilder(column: $table.generator, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get nivel =>
      $composableBuilder(column: $table.nivel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get d => $composableBuilder(column: $table.d, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get scor =>
      $composableBuilder(column: $table.scor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ajutoare =>
      $composableBuilder(column: $table.ajutoare, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get filtrat =>
      $composableBuilder(column: $table.filtrat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get la =>
      $composableBuilder(column: $table.la, builder: (column) => ColumnOrderings(column));

  $$ProfiluriTableOrderingComposer get profilId {
    final $$ProfiluriTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableOrderingComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RaspunsuriTableAnnotationComposer extends Composer<_$BazaJoc, $RaspunsuriTable> {
  $$RaspunsuriTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get abilitate => $composableBuilder(column: $table.abilitate, builder: (column) => column);

  GeneratedColumn<String> get generator => $composableBuilder(column: $table.generator, builder: (column) => column);

  GeneratedColumn<int> get nivel => $composableBuilder(column: $table.nivel, builder: (column) => column);

  GeneratedColumn<double> get d => $composableBuilder(column: $table.d, builder: (column) => column);

  GeneratedColumn<double> get scor => $composableBuilder(column: $table.scor, builder: (column) => column);

  GeneratedColumn<int> get ajutoare => $composableBuilder(column: $table.ajutoare, builder: (column) => column);

  GeneratedColumn<bool> get filtrat => $composableBuilder(column: $table.filtrat, builder: (column) => column);

  GeneratedColumn<DateTime> get la => $composableBuilder(column: $table.la, builder: (column) => column);

  $$ProfiluriTableAnnotationComposer get profilId {
    final $$ProfiluriTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableAnnotationComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RaspunsuriTableTableManager
    extends
        RootTableManager<
          _$BazaJoc,
          $RaspunsuriTable,
          RaspunsuriData,
          $$RaspunsuriTableFilterComposer,
          $$RaspunsuriTableOrderingComposer,
          $$RaspunsuriTableAnnotationComposer,
          $$RaspunsuriTableCreateCompanionBuilder,
          $$RaspunsuriTableUpdateCompanionBuilder,
          (RaspunsuriData, $$RaspunsuriTableReferences),
          RaspunsuriData,
          PrefetchHooks Function({bool profilId})
        > {
  $$RaspunsuriTableTableManager(_$BazaJoc db, $RaspunsuriTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$RaspunsuriTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$RaspunsuriTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$RaspunsuriTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> profilId = const Value.absent(),
                Value<String> abilitate = const Value.absent(),
                Value<String> generator = const Value.absent(),
                Value<int> nivel = const Value.absent(),
                Value<double> d = const Value.absent(),
                Value<double> scor = const Value.absent(),
                Value<int> ajutoare = const Value.absent(),
                Value<bool> filtrat = const Value.absent(),
                Value<DateTime> la = const Value.absent(),
              }) => RaspunsuriCompanion(
                id: id,
                profilId: profilId,
                abilitate: abilitate,
                generator: generator,
                nivel: nivel,
                d: d,
                scor: scor,
                ajutoare: ajutoare,
                filtrat: filtrat,
                la: la,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int profilId,
                required String abilitate,
                required String generator,
                required int nivel,
                required double d,
                required double scor,
                required int ajutoare,
                required bool filtrat,
                required DateTime la,
              }) => RaspunsuriCompanion.insert(
                id: id,
                profilId: profilId,
                abilitate: abilitate,
                generator: generator,
                nivel: nivel,
                d: d,
                scor: scor,
                ajutoare: ajutoare,
                filtrat: filtrat,
                la: la,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable<$RaspunsuriTable, RaspunsuriData>(table), $$RaspunsuriTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({profilId = false}) {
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
                    if (profilId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profilId,
                        referencedTable: $$RaspunsuriTableReferences._profilIdTable(db),
                        referencedColumn: $$RaspunsuriTableReferences._profilIdTable(db).id,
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

typedef $$RaspunsuriTableProcessedTableManager =
    ProcessedTableManager<
      _$BazaJoc,
      $RaspunsuriTable,
      RaspunsuriData,
      $$RaspunsuriTableFilterComposer,
      $$RaspunsuriTableOrderingComposer,
      $$RaspunsuriTableAnnotationComposer,
      $$RaspunsuriTableCreateCompanionBuilder,
      $$RaspunsuriTableUpdateCompanionBuilder,
      (RaspunsuriData, $$RaspunsuriTableReferences),
      RaspunsuriData,
      PrefetchHooks Function({bool profilId})
    >;
typedef $$SeturiZilniceTableCreateCompanionBuilder = SeturiZilniceCompanion Function({
  required int profilId,
  required String zi,
  required String temaId,
  required String itemi,
  Value<int> progres,
  Value<int?> autoevaluare,
  Value<String?> stickerId,
  Value<int> rowid,
});
typedef $$SeturiZilniceTableUpdateCompanionBuilder = SeturiZilniceCompanion Function({
  Value<int> profilId,
  Value<String> zi,
  Value<String> temaId,
  Value<String> itemi,
  Value<int> progres,
  Value<int?> autoevaluare,
  Value<String?> stickerId,
  Value<int> rowid,
});

final class $$SeturiZilniceTableReferences extends BaseReferences<_$BazaJoc, $SeturiZilniceTable, SeturiZilniceData> {
  $$SeturiZilniceTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfiluriTable _profilIdTable(_$BazaJoc db) =>
      db.profiluri.createAlias('seturi_zilnice__profil_id__profiluri__id');

  $$ProfiluriTableProcessedTableManager get profilId {
    final $_column = $_itemColumn<int>('profil_id')!;

    final manager = $$ProfiluriTableTableManager($_db, $_db.profiluri).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profilIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$SeturiZilniceTableFilterComposer extends Composer<_$BazaJoc, $SeturiZilniceTable> {
  $$SeturiZilniceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get zi => $composableBuilder(column: $table.zi, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get temaId =>
      $composableBuilder(column: $table.temaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get itemi =>
      $composableBuilder(column: $table.itemi, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progres =>
      $composableBuilder(column: $table.progres, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get autoevaluare =>
      $composableBuilder(column: $table.autoevaluare, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stickerId =>
      $composableBuilder(column: $table.stickerId, builder: (column) => ColumnFilters(column));

  $$ProfiluriTableFilterComposer get profilId {
    final $$ProfiluriTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableFilterComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeturiZilniceTableOrderingComposer extends Composer<_$BazaJoc, $SeturiZilniceTable> {
  $$SeturiZilniceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get zi => $composableBuilder(column: $table.zi, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get temaId =>
      $composableBuilder(column: $table.temaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get itemi =>
      $composableBuilder(column: $table.itemi, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progres =>
      $composableBuilder(column: $table.progres, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get autoevaluare =>
      $composableBuilder(column: $table.autoevaluare, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stickerId =>
      $composableBuilder(column: $table.stickerId, builder: (column) => ColumnOrderings(column));

  $$ProfiluriTableOrderingComposer get profilId {
    final $$ProfiluriTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableOrderingComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeturiZilniceTableAnnotationComposer extends Composer<_$BazaJoc, $SeturiZilniceTable> {
  $$SeturiZilniceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get zi => $composableBuilder(column: $table.zi, builder: (column) => column);

  GeneratedColumn<String> get temaId => $composableBuilder(column: $table.temaId, builder: (column) => column);

  GeneratedColumn<String> get itemi => $composableBuilder(column: $table.itemi, builder: (column) => column);

  GeneratedColumn<int> get progres => $composableBuilder(column: $table.progres, builder: (column) => column);

  GeneratedColumn<int> get autoevaluare => $composableBuilder(column: $table.autoevaluare, builder: (column) => column);

  GeneratedColumn<String> get stickerId => $composableBuilder(column: $table.stickerId, builder: (column) => column);

  $$ProfiluriTableAnnotationComposer get profilId {
    final $$ProfiluriTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableAnnotationComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeturiZilniceTableTableManager
    extends
        RootTableManager<
          _$BazaJoc,
          $SeturiZilniceTable,
          SeturiZilniceData,
          $$SeturiZilniceTableFilterComposer,
          $$SeturiZilniceTableOrderingComposer,
          $$SeturiZilniceTableAnnotationComposer,
          $$SeturiZilniceTableCreateCompanionBuilder,
          $$SeturiZilniceTableUpdateCompanionBuilder,
          (SeturiZilniceData, $$SeturiZilniceTableReferences),
          SeturiZilniceData,
          PrefetchHooks Function({bool profilId})
        > {
  $$SeturiZilniceTableTableManager(_$BazaJoc db, $SeturiZilniceTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SeturiZilniceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$SeturiZilniceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$SeturiZilniceTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> profilId = const Value.absent(),
                Value<String> zi = const Value.absent(),
                Value<String> temaId = const Value.absent(),
                Value<String> itemi = const Value.absent(),
                Value<int> progres = const Value.absent(),
                Value<int?> autoevaluare = const Value.absent(),
                Value<String?> stickerId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeturiZilniceCompanion(
                profilId: profilId,
                zi: zi,
                temaId: temaId,
                itemi: itemi,
                progres: progres,
                autoevaluare: autoevaluare,
                stickerId: stickerId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int profilId,
                required String zi,
                required String temaId,
                required String itemi,
                Value<int> progres = const Value.absent(),
                Value<int?> autoevaluare = const Value.absent(),
                Value<String?> stickerId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeturiZilniceCompanion.insert(
                profilId: profilId,
                zi: zi,
                temaId: temaId,
                itemi: itemi,
                progres: progres,
                autoevaluare: autoevaluare,
                stickerId: stickerId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SeturiZilniceTable, SeturiZilniceData>(table),
                  $$SeturiZilniceTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profilId = false}) {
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
                    if (profilId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profilId,
                        referencedTable: $$SeturiZilniceTableReferences._profilIdTable(db),
                        referencedColumn: $$SeturiZilniceTableReferences._profilIdTable(db).id,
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

typedef $$SeturiZilniceTableProcessedTableManager =
    ProcessedTableManager<
      _$BazaJoc,
      $SeturiZilniceTable,
      SeturiZilniceData,
      $$SeturiZilniceTableFilterComposer,
      $$SeturiZilniceTableOrderingComposer,
      $$SeturiZilniceTableAnnotationComposer,
      $$SeturiZilniceTableCreateCompanionBuilder,
      $$SeturiZilniceTableUpdateCompanionBuilder,
      (SeturiZilniceData, $$SeturiZilniceTableReferences),
      SeturiZilniceData,
      PrefetchHooks Function({bool profilId})
    >;
typedef $$StickereTableCreateCompanionBuilder = StickereCompanion Function({
  required int profilId,
  required String stickerId,
  required DateTime obtinutLa,
  Value<int> rowid,
});
typedef $$StickereTableUpdateCompanionBuilder = StickereCompanion Function({
  Value<int> profilId,
  Value<String> stickerId,
  Value<DateTime> obtinutLa,
  Value<int> rowid,
});

final class $$StickereTableReferences extends BaseReferences<_$BazaJoc, $StickereTable, StickereData> {
  $$StickereTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfiluriTable _profilIdTable(_$BazaJoc db) => db.profiluri.createAlias('stickere__profil_id__profiluri__id');

  $$ProfiluriTableProcessedTableManager get profilId {
    final $_column = $_itemColumn<int>('profil_id')!;

    final manager = $$ProfiluriTableTableManager($_db, $_db.profiluri).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profilIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$StickereTableFilterComposer extends Composer<_$BazaJoc, $StickereTable> {
  $$StickereTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get stickerId =>
      $composableBuilder(column: $table.stickerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get obtinutLa =>
      $composableBuilder(column: $table.obtinutLa, builder: (column) => ColumnFilters(column));

  $$ProfiluriTableFilterComposer get profilId {
    final $$ProfiluriTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableFilterComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StickereTableOrderingComposer extends Composer<_$BazaJoc, $StickereTable> {
  $$StickereTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get stickerId =>
      $composableBuilder(column: $table.stickerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get obtinutLa =>
      $composableBuilder(column: $table.obtinutLa, builder: (column) => ColumnOrderings(column));

  $$ProfiluriTableOrderingComposer get profilId {
    final $$ProfiluriTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableOrderingComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StickereTableAnnotationComposer extends Composer<_$BazaJoc, $StickereTable> {
  $$StickereTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get stickerId => $composableBuilder(column: $table.stickerId, builder: (column) => column);

  GeneratedColumn<DateTime> get obtinutLa => $composableBuilder(column: $table.obtinutLa, builder: (column) => column);

  $$ProfiluriTableAnnotationComposer get profilId {
    final $$ProfiluriTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profilId,
      referencedTable: $db.profiluri,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ProfiluriTableAnnotationComposer(
            $db: $db,
            $table: $db.profiluri,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StickereTableTableManager
    extends
        RootTableManager<
          _$BazaJoc,
          $StickereTable,
          StickereData,
          $$StickereTableFilterComposer,
          $$StickereTableOrderingComposer,
          $$StickereTableAnnotationComposer,
          $$StickereTableCreateCompanionBuilder,
          $$StickereTableUpdateCompanionBuilder,
          (StickereData, $$StickereTableReferences),
          StickereData,
          PrefetchHooks Function({bool profilId})
        > {
  $$StickereTableTableManager(_$BazaJoc db, $StickereTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$StickereTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$StickereTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$StickereTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> profilId = const Value.absent(),
            Value<String> stickerId = const Value.absent(),
            Value<DateTime> obtinutLa = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => StickereCompanion(profilId: profilId, stickerId: stickerId, obtinutLa: obtinutLa, rowid: rowid),
          createCompanionCallback: ({
            required int profilId,
            required String stickerId,
            required DateTime obtinutLa,
            Value<int> rowid = const Value.absent(),
          }) => StickereCompanion.insert(profilId: profilId, stickerId: stickerId, obtinutLa: obtinutLa, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$StickereTable, StickereData>(table), $$StickereTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({profilId = false}) {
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
                    if (profilId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profilId,
                        referencedTable: $$StickereTableReferences._profilIdTable(db),
                        referencedColumn: $$StickereTableReferences._profilIdTable(db).id,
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

typedef $$StickereTableProcessedTableManager =
    ProcessedTableManager<
      _$BazaJoc,
      $StickereTable,
      StickereData,
      $$StickereTableFilterComposer,
      $$StickereTableOrderingComposer,
      $$StickereTableAnnotationComposer,
      $$StickereTableCreateCompanionBuilder,
      $$StickereTableUpdateCompanionBuilder,
      (StickereData, $$StickereTableReferences),
      StickereData,
      PrefetchHooks Function({bool profilId})
    >;

class $BazaJocManager {
  final _$BazaJoc _db;
  $BazaJocManager(this._db);
  $$ProfiluriTableTableManager get profiluri => $$ProfiluriTableTableManager(_db, _db.profiluri);
  $$SetariTableTableManager get setari => $$SetariTableTableManager(_db, _db.setari);
  $$StariAbilitatiTableTableManager get stariAbilitati => $$StariAbilitatiTableTableManager(_db, _db.stariAbilitati);
  $$RaspunsuriTableTableManager get raspunsuri => $$RaspunsuriTableTableManager(_db, _db.raspunsuri);
  $$SeturiZilniceTableTableManager get seturiZilnice => $$SeturiZilniceTableTableManager(_db, _db.seturiZilnice);
  $$StickereTableTableManager get stickere => $$StickereTableTableManager(_db, _db.stickere);
}
