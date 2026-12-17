import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/motor/elo.dart';

void main() {
  test('probabilitate: θ=d, k=4 → 0,625; k=1 (răspuns liber) → σ(θ−d)', () {
    expect(probabilitate(0, 0, 4), closeTo(0.625, 1e-9));
    expect(probabilitate(1, 0, 1), closeTo(0.7311, 1e-4));
    expect(probabilitate(-10, 0, 2), closeTo(0.5, 1e-3));
  });

  test('scorDinAjutoare 0..3+ → 1,0 0,7 0,4 0,0', () {
    expect([0, 1, 2, 3, 7].map(scorDinAjutoare).toList(), [1.0, 0.7, 0.4, 0.0, 0.0]);
  });

  test('factorK: n=0 → 1,0; n=100 → 0,2; pauza de 30 de zile adaugă 0,3, plafonat', () {
    expect(factorK(0, 0), closeTo(1.0, 1e-9));
    expect(factorK(100, 0), closeTo(0.2, 1e-9));
    expect(factorK(100, 30), closeTo(0.5, 1e-9));
    expect(factorK(100, 300), closeTo(0.5, 1e-9));
    expect(factorK(10, 0), closeTo(1 / 1.5, 1e-9));
  });

  test('reușita crește θ, greșeala îl scade cu factorul 0,6', () {
    final sus = actualizeaza(theta: 0, d: 0, k: 4, scor: 1.0, n: 50, zilePauza: 0);
    final jos = actualizeaza(theta: 0, d: 0, k: 4, scor: 0.25, n: 50, zilePauza: 0);
    expect(sus, greaterThan(0));
    expect(jos, lessThan(0));
    // P=0,625: reușita +K·0,375; scorul 0,25: −K·0,375·0,6
    expect(-jos / sus, closeTo(0.6, 1e-9));
  });
}
