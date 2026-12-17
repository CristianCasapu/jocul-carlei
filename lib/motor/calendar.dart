import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../continut/obiecte.dart';

enum Anotimp { iarna, primavara, vara, toamna }

Anotimp anotimpul(DateTime zi) => switch (zi.month) {
  12 || 1 || 2 => Anotimp.iarna,
  3 || 4 || 5 => Anotimp.primavara,
  6 || 7 || 8 => Anotimp.vara,
  _ => Anotimp.toamna,
};

/// Tema zilei: o sărbătoare sau proiectul săptămânii.
class Tema {
  const Tema({
    required this.id,
    required this.nume,
    required this.cifra,
    required this.litera,
    required this.categorii,
    required this.anotimp,
  });

  final String id;
  final String nume;
  final int cifra;
  final String litera;

  /// Obiectele acestor categorii apar mai des în fișe.
  final List<Categorie> categorii;
  final Anotimp anotimp;
}

class Sarbatoare {
  const Sarbatoare({
    required this.id,
    required this.nume,
    required this.litera,
    required this.cifra,
    required this.categorii,
    this.deLa,
    this.panaLa,
    this.zilePaste,
  });

  final String id;
  final String nume;
  final String litera;
  final int cifra;
  final List<Categorie> categorii;

  /// (lună, zi); intervalul poate trece peste anul nou.
  final (int, int)? deLa;
  final (int, int)? panaLa;

  /// Pentru Paște: câte zile înainte și după.
  final int? zilePaste;

  bool cuprinde(DateTime zi) {
    final z = DateTime(zi.year, zi.month, zi.day);
    if (zilePaste != null) {
      final p = pasteOrtodox(z.year);
      return z.difference(p).inDays.abs() <= zilePaste!;
    }
    final (lu1, zi1) = deLa!;
    final (lu2, zi2) = panaLa!;
    final cheie = z.month * 100 + z.day, a = lu1 * 100 + zi1, b = lu2 * 100 + zi2;
    return a <= b ? cheie >= a && cheie <= b : cheie >= a || cheie <= b;
  }
}

class Proiect {
  const Proiect({
    required this.id,
    required this.nume,
    required this.litera,
    required this.anotimpuri,
    required this.categorii,
  });

  final String id;
  final String nume;
  final String litera;
  final List<Anotimp> anotimpuri;
  final List<Categorie> categorii;
}

class Calendar {
  const Calendar(this.sarbatori, this.proiecte);

  factory Calendar.dinJson(Map<String, Object?> j) {
    List<Categorie> cat(Object? l) => [for (final c in l! as List<Object?>) Categorie.values.byName(c! as String)];
    (int, int)? data(Object? s) {
      if (s == null) return null;
      final p = (s as String).split('-');
      return (int.parse(p[0]), int.parse(p[1]));
    }

    return Calendar(
      [
        for (final s in j['sarbatori']! as List<Object?>)
          if (s case final Map<String, Object?> m)
            Sarbatoare(
              id: m['id']! as String,
              nume: m['nume']! as String,
              litera: m['litera']! as String,
              cifra: m['cifra']! as int,
              categorii: cat(m['categorii']),
              deLa: data(m['de_la']),
              panaLa: data(m['pana_la']),
              zilePaste: m['paste'] as int?,
            ),
      ],
      [
        for (final p in j['proiecte']! as List<Object?>)
          if (p case final Map<String, Object?> m)
            Proiect(
              id: m['id']! as String,
              nume: m['nume']! as String,
              litera: m['litera']! as String,
              anotimpuri: [for (final a in m['anotimpuri']! as List<Object?>) Anotimp.values.byName(a! as String)],
              categorii: cat(m['categorii']),
            ),
      ],
    );
  }

  final List<Sarbatoare> sarbatori;
  final List<Proiect> proiecte;
}

/// Paștele ortodox (algoritmul lui Meeus pentru calendarul iulian, +13 zile; 1900–2099).
DateTime pasteOrtodox(int an) {
  final a = an % 4, b = an % 7, c = an % 19;
  final d = (19 * c + 15) % 30;
  final e = (2 * a + 4 * b - d + 34) % 7;
  final luna = (d + e + 114) ~/ 31;
  final zi = (d + e + 114) % 31 + 1;
  return DateTime(an, luna, zi + 13);
}

int saptamanaIso(DateTime zi) {
  final z = DateTime.utc(zi.year, zi.month, zi.day);
  final joi = z.add(Duration(days: 4 - z.weekday));
  final inceput = DateTime.utc(joi.year);
  return joi.difference(inceput).inDays ~/ 7 + 1;
}

Tema temaZilei(Calendar c, DateTime zi) {
  final anotimp = anotimpul(zi);
  for (final s in c.sarbatori) {
    if (s.cuprinde(zi)) {
      return Tema(id: s.id, nume: s.nume, cifra: s.cifra, litera: s.litera, categorii: s.categorii, anotimp: anotimp);
    }
  }
  final eligibile = c.proiecte.where((p) => p.anotimpuri.contains(anotimp)).toList();
  final s = saptamanaIso(zi);
  final p = eligibile[s % eligibile.length];
  return Tema(id: p.id, nume: p.nume, cifra: 1 + s % 10, litera: p.litera, categorii: p.categorii, anotimp: anotimp);
}

final calendarProvider = FutureProvider<Calendar>(
  (ref) async => Calendar.dinJson(
    jsonDecode(await rootBundle.loadString('assets/data/calendar.json', cache: false)) as Map<String, Object?>,
  ),
);
