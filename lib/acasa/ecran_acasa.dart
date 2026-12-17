import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../core/atingere/buton_mare.dart';
import '../core/tema/tokeni.dart';
import '../ui/elemente.dart';
import '../ui/personaje.dart';
import 'in_curand.dart';

class EcranAcasa extends ConsumerWidget {
  const EcranAcasa({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(profilActivProvider);
    if (p == null) return const SizedBox.shrink();
    final rostire = 'Bună, ${p.nume}! Ce vrei să facem azi?';
    void curand() => arataInCurand(context, ref);

    ButonMare intrare(String id, String eticheta, IconData icoana, {bool principal = false, VoidCallback? f}) =>
        ButonMare(
          id: id,
          eticheta: eticheta,
          icoana: Icon(icoana),
          latime: 196,
          inaltime: 168,
          culoare: principal ? Tokeni.primary : Tokeni.secondaryContainer,
          culoareText: principal ? Tokeni.onPrimary : Tokeni.onSecondaryContainer,
          laActivare: f ?? curand,
        );

    ButonMare jos(String id, String eticheta, IconData icoana, VoidCallback f) => ButonMare(
      id: id,
      eticheta: eticheta,
      icoana: Icon(icoana),
      latime: 184,
      inaltime: 136,
      culoare: Tokeni.surfaceContainerLowest,
      culoareText: Tokeni.onSurface,
      laActivare: f,
    );

    return EcranCopil(
      rostire: rostire,
      child: Stack(
        children: [
          Positioned(left: 0, bottom: -260, child: PersonajIntreg(educatoareDin(p.infatisareEducatoare), latime: 620)),
          Positioned(
            top: margine,
            left: margine,
            child: Bula(titlu: 'Bună, ${p.nume}!', subtitlu: 'Ce vrei să facem azi?'),
          ),
          Positioned(
            top: margine,
            right: margine,
            child: ButonRepeta(text: rostire),
          ),
          Positioned(
            left: 460,
            right: 140,
            top: 168,
            // deasupra butoanelor de jos; pe ecrane mai mici blocul se micșorează
            bottom: margine + 136 + Tokeni.space4,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.topCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      intrare(
                        'fise',
                        'Fișele zilei',
                        Icons.description_outlined,
                        principal: true,
                        f: () => context.go('/traseu'),
                      ),
                      const SizedBox(width: Tokeni.space6),
                      intrare('colorat', 'Colorează', Icons.brush_outlined),
                      const SizedBox(width: Tokeni.space6),
                      intrare('joaca', 'Joacă-te', Icons.casino_outlined),
                    ],
                  ),
                  const SizedBox(height: Tokeni.space6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      intrare('telefon', 'Telefonul', Icons.phone_outlined),
                      const SizedBox(width: Tokeni.space6),
                      intrare('album', 'Albumul meu', Icons.auto_stories_outlined),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: margine,
            bottom: margine,
            child: Row(
              children: [
                jos('schimba-copilul', 'Schimbă copilul', Icons.swap_horiz_rounded, () {
                  ref.read(profilActivProvider.notifier).alege(null);
                  context.go('/');
                }),
                const SizedBox(width: Tokeni.space5),
                jos('setarile-mele', 'Setările mele', Icons.settings_outlined, () => context.go('/setarile-mele')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
