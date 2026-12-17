import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/fise/fisa.dart';
import 'package:jocul_carlei/motor/abilitati.dart';
import 'package:jocul_carlei/motor/evaluare.dart';

void main() {
  final t0 = DateTime(2026, 12, 17, 10);
  DateTime ms(int x) => t0.add(Duration(milliseconds: x));
  const nivel = Nivel(0, 3);
  final azi = DateTime(2026, 12, 17);
  final s0 = StareAbilitate(id: 'numere.numarare', theta: 0, n: 20, ultimaData: DateTime(2026, 12, 16), cutie: 2);

  JurnalItem jurnal(List<Atingere> a, {int ajutoare = 0, int variante = 3}) =>
      JurnalItem(instructiuneTerminata: t0, atingeri: a, ajutoare: ajutoare, variante: variante);

  test('toate variantele pe rând → răspunsul e forțat: scor 0, θ scade, cutia 1 (nu se filtrează: altfel ghicitul ar urca)', () {
    final j = jurnal([Atingere(ms(2000), 0, false), Atingere(ms(2600), 1, false), Atingere(ms(3300), 2, true)]);
    expect(eZgomot(j), isFalse);
    expect(scorItem(j), 0.0);
    final s = evalueaza(s0, nivel, j, azi);
    expect(s.theta, lessThan(s0.theta));
    expect(s.cutie, 1);
  });

  test('două variante: o greșeală face răspunsul forțat → scor 0', () {
    final j = jurnal([Atingere(ms(2000), 0, false), Atingere(ms(5000), 1, true)], variante: 2);
    expect(scorItem(j), 0.0);
  });

  test('fiecare greșeală coboară scorul cu o treaptă (patru variante)', () {
    expect(scorItem(jurnal([Atingere(ms(2000), 0, false), Atingere(ms(5000), 3, true)], variante: 4)), 0.7);
    expect(
      scorItem(
        jurnal([Atingere(ms(2000), 0, false), Atingere(ms(5000), 1, false), Atingere(ms(9000), 3, true)], variante: 4),
      ),
      0.4,
    );
  });

  test('o greșeală apoi corect: scor 0,7, dar nu e o recapitulare reușită', () {
    final j = jurnal([Atingere(ms(2000), 0, false), Atingere(ms(5000), 2, true)], variante: 4);
    expect(evalueaza(s0, const Nivel(0, 4), j, azi).cutie, 1);
  });

  test('un copil care ghicește la întâmplare nu urcă peste dificultatea fișei (media pe 10 copii)', () {
    for (final k in [2, 3, 4, 6]) {
      var suma = 0.0, cate = 0;
      for (var copil = 0; copil < 10; copil++) {
        final r = Random(100 * k + copil);
        var s = StareAbilitate(id: 'logica.culori', theta: 0, n: 0, ultimaData: azi, cutie: 1);
        for (var item = 0; item < 400; item++) {
          final ordine = List.generate(k, (i) => i)..shuffle(r);
          final atingeri = <Atingere>[];
          for (var i = 0; i < k; i++) {
            atingeri.add(Atingere(ms(2000 + 2000 * i), ordine[i], ordine[i] == 0));
            if (ordine[i] == 0) break;
          }
          s = evalueaza(s, Nivel(0, k), jurnal(atingeri, variante: k), azi);
          if (item >= 200) {
            suma += s.theta;
            cate++;
          }
        }
      }
      expect(suma / cate, lessThan(0), reason: 'k=$k');
    }
  });

  test('cu pauze lungi între variante nu e zgomot', () {
    final j = jurnal([Atingere(ms(2000), 0, false), Atingere(ms(5000), 1, false), Atingere(ms(9000), 2, true)]);
    expect(eZgomot(j), isFalse);
  });

  test('atingere înainte de sfârșitul instrucțiunii → zgomot', () {
    expect(eZgomot(jurnal([Atingere(ms(-300), 1, true)])), isTrue);
  });

  test('3 atingeri în 900 ms → zgomot', () {
    final j = jurnal([Atingere(ms(1000), 0, false), Atingere(ms(1400), 0, false), Atingere(ms(1900), 1, true)]);
    expect(eZgomot(j), isTrue);
  });

  test('răspuns corect din prima → θ crește, cutia +1, scadența peste 4 zile', () {
    final j = jurnal([Atingere(ms(2500), 1, true)]);
    expect(eZgomot(j), isFalse);
    final s = evalueaza(s0, nivel, j, azi);
    expect(s.theta, greaterThan(0));
    expect(s.n, 21);
    expect(s.cutie, 3);
    expect(s.ultimaData, azi);
    expect(s.scadenta, DateTime(2026, 12, 21));
    expect(scorItem(j), 1.0);
  });

  test('2 ajutoare → scor 0,4, cutia 1', () {
    final j = jurnal([Atingere(ms(2500), 0, false), Atingere(ms(8000), 1, true)], ajutoare: 2);
    expect(scorItem(j), 0.4);
    final s = evalueaza(s0, nivel, j, azi);
    expect(s.cutie, 1);
    expect(s.theta, lessThan(0));
  });

  test('pauză de 10 zile mărește pasul', () {
    final j = jurnal([Atingere(ms(2500), 1, true)]);
    final aproape = evalueaza(s0, nivel, j, azi);
    final departe = evalueaza(s0.copyWith(ultimaData: DateTime(2026, 12, 7)), nivel, j, azi);
    expect(departe.theta, greaterThan(aproape.theta));
  });

  test('fișe fără variante (labirint): scorul vine doar din ajutoare', () {
    final j = JurnalItem(instructiuneTerminata: t0, atingeri: const [], ajutoare: 1, variante: 1);
    expect(eZgomot(j), isFalse);
    expect(scorItem(j), 0.7);
  });
}
