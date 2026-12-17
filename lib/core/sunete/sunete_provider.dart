import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../atingere/atingere_provider.dart';
import '../voce/voce_provider.dart';
import 'sunete.dart';

/// Sunetele butoanelor; muzica scade cât vorbește educatoarea.
final suneteProvider = FutureProvider<Sunete>((ref) async {
  final s = Sunete(AudioJustAudio(), fisiere: await Sunete.fisiereDinManifest(rootBundle));
  final setari = ref.read(setariProvider);
  s
    ..volumButoane = setari.volumButoane
    ..volumMuzica = setari.volumMuzica;
  ref.listen(setariProvider, (_, n) {
    s
      ..volumButoane = n.volumButoane
      ..volumMuzica = n.volumMuzica;
  });
  ref.listen(setSuneteProvider, (_, set) => s.alegeSet(set), fireImmediately: true);
  final sub = ref.watch(voceProvider).vorbeste.listen(s.coboaraMuzica);
  ref.onDispose(() {
    sub.cancel();
    s.dispose();
  });
  return s;
});
