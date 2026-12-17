import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/fise/culori/generator.dart';
import 'package:jocul_carlei/fise/culori_joc.dart';
import 'package:jocul_carlei/fise/forme/generator.dart';
import 'package:jocul_carlei/motor/aleator.dart';

import '../helpers/obiecte.dart';

void main() {
  final c = contextTest();

  group('forme', () {
    final g = GeneratorForme();
    test('proprietăți pe 300 de semințe × fiecare nivel', () {
      for (var nivel = 0; nivel < g.niveluri.length; nivel++) {
        for (var s = 0; s < 300; s++) {
          final f = g.genereaza(nivel, Aleator(s), c);
          expect(f.elemente.length, g.niveluri[nivel].k);
          final potrivite = [
            for (var i = 0; i < f.elemente.length; i++)
              if (f.potrivit(f.elemente[i])) i,
          ];
          expect(potrivite, [f.corect], reason: 'nivel $nivel sămânța $s');
          if (nivel <= 2) {
            expect(f.elemente.map((e) => e.forma).toSet().length, f.elemente.length);
          }
          if (nivel == 0) expect(f.tinta.forma, Forma.cerc);
        }
      }
    });
    test('instrucțiunile', () {
      expect(g.genereaza(0, Aleator(1), c).instructiune, 'Atinge cercul.');
      final f3 = g.genereaza(3, Aleator(1), c);
      expect(f3.instructiune, 'Atinge ${f3.tinta.forma.articulat} ${f3.tinta.culoare.masculin}.');
      final f4 = g.genereaza(4, Aleator(1), c);
      expect(f4.instructiune, 'Atinge ${f4.tinta.forma.articulat} ${f4.tinta.mare ? 'mare' : 'mic'}.');
    });
  });

  group('culori', () {
    final g = GeneratorCulori();
    test('proprietăți pe 300 de semințe × fiecare nivel', () {
      for (var nivel = 0; nivel < g.niveluri.length; nivel++) {
        for (var s = 0; s < 300; s++) {
          final f = g.genereaza(nivel, Aleator(s), c);
          expect(f.buline.length, g.niveluri[nivel].k);
          expect(f.buline.toSet().length, f.buline.length);
          expect(f.buline.where((x) => x == f.tinta).length, 1);
          expect(f.buline[f.corect], f.tinta);
          if (nivel == 4) expect(f.buline, contains(apropiata(f.tinta)));
        }
      }
    });
    test('instrucțiunea', () {
      final f = g.genereaza(0, Aleator(2), c);
      expect(f.instructiune, 'Atinge bulina ${f.tinta.feminin}.');
    });
  });
}
