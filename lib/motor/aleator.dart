import 'dart:convert';
import 'dart:math' as math;

/// Generator pseudo-aleator cu sămânță (mulberry32): același șir pe orice
/// platformă și versiune de Dart, ca setul zilei să fie același toată ziua.
class Aleator {
  Aleator(int samanta) : _s = samanta & 0xFFFFFFFF;

  int _s;

  int _urmator() {
    _s = (_s + 0x6D2B79F5) & 0xFFFFFFFF;
    var t = _s;
    t = _mul(t ^ (t >>> 15), t | 1);
    t ^= (t + _mul(t ^ (t >>> 7), t | 61)) & 0xFFFFFFFF;
    return (t ^ (t >>> 14)) & 0xFFFFFFFF;
  }

  static int _mul(int a, int b) => (a * b) & 0xFFFFFFFF;

  /// Real în [0, 1).
  double real() => _urmator() / 4294967296.0;

  /// Întreg în [0, max).
  int intreg(int max) {
    if (max <= 0) throw RangeError.value(max, 'max');
    return (real() * max).floor();
  }

  /// Întreg în [min, max], capete incluse.
  int intre(int min, int max) => min + intreg(max - min + 1);

  /// Normală (Box-Muller).
  double normal(double medie, double sd) {
    final u = 1 - real();
    final v = real();
    return medie + sd * math.sqrt(-2 * math.log(u)) * math.cos(2 * math.pi * v);
  }

  T alege<T>(List<T> l) => l[intreg(l.length)];

  /// Copie amestecată (Fisher–Yates); lista primită nu se schimbă.
  List<T> amesteca<T>(Iterable<T> l) {
    final r = l.toList();
    for (var i = r.length - 1; i > 0; i--) {
      final j = intreg(i + 1);
      final t = r[i];
      r[i] = r[j];
      r[j] = t;
    }
    return r;
  }

  /// Un generator independent, derivat din sămânța curentă și o etichetă.
  Aleator copil(String eticheta) => Aleator(fnv1a('$_s|$eticheta'));
}

/// FNV-1a pe 32 de biți.
int fnv1a(String text) {
  var h = 0x811C9DC5;
  for (final b in utf8.encode(text)) {
    h ^= b;
    h = (h * 0x01000193) & 0xFFFFFFFF;
  }
  return h;
}

String cheieZi(DateTime zi) =>
    '${zi.year.toString().padLeft(4, '0')}-${zi.month.toString().padLeft(2, '0')}-${zi.day.toString().padLeft(2, '0')}';

/// Sămânța setului zilei: aceeași pentru același copil toată ziua.
int samantaZi(int profilId, DateTime zi) => fnv1a('$profilId|${cheieZi(zi)}');
