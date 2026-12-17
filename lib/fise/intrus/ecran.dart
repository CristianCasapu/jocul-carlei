import 'package:material_ui/material_ui.dart';

import '../../core/tema/tokeni.dart';
import '../ui_fisa.dart';
import 'generator.dart';

/// Fișa 10: cartonașe cu obiecte; unul nu se potrivește.
class JocIntrus extends StatelessWidget {
  const JocIntrus({super.key, required this.fisa, required this.stare, required this.alege});

  final FisaIntrus fisa;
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
          latime: 220,
          inaltime: 220,
          eticheta: fisa.elemente[i].singular,
          child: DesenObiect(fisa.elemente[i], marime: 170),
        ),
      ],
    ],
  );
}
