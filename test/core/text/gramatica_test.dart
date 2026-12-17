import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/text/gramatica.dart';

void main() {
  test('numere în litere, cu gen', () {
    expect(numarInLitere(0), 'zero');
    expect(numarInLitere(1), 'un');
    expect(numarInLitere(1, gen: GenGramatical.feminin), 'o');
    expect(numarInLitere(1, gen: GenGramatical.neutru), 'un');
    expect(numarInLitere(2), 'doi');
    expect(numarInLitere(2, gen: GenGramatical.feminin), 'două');
    expect(numarInLitere(2, gen: GenGramatical.neutru), 'două');
    expect(numarInLitere(11), 'unsprezece');
    expect(numarInLitere(12), 'doisprezece');
    expect(numarInLitere(12, gen: GenGramatical.feminin), 'douăsprezece');
    expect(numarInLitere(14), 'paisprezece');
    expect(numarInLitere(16), 'șaisprezece');
    expect(numarInLitere(20), 'douăzeci');
    expect(() => numarInLitere(21), throwsRangeError);
  });

  test('acord după genul copilului', () {
    expect(acord(Gen.fata, m: 'harnic', f: 'harnică'), 'harnică');
    expect(acord(Gen.baiat, m: 'harnic', f: 'harnică'), 'harnic');
  });

  test('laude: cel puțin 12, diferite pe gen', () {
    expect(laude(Gen.fata).length, greaterThanOrEqualTo(12));
    expect(laude(Gen.fata).toSet().length, laude(Gen.fata).length);
    expect(laude(Gen.fata), contains('Ești foarte harnică!'));
    expect(laude(Gen.baiat), contains('Ești foarte harnic!'));
    final r = Random(1);
    expect(laude(Gen.baiat), contains(laudaAleatoare(Gen.baiat, r)));
  });

  test('Gen din text și înapoi', () {
    expect(Gen.dinText('fata'), Gen.fata);
    expect(Gen.dinText('baiat'), Gen.baiat);
    expect(Gen.fata.text, 'fata');
  });
}
