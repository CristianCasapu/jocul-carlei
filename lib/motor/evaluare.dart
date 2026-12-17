import 'dart:math' as math;

import '../fise/fisa.dart';
import 'abilitati.dart';
import 'elo.dart';
import 'leitner.dart';

/// O atingere pe o variantă de răspuns.
class Atingere {
  const Atingere(this.la, this.varianta, this.corecta);

  final DateTime la;
  final int? varianta;
  final bool corecta;
}

/// Ce s-a întâmplat pe o fișă, pentru evaluare.
class JurnalItem {
  const JurnalItem({
    required this.instructiuneTerminata,
    required this.atingeri,
    required this.ajutoare,
    required this.variante,
  });

  final DateTime instructiuneTerminata;
  final List<Atingere> atingeri;

  /// Treptele de sprijin folosite (0–3).
  final int ajutoare;

  /// Câte variante avea fișa (1 = fișă fără alegere, ca labirintul).
  final int variante;
}

/// Răspunsuri care nu spun nimic despre ce știe copilul: atins înainte să
/// asculte sau apăsat în rafală (≥3 atingeri pe secundă).
///
/// „Toate variantele pe rând” nu se filtrează: se notează cu 0 (răspunsul a fost forțat).
/// Dacă s-ar arunca, ar rămâne doar ghicirile norocoase și un copil care ghicește ar urca.
bool eZgomot(JurnalItem j) {
  final a = j.atingeri;
  if (a.any((x) => x.la.isBefore(j.instructiuneTerminata))) return true;
  for (var i = 2; i < a.length; i++) {
    if (a[i].la.difference(a[i - 2].la) <= const Duration(seconds: 1)) return true;
  }
  return false;
}

/// Scorul fișei (1,0 / 0,7 / 0,4 / 0,0). La fișele cu variante, fiecare greșeală e o treaptă
/// a scării de sprijin („Mai încearcă!” e prima), iar după ce toate variantele greșite au fost
/// atinse, răspunsul e forțat și valorează 0. La fișele fără variante (labirint, perechi)
/// contează ajutoarele, iar o greșeală fără ajutor e o treaptă.
double scorItem(JurnalItem j) {
  final gresite = j.atingeri.where((x) => !x.corecta);
  if (j.variante >= 2) {
    final distincte = gresite.map((x) => x.varianta).whereType<int>().toSet();
    if (distincte.length >= j.variante - 1) return 0;
    return scorDinAjutoare(math.max(gresite.length, j.ajutoare).clamp(0, 3));
  }
  final treapta = j.ajutoare > 0 ? j.ajutoare : (gresite.isNotEmpty ? 1 : 0);
  return scorDinAjutoare(treapta);
}

StareAbilitate evalueaza(StareAbilitate s, Nivel nivel, JurnalItem j, DateTime azi) {
  if (eZgomot(j)) return s;
  final zi = DateTime(azi.year, azi.month, azi.day);
  final pauza = s.ultimaData == null ? 0 : zi.difference(s.ultimaData!).inDays.clamp(0, 365);
  final scor = scorItem(j);
  final cutie = urmatoareaCutie(s.cutie, reusit: scor >= 1.0);
  return s.copyWith(
    theta: actualizeaza(theta: s.theta, d: nivel.d, k: nivel.k, scor: scor, n: s.n, zilePauza: pauza),
    n: s.n + 1,
    ultimaData: zi,
    cutie: cutie,
    scadenta: scadenta(zi, cutie),
  );
}
