import 'package:material_ui/material_ui.dart';

import '../../core/tema/tokeni.dart';
import '../ui_fisa.dart';
import 'generator.dart';

/// Fișa 7: buline colorate.
class JocCulori extends StatelessWidget {
  const JocCulori({super.key, required this.fisa, required this.stare, required this.alege});

  final FisaCulori fisa;
  final StareVariante stare;
  final ValueChanged<int> alege;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 0; i < fisa.buline.length; i++) ...[
        if (i > 0) const SizedBox(width: Tokeni.space6),
        VariantaRaspuns(
          index: i,
          stare: stare,
          laAtingere: alege,
          raza: Tokeni.radiusFull,
          eticheta: 'bulina ${fisa.buline[i].feminin}',
          child: Container(
            width: 128,
            height: 128,
            decoration: BoxDecoration(color: fisa.buline[i].c, shape: BoxShape.circle),
          ),
        ),
      ],
    ],
  );
}
