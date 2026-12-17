import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../core/atingere/buton_mare.dart';
import '../core/atingere/controller_atingere.dart';
import '../core/tema/tokeni.dart';
import 'zona_comun.dart';

class SectiuneInteractiune extends ConsumerWidget {
  const SectiuneInteractiune({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(setariProvider);
    final n = ref.read(setariProvider.notifier);
    final t = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.only(bottom: Tokeni.space6),
      children: [
        CardZona(
          children: [
            RandSetare(
              titlu: 'Cum se apasă butoanele',
              descriere:
                  'Prima atingere rostește numele butonului și pornește inelul; a doua atingere pe '
                  'același buton, în fereastră, îl deschide. Atingerile prea rapide (sub 450 ms) sau '
                  'date cât vorbește educatoarea sunt ignorate.',
            ),
            const SizedBox(height: Tokeni.space4),
            SegmentedButton<ModAtingere>(
              segments: const [
                ButtonSegment(value: ModAtingere.dubla, label: Text('Două atingeri')),
                ButtonSegment(value: ModAtingere.simpla, label: Text('O atingere')),
                ButtonSegment(value: ModAtingere.simplaCuRostire, label: Text('O atingere + rostire')),
              ],
              selected: {s.modAtingere},
              onSelectionChanged: (v) => n.schimba((x) => x.copyWith(modAtingere: v.single)),
            ),
            const Divider(height: Tokeni.space7),
            Row(
              children: [
                const Expanded(
                  child: RandSetare(
                    titlu: 'Fereastra pentru a doua atingere',
                    descriere: 'Cât timp rămâne butonul „armat” (inelul se golește).',
                  ),
                ),
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 3000, label: Text('3 s')),
                    ButtonSegment(value: 4000, label: Text('4 s')),
                    ButtonSegment(value: 5000, label: Text('5 s')),
                  ],
                  selected: {s.fereastraMs},
                  onSelectionChanged: s.modAtingere == ModAtingere.dubla
                      ? (v) => n.schimba((x) => x.copyWith(fereastraMs: v.single))
                      : null,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: Tokeni.space4),
        Container(
          padding: const EdgeInsets.all(Tokeni.space5),
          decoration: BoxDecoration(
            color: Tokeni.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(Tokeni.radiusL),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Încearcă aici', style: t.titleLarge),
                    Text(
                      'Butonul de mărimea celor pentru copil, cu setarea de mai sus.',
                      style: t.bodyLarge!.copyWith(color: Tokeni.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              ButonMare(
                id: 'incearca',
                eticheta: 'Încearcă',
                icoana: const Icon(Icons.star_outline_rounded),
                culoare: Tokeni.primary,
                culoareText: Tokeni.onPrimary,
                laActivare: () => ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(const SnackBar(content: Text('Butonul s-a deschis.'))),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
