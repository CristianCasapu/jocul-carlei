import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/continut/obiecte.dart';
import 'package:jocul_carlei/motor/calendar.dart';

void main() {
  final c = Calendar.dinJson(jsonDecode(File('assets/data/calendar.json').readAsStringSync()) as Map<String, Object?>);

  test('Paștele ortodox', () {
    expect(pasteOrtodox(2026), DateTime(2026, 4, 12));
    expect(pasteOrtodox(2027), DateTime(2027, 5, 2));
    expect(pasteOrtodox(2028), DateTime(2028, 4, 16));
  });

  test('sărbătorile au prioritate pe intervalul lor', () {
    expect(temaZilei(c, DateTime(2026, 12, 6)).id, 'mos-nicolae');
    expect(temaZilei(c, DateTime(2026, 12, 1)).id, '1-decembrie');
    expect(temaZilei(c, DateTime(2026, 12, 24)).id, 'craciun');
    expect(temaZilei(c, DateTime(2027, 3, 1)).id, 'martisor');
    expect(temaZilei(c, DateTime(2027, 3, 8)).id, '8-martie');
    expect(temaZilei(c, DateTime(2027, 5, 2)).id, 'paste');
    expect(temaZilei(c, DateTime(2027, 4, 26)).id, 'paste');
    expect(temaZilei(c, DateTime(2027, 6, 1)).id, 'ziua-copilului');
    expect(temaZilei(c, DateTime(2027, 6, 24)).id, 'ziua-iei');
  });

  test('o zi obișnuită de octombrie → un proiect potrivit toamnei', () {
    for (var z = 1; z <= 31; z++) {
      final t = temaZilei(c, DateTime(2026, 10, z));
      expect(t.anotimp, Anotimp.toamna);
      expect(c.proiecte.firstWhere((p) => p.id == t.id).anotimpuri, contains(Anotimp.toamna));
    }
  });

  test('proiectul ține o săptămână întreagă și se schimbă săptămâna următoare', () {
    final luni = DateTime(2026, 10, 5);
    final ids = {for (var i = 0; i < 7; i++) temaZilei(c, luni.add(Duration(days: i))).id};
    expect(ids.length, 1);
    expect(temaZilei(c, DateTime(2026, 10, 12)).id, isNot(ids.single));
  });

  test('iarna nu apare vara și nici „Vom fi școlari” toamna', () {
    for (var z = 0; z < 365; z++) {
      final zi = DateTime(2027, 1, 1).add(Duration(days: z));
      final t = temaZilei(c, zi);
      if (zi.month >= 6 && zi.month <= 8) expect(t.id, isNot('iarna'));
      if (zi.month >= 9 && zi.month <= 11) expect(t.id, isNot('scolari'));
      expect(t.categorii, isNotEmpty);
      expect(t.cifra, inInclusiveRange(1, 10));
    }
  });

  test('săptămâna ISO', () {
    expect(saptamanaIso(DateTime(2026, 1, 1)), 1);
    expect(saptamanaIso(DateTime(2027, 1, 1)), 53);
    expect(saptamanaIso(DateTime(2026, 12, 17)), 51);
  });

  test('categoriile se citesc în enum', () {
    expect(temaZilei(c, DateTime(2026, 12, 24)).categorii, [Categorie.iarna, Categorie.jucarii]);
  });
}
