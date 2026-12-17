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
/// asculte, apăsat în rafală sau „ghicit” atingând toate variantele la rând.
bool eZgomot(JurnalItem j) {
  final a = j.atingeri;
  if (a.any((x) => x.la.isBefore(j.instructiuneTerminata))) return true;
  for (var i = 2; i < a.length; i++) {
    if (a[i].la.difference(a[i - 2].la) <= const Duration(seconds: 1)) return true;
  }
  if (j.variante >= 3) {
    final distincte = a.map((x) => x.varianta).whereType<int>().toSet();
    if (distincte.length >= j.variante) {
      var rapid = true;
      for (var i = 1; i < a.length; i++) {
        if (a[i].la.difference(a[i - 1].la) > const Duration(milliseconds: 1500)) rapid = false;
      }
      if (rapid) return true;
    }
  }
  return false;
}

/// Scorul fișei: din ajutoare, iar o greșeală fără ajutor contează ca un ajutor.
double scorItem(JurnalItem j) {
  final gresite = j.atingeri.where((x) => !x.corecta).length;
  final treapta = j.ajutoare > 0 ? j.ajutoare : (gresite > 0 ? 1 : 0);
  return scorDinAjutoare(treapta);
}

StareAbilitate evalueaza(StareAbilitate s, Nivel nivel, JurnalItem j, DateTime azi) {
  if (eZgomot(j)) return s;
  final zi = DateTime(azi.year, azi.month, azi.day);
  final pauza = s.ultimaData == null ? 0 : zi.difference(s.ultimaData!).inDays.clamp(0, 365);
  final scor = scorItem(j);
  final cutie = urmatoareaCutie(s.cutie, reusit: scor >= 0.7);
  return s.copyWith(
    theta: actualizeaza(theta: s.theta, d: nivel.d, k: nivel.k, scor: scor, n: s.n, zilePauza: pauza),
    n: s.n + 1,
    ultimaData: zi,
    cutie: cutie,
    scadenta: scadenta(zi, cutie),
  );
}
