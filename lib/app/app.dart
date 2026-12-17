import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/tema/tema.dart';
import 'ecran_temporar.dart';

class JoculCarleiApp extends ConsumerWidget {
  const JoculCarleiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Jocul Carlei',
      debugShowCheckedModeBanner: false,
      theme: temaJoc(),
      home: const EcranTemporar(),
    );
  }
}
