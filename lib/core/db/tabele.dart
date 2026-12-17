// Constrângerile drift (.check) se referă la propria coloană.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

@DataClassName('Profil')
class Profiluri extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nume => text().withLength(min: 1, max: 20)();
  TextColumn get gen => text().check(gen.isIn(const ['baiat', 'fata']))();
  IntColumn get varstaDeclarata =>
      integer().check(varstaDeclarata.isBetweenValues(3, 6))();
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
