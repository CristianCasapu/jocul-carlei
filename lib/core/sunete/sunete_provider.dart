import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../voce/voce_provider.dart';
import 'sunete.dart';

/// Sunetele butoanelor; muzica scade cât vorbește educatoarea.
final suneteProvider = FutureProvider<Sunete>((ref) async {
  final s = Sunete(AudioJustAudio(),
      fisiere: await Sunete.fisiereDinManifest(rootBundle));
  final sub = ref.watch(voceProvider).vorbeste.listen(s.coboaraMuzica);
  ref.onDispose(() {
    sub.cancel();
    s.dispose();
  });
  return s;
});
