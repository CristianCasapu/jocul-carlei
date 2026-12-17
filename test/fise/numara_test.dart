import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/continut/obiecte.dart';
import 'package:jocul_carlei/fise/numara/generator.dart';
import 'package:jocul_carlei/motor/aleator.dart';

import '../helpers/obiecte.dart';

void main() {
  final g = GeneratorNumara();
  final c = contextTest();

  test('aceeași sămânță și nivel → aceeași fișă', () {
    final a = g.genereaza(3, Aleator(5), c), b = g.genereaza(3, Aleator(5), c);
    expect(a.obiect.id, b.obiect.id);
    expect(a.n, b.n);
    expect(a.variante, b.variante);
    expect(a.pozitii, b.pozitii);
  });

  test('proprietăți pe 300 de semințe × fiecare nivel', () {
    for (var nivel = 0; nivel < g.niveluri.length; nivel++) {
      final k = g.niveluri[nivel].k;
      for (var s = 0; s < 300; s++) {
        final f = g.genereaza(nivel, Aleator(s), c);
        final (lo, hi) = GeneratorNumara.interval[nivel];
        expect(f.n, inInclusiveRange(lo, hi));
        expect(f.variante.length, k);
        expect(f.variante.where((v) => v == f.n).length, 1);
        expect(f.variante.toSet().length, k);
        expect(f.variante.every((v) => v >= 1), isTrue);
        expect([...f.variante]..sort(), f.variante);
        expect(f.pozitii.length, f.n);
        expect(f.obiect.numarabil, isTrue);
        for (var i = 0; i < f.n; i++) {
          for (var j = i + 1; j < f.n; j++) {
            expect((f.pozitii[i] - f.pozitii[j]).distance, greaterThanOrEqualTo(f.diametru - 1e-6));
          }
        }
      }
    }
  });

  test('dificultatea crește cu nivelul', () {
    final d = g.niveluri.map((n) => n.d).toList();
    expect([...d]..sort(), d);
  });

  test('instrucțiunea acordă: „Câți urși vezi?”, „Câte mere vezi?”', () {
    final toate = [for (var s = 0; s < 400; s++) g.genereaza(2, Aleator(s), c)];
    final urs = toate.firstWhere((f) => f.obiect.id == 'urs');
    final mar = toate.firstWhere((f) => f.obiect.id == 'mar');
    expect(urs.instructiune, 'Câți urși vezi? Atinge cifra potrivită.');
    expect(mar.instructiune, 'Câte mere vezi? Atinge cifra potrivită.');
  });

  test('obiectele temei sunt preferate', () {
    final ct = contextTest(tema: [Categorie.iarna]);
    final iarna = [for (var s = 0; s < 200; s++) g.genereaza(2, Aleator(s), ct)]
        .where((f) => f.obiect.categorie == Categorie.iarna)
        .length;
    expect(iarna, greaterThan(100));
  });
}
