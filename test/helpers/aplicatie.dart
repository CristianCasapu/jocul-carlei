import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:material_ui/material_ui.dart' show Size, SizedBox, ValueKey;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/app/app.dart';
import 'package:jocul_carlei/app/providers.dart';
import 'package:jocul_carlei/app/router.dart';
import 'package:jocul_carlei/core/atingere/atingere_provider.dart';
import 'package:jocul_carlei/core/atingere/controller_atingere.dart';
import 'package:jocul_carlei/core/db/baza.dart';
import 'package:jocul_carlei/core/sunete/sunete.dart';
import 'package:jocul_carlei/core/sunete/sunete_provider.dart';
import 'package:jocul_carlei/core/voce/voce.dart';
import 'package:jocul_carlei/core/voce/voce_provider.dart';
import 'package:jocul_carlei/setari/setari_app.dart';

import 'falsuri.dart';

/// Aplicația întreagă, cu bază în memorie, voce și sunete false.
class AplicatieTest {
  late BazaJoc baza;
  late MotorFals motor;
  late Voce voce;
  late AudioFals audio;

  /// Cât e decalat ceasul aplicației față de cel real (pentru trecerea peste miezul nopții).
  Duration decalaj = Duration.zero;

  Future<void> porneste(
    WidgetTester tester, {
    List<String> copii = const [],
    String? ruta,
    Size marime = const Size(1280, 800),
  }) async {
    decalaj = Duration.zero;
    motor = MotorFals();
    voce = Voce(motor);
    audio = AudioFals();
    await tester.runAsync(() async {
      baza = BazaJoc(NativeDatabase.memory());
      await voce.init();
      for (final c in copii) {
        await baza
            .into(baza.profiluri)
            .insert(
              ProfiluriCompanion.insert(
                nume: c,
                gen: 'fata',
                varstaDeclarata: 5,
                declaratLa: DateTime(2026, 12, 1),
                avatar: 'fetita',
                culoare: 0,
                numeEducatoare: 'Ana',
                infatisareEducatoare: '1',
                setSunete: 'bule',
                ordine: 0,
              ),
            );
      }
    });
    await tester.binding.setSurfaceSize(marime);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          bazaProvider.overrideWithValue(baza),
          voceProvider.overrideWithValue(voce),
          ceasProvider.overrideWithValue(() => DateTime.now().add(decalaj)),
          suneteProvider.overrideWith((ref) async => Sunete(audio, fisiere: const {})),
          setariInitialeProvider.overrideWithValue(const SetariApp(modAtingere: ModAtingere.simpla)),
          if (ruta != null) rutaInitialaProvider.overrideWith((ref) async => ruta),
        ],
        child: const JoculCarleiApp(),
      ),
    );
    await asteapta(tester);
  }

  /// Lasă baza (izolat) și animațiile să termine.
  Future<void> asteapta(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  Future<void> atinge(WidgetTester tester, String id) async {
    await tester.tap(find.byKey(ValueKey('buton-$id')));
    await asteapta(tester);
  }

  /// Tableta adoarme cu aplicația în fundal și se trezește mai târziu.
  Future<void> fundalSiInapoi(WidgetTester tester) async {
    for (final st in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(st);
    }
    await asteapta(tester);
  }

  Future<void> inchide(WidgetTester tester) async {
    await voce.opreste();
    await tester.pumpWidget(const SizedBox());
    await asteapta(tester);
    await tester.runAsync(() => baza.close().timeout(const Duration(seconds: 2), onTimeout: () {}));
  }
}
