import 'package:material_ui/material_ui.dart';

import '../core/tema/tokeni.dart';

/// Card al zonei părintelui.
class CardZona extends StatelessWidget {
  const CardZona({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(Tokeni.space5),
    decoration: BoxDecoration(
      color: Tokeni.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(Tokeni.radiusL),
      border: Border.all(color: Tokeni.outlineVariant),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
  );
}

/// Titlu + descriere pentru o setare.
class RandSetare extends StatelessWidget {
  const RandSetare({super.key, required this.titlu, this.descriere});
  final String titlu;
  final String? descriere;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titlu, style: t.titleLarge),
        if (descriere != null) Text(descriere!, style: t.bodyLarge!.copyWith(color: Tokeni.onSurfaceVariant)),
      ],
    );
  }
}

/// Un cursor cu titlu și valoarea afișată în dreapta.
class RandCursor extends StatelessWidget {
  const RandCursor({
    super.key,
    required this.titlu,
    this.descriere,
    required this.valoare,
    required this.min,
    required this.max,
    required this.afisare,
    required this.laSchimbare,
    this.laFinal,
  });
  final String titlu;
  final String? descriere;
  final double valoare, min, max;
  final String afisare;
  final ValueChanged<double> laSchimbare;
  final ValueChanged<double>? laFinal;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: Tokeni.space2),
    child: Row(
      children: [
        Expanded(
          child: RandSetare(titlu: titlu, descriere: descriere),
        ),
        SizedBox(
          width: 300,
          child: Slider(
            value: valoare.clamp(min, max),
            min: min,
            max: max,
            label: afisare,
            onChanged: laSchimbare,
            onChangeEnd: laFinal,
          ),
        ),
        SizedBox(
          width: 72,
          child: Text(afisare, textAlign: TextAlign.end, style: Theme.of(context).textTheme.titleLarge),
        ),
      ],
    ),
  );
}

String virgula(double v, [int zecimale = 2]) => v.toStringAsFixed(zecimale).replaceAll('.', ',');
