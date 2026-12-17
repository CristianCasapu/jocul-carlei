import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../core/atingere/buton_mare.dart';
import '../core/tema/tokeni.dart';
import '../core/voce/voce_provider.dart';
import '../ui/elemente.dart';
import '../ui/personaje.dart';

const textInCurand = 'Pregătesc asta pentru tine!';

/// Intrările din etapele viitoare: educatoarea spune că le pregătește.
Future<void> arataInCurand(BuildContext context, WidgetRef ref) {
  ref.read(voceProvider).spune(textInCurand);
  final p = ref.read(profilActivProvider);
  return showDialog<void>(
    context: context,
    barrierColor: Tokeni.shadow.withValues(alpha: .35),
    builder: (context) => Center(
      child: Material(
        type: MaterialType.transparency,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: 220,
              child: Portret(educatoareDin(p?.infatisareEducatoare ?? '1'), contur: Tokeni.surfaceContainerLowest),
            ),
            const SizedBox(width: Tokeni.space5),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: const Bula(titlu: textInCurand, subtitlu: 'Vine în curând.'),
                ),
                const SizedBox(height: Tokeni.space5),
                ButonMare(
                  id: 'in-curand-bine',
                  eticheta: 'Bine',
                  icoana: const Icon(Icons.thumb_up_alt_outlined),
                  culoare: Tokeni.primary,
                  culoareText: Tokeni.onPrimary,
                  laActivare: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
