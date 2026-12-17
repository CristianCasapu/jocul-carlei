// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baza.dart';

// ignore_for_file: type=lint
class $ProfiluriTable extends Profiluri
    with TableInfo<$ProfiluriTable, Profil> {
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _numeMeta = const VerificationMeta('nume');
  @override
  late final GeneratedColumn<String> nume = GeneratedColumn<String>(
    'nume',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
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
  static const VerificationMeta _varstaDeclarataMeta = const VerificationMeta(
    'varstaDeclarata',
  );
  @override
  late final GeneratedColumn<int> varstaDeclarata = GeneratedColumn<int>(
    'varsta_declarata',
    aliasedName,
    false,
    check: () => ComparableExpr(varstaDeclarata).isBetweenValues(3, 6),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _declaratLaMeta = const VerificationMeta(
    'declaratLa',
  );
  @override
  late final GeneratedColumn<DateTime> declaratLa = GeneratedColumn<DateTime>(
    'declarat_la',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataNasteriiMeta = const VerificationMeta(
    'dataNasterii',
  );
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
  static const VerificationMeta _culoareMeta = const VerificationMeta(
    'culoare',
  );
  @override
  late final GeneratedColumn<int> culoare = GeneratedColumn<int>(
    'culoare',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numeEducatoareMeta = const VerificationMeta(
    'numeEducatoare',
  );
  @override
  late final GeneratedColumn<String> numeEducatoare = GeneratedColumn<String>(
    'nume_educatoare',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _infatisareEducatoareMeta =
      const VerificationMeta('infatisareEducatoare');
  @override
  late final GeneratedColumn<String> infatisareEducatoare =
      GeneratedColumn<String>(
        'infatisare_educatoare',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _setSuneteMeta = const VerificationMeta(
    'setSunete',
  );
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
  static const VerificationMeta _creatLaMeta = const VerificationMeta(
    'creatLa',
  );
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
  VerificationContext validateIntegrity(
    Insertable<Profil> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nume')) {
      context.handle(
        _numeMeta,
        nume.isAcceptableOrUnknown(data['nume']!, _numeMeta),
      );
    } else if (isInserting) {
      context.missing(_numeMeta);
    }
    if (data.containsKey('gen')) {
      context.handle(
        _genMeta,
        gen.isAcceptableOrUnknown(data['gen']!, _genMeta),
      );
    } else if (isInserting) {
      context.missing(_genMeta);
    }
    if (data.containsKey('varsta_declarata')) {
      context.handle(
        _varstaDeclarataMeta,
        varstaDeclarata.isAcceptableOrUnknown(
          data['varsta_declarata']!,
          _varstaDeclarataMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_varstaDeclarataMeta);
    }
    if (data.containsKey('declarat_la')) {
      context.handle(
        _declaratLaMeta,
        declaratLa.isAcceptableOrUnknown(data['declarat_la']!, _declaratLaMeta),
      );
    } else if (isInserting) {
      context.missing(_declaratLaMeta);
    }
    if (data.containsKey('data_nasterii')) {
      context.handle(
        _dataNasteriiMeta,
        dataNasterii.isAcceptableOrUnknown(
          data['data_nasterii']!,
          _dataNasteriiMeta,
        ),
      );
    }
    if (data.containsKey('avatar')) {
      context.handle(
        _avatarMeta,
        avatar.isAcceptableOrUnknown(data['avatar']!, _avatarMeta),
      );
    } else if (isInserting) {
      context.missing(_avatarMeta);
    }
    if (data.containsKey('culoare')) {
      context.handle(
        _culoareMeta,
        culoare.isAcceptableOrUnknown(data['culoare']!, _culoareMeta),
      );
    } else if (isInserting) {
      context.missing(_culoareMeta);
    }
    if (data.containsKey('nume_educatoare')) {
      context.handle(
        _numeEducatoareMeta,
        numeEducatoare.isAcceptableOrUnknown(
          data['nume_educatoare']!,
          _numeEducatoareMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_numeEducatoareMeta);
    }
    if (data.containsKey('infatisare_educatoare')) {
      context.handle(
        _infatisareEducatoareMeta,
        infatisareEducatoare.isAcceptableOrUnknown(
          data['infatisare_educatoare']!,
          _infatisareEducatoareMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_infatisareEducatoareMeta);
    }
    if (data.containsKey('set_sunete')) {
      context.handle(
        _setSuneteMeta,
        setSunete.isAcceptableOrUnknown(data['set_sunete']!, _setSuneteMeta),
      );
    } else if (isInserting) {
      context.missing(_setSuneteMeta);
    }
    if (data.containsKey('ordine')) {
      context.handle(
        _ordineMeta,
        ordine.isAcceptableOrUnknown(data['ordine']!, _ordineMeta),
      );
    } else if (isInserting) {
      context.missing(_ordineMeta);
    }
    if (data.containsKey('creat_la')) {
      context.handle(
        _creatLaMeta,
        creatLa.isAcceptableOrUnknown(data['creat_la']!, _creatLaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profil map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profil(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nume: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nume'],
      )!,
      gen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gen'],
      )!,
      varstaDeclarata: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}varsta_declarata'],
      )!,
      declaratLa: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}declarat_la'],
      )!,
      dataNasterii: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_nasterii'],
      ),
      avatar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar'],
      )!,
      culoare: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}culoare'],
      )!,
      numeEducatoare: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nume_educatoare'],
      )!,
      infatisareEducatoare: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}infatisare_educatoare'],
      )!,
      setSunete: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_sunete'],
      )!,
      ordine: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordine'],
      )!,
      creatLa: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creat_la'],
      )!,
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
      dataNasterii: dataNasterii == null && nullToAbsent
          ? const Value.absent()
          : Value(dataNasterii),
      avatar: Value(avatar),
      culoare: Value(culoare),
      numeEducatoare: Value(numeEducatoare),
      infatisareEducatoare: Value(infatisareEducatoare),
      setSunete: Value(setSunete),
      ordine: Value(ordine),
      creatLa: Value(creatLa),
    );
  }

  factory Profil.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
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
      infatisareEducatoare: serializer.fromJson<String>(
        json['infatisareEducatoare'],
      ),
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
      varstaDeclarata: data.varstaDeclarata.present
          ? data.varstaDeclarata.value
          : this.varstaDeclarata,
      declaratLa: data.declaratLa.present
          ? data.declaratLa.value
          : this.declaratLa,
      dataNasterii: data.dataNasterii.present
          ? data.dataNasterii.value
          : this.dataNasterii,
      avatar: data.avatar.present ? data.avatar.value : this.avatar,
      culoare: data.culoare.present ? data.culoare.value : this.culoare,
      numeEducatoare: data.numeEducatoare.present
          ? data.numeEducatoare.value
          : this.numeEducatoare,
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
      if (infatisareEducatoare != null)
        'infatisare_educatoare': infatisareEducatoare,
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
      map['infatisare_educatoare'] = Variable<String>(
        infatisareEducatoare.value,
      );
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
  static const VerificationMeta _valoareMeta = const VerificationMeta(
    'valoare',
  );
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
  VerificationContext validateIntegrity(
    Insertable<Setare> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cheie')) {
      context.handle(
        _cheieMeta,
        cheie.isAcceptableOrUnknown(data['cheie']!, _cheieMeta),
      );
    } else if (isInserting) {
      context.missing(_cheieMeta);
    }
    if (data.containsKey('valoare')) {
      context.handle(
        _valoareMeta,
        valoare.isAcceptableOrUnknown(data['valoare']!, _valoareMeta),
      );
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
      cheie: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cheie'],
      )!,
      valoare: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valoare'],
      )!,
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

  factory Setare.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setare(
      cheie: serializer.fromJson<String>(json['cheie']),
      valoare: serializer.fromJson<String>(json['valoare']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cheie': serializer.toJson<String>(cheie),
      'valoare': serializer.toJson<String>(valoare),
    };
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
      identical(this, other) ||
      (other is Setare &&
          other.cheie == this.cheie &&
          other.valoare == this.valoare);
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
  SetariCompanion.insert({
    required String cheie,
    required String valoare,
    this.rowid = const Value.absent(),
  }) : cheie = Value(cheie),
       valoare = Value(valoare);
  static Insertable<Setare> custom({
    Expression<String>? cheie,
    Expression<String>? valoare,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cheie != null) 'cheie': cheie,
      if (valoare != null) 'valoare': valoare,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SetariCompanion copyWith({
    Value<String>? cheie,
    Value<String>? valoare,
    Value<int>? rowid,
  }) {
    return SetariCompanion(
      cheie: cheie ?? this.cheie,
      valoare: valoare ?? this.valoare,
      rowid: rowid ?? this.rowid,
    );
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

abstract class _$BazaJoc extends GeneratedDatabase {
  _$BazaJoc(QueryExecutor e) : super(e);
  $BazaJocManager get managers => $BazaJocManager(this);
  late final $ProfiluriTable profiluri = $ProfiluriTable(this);
  late final $SetariTable setari = $SetariTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [profiluri, setari];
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

class $$ProfiluriTableFilterComposer
    extends Composer<_$BazaJoc, $ProfiluriTable> {
  $$ProfiluriTableFilterComposer({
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

  ColumnFilters<String> get nume => $composableBuilder(
    column: $table.nume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gen => $composableBuilder(
    column: $table.gen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get varstaDeclarata => $composableBuilder(
    column: $table.varstaDeclarata,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get declaratLa => $composableBuilder(
    column: $table.declaratLa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataNasterii => $composableBuilder(
    column: $table.dataNasterii,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get culoare => $composableBuilder(
    column: $table.culoare,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get numeEducatoare => $composableBuilder(
    column: $table.numeEducatoare,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get infatisareEducatoare => $composableBuilder(
    column: $table.infatisareEducatoare,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setSunete => $composableBuilder(
    column: $table.setSunete,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordine => $composableBuilder(
    column: $table.ordine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creatLa => $composableBuilder(
    column: $table.creatLa,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfiluriTableOrderingComposer
    extends Composer<_$BazaJoc, $ProfiluriTable> {
  $$ProfiluriTableOrderingComposer({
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

  ColumnOrderings<String> get nume => $composableBuilder(
    column: $table.nume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gen => $composableBuilder(
    column: $table.gen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get varstaDeclarata => $composableBuilder(
    column: $table.varstaDeclarata,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get declaratLa => $composableBuilder(
    column: $table.declaratLa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataNasterii => $composableBuilder(
    column: $table.dataNasterii,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get culoare => $composableBuilder(
    column: $table.culoare,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numeEducatoare => $composableBuilder(
    column: $table.numeEducatoare,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get infatisareEducatoare => $composableBuilder(
    column: $table.infatisareEducatoare,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setSunete => $composableBuilder(
    column: $table.setSunete,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordine => $composableBuilder(
    column: $table.ordine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creatLa => $composableBuilder(
    column: $table.creatLa,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfiluriTableAnnotationComposer
    extends Composer<_$BazaJoc, $ProfiluriTable> {
  $$ProfiluriTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nume =>
      $composableBuilder(column: $table.nume, builder: (column) => column);

  GeneratedColumn<String> get gen =>
      $composableBuilder(column: $table.gen, builder: (column) => column);

  GeneratedColumn<int> get varstaDeclarata => $composableBuilder(
    column: $table.varstaDeclarata,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get declaratLa => $composableBuilder(
    column: $table.declaratLa,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dataNasterii => $composableBuilder(
    column: $table.dataNasterii,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => column);

  GeneratedColumn<int> get culoare =>
      $composableBuilder(column: $table.culoare, builder: (column) => column);

  GeneratedColumn<String> get numeEducatoare => $composableBuilder(
    column: $table.numeEducatoare,
    builder: (column) => column,
  );

  GeneratedColumn<String> get infatisareEducatoare => $composableBuilder(
    column: $table.infatisareEducatoare,
    builder: (column) => column,
  );

  GeneratedColumn<String> get setSunete =>
      $composableBuilder(column: $table.setSunete, builder: (column) => column);

  GeneratedColumn<int> get ordine =>
      $composableBuilder(column: $table.ordine, builder: (column) => column);

  GeneratedColumn<DateTime> get creatLa =>
      $composableBuilder(column: $table.creatLa, builder: (column) => column);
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
          (Profil, BaseReferences<_$BazaJoc, $ProfiluriTable, Profil>),
          Profil,
          PrefetchHooks Function()
        > {
  $$ProfiluriTableTableManager(_$BazaJoc db, $ProfiluriTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfiluriTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfiluriTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfiluriTableAnnotationComposer($db: db, $table: table),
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
              .map(
                (e) => (
                  e.readTable<$ProfiluriTable, Profil>(table),
                  BaseReferences<_$BazaJoc, $ProfiluriTable, Profil>(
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
      (Profil, BaseReferences<_$BazaJoc, $ProfiluriTable, Profil>),
      Profil,
      PrefetchHooks Function()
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
  ColumnFilters<String> get cheie => $composableBuilder(
    column: $table.cheie,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valoare => $composableBuilder(
    column: $table.valoare,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SetariTableOrderingComposer extends Composer<_$BazaJoc, $SetariTable> {
  $$SetariTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cheie => $composableBuilder(
    column: $table.cheie,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valoare => $composableBuilder(
    column: $table.valoare,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SetariTableAnnotationComposer
    extends Composer<_$BazaJoc, $SetariTable> {
  $$SetariTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cheie =>
      $composableBuilder(column: $table.cheie, builder: (column) => column);

  GeneratedColumn<String> get valoare =>
      $composableBuilder(column: $table.valoare, builder: (column) => column);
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
          createFilteringComposer: () =>
              $$SetariTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SetariTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SetariTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> cheie = const Value.absent(),
            Value<String> valoare = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SetariCompanion(cheie: cheie, valoare: valoare, rowid: rowid),
          createCompanionCallback:
              ({
                required String cheie,
                required String valoare,
                Value<int> rowid = const Value.absent(),
              }) => SetariCompanion.insert(
                cheie: cheie,
                valoare: valoare,
                rowid: rowid,
              ),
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

class $BazaJocManager {
  final _$BazaJoc _db;
  $BazaJocManager(this._db);
  $$ProfiluriTableTableManager get profiluri =>
      $$ProfiluriTableTableManager(_db, _db.profiluri);
  $$SetariTableTableManager get setari =>
      $$SetariTableTableManager(_db, _db.setari);
}
