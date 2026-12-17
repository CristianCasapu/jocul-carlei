import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/imersiv.dart';
import 'app/providers.dart';
import 'core/db/baza.dart';
import 'setari/setari_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await modImersiv();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]);
  final baza = BazaJoc.deschide();
  final setari = await SetariRepo(baza).citeste();
  runApp(
    ProviderScope(
      overrides: [bazaProvider.overrideWithValue(baza), setariInitialeProvider.overrideWithValue(setari)],
      child: const JoculCarleiApp(),
    ),
  );
}
