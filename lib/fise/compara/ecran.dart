import 'package:material_ui/material_ui.dart';

import '../../core/tema/tokeni.dart';
import '../ui_fisa.dart';
import 'generator.dart';

/// Fișa 3: cartonașe cu grupuri de obiecte; copilul atinge cartonașul potrivit.
class JocCompara extends StatelessWidget {
  const JocCompara({super.key, required this.fisa, required this.stare, required this.alege});

  final FisaCompara fisa;
  final StareVariante stare;
  final ValueChanged<int> alege;

  Widget _grup(List<Offset> poz) => SizedBox.fromSize(
    size: GeneratorCompara.zona,
    child: Stack(
      children: [
        for (final p in poz)
          Positioned(
            left: p.dx - GeneratorCompara.diametru / 2,
            top: p.dy - GeneratorCompara.diametru / 2,
            child: DesenObiect(fisa.obiect, marime: GeneratorCompara.diametru),
          ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    const latura = 340.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (fisa.model != null) ...[
          Container(
            key: const ValueKey('model'),
            width: latura,
            height: latura,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Tokeni.tertiaryContainer,
              borderRadius: BorderRadius.circular(Tokeni.radiusL),
              border: Border.all(color: Tokeni.outlineVariant, width: 4),
            ),
            child: _grup(fisa.pozitiiModel),
          ),
          const SizedBox(width: Tokeni.space7),
        ],
        for (var i = 0; i < fisa.grupuri.length; i++) ...[
          if (i > 0) const SizedBox(width: Tokeni.space6),
          VariantaRaspuns(
            index: i,
            stare: stare,
            laAtingere: alege,
            latime: latura,
            inaltime: latura,
            eticheta: 'Cartonașul ${i + 1}',
            child: _grup(fisa.pozitii[i]),
          ),
        ],
      ],
    );
  }
}
