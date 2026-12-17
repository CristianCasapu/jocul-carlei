import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/motor/leitner.dart';

void main() {
  test('cutiile urcă până la 5 la reușită și revin la 1 la greșeală', () {
    var c = 1;
    final drum = <int>[];
    for (var i = 0; i < 5; i++) {
      c = urmatoareaCutie(c, reusit: true);
      drum.add(c);
    }
    expect(drum, [2, 3, 4, 5, 5]);
    expect(urmatoareaCutie(4, reusit: false), 1);
  });

  test('scadențele 1/2/4/7/14 zile, la miezul nopții', () {
    final z = DateTime(2026, 12, 17, 15, 30);
    expect(
      [for (var c = 1; c <= 5; c++) scadenta(z, c)],
      [
        DateTime(2026, 12, 18),
        DateTime(2026, 12, 19),
        DateTime(2026, 12, 21),
        DateTime(2026, 12, 24),
        DateTime(2026, 12, 31),
      ],
    );
  });
}
