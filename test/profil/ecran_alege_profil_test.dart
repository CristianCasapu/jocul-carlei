import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show ValueKey;

import '../helpers/aplicatie.dart';

void main() {
  final app = AplicatieTest();

  for (var n = 1; n <= 6; n++) {
    testWidgets('$n copii: cardurile nu acoperă titlul și încap pe ecran', (tester) async {
      await app.porneste(tester, copii: [for (var i = 0; i < n; i++) 'Copil$i']);
      final titlu = tester.getRect(find.text('Jocul Carlei'));
      final subtitlu = tester.getRect(find.text('Cine se joacă azi?'));
      final carduri = [
        for (var i = 1; i <= n; i++) find.byKey(ValueKey('buton-profil-$i')),
        if (n < 6) find.byKey(const ValueKey('buton-profil-nou')),
      ];
      for (final c in carduri) {
        final r = tester.getRect(c);
        expect(r.top, greaterThanOrEqualTo(subtitlu.bottom), reason: 'card $c sub titlul $titlu');
        expect(r.bottom, lessThanOrEqualTo(800 - 28));
        expect(r.left, greaterThanOrEqualTo(28));
        expect(r.right, lessThanOrEqualTo(1280 - 28));
      }
      if (n <= 3) {
        final randuri = {for (final c in carduri) tester.getRect(c).top};
        expect(randuri.length, 1, reason: 'toate pe un rând');
      }
      await app.inchide(tester);
    });
  }
}
