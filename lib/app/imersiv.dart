import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/voce/voce.dart';
import '../core/voce/voce_provider.dart';
import '../motor/motor_provider.dart';

/// Ecran plin (bare ascunse, revin la glisare și se ascund singure).
Future<void> modImersiv() => SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

/// Vocea tace când aplicația iese în fundal; la revenire, ecran plin din nou
/// (setul zilei se recitește) și, dacă vocea lipsea (părintele a instalat-o între timp), o reverifică.
class CiclulVietii extends ConsumerStatefulWidget {
  const CiclulVietii({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<CiclulVietii> createState() => _CiclulVietiiState();
}

class _CiclulVietiiState extends ConsumerState<CiclulVietii> {
  late final AppLifecycleListener _l = AppLifecycleListener(
    onHide: () => ref.read(voceProvider).opreste(),
    onPause: () => ref.read(voceProvider).opreste(),
    onResume: () {
      modImersiv();
      if (ref.read(voceProvider).stare != StareVoce.gata) ref.invalidate(stareVoceProvider);
      // poate a trecut miezul nopții cât tableta a dormit: ecranele recitesc setul zilei
      ref.invalidate(setulZileiProvider);
    },
  );

  @override
  void initState() {
    super.initState();
    _l;
  }

  @override
  void dispose() {
    _l.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
