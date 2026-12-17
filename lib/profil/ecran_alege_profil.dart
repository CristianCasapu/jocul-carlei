import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../core/atingere/armabil.dart';
import '../core/atingere/buton_mare.dart';
import '../core/db/baza.dart';
import '../core/tema/tokeni.dart';
import '../parinte/ecran_poarta.dart';
import '../ui/elemente.dart';
import '../ui/personaje.dart';
import 'profil_repo.dart';

const _rostire = 'Bună! Cine se joacă azi? Atinge poza ta.';

class EcranAlegeProfil extends ConsumerWidget {
  const EcranAlegeProfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profiluri = ref.watch(profiluriProvider).value ?? const <Profil>[];
    final t = Theme.of(context).textTheme;
    final nou = profiluri.length < maximProfiluri;
    // de la 4 carduri (3 copii + „Profil nou”) încap pe un rând doar cele mici
    final mic = profiluri.length + (nou ? 1 : 0) >= 4;
    final carduri = [
      for (final p in profiluri) _CardProfil(p, mic: mic),
      if (nou) _CardNou(mic: mic),
    ];
    return EcranCopil(
      rostire: _rostire,
      child: Stack(
        children: [
          Positioned(left: margine - 8, bottom: -40, child: PersonajIntreg(avatare['vulpita']!, latime: 300)),
          Positioned(
            top: margine + Tokeni.space6,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text('Jocul Carlei', style: t.displayLarge!.copyWith(color: Tokeni.primaryInk)),
                Text('Cine se joacă azi?', style: t.headlineSmall),
              ],
            ),
          ),
          const Positioned(
            top: margine,
            right: margine,
            child: ButonRepeta(text: _rostire),
          ),
          Positioned(
            right: margine,
            bottom: margine,
            child: ButonMare(
              id: 'parinte',
              eticheta: 'Pentru părinți',
              icoana: const Icon(Icons.lock_outline_rounded),
              cerc: true,
              arataEticheta: false,
              latime: 132,
              inaltime: 132,
              culoare: Tokeni.surfaceContainerLowest,
              culoareText: Tokeni.primaryInk,
              laActivare: () async {
                if (await cerePoarta(context) && context.mounted) context.go('/parinte');
              },
            ),
          ),
          Align(
            alignment: const Alignment(0, .25),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 180),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: Tokeni.space6,
                runSpacing: Tokeni.space5,
                children: carduri,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardProfil extends ConsumerWidget {
  const _CardProfil(this.p, {required this.mic});
  final Profil p;
  final bool mic;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final varsta = varstaCurenta(p, DateTime.now());
    return Armabil(
      id: 'profil-${p.id}',
      eticheta: p.nume,
      laActivare: () {
        ref.read(profilActivProvider.notifier).alege(p);
        context.go('/acasa');
      },
      child: Container(
        width: mic ? 196 : 240,
        height: mic ? 236 : 312,
        decoration: BoxDecoration(
          color: Tokeni.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(Tokeni.radiusXl),
          boxShadow: [
            BoxShadow(color: Tokeni.shadow.withValues(alpha: .08), blurRadius: 16, offset: const Offset(0, 6)),
          ],
        ),
        padding: const EdgeInsets.all(Tokeni.space3),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox.square(
                dimension: mic ? 128 : 172,
                child: Portret(avatarDin(p.avatar), contur: culoareProfil(p.culoare)),
              ),
              SizedBox(height: mic ? Tokeni.space2 : Tokeni.space4),
              Text(
                p.nume,
                style: (mic ? t.headlineSmall : t.headlineMedium),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text('$varsta ani', style: t.titleMedium!.copyWith(color: Tokeni.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardNou extends StatelessWidget {
  const _CardNou({required this.mic});
  final bool mic;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Armabil(
      id: 'profil-nou',
      eticheta: 'Profil nou, cu un adult',
      laActivare: () async {
        if (await cerePoarta(context) && context.mounted) context.go('/profil/nou');
      },
      child: SizedBox(
        width: mic ? 196 : 240,
        height: mic ? 236 : 312,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: mic ? 128 : 172,
                height: mic ? 128 : 172,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Tokeni.outline, width: 3),
                ),
                child: Icon(Icons.add_rounded, size: mic ? 56 : 72, color: Tokeni.primaryInk),
              ),
              SizedBox(height: mic ? Tokeni.space2 : Tokeni.space4),
              Text('Profil nou', style: mic ? t.headlineSmall : t.headlineMedium),
              Text('cu un adult', style: t.titleMedium!.copyWith(color: Tokeni.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }
}
