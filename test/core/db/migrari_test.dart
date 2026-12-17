import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/db/baza.dart';

import 'baza/generated/schema.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('schema creată din v1 se validează', () async {
    final schema = await verifier.schemaAt(1);
    final baza = BazaJoc(schema.newConnection());
    await verifier.migrateAndValidate(baza, 1);
    await baza.close();
  });

  test('versiunea din cod are dump în drift_schemas', () async {
    final baza = BazaJoc(NativeDatabase.memory());
    expect(GeneratedHelper.versions, contains(baza.schemaVersion));
    await baza.close();
  });

  test('v1 → v2 păstrează profilurile și setările', () async {
    final schema = await verifier.schemaAt(1);
    schema.rawDatabase.execute(
      "INSERT INTO profiluri (nume, gen, varsta_declarata, declarat_la, avatar, culoare, nume_educatoare, "
      "infatisare_educatoare, set_sunete, ordine, creat_la) VALUES ('Carla', 'fata', 5, 1700000000, 'vulpita', 1, "
      "'Ana', 'educatoare-1', 'bule', 0, 1700000000)",
    );
    schema.rawDatabase.execute("INSERT INTO setari (cheie, valoare) VALUES ('modAtingere', 'dubla')");
    final baza = BazaJoc(schema.newConnection());
    await verifier.migrateAndValidate(baza, 2);
    final p = await baza.select(baza.profiluri).getSingle();
    expect(p.nume, 'Carla');
    expect(p.numeEducatoare, 'Ana');
    expect((await baza.select(baza.setari).getSingle()).valoare, 'dubla');
    expect(await baza.select(baza.stariAbilitati).get(), isEmpty);
    await baza.close();
  });
}
