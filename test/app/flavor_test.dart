import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/app/flavor.dart';

void main() {
  test('play → Varianta.play, restul → github', () {
    expect(variantaDin('play'), Varianta.play);
    expect(variantaDin('github'), Varianta.github);
    expect(variantaDin(null), Varianta.github);
  });
}
