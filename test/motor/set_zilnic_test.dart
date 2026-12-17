import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/fise/generatoare.dart';
import 'package:jocul_carlei/motor/abilitati.dart';
import 'package:jocul_carlei/motor/aleator.dart';
import 'package:jocul_carlei/motor/calendar.dart';
import 'package:jocul_carlei/motor/elo.dart';
import 'package:jocul_carlei/motor/set_zilnic.dart';
import 'package:jocul_carlei/motor/set_zilnic_model.dart';

import '../helpers/obiecte.dart';

final numaraNiveluri = generatoare['numara']!.niveluri;

void main() {
  final cal = Calendar.dinJson(
    jsonDecode(File('assets/data/calendar.json').readAsStringSync()) as Map<String, Object?>,
  );
  final z0 = DateTime(2026, 10, 1);

  SetZilnic set(
    int profil,
    DateTime zi,
    int varsta, {
    Map<String, StareAbilitate> stari = const {},
    bool abandon = false,
  }) => construiesteSet(
    profilId: profil,
    zi: zi,
    varsta: varsta,
    stari: stari,
    tema: temaZilei(cal, zi),
    abandonIeri: abandon,
  );

  test('mărimile pe vârstă, pe 50 de zile', () {
    const interval = {3: (4, 5), 4: (5, 6), 5: (6, 8), 6: (8, 10), 7: (8, 10)};
    for (final MapEntry(key: v, value: (lo, hi)) in interval.entries) {
      for (var d = 0; d < 50; d++) {
        expect(set(1, z0.add(Duration(days: d)), v).itemi.length, inInclusiveRange(lo, hi));
      }
    }
  });

  test('același profil și zi → același set; profiluri diferite → seturi diferite', () {
    final a = set(1, z0, 5), b = set(1, z0, 5), c = set(2, z0, 5);
    expect(a.itemi.map((i) => '$i/${i.samanta}'), b.itemi.map((i) => '$i/${i.samanta}'));
    expect(a.itemi.map((i) => i.samanta), isNot(c.itemi.map((i) => i.samanta)));
    expect(a.temaId, temaZilei(cal, z0).id);
  });

  test('niciodată trei itemi la rând din același domeniu', () {
    for (final v in [3, 4, 5, 6, 7]) {
      for (var d = 0; d < 60; d++) {
        final it = set(d, z0.add(Duration(days: d)), v).itemi;
        for (var i = 2; i < it.length; i++) {
          final dom = {for (final x in it.sublist(i - 2, i + 1)) abilitate(x.abilitate).domeniu};
          expect(dom.length, greaterThan(1), reason: 'vârsta $v ziua $d: $it');
        }
      }
    }
  });

  test('itemii sunt valizi: generator potrivit abilității, nivel în interval', () {
    for (var d = 0; d < 30; d++) {
      for (final i in set(7, z0.add(Duration(days: d)), 5).itemi) {
        expect(i.generator, abilitate(i.abilitate).generator);
        expect(i.nivel, inInclusiveRange(0, generatoare[i.generator]!.niveluri.length - 1));
      }
    }
  });

  test('ultimul item e ușor: labirint sau culori', () {
    for (var d = 0; d < 30; d++) {
      expect(['labirint', 'culori'], contains(set(3, z0.add(Duration(days: d)), 4).itemi.last.generator));
    }
  });

  double mediaD(bool abandon) {
    var s = 0.0, n = 0;
    for (var p = 0; p < 40; p++) {
      for (final i in set(p, z0.add(Duration(days: p)), 5, abandon: abandon).itemi) {
        s += generatoare[i.generator]!.niveluri[i.nivel].d;
        n++;
      }
    }
    return s / n;
  }

  test('abandonul de ieri face setul mai ușor', () {
    expect(mediaD(true), lessThan(mediaD(false)));
  });

  test('compararea lipsește cât timp numărarea e sub prag', () {
    final sub = {'numere.numarare': const StareAbilitate(id: 'numere.numarare', theta: -1.0)};
    final peste = {'numere.numarare': const StareAbilitate(id: 'numere.numarare', theta: 0.5)};
    final lipsa = <String>{}, prezent = <String>{};
    for (var d = 0; d < 40; d++) {
      lipsa.addAll(set(d, z0.add(Duration(days: d)), 4, stari: sub).itemi.map((i) => i.abilitate));
      prezent.addAll(set(d, z0.add(Duration(days: d)), 4, stari: peste).itemi.map((i) => i.abilitate));
    }
    expect(lipsa, isNot(contains('numere.comparare')));
    expect(prezent, contains('numere.comparare'));
  });

  test('copiii de 5+ ani au compararea deblocată de la început', () {
    final abil = <String>{};
    for (var d = 0; d < 40; d++) {
      abil.addAll(set(d, z0.add(Duration(days: d)), 5).itemi.map((i) => i.abilitate));
    }
    expect(abil, contains('numere.comparare'));
  });

  test('abilitățile scadente la recapitulare apar în set', () {
    final zi = DateTime(2026, 10, 20);
    final stari = {
      for (final a in abilitati)
        a.id: StareAbilitate(
          id: a.id,
          theta: 0.4,
          n: 10,
          cutie: a.id == 'logica.perechi' ? 3 : 5,
          scadenta: a.id == 'logica.perechi' ? zi : DateTime(2026, 12),
        ),
    };
    var cu = 0;
    for (var p = 0; p < 30; p++) {
      if (set(p, zi, 5, stari: stari).itemi.any((i) => i.abilitate == 'logica.perechi')) cu++;
    }
    expect(cu, 30);
  });

  test('reia aceeași fișă după repornire: setul salvat + sămânța → aceeași fișă', () {
    final s = set(1, z0, 6);
    final copie = SetZilnic.itemiDinJson(SetZilnic.itemiInJson(s.itemi));
    for (var k = 0; k < s.itemi.length; k++) {
      final i = s.itemi[k], j = copie[k];
      final g = generatoare[i.generator]!;
      final f1 = g.genereaza(i.nivel, Aleator(i.samanta), contextTest());
      final f2 = g.genereaza(j.nivel, Aleator(j.samanta), contextTest());
      expect(f2.instructiune, f1.instructiune);
    }
  });

  test('alegeNivel nu sare la un nivel mult mai greu decât ținta (încălzirea la 3 ani)', () {
    for (var z = 0; z < 200; z++) {
      // θ inițial la 3 ani; perechile au doar 5 niveluri, deci al treilea cel mai apropiat e departe
      expect(alegeNivel('perechi', -1.0, 0.93, Aleator(z)), 0);
    }
  });

  test('alegeNivel rămâne aproape de țintă; varietatea vine din ținta P_t, care e trasă zilnic', () {
    final vazute = {for (var z = 0; z < 200; z++) alegeNivel('numara', 0.0, 0.80, Aleator(z))};
    final peTinte = {
      for (final pt in [0.65, 0.80, 0.95]) alegeNivel('numara', 0.0, pt, Aleator(1)),
    };
    expect(peTinte.length, greaterThan(1));
    for (final n in vazute) {
      expect((probabilitate(0.0, numaraNiveluri[n].d, numaraNiveluri[n].k) - 0.80).abs(), lessThan(0.12));
    }
  });
}
