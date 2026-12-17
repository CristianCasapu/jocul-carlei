import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import 'voce.dart';

/// Vocea doamnei educatoare, unică în aplicație.
final voceProvider = Provider<Voce>((ref) {
  final s = ref.read(setariProvider);
  final voce = Voce(MotorFlutterTts(), viteza: s.voceViteza, ton: s.voceTon, volum: s.voceVolum, idVoce: s.voceId);
  ref.listen(setariProvider, (a, b) {
    if (a?.voceViteza == b.voceViteza && a?.voceTon == b.voceTon && a?.voceVolum == b.voceVolum) return;
    voce
      ..viteza = b.voceViteza
      ..ton = b.voceTon
      ..volum = b.voceVolum;
    voce.aplicaReglaje();
  });
  ref.onDispose(voce.dispose);
  return voce;
});

/// Starea vocii după inițializare.
final stareVoceProvider = FutureProvider<StareVoce>((ref) => ref.watch(voceProvider).init());
