import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/atingere/buton_mare.dart';
import '../core/tema/tokeni.dart';
import '../core/voce/voce.dart';
import '../core/voce/voce_provider.dart';
import '../parinte/ecran_poarta.dart';
import '../ui/elemente.dart';
import '../ui/personaje.dart';

const _salut = 'Bună! Eu sunt doamna educatoare Ana.';
const _gest = 'Atinge o dată ca să auzi, încă o dată ca să intri!';

/// Prima pornire: verifică vocea, educatoarea se prezintă și învață gestul.
class EcranIntro extends ConsumerStatefulWidget {
  const EcranIntro({super.key});

  @override
  ConsumerState<EcranIntro> createState() => _EcranIntroState();
}

class _EcranIntroState extends ConsumerState<EcranIntro> {
  bool _faraVoce = false;

  @override
  Widget build(BuildContext context) {
    final stare = ref.watch(stareVoceProvider);
    final lipseste = stare.hasValue && stare.value != StareVoce.gata && !_faraVoce;
    if (!stare.hasValue) return const Fundal(child: SizedBox.expand());
    if (lipseste) return _VoceLipsa(laContinua: () => setState(() => _faraVoce = true));

    return EcranCopil(
      rostire: '$_salut $_gest',
      child: Stack(
        children: [
          Positioned(left: 120, bottom: -180, child: PersonajIntreg(educatoareDin('1'), latime: 640)),
          const Positioned(
            top: margine,
            right: margine,
            child: ButonRepeta(text: '$_salut $_gest'),
          ),
          const Positioned(
            top: 180,
            right: 120,
            child: Bula(titlu: _salut, subtitlu: _gest),
          ),
          Positioned(
            right: 230,
            bottom: 150,
            child: ButonMare(
              id: 'hai-sa-ne-jucam',
              eticheta: 'Hai să ne jucăm!',
              icoana: const Icon(Icons.star_outline_rounded),
              latime: 300,
              inaltime: 168,
              culoare: Tokeni.primary,
              culoareText: Tokeni.onPrimary,
              laActivare: () async {
                if (await cerePoarta(context) && context.mounted) context.go('/profil/nou');
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _VoceLipsa extends ConsumerWidget {
  const _VoceLipsa({required this.laContinua});
  final VoidCallback laContinua;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    return Fundal(
      decor: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(Tokeni.space7),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.record_voice_over_outlined, size: 40, color: Tokeni.primaryInk),
                      const SizedBox(width: Tokeni.space4),
                      Text('Pentru părinte', style: t.headlineMedium),
                    ],
                  ),
                  const SizedBox(height: Tokeni.space5),
                  Text(
                    'Doamna educatoare vorbește cu vocea română a tabletei. Pe tabletă lipsește '
                    '„Vorbire Google” sau pachetul de voce română. Instalați-l, apoi reveniți în joc.',
                    style: t.titleLarge!.copyWith(fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(height: Tokeni.space6),
                  Row(
                    children: [
                      FilledButton.icon(
                        onPressed: () => ref.read(voceProvider).instaleazaRomana(),
                        icon: const Icon(Icons.download_rounded),
                        label: const Text('Instalează vocea română'),
                      ),
                      const SizedBox(width: Tokeni.space4),
                      TextButton(onPressed: laContinua, child: const Text('Continuă fără voce')),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
