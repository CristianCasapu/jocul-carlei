import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/fise/labirint/generator.dart';
import 'package:jocul_carlei/motor/aleator.dart';

import '../helpers/obiecte.dart';

void main() {
  final g = GeneratorLabirint();
  final c = contextTest();
  const dim = [(3, 3), (4, 3), (4, 4), (5, 4), (6, 5), (8, 6)];

  Set<Celula> accesibile(FisaLabirint f) {
    final v = {f.start};
    final coada = [f.start];
    while (coada.isNotEmpty) {
      final x = coada.removeLast();
      for (final y in f.vecini(x)) {
        if (f.deschis(x, y) && v.add(y)) coada.add(y);
      }
    }
    return v;
  }

  int deschideri(FisaLabirint f, Celula x) => f.vecini(x).where((y) => f.deschis(x, y)).length;

  test('proprietăți pe 200 de semințe × fiecare nivel', () {
    for (var nivel = 0; nivel < g.niveluri.length; nivel++) {
      for (var s = 0; s < 200; s++) {
        final f = g.genereaza(nivel, Aleator(s), c);
        expect((f.lat, f.inalt), dim[nivel]);
        final celule = f.lat * f.inalt;
        expect(accesibile(f).length, celule);
        var muchii = 0;
        for (var x = 0; x < f.lat; x++) {
          for (var y = 0; y < f.inalt; y++) {
            final a = Celula(x, y);
            if (x + 1 < f.lat && f.deschis(a, Celula(x + 1, y))) muchii++;
            if (y + 1 < f.inalt && f.deschis(a, Celula(x, y + 1))) muchii++;
          }
        }
        expect(muchii, celule - 1, reason: 'perfect: nivel $nivel sămânța $s');
        if (nivel <= 1) {
          for (var x = 0; x < f.lat; x++) {
            for (var y = 0; y < f.inalt; y++) {
              expect(deschideri(f, Celula(x, y)), lessThanOrEqualTo(2));
            }
          }
          expect(deschideri(f, f.start), 1);
          expect(deschideri(f, f.tinta), 1);
        }
        expect(f.start, const Celula(0, 0));
        expect(f.tinta, Celula(f.lat - 1, f.inalt - 1));
        expect(f.drum.first, f.start);
        expect(f.drum.last, f.tinta);
        for (var i = 1; i < f.drum.length; i++) {
          expect(f.deschis(f.drum[i - 1], f.drum[i]), isTrue);
        }
      }
    }
  });

  test('labirintele mari au și fundături (nu sunt coridoare)', () {
    final f = g.genereaza(5, Aleator(1), c);
    expect(f.drum.length, lessThan(f.lat * f.inalt));
  });

  test('deschis e simetric și fals pentru celule neînvecinate', () {
    final f = g.genereaza(2, Aleator(3), c);
    for (final p in [(const Celula(0, 0), const Celula(1, 0)), (const Celula(1, 1), const Celula(1, 2))]) {
      expect(f.deschis(p.$1, p.$2), f.deschis(p.$2, p.$1));
    }
    expect(f.deschis(const Celula(0, 0), const Celula(2, 0)), isFalse);
  });

  test('determinist', () {
    final a = g.genereaza(4, Aleator(9), c), b = g.genereaza(4, Aleator(9), c);
    expect(a.pereti, b.pereti);
    expect(a.cine, b.cine);
  });

  test('personajul și ținta există în catalog și instrucțiunea le numește', () {
    final ids = {for (final o in c.obiecte) o.id};
    for (var s = 0; s < 30; s++) {
      final f = g.genereaza(0, Aleator(s), c);
      expect(ids, containsAll([f.cine.id, f.unde.id]));
      expect(f.instructiune, contains(f.cine.articulat));
    }
  });
}
