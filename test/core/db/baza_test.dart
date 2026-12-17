import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/db/baza.dart';

ProfiluriCompanion profilNou({DateTime? declaratLa, DateTime? nastere}) =>
    ProfiluriCompanion.insert(
      nume: 'Carla',
      gen: 'fata',
      varstaDeclarata: 4,
      declaratLa: declaratLa ?? DateTime(2026, 12, 17),
      dataNasterii: Value(nastere),
      avatar: 'vulpita',
      culoare: 0,
      numeEducatoare: 'Doamna Ana',
      infatisareEducatoare: 'educatoare-1',
      setSunete: 'blande',
      ordine: 0,
    );

void main() {
  late BazaJoc baza;
  setUp(() => baza = BazaJoc(NativeDatabase.memory()));
  tearDown(() => baza.close());

  test('schema 1', () => expect(baza.schemaVersion, 1));

  test('inserează și citește un profil', () async {
    final id = await baza.into(baza.profiluri).insert(profilNou());
    final p = await (baza.select(baza.profiluri)..where((t) => t.id.equals(id)))
        .getSingle();
    expect(p.nume, 'Carla');
    expect(p.gen, 'fata');
    expect(p.dataNasterii, isNull);
    expect(p.creatLa, isNotNull);
  });

  test('numele gol sau mai lung de 20 e refuzat de schemă', () async {
    await expectLater(
        baza.into(baza.profiluri).insert(profilNou().copyWith(nume: const Value(''))),
        throwsA(anything));
    await expectLater(
        baza.into(baza.profiluri)
            .insert(profilNou().copyWith(nume: Value('a' * 21))),
        throwsA(anything));
  });

  test('setările se scriu și se citesc după cheie', () async {
    await baza.into(baza.setari).insertOnConflictUpdate(
        SetariCompanion.insert(cheie: 'atingere', valoare: '{"mod":"dubla"}'));
    final s = await baza.select(baza.setari).getSingle();
    expect(s.valoare, '{"mod":"dubla"}');
  });

  group('varstaCurenta', () {
    Profil p({DateTime? nastere, int declarata = 4}) => Profil(
          id: 1,
          nume: 'Carla',
          gen: 'fata',
          varstaDeclarata: declarata,
          declaratLa: DateTime(2026, 12, 17),
          dataNasterii: nastere,
          avatar: 'vulpita',
          culoare: 0,
          numeEducatoare: 'Doamna Ana',
          infatisareEducatoare: 'educatoare-1',
          setSunete: 'blande',
          ordine: 0,
          creatLa: DateTime(2026, 12, 17),
        );

    test('din vârsta declarată + anii trecuți', () {
      expect(varstaCurenta(p(), DateTime(2026, 12, 17)), 4);
      expect(varstaCurenta(p(), DateTime(2027, 12, 16)), 4);
      expect(varstaCurenta(p(), DateTime(2027, 12, 17)), 5);
    });

    test('din data nașterii, când există', () {
      expect(varstaCurenta(p(nastere: DateTime(2021, 6, 1)), DateTime(2026, 12, 17)), 5);
      expect(varstaCurenta(p(nastere: DateTime(2021, 12, 18)), DateTime(2026, 12, 17)), 4);
    });

    test('limitată la 3–7', () {
      expect(varstaCurenta(p(declarata: 6), DateTime(2030, 1, 1)), 7);
      expect(varstaCurenta(p(nastere: DateTime(2025, 1, 1)), DateTime(2026, 12, 17)), 3);
    });
  });
}
