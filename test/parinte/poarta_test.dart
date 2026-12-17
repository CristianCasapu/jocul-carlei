import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/tema/tema.dart';
import 'package:jocul_carlei/core/voce/voce.dart';
import 'package:jocul_carlei/core/voce/voce_provider.dart';
import 'package:jocul_carlei/parinte/ecran_poarta.dart';
import 'package:jocul_carlei/parinte/poarta.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/falsuri.dart';

void main() {
  test('1000 de întrebări respectă regulile', () {
    final r = Random(42);
    for (var i = 0; i < 1000; i++) {
      final q = genereazaPoarta(r);
      expect(q.a, inInclusiveRange(11, 49));
      expect(q.b, inInclusiveRange(11, 49));
      expect(q.variante, hasLength(4));
      expect(q.variante.toSet(), hasLength(4));
      expect(q.variante.where((v) => v == q.corect), hasLength(1));
      expect(q.variante.every((v) => v > 0), isTrue);
      for (final v in q.variante.where((v) => v != q.corect)) {
        expect([1, 10, 11], contains((v - q.corect).abs()));
      }
    }
  });

  test('corectul nu stă mereu pe același loc', () {
    final r = Random(1);
    final pozitii = {
      for (var i = 0; i < 200; i++)
        () {
          final q = genereazaPoarta(r);
          return q.variante.indexOf(q.corect);
        }(),
    };
    expect(pozitii, hasLength(4));
  });

  test('două apeluri consecutive dau întrebări diferite', () {
    final r = Random(7);
    final a = genereazaPoarta(r), b = genereazaPoarta(r);
    expect((a.a, a.b) == (b.a, b.b), isFalse);
  });

  group('cerePoarta', () {
    late MotorFals motor;
    late Voce voce;
    Future<bool?> deschide(WidgetTester tester, IntrebarePoarta q) async {
      motor = MotorFals();
      voce = Voce(motor);
      await tester.runAsync(voce.init);
      bool? rezultat;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [voceProvider.overrideWithValue(voce)],
          child: MaterialApp(
            theme: temaJoc(),
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: TextButton(
                    onPressed: () async => rezultat = await cerePoarta(context, intrebare: q),
                    child: const Text('deschide'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('deschide'));
      await tester.pumpAndSettle();
      return rezultat;
    }

    const q = IntrebarePoarta(30, 24, [54, 43, 65, 44]);

    testWidgets('arată întrebarea și o rostește', (tester) async {
      await deschide(tester, q);
      expect(find.text('30 + 24 = ?'), findsOneWidget);
      expect(motor.spuse.single, 'Roagă un adult să te ajute. Cât fac 30 plus 24?');
      await voce.opreste();
    });

    testWidgets('răspunsul corect → true', (tester) async {
      await deschide(tester, q);
      await tester.tap(find.text('54'));
      await tester.pumpAndSettle();
      expect(find.text('30 + 24 = ?'), findsNothing);
    });

    testWidgets('greșit → se închide, false', (tester) async {
      bool? r;
      motor = MotorFals();
      final voce = Voce(motor);
      await tester.runAsync(voce.init);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [voceProvider.overrideWithValue(voce)],
          child: MaterialApp(
            theme: temaJoc(),
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () async => r = await cerePoarta(context, intrebare: q),
                child: const Text('deschide'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('deschide'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('43'));
      await tester.pumpAndSettle();
      expect(r, isFalse);
      expect(find.text('30 + 24 = ?'), findsNothing);

      await tester.tap(find.text('deschide'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('54'));
      await tester.pumpAndSettle();
      expect(r, isTrue);

      await tester.tap(find.text('deschide'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Închide'));
      await tester.pumpAndSettle();
      expect(r, isFalse);
    });
  });
}
