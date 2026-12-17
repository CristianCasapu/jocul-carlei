import 'package:material_ui/material_ui.dart';

import '../tema/tema.dart';
import '../tema/tokeni.dart';
import 'armabil.dart';

/// Butonul mare al copilului: icoană + etichetă. Prima atingere rostește
/// numele și pornește inelul; a doua, în fereastră, îl activează.
class ButonMare extends StatelessWidget {
  const ButonMare({
    super.key,
    required this.id,
    required this.eticheta,
    required this.icoana,
    required this.laActivare,
    this.culoare,
    this.culoareText,
    this.latime,
    this.inaltime,
    this.arataEticheta = true,
    this.selectat = false,
    this.cerc = false,
    this.imediat = false,
  });

  final String id;
  final String eticheta;
  final Widget icoana;
  final VoidCallback laActivare;
  final Color? culoare;
  final Color? culoareText;
  final double? latime;
  final double? inaltime;
  final bool arataEticheta;
  final bool selectat;
  final bool cerc;
  final bool imediat;

  @override
  Widget build(BuildContext context) {
    final jt = Theme.of(context).extension<JocTema>()!;
    final scheme = Theme.of(context).colorScheme;
    final fundal = culoare ?? scheme.secondaryContainer;
    final text = culoareText ?? scheme.onSecondaryContainer;
    final raza = cerc ? Tokeni.radiusFull : Tokeni.radiusXl;
    return Armabil(
      id: id,
      eticheta: eticheta,
      laActivare: laActivare,
      selectat: selectat,
      cerc: cerc,
      imediat: imediat,
      child: Container(
        width: latime ?? jt.tintaMare,
        height: inaltime ?? jt.tintaMare,
        decoration: BoxDecoration(
          color: fundal,
          borderRadius: BorderRadius.circular(raza),
          boxShadow: [
            BoxShadow(color: Tokeni.shadow.withValues(alpha: .09), blurRadius: 16, offset: const Offset(0, 6)),
          ],
        ),
        padding: const EdgeInsets.all(Tokeni.space3),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconTheme(
                data: IconThemeData(color: text, size: Tokeni.iconChild),
                child: icoana,
              ),
              if (arataEticheta) ...[
                const SizedBox(height: Tokeni.space2),
                Text(
                  eticheta,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(color: text),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
