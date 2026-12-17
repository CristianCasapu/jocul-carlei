import 'package:material_ui/material_ui.dart';

import '../../core/tema/tokeni.dart';
import '../desen_forme.dart';
import '../ui_fisa.dart';
import 'generator.dart';

/// Fișa 6: forme desenate; copilul o atinge pe cea cerută.
class JocForme extends StatelessWidget {
  const JocForme({super.key, required this.fisa, required this.stare, required this.alege});

  final FisaForme fisa;
  final StareVariante stare;
  final ValueChanged<int> alege;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 0; i < fisa.elemente.length; i++) ...[
        if (i > 0) const SizedBox(width: Tokeni.space6),
        VariantaRaspuns(
          index: i,
          stare: stare,
          laAtingere: alege,
          latime: 240,
          inaltime: 240,
          eticheta: fisa.elemente[i].forma.articulat,
          child: CustomPaint(
            size: const Size(200, 200),
            painter: DesenForma(
              fisa.elemente[i].forma,
              fisa.elemente[i].culoare.c,
              scara: fisa.elemente[i].mare ? 1 : .58,
            ),
          ),
        ),
      ],
    ],
  );
}
