import 'dart:ui';

import '../../continut/obiecte.dart';
import '../../core/text/gramatica.dart';
import '../../motor/aleator.dart';
import '../asezare.dart';
import '../fisa.dart';

/// Fișa 1: „Numără și alege cifra”.
class FisaNumara extends Fisa {
  const FisaNumara({
    required super.nivel,
    required super.instructiune,
    required this.obiect,
    required this.n,
    required this.pozitii,
    required this.diametru,
    required this.variante,
  }) : super(generator: 'numara');

  final Obiect obiect;
  final int n;

  /// Centrele obiectelor în zona [GeneratorNumara.zona].
  final List<Offset> pozitii;
  final double diametru;

  /// Cifrele propuse, crescător; conțin [n] o singură dată.
  final List<int> variante;
}

class GeneratorNumara extends GeneratorFisa<FisaNumara> {
  static const zona = Size(1000, 380);

  /// Intervalul lui n pe nivel.
  static const interval = [(1, 3), (1, 3), (2, 5), (2, 5), (4, 10), (4, 10), (8, 20)];
  static const _grupat = [true, false, true, false, false, false, false];

  @override
  String get id => 'numara';

  @override
  final niveluri = const [
    Nivel(-2.0, 2),
    Nivel(-1.4, 3),
    Nivel(-0.8, 3),
    Nivel(-0.2, 3),
    Nivel(0.6, 3),
    Nivel(1.1, 4),
    Nivel(1.8, 4),
  ];

  @override
  FisaNumara genereaza(int nivel, Aleator a, ContextFisa c) {
    final (lo, hi) = interval[nivel];
    final n = a.intre(lo, hi);
    final o = alegeObiect(a, c);
    final diam = n <= 5 ? 120.0 : (n <= 10 ? 96.0 : 72.0);
    return FisaNumara(
      nivel: nivel,
      instructiune: '${cate(o.gen)} ${o.plural} vezi? Atinge cifra potrivită.',
      obiect: o,
      n: n,
      pozitii: aseaza(n, zona, diam, a, grupat: _grupat[nivel]),
      diametru: diam,
      variante: variante(n, niveluri[nivel].k, a),
    );
  }
}

/// [k] cifre consecutive care îl conțin pe [n], toate ≥ 1, cu [n] pe o poziție aleatoare.
List<int> variante(int n, int k, Aleator a) {
  final start = (n - a.intreg(k)).clamp(1, n);
  return [for (var i = 0; i < k; i++) start + i];
}
