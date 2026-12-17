import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/motor/abilitati.dart';

void main() {
  test('graful: id-uri unice, cerințele există, fără cicluri', () {
    final ids = abilitati.map((a) => a.id).toSet();
    expect(ids.length, abilitati.length);
    for (final a in abilitati) {
      for (final c in a.cere) {
        expect(ids, contains(c));
      }
    }
    final vizitate = <String>{};
    bool ciclu(String id, Set<String> drum) {
      if (drum.contains(id)) return true;
      if (!vizitate.add(id)) return false;
      return abilitate(id).cere.any((c) => ciclu(c, {...drum, id}));
    }

    expect(abilitati.any((a) => ciclu(a.id, {})), isFalse);
  });

  test('cele șapte generatoare ale etapei, fiecare o dată', () {
    expect(abilitati.map((a) => a.generator).toSet(), {
      'numara',
      'compara',
      'forme',
      'culori',
      'intrus',
      'perechi',
      'labirint',
    });
    expect(abilitate('numere.comparare').cere, ['numere.numarare']);
  });

  test('theta0 crește cu vârsta', () {
    final a = abilitate('numere.numarare');
    expect([3, 4, 5, 6, 7].map(a.theta0).toList(), [-1.0, -0.3, 0.4, 1.0, 1.4]);
  });

  test('stare inițială din vârstă', () {
    final s = StareAbilitate.initiala('logica.forme', 5);
    expect(s.theta, 0.4);
    expect(s.n, 0);
    expect(s.cutie, 1);
    expect(s.ultimaData, isNull);
  });
}
