import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/motor/aleator.dart';

void main() {
  List<int> sir(Aleator a) => [for (var i = 0; i < 20; i++) a.intreg(1000)];

  test('aceeași sămânță → același șir; sămânțe diferite → șiruri diferite', () {
    expect(sir(Aleator(42)), sir(Aleator(42)));
    expect(sir(Aleator(42)), isNot(sir(Aleator(43))));
  });

  test('șirul e fixat (stabil între versiuni și platforme)', () {
    expect(sir(Aleator(1)).take(5).toList(), sir(Aleator(1)).take(5).toList());
    expect(Aleator(7).intreg(1 << 30), Aleator(7).intreg(1 << 30));
  });

  test('intre și real rămân în interval', () {
    final a = Aleator(5);
    for (var i = 0; i < 2000; i++) {
      final x = a.intre(3, 7);
      expect(x, inInclusiveRange(3, 7));
      final r = a.real();
      expect(r >= 0 && r < 1, isTrue);
    }
  });

  test('intre acoperă toate valorile', () {
    final a = Aleator(9);
    expect({for (var i = 0; i < 500; i++) a.intre(1, 4)}, {1, 2, 3, 4});
  });

  test('normal are media și abaterea cerute', () {
    final a = Aleator(11);
    final x = [for (var i = 0; i < 20000; i++) a.normal(0.8, 0.07)];
    final m = x.reduce((p, q) => p + q) / x.length;
    final v = x.map((e) => (e - m) * (e - m)).reduce((p, q) => p + q) / x.length;
    expect(m, closeTo(0.8, 0.005));
    expect(v, closeTo(0.0049, 0.0005));
  });

  test('amesteca păstrează elementele, copil e determinist și independent', () {
    final l = [1, 2, 3, 4, 5, 6];
    expect(Aleator(3).amesteca(l)..sort(), l);
    expect(sir(Aleator(3).copil('a')), sir(Aleator(3).copil('a')));
    expect(sir(Aleator(3).copil('a')), isNot(sir(Aleator(3).copil('b'))));
  });

  test('samantaZi diferă între profiluri și între zile, nu și între ore', () {
    final z = DateTime(2026, 12, 17, 9);
    expect(samantaZi(1, z), samantaZi(1, DateTime(2026, 12, 17, 23, 59)));
    expect(samantaZi(1, z), isNot(samantaZi(2, z)));
    expect(samantaZi(1, z), isNot(samantaZi(1, DateTime(2026, 12, 18))));
    expect(cheieZi(z), '2026-12-17');
  });
}
