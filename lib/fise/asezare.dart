import 'dart:math' as math;
import 'dart:ui';

import '../motor/aleator.dart';

/// Centrele a [n] obiecte de [diametru] în [zona], fără suprapuneri.
/// [grupat]: pe rânduri strânse, la mijloc (mai ușor de numărat);
/// altfel împrăștiate aleator, cu o grilă ușor mișcată ca rezervă.
List<Offset> aseaza(int n, Size zona, double diametru, Aleator a, {bool grupat = false}) {
  if (n == 0) return const [];
  if (grupat) return _grila(n, zona, diametru, a, strans: true);
  final r = diametru / 2;
  for (var incercare = 0; incercare < 60; incercare++) {
    final p = <Offset>[];
    var esuat = false;
    for (var i = 0; i < n && !esuat; i++) {
      var pus = false;
      for (var t = 0; t < 300; t++) {
        final c = Offset(r + a.real() * (zona.width - diametru), r + a.real() * (zona.height - diametru));
        if (p.every((q) => (q - c).distance >= diametru * 1.05)) {
          p.add(c);
          pus = true;
          break;
        }
      }
      esuat = !pus;
    }
    if (!esuat) return p;
  }
  return _grila(n, zona, diametru, a, strans: false);
}

List<Offset> _grila(int n, Size zona, double diametru, Aleator a, {required bool strans}) {
  final pas = diametru * (strans ? 1.12 : 1.0);
  final maxCol = math.max(1, (zona.width / pas).floor());
  final maxRand = math.max(1, (zona.height / pas).floor());
  // cât mai puține rânduri, dar coloane cel mult 5 când e strâns (grupuri ușor de cuprins)
  var col = strans ? math.min(n, math.min(5, maxCol)) : math.min(n, maxCol);
  var randuri = (n / col).ceil();
  if (randuri > maxRand) {
    col = math.min(maxCol, (n / maxRand).ceil());
    randuri = (n / col).ceil();
  }
  final liberX = zona.width - col * pas, liberY = zona.height - randuri * pas;
  final joc = strans ? 0.0 : math.max(0.0, (pas - diametru) / 2);
  final p = <Offset>[];
  for (var i = 0; i < n; i++) {
    final rand = i ~/ col, c = i % col;
    final peRand = rand == randuri - 1 ? n - rand * col : col;
    final x0 = liberX / 2 + (col - peRand) * pas / 2;
    p.add(
      Offset(
        x0 + c * pas + pas / 2 + (a.real() * 2 - 1) * joc,
        liberY / 2 + rand * pas + pas / 2 + (a.real() * 2 - 1) * joc,
      ),
    );
  }
  return p;
}
