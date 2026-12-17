import 'dart:math' as math;

/// Modelul Elo pe abilitate (spec §7.1, Klinkenberg 2011, Pelánek 2016).

double _sigma(double x) => 1 / (1 + math.exp(-x));

/// Probabilitatea de reușită cu ghicire: k variante (k ≤ 1 = răspuns liber).
double probabilitate(double theta, double d, int k) {
  final g = k <= 1 ? 0.0 : 1 / k;
  return g + (1 - g) * _sigma(theta - d);
}

/// 0 ajutoare → 1,0; 1 → 0,7; 2 → 0,4; 3+ → 0,0.
double scorDinAjutoare(int ajutoare) => switch (ajutoare) {
  0 => 1.0,
  1 => 0.7,
  2 => 0.4,
  _ => 0.0,
};

/// K = max(0,2; 1/(1+0,05·n)) + min(0,3; zile_pauză/30).
double factorK(int n, int zilePauza) => math.max(0.2, 1 / (1 + 0.05 * n)) + math.min(0.3, zilePauza / 30);

/// Factorul pentru greșeli (scor sub probabilitatea așteptată).
const factorGreseala = 0.6;

double actualizeaza({
  required double theta,
  required double d,
  required int k,
  required double scor,
  required int n,
  required int zilePauza,
}) {
  final delta = scor - probabilitate(theta, d, k);
  final f = delta < 0 ? factorGreseala : 1.0;
  return theta + factorK(n, zilePauza) * f * delta;
}
