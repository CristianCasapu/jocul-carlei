import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/tema/tema.dart';
import '../core/tema/tokeni.dart';
import '../core/voce/voce_provider.dart';
import 'imersiv.dart';
import 'router.dart';

class JoculCarleiApp extends ConsumerWidget {
  const JoculCarleiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(stareVoceProvider);
    final ruta = ref.watch(rutaInitialaProvider);
    if (!ruta.hasValue) {
      return const ColoredBox(color: Tokeni.surface);
    }
    return MaterialApp.router(
      title: 'Jocul Carlei',
      debugShowCheckedModeBanner: false,
      theme: temaJoc(),
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) => CiclulVietii(child: child!),
    );
  }
}
