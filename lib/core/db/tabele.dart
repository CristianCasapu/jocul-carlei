// Constrângerile drift (.check) se referă la propria coloană.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

@DataClassName('Profil')
class Profiluri extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nume => text().withLength(min: 1, max: 20)();
  TextColumn get gen => text().check(gen.isIn(const ['baiat', 'fata']))();
  IntColumn get varstaDeclarata => integer().check(varstaDeclarata.isBetweenValues(3, 6))();
  DateTimeColumn get declaratLa => dateTime()();
  DateTimeColumn get dataNasterii => dateTime().nullable()();
  TextColumn get avatar => text()();
  IntColumn get culoare => integer()();
  TextColumn get numeEducatoare => text()();
  TextColumn get infatisareEducatoare => text()();
  TextColumn get setSunete => text()();
  IntColumn get ordine => integer()();
  DateTimeColumn get creatLa => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('Setare')
class Setari extends Table {
  TextColumn get cheie => text()();
  TextColumn get valoare => text()();

  @override
  Set<Column<Object>> get primaryKey => {cheie};
}

/// θ, numărul de răspunsuri și cutia Leitner, pe copil și abilitate.
class StariAbilitati extends Table {
  IntColumn get profilId => integer().references(Profiluri, #id, onDelete: KeyAction.cascade)();
  TextColumn get abilitate => text()();
  RealColumn get theta => real()();
  IntColumn get n => integer().withDefault(const Constant(0))();
  DateTimeColumn get ultimaData => dateTime().nullable()();
  IntColumn get cutie => integer().withDefault(const Constant(1))();
  DateTimeColumn get scadenta => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {profilId, abilitate};
}

/// Jurnal compact al răspunsurilor (pentru progres și calibrare).
class Raspunsuri extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get profilId => integer().references(Profiluri, #id, onDelete: KeyAction.cascade)();
  TextColumn get abilitate => text()();
  TextColumn get generator => text()();
  IntColumn get nivel => integer()();
  RealColumn get d => real()();
  RealColumn get scor => real()();
  IntColumn get ajutoare => integer()();
  BoolColumn get filtrat => boolean()();
  DateTimeColumn get la => dateTime()();
}

/// Setul zilei, păstrat ca să rămână același toată ziua și să se poată relua.
class SeturiZilnice extends Table {
  IntColumn get profilId => integer().references(Profiluri, #id, onDelete: KeyAction.cascade)();
  TextColumn get zi => text()();
  TextColumn get temaId => text()();
  TextColumn get itemi => text()();
  IntColumn get progres => integer().withDefault(const Constant(0))();
  IntColumn get autoevaluare => integer().nullable()();
  TextColumn get stickerId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {profilId, zi};
}

class Stickere extends Table {
  IntColumn get profilId => integer().references(Profiluri, #id, onDelete: KeyAction.cascade)();
  TextColumn get stickerId => text()();
  DateTimeColumn get obtinutLa => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {profilId, stickerId};
}
