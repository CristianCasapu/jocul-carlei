import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/continut/obiecte.dart';
import 'package:jocul_carlei/fise/intrus/generator.dart';
import 'package:jocul_carlei/fise/perechi/generator.dart';
import 'package:jocul_carlei/motor/aleator.dart';

import '../helpers/obiecte.dart';

void main() {
  final c = contextTest();

  group('intrus', () {
    final g = GeneratorIntrus();
    test('proprietăți pe 300 de semințe × fiecare nivel', () {
      for (var nivel = 0; nivel < g.niveluri.length; nivel++) {
        for (var s = 0; s < 300; s++) {
          final f = g.genereaza(nivel, Aleator(s), c);
          final e = f.elemente;
          expect(e.length, g.niveluri[nivel].k);
          expect(e.map((o) => o.id).toSet().length, e.length);
          final intrus = e[f.intrus];
          final restul = [
            for (var i = 0; i < e.length; i++)
              if (i != f.intrus) e[i],
          ];
          expect(restul.map((o) => o.categorie).toSet().length, 1);
          expect(intrus.categorie, isNot(restul.first.categorie));
          final aproape = categoriiApropiate(intrus.categorie, restul.first.categorie);
          expect(aproape, nivel >= 2, reason: 'nivel $nivel: ${intrus.categorie} / ${restul.first.categorie}');
        }
      }
    });
    test('motivul rostit', () {
      final f = g.genereaza(1, Aleator(4), c);
      final maj = f.elemente[(f.intrus + 1) % f.elemente.length].categorie;
      final art = f.elemente[f.intrus].articulat;
      expect(f.motiv, '${art[0].toUpperCase()}${art.substring(1)} nu e ${maj.unul}.');
      expect(f.instructiune, 'Care nu se potrivește cu celelalte?');
    });
    test('intrusul nu ține și de categoria celorlalte, iar ceilalți nu țin de a intrusului (răspuns unic, laudă adevărată)', () {
      for (var nivel = 0; nivel < g.niveluri.length; nivel++) {
        for (var s = 0; s < 300; s++) {
          final f = g.genereaza(nivel, Aleator(s), c);
          final intrus = f.elemente[f.intrus];
          final maj = f.elemente[(f.intrus + 1) % f.elemente.length].categorie;
          expect(apartine(intrus, maj), isFalse, reason: '${f.motiv} (nivel $nivel)');
          for (final o in f.elemente) {
            if (o != intrus) expect(apartine(o, intrus.categorie), isFalse, reason: '${o.id} / ${intrus.id}');
          }
        }
      }
    });

    test('ce ține de mai multe categorii', () {
      final o = {for (final x in obiecteTest()) x.id: x};
      expect(apartine(o['morcov']!, Categorie.natura), isTrue);
      expect(apartine(o['mar']!, Categorie.natura), isTrue);
      expect(apartine(o['brad']!, Categorie.natura), isTrue);
      expect(apartine(o['iepure']!, Categorie.animaleDomestice), isTrue);
      expect(apartine(o['masina']!, Categorie.natura), isFalse);
      expect(apartine(o['catel']!, Categorie.animaleDomestice), isTrue);
    });

    test('categoriile apropiate', () {
      expect(categoriiApropiate(Categorie.fructe, Categorie.legume), isTrue);
      expect(categoriiApropiate(Categorie.animaleSalbatice, Categorie.animaleDomestice), isTrue);
      expect(categoriiApropiate(Categorie.vehicule, Categorie.fructe), isFalse);
    });
  });

  group('perechi', () {
    final g = GeneratorPerechi();
    const n = [2, 3, 3, 4, 6];
    test('proprietăți pe 300 de semințe × fiecare nivel', () {
      for (var nivel = 0; nivel < g.niveluri.length; nivel++) {
        for (var s = 0; s < 300; s++) {
          final f = g.genereaza(nivel, Aleator(s), c);
          expect(f.obiecte.length, n[nivel]);
          expect(f.obiecte.map((o) => o.id).toSet().length, f.obiecte.length);
          expect([...f.ordineDreapta]..sort(), List.generate(f.obiecte.length, (i) => i));
          expect(f.ordineDreapta, isNot(List.generate(f.obiecte.length, (i) => i)));
          expect(f.umbre, nivel >= 2);
        }
      }
    });
    test('instrucțiunea', () {
      expect(g.genereaza(0, Aleator(1), c).instructiune, 'Unește fiecare desen cu perechea lui.');
      expect(g.genereaza(3, Aleator(1), c).instructiune, 'Unește fiecare desen cu umbra lui.');
    });
  });
}
