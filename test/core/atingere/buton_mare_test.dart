import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/atingere/atingere_provider.dart';
import 'package:jocul_carlei/core/atingere/buton_mare.dart';
import 'package:jocul_carlei/core/atingere/controller_atingere.dart';
import 'package:jocul_carlei/core/sunete/sunete.dart';
import 'package:jocul_carlei/core/sunete/sunete_provider.dart';
import 'package:jocul_carlei/core/tema/tema.dart';
import 'package:jocul_carlei/core/voce/voce.dart';
import 'package:jocul_carlei/core/voce/voce_provider.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/falsuri.dart';

void main() {
  late MotorFals motor;
  late Voce voce;
  late AudioFals audio;
  late DateTime acum;
  late int activari;

  Future<void> pompeaza(WidgetTester tester, {ModAtingere mod = ModAtingere.dubla}) async {
    motor = MotorFals();
    voce = Voce(motor);
    await tester.runAsync(voce.init);
    audio = AudioFals();
    acum = DateTime(2026, 12, 17, 10);
    activari = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          voceProvider.overrideWithValue(voce),
          setSuneteProvider.overrideWithValue(SetSunete.bule),
          suneteProvider.overrideWith(
            (ref) async => Sunete(
              audio,
              fisiere: const {
                SetSunete.bule: ['assets/sunete/butoane/bule/bule-1.ogg'],
              },
            ),
          ),
          ceasProvider.overrideWithValue(() => acum),
          setariAtingereProvider.overrideWith(() => SetariAtingereNotifier(SetariAtingere(mod: mod))),
        ],
        child: MaterialApp(
          theme: temaJoc(),
          home: Scaffold(
            body: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ButonMare(
                    id: 'telefon',
                    eticheta: 'Telefonul',
                    icoana: const Icon(Icons.phone),
                    laActivare: () => activari++,
                  ),
                  const SizedBox(width: 40),
                  ButonMare(id: 'album', eticheta: 'Albumul meu', icoana: const Icon(Icons.book), laActivare: () {}),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('primul tap armează și rostește, al doilea activează', (tester) async {
    await pompeaza(tester);
    await tester.tap(find.byKey(const ValueKey('buton-telefon')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(motor.spuse, ['Telefonul']);
    expect(find.byKey(const ValueKey('inel-telefon')), findsOneWidget);
    expect(audio.redate, hasLength(1));
    expect(activari, 0);

    motor.termina();
    await tester.pump();
    acum = acum.add(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byKey(const ValueKey('buton-telefon')));
    await tester.pump();
    expect(activari, 1);
    expect(find.byKey(const ValueKey('inel-telefon')), findsNothing);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('al doilea tap cât vorbește e ignorat', (tester) async {
    await pompeaza(tester);
    await tester.tap(find.byKey(const ValueKey('buton-telefon')));
    await tester.pump();
    acum = acum.add(const Duration(seconds: 1));
    await tester.tap(find.byKey(const ValueKey('buton-telefon')));
    await tester.pump();
    expect(activari, 0);
    motor.termina();
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('inelul dispare după fereastră', (tester) async {
    await pompeaza(tester);
    await tester.tap(find.byKey(const ValueKey('buton-telefon')));
    motor.termina();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const ValueKey('inel-telefon')), findsOneWidget);
    acum = acum.add(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    await tester.pump();
    expect(find.byKey(const ValueKey('inel-telefon')), findsNothing);
  });

  testWidgets('alt buton mută inelul', (tester) async {
    await pompeaza(tester);
    await tester.tap(find.byKey(const ValueKey('buton-telefon')));
    motor.termina();
    await tester.pump();
    acum = acum.add(const Duration(seconds: 1));
    await tester.tap(find.byKey(const ValueKey('buton-album')));
    await tester.pump();
    expect(find.byKey(const ValueKey('inel-telefon')), findsNothing);
    expect(find.byKey(const ValueKey('inel-album')), findsOneWidget);
    expect(motor.spuse.last, 'Albumul meu');
    motor.termina();
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('mod simplu: activează din prima', (tester) async {
    await pompeaza(tester, mod: ModAtingere.simpla);
    await tester.tap(find.byKey(const ValueKey('buton-telefon')));
    await tester.pump();
    expect(activari, 1);
    expect(motor.spuse, isEmpty);
  });

  testWidgets('dimensiune ≥ 128 și semantică de buton', (tester) async {
    await pompeaza(tester);
    final size = tester.getSize(find.byKey(const ValueKey('buton-telefon')));
    expect(size.width, greaterThanOrEqualTo(128));
    expect(size.height, greaterThanOrEqualTo(128));
    expect(
      tester.getSemantics(find.byKey(const ValueKey('buton-telefon'))),
      matchesSemantics(label: 'Telefonul', isButton: true, hasTapAction: true),
    );
  });
}
