import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../core/tema/tokeni.dart';
import '../core/voce/voce.dart';
import '../core/voce/voce_provider.dart';
import 'zona_comun.dart';

const exempluVoce = 'Bună! Eu sunt doamna educatoare. Azi numărăm clopoței și colorăm o vulpiță.';

class SectiuneVoce extends ConsumerStatefulWidget {
  const SectiuneVoce({super.key});

  @override
  ConsumerState<SectiuneVoce> createState() => _SectiuneVoceState();
}

class _SectiuneVoceState extends ConsumerState<SectiuneVoce> {
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final voce = ref.watch(voceProvider);
    final stare = ref.watch(stareVoceProvider).value ?? StareVoce.initializare;
    final s = ref.watch(setariProvider);
    final n = ref.read(setariProvider.notifier);
    final gata = stare == StareVoce.gata;
    final (titlu, detaliu) = switch (stare) {
      StareVoce.gata => ('Vocea română: instalată', 'Motor: Vorbire Google · ro-RO'),
      StareVoce.lipsesteLimba => ('Vocea română lipsește', 'Motorul Google există, dar fără pachetul de limbă română.'),
      StareVoce.lipsesteMotorul => (
        'Motorul de voce lipsește',
        'Instalați „Vorbire Google” (Speech Services by Google).',
      ),
      _ => ('Se verifică vocea…', ''),
    };
    final voci = voce.vociRomanesti;
    final curenta = voce.voceCurenta?['name'];

    return ListView(
      padding: const EdgeInsets.only(bottom: Tokeni.space6),
      children: [
        CardZona(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: gata ? Tokeni.successSoft : Tokeni.errorContainer,
                  child: Icon(
                    gata ? Icons.volume_up_outlined : Icons.volume_off_outlined,
                    color: gata ? Tokeni.onSuccessSoft : Tokeni.onErrorContainer,
                  ),
                ),
                const SizedBox(width: Tokeni.space4),
                Expanded(
                  child: RandSetare(titlu: titlu, descriere: detaliu),
                ),
                if (gata) const Chip(avatar: Icon(Icons.check_rounded), label: Text('instalată')),
              ],
            ),
            if (voci.length > 1) ...[
              const Divider(height: Tokeni.space6),
              Row(
                children: [
                  const Expanded(
                    child: RandSetare(titlu: 'Vocea', descriere: 'Vocile românești de pe tabletă.'),
                  ),
                  DropdownButton<String>(
                    value: voci.any((v) => v['name'] == curenta) ? curenta : null,
                    items: [
                      for (final v in voci) DropdownMenuItem(value: v['name'], child: Text(_numeVoce(v['name'] ?? ''))),
                    ],
                    onChanged: (nume) async {
                      final v = voci.firstWhere((x) => x['name'] == nume);
                      await voce.alegeVoce(v);
                      await n.schimba((x) => x.copyWith(voceId: nume));
                      setState(() {});
                      await voce.spune(exempluVoce);
                    },
                  ),
                ],
              ),
            ],
            const Divider(height: Tokeni.space6),
            RandCursor(
              titlu: 'Viteză',
              descriere: 'Puțin mai lent decât normal e mai ușor de urmărit.',
              valoare: s.voceViteza,
              min: .25,
              max: .75,
              afisare: '${virgula(s.voceViteza / .5)}×',
              laSchimbare: (v) => n.previzualizeaza((x) => x.copyWith(voceViteza: v)),
              laFinal: (v) => n.schimba((x) => x.copyWith(voceViteza: v)),
            ),
            RandCursor(
              titlu: 'Ton',
              valoare: s.voceTon,
              min: .8,
              max: 1.3,
              afisare: '${virgula(s.voceTon)}×',
              laSchimbare: (v) => n.previzualizeaza((x) => x.copyWith(voceTon: v)),
              laFinal: (v) => n.schimba((x) => x.copyWith(voceTon: v)),
            ),
            const SizedBox(height: Tokeni.space4),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: gata ? () => voce.spune(exempluVoce) : null,
                  icon: const Icon(Icons.volume_up_outlined),
                  label: const Text('Ascultă un exemplu'),
                ),
                const SizedBox(width: Tokeni.space4),
                FilledButton.tonalIcon(
                  onPressed: gata ? null : voce.instaleazaRomana,
                  icon: const Icon(Icons.download_rounded),
                  label: const Text('Instalează vocea română'),
                ),
                if (!gata) ...[
                  const SizedBox(width: Tokeni.space4),
                  TextButton(onPressed: () => ref.invalidate(stareVoceProvider), child: const Text('Verifică din nou')),
                ],
              ],
            ),
            if (!gata)
              Padding(
                padding: const EdgeInsets.only(top: Tokeni.space4),
                child: Text(
                  'Fără voce, jocul merge, dar copilul nu aude numele butoanelor și instrucțiunile.',
                  style: t.bodyLarge!.copyWith(color: Tokeni.onSurfaceVariant),
                ),
              ),
          ],
        ),
      ],
    );
  }

  /// „ro-ro-x-vfv-local” → „Vocea vfv (pe tabletă)”.
  String _numeVoce(String id) {
    final p = id.split('-');
    final cod = p.length > 3 ? p[3] : id;
    final unde = id.endsWith('local') ? 'pe tabletă' : 'online';
    return 'Vocea $cod ($unde)';
  }
}
