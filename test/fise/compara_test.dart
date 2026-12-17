import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/text/gramatica.dart';
import 'package:jocul_carlei/fise/compara/generator.dart';
import 'package:jocul_carlei/motor/aleator.dart';

import '../helpers/obiecte.dart';

void main() {
  final g = GeneratorCompara();
  final c = contextTest();

  test('proprietăți pe 300 de semințe × fiecare nivel', () {
    for (var nivel = 0; nivel < g.niveluri.length; nivel++) {
      for (var s = 0; s < 300; s++) {
        final f = g.genereaza(nivel, Aleator(s), c);
        final gr = f.grupuri;
        expect(gr.length, g.niveluri[nivel].k);
        expect(gr.every((x) => x >= 1), isTrue);
        expect(f.pozitii.length, gr.length);
        for (var i = 0; i < gr.length; i++) {
          expect(f.pozitii[i].length, gr[i]);
        }
        switch (f.intrebare) {
          case Intrebare.maiMulte:
            final m = gr.reduce((a, b) => a > b ? a : b);
            expect(gr.where((x) => x == m).length, 1);
            expect(gr[f.corect], m);
          case Intrebare.maiPutine:
            final m = gr.reduce((a, b) => a < b ? a : b);
            expect(gr.where((x) => x == m).length, 1);
            expect(gr[f.corect], m);
          case Intrebare.totAtatea:
            expect(f.model, isNotNull);
            expect(gr.where((x) => x == f.model).length, 1);
            expect(gr[f.corect], f.model);
        }
        if (nivel <= 1) expect((gr[0] - gr[1]).abs(), greaterThanOrEqualTo(3));
        if (nivel == 0) expect(f.intrebare, Intrebare.maiMulte);
        if (nivel == 1) expect(f.intrebare, Intrebare.maiPutine);
        if (nivel == 3) expect((gr[0] - gr[1]).abs(), 1);
        expect(gr.every((x) => x <= GeneratorCompara.maxim[nivel]), isTrue);
      }
    }
  });

  test('răspunsul corect nu e mereu în aceeași parte', () {
    final p = {for (var s = 0; s < 50; s++) g.genereaza(0, Aleator(s), c).corect};
    expect(p, {0, 1});
  });

  test('instrucțiunea', () {
    final f = [for (var s = 0; s < 400; s++) g.genereaza(0, Aleator(s), c)].firstWhere((f) => f.obiect.id == 'mar');
    expect(f.instructiune, 'Unde sunt mai multe mere?');
  });

  test('instrucțiunea acordă „mulți/multe” cu genul obiectului', () {
    for (var z = 0; z < 60; z++) {
      final f = g.genereaza(0, Aleator(z), c);
      final m = f.obiect.gen == GenGramatical.masculin;
      expect(f.instructiune, contains(m ? 'mai mulți ' : 'mai multe '));
    }
  });

  test('„tot atâția brazi”, dar „tot atâtea mere”', () {
    var masculine = 0;
    for (var z = 0; z < 100; z++) {
      final f = g.genereaza(4, Aleator(z), c);
      final m = f.obiect.gen == GenGramatical.masculin;
      if (m) masculine++;
      expect(f.instructiune, contains(m ? 'tot atâția ' : 'tot atâtea '));
    }
    expect(masculine, greaterThan(0));
  });
}
