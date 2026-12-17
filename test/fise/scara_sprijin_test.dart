import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/fise/scara_sprijin.dart';
import 'package:jocul_carlei/motor/aleator.dart';

void main() {
  test('cei patru pași, în ordine', () {
    final s = ScaraSprijin(4, 2);
    final a = Aleator(1);
    expect(s.greseste(a), PasSprijin.incearca);
    expect(s.ajutoare, 0);
    expect(s.evidentiat, isNull);
    expect(s.greseste(a), PasSprijin.evidentiaza);
    expect(s.evidentiat, 2);
    expect(s.ajutoare, 1);
    expect(s.greseste(a), PasSprijin.ascunde);
    expect(s.ascunse, isNotEmpty);
    expect(s.ajutoare, 2);
    expect(s.greseste(a), PasSprijin.pulseaza);
    expect(s.pulseaza, isTrue);
    expect(s.ajutoare, 3);
    expect(s.greseste(a), PasSprijin.pulseaza);
    expect(s.ajutoare, 3);
  });

  test('ascunse nu include corectul și lasă cel puțin o variantă greșită când sunt ≥3', () {
    for (var k = 2; k <= 6; k++) {
      for (var c = 0; c < k; c++) {
        for (var seed = 0; seed < 20; seed++) {
          final s = ScaraSprijin(k, c);
          final a = Aleator(seed);
          for (var i = 0; i < 6; i++) {
            s.greseste(a);
          }
          expect(s.ascunse, isNot(contains(c)));
          expect(s.ascunse.length, (k - 1) <= 1 ? k - 1 : (k - 1) ~/ 2);
          expect(s.vizibila(c), isTrue);
        }
      }
    }
  });

  test('după patru greșeli tot se poate răspunde corect', () {
    final s = ScaraSprijin(3, 0);
    for (var i = 0; i < 4; i++) {
      s.greseste(Aleator(i));
    }
    expect(s.alege(0), isTrue);
    expect(s.rezolvat, isTrue);
    expect(s.alege(1), isFalse);
  });

  test('alegerea greșită urcă scara', () {
    final s = ScaraSprijin(3, 1);
    expect(s.alege(0, a: Aleator(1)), isFalse);
    expect(s.greseli, 1);
    expect(s.alege(1), isTrue);
  });
}
