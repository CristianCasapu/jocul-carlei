import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/db/baza.dart';

import 'generated/schema.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('schema curentă corespunde dump-ului v1', () async {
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
}
