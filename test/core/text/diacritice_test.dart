import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/text/diacritice.dart';

void main() {
  test('sedila devine virgulă', () {
    expect(normalizeazaDiacritice('\u015Etefan \u015Fi \u0162u\u0163u'),
        'Ștefan și Țuțu');
  });

  test('fără diacritice, pentru căutare', () {
    expect(faraDiacritice('Ștefan Țăndărică Îngeraș Âna'),
        'stefan tandarica ingeras ana');
    expect(faraDiacritice('\u015Etefan'), 'stefan');
  });

  group('curataNume', () {
    test('taie spațiile și pune majusculă', () {
      expect(curataNume('  carla  '), 'Carla');
      expect(curataNume('ana   maria'), 'Ana maria');
      expect(curataNume('\u015Ftefan'), 'Ștefan');
    });
    test('gol → null', () {
      expect(curataNume('   '), isNull);
      expect(curataNume(''), isNull);
    });
    test('maxim 20 de caractere', () {
      expect(curataNume('a' * 30)!.length, 20);
    });
  });
}
