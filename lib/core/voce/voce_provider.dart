import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'voce.dart';

/// Vocea doamnei educatoare, unică în aplicație.
final voceProvider = Provider<Voce>((ref) {
  final voce = Voce(MotorFlutterTts());
  ref.onDispose(voce.dispose);
  return voce;
});

/// Starea vocii după inițializare.
final stareVoceProvider = FutureProvider<StareVoce>((ref) => ref.watch(voceProvider).init());
