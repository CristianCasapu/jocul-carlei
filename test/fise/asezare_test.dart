import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/fise/asezare.dart';
import 'package:jocul_carlei/motor/aleator.dart';

void main() {
  void verifica(List<Offset> p, int n, Size zona, double diam) {
    expect(p.length, n);
    for (final x in p) {
      expect(x.dx >= diam / 2 - 1e-6 && x.dx <= zona.width - diam / 2 + 1e-6, isTrue, reason: '$x');
      expect(x.dy >= diam / 2 - 1e-6 && x.dy <= zona.height - diam / 2 + 1e-6, isTrue, reason: '$x');
    }
    for (var i = 0; i < p.length; i++) {
      for (var j = i + 1; j < p.length; j++) {
        expect((p[i] - p[j]).distance, greaterThanOrEqualTo(diam - 1e-6));
      }
    }
  }

  test('20 de obiecte de 96 în 900×420 fără suprapuneri', () {
    for (var s = 0; s < 100; s++) {
      verifica(aseaza(20, const Size(900, 420), 96, Aleator(s)), 20, const Size(900, 420), 96);
    }
  });

  test('grupat: obiectele stau aproape unele de altele', () {
    final p = aseaza(5, const Size(1000, 380), 120, Aleator(1), grupat: true);
    verifica(p, 5, const Size(1000, 380), 120);
    final xs = p.map((e) => e.dx);
    expect(xs.reduce((a, b) => a > b ? a : b) - xs.reduce((a, b) => a < b ? a : b), lessThan(700));
  });

  test('determinist', () {
    expect(aseaza(7, const Size(1000, 380), 96, Aleator(3)), aseaza(7, const Size(1000, 380), 96, Aleator(3)));
  });
}
