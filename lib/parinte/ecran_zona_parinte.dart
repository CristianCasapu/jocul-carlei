import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app/linkuri.dart';
import '../app/providers.dart';
import '../core/db/baza.dart';
import '../core/sunete/sunete_provider.dart';
import '../core/atingere/atingere_provider.dart';
import '../core/tema/tokeni.dart';
import '../core/text/gramatica.dart';
import '../core/voce/voce_provider.dart';
import '../profil/profil_repo.dart';
import '../ui/elemente.dart';
import '../ui/personaje.dart';
import 'card_actualizari.dart';
import 'sectiune_interactiune.dart';
import 'sectiune_voce.dart';
import 'zona_comun.dart';

enum _Sectiune {
  interactiune('Interacțiune', Icons.touch_app_outlined),
  voce('Vocea', Icons.volume_up_outlined),
  sunete('Sunete', Icons.music_note_outlined),
  profiluri('Profiluri', Icons.account_circle_outlined),
  despre('Despre', Icons.info_outline_rounded);

  const _Sectiune(this.titlu, this.icoana);
  final String titlu;
  final IconData icoana;
}

/// Zona părintelui (după poartă): setări pentru adult, ținte de 48 dp,
/// o singură atingere.
class EcranZonaParinte extends ConsumerStatefulWidget {
  const EcranZonaParinte({super.key});

  @override
  ConsumerState<EcranZonaParinte> createState() => _EcranZonaParinteState();
}

class _EcranZonaParinteState extends ConsumerState<EcranZonaParinte> {
  _Sectiune _s = _Sectiune.interactiune;

  String get _inapoi => ref.read(profilActivProvider) == null ? '/' : '/acasa';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(voceProvider).opreste();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(_inapoi);
      },
      child: Scaffold(
        backgroundColor: Tokeni.surface,
        body: Padding(
          padding: const EdgeInsets.all(margine),
          child: Column(
            children: [
              Row(
                children: [
                  FilledButton.tonalIcon(
                    onPressed: () => context.go(_inapoi),
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Înapoi la joc'),
                  ),
                  const SizedBox(width: Tokeni.space5),
                  Text('Zona părintelui', style: t.headlineMedium!.copyWith(fontFamily: Tokeni.fontText)),
                  const Spacer(),
                  const Chip(avatar: Icon(Icons.lock_outline_rounded), label: Text('după poartă')),
                ],
              ),
              const SizedBox(height: Tokeni.space5),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 264,
                      padding: const EdgeInsets.all(Tokeni.space3),
                      decoration: BoxDecoration(
                        color: Tokeni.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(Tokeni.radiusL),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(Tokeni.space3),
                            child: Text('Setări', style: t.titleLarge!.copyWith(color: Tokeni.onSurfaceVariant)),
                          ),
                          for (final s in _Sectiune.values)
                            Padding(
                              padding: const EdgeInsets.only(bottom: Tokeni.space1),
                              child: ListTile(
                                key: ValueKey('sectiune-${s.name}'),
                                selected: s == _s,
                                selectedTileColor: Tokeni.secondaryContainer,
                                selectedColor: Tokeni.onSecondaryContainer,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Tokeni.radiusFull)),
                                leading: Icon(s.icoana),
                                title: Text(s.titlu, style: t.titleMedium),
                                onTap: () => setState(() => _s = s),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: Tokeni.space6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_s.titlu, style: t.headlineSmall),
                          const SizedBox(height: Tokeni.space4),
                          Expanded(
                            child: switch (_s) {
                              _Sectiune.interactiune => const SectiuneInteractiune(),
                              _Sectiune.voce => const SectiuneVoce(),
                              _Sectiune.sunete => const _SectiuneSunete(),
                              _Sectiune.profiluri => const _SectiuneProfiluri(),
                              _Sectiune.despre => const _SectiuneDespre(),
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectiuneSunete extends ConsumerWidget {
  const _SectiuneSunete();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(setariProvider);
    final n = ref.read(setariProvider.notifier);
    return ListView(
      children: [
        CardZona(
          children: [
            RandCursor(
              titlu: 'Sunetele butoanelor',
              descriere: 'Setul de sunete îl alege copilul în „Setările mele”.',
              valoare: s.volumButoane,
              min: 0,
              max: 1,
              afisare: '${(s.volumButoane * 100).round()}%',
              laSchimbare: (v) => n.previzualizeaza((x) => x.copyWith(volumButoane: v)),
              laFinal: (v) async {
                await n.schimba((x) => x.copyWith(volumButoane: v));
                final sunete = await ref.read(suneteProvider.future);
                await sunete.buton(ref.read(setSuneteProvider));
              },
            ),
            RandCursor(
              titlu: 'Muzica de fundal',
              descriere: 'Scade singură cât vorbește educatoarea.',
              valoare: s.volumMuzica,
              min: 0,
              max: 1,
              afisare: '${(s.volumMuzica * 100).round()}%',
              laSchimbare: (v) => n.previzualizeaza((x) => x.copyWith(volumMuzica: v)),
              laFinal: (v) => n.schimba((x) => x.copyWith(volumMuzica: v)),
            ),
          ],
        ),
      ],
    );
  }
}

class _SectiuneProfiluri extends ConsumerWidget {
  const _SectiuneProfiluri();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final profiluri = ref.watch(profiluriProvider).value ?? const <Profil>[];
    final acum = DateTime.now();

    Future<void> sterge(Profil p) async {
      Future<bool> intreaba(String titlu, String text, String da) async =>
          await showDialog<bool>(
            context: context,
            builder: (c) => AlertDialog(
              title: Text(titlu),
              content: Text(text),
              actions: [
                TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Renunță')),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: Tokeni.error, foregroundColor: Tokeni.onError),
                  onPressed: () => Navigator.pop(c, true),
                  child: Text(da),
                ),
              ],
            ),
          ) ??
          false;
      if (!await intreaba(
        'Ștergi profilul lui ${p.nume}?',
        'Se șterg numele, setările și progresul lui.',
        'Da, șterge',
      )) {
        return;
      }
      if (!context.mounted) return;
      if (!await intreaba('Sigur?', 'Profilul lui ${p.nume} nu mai poate fi recuperat.', 'Șterge definitiv')) return;
      await ref.read(profilRepoProvider).sterge(p.id);
      ref.read(profilActivProvider.notifier).uitaDaca(p.id);
    }

    return ListView(
      children: [
        if (profiluri.isNotEmpty)
          Container(
            decoration: BoxDecoration(
              color: Tokeni.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(Tokeni.radiusL),
            ),
            child: Column(
              children: [
                for (final (i, p) in profiluri.indexed) ...[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: Tokeni.space4, vertical: Tokeni.space2),
                    leading: SizedBox.square(
                      dimension: 52,
                      child: Portret(avatarDin(p.avatar), contur: culoareProfil(p.culoare)),
                    ),
                    title: Text(p.nume, style: t.titleLarge),
                    subtitle: Text(
                      '${varstaCurenta(p, acum)} ani · ${acord(Gen.dinText(p.gen), m: 'băiețel', f: 'fetiță')} · '
                      'educatoarea ${p.numeEducatoare}',
                      style: t.bodyLarge,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Modifică',
                          onPressed: () => context.go('/profil/${p.id}'),
                          icon: const Icon(Icons.edit_outlined),
                        ),
                        IconButton(
                          tooltip: 'Șterge',
                          onPressed: () => sterge(p),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        const SizedBox(height: Tokeni.space4),
        Row(
          children: [
            FilledButton.icon(
              onPressed: profiluri.length < maximProfiluri ? () => context.go('/profil/nou') : null,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Adaugă profil'),
            ),
            const SizedBox(width: Tokeni.space4),
            Text(
              '${profiluri.length} din $maximProfiluri profiluri. Ștergerea cere confirmare dublă.',
              style: t.bodyLarge!.copyWith(color: Tokeni.onSurfaceVariant),
            ),
          ],
        ),
      ],
    );
  }
}

final _versiuneProvider = FutureProvider<String>((ref) async {
  try {
    final i = await PackageInfo.fromPlatform();
    return '${i.version} (${i.buildNumber})';
  } on Object {
    return '—';
  }
});

class _SectiuneDespre extends ConsumerWidget {
  const _SectiuneDespre();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final versiune = ref.watch(_versiuneProvider).value ?? '…';
    return ListView(
      children: [
        CardZona(
          children: [
            Text('Jocul Carlei', style: t.headlineSmall),
            Text('Versiunea $versiune', style: t.bodyLarge),
            const SizedBox(height: Tokeni.space3),
            Text(
              'Joc educativ pentru grădiniță, fără reclame și fără conturi. Datele copiilor (nume, vârstă, '
              'progres) rămân pe tabletă.',
              style: t.bodyLarge!.copyWith(color: Tokeni.onSurfaceVariant),
            ),
            const SizedBox(height: Tokeni.space4),
            Wrap(
              spacing: Tokeni.space3,
              runSpacing: Tokeni.space3,
              children: [
                OutlinedButton.icon(
                  onPressed: () =>
                      launchUrl(Uri.parse(Linkuri.confidentialitate), mode: LaunchMode.externalApplication),
                  icon: const Icon(Icons.privacy_tip_outlined),
                  label: const Text('Politica de confidențialitate'),
                ),
                OutlinedButton.icon(
                  onPressed: () =>
                      showLicensePage(context: context, applicationName: 'Jocul Carlei', applicationVersion: versiune),
                  icon: const Icon(Icons.description_outlined),
                  label: const Text('Licențe'),
                ),
                OutlinedButton.icon(
                  onPressed: () => launchUrl(Uri.parse(Linkuri.depozit), mode: LaunchMode.externalApplication),
                  icon: const Icon(Icons.code_rounded),
                  label: const Text('Codul sursă'),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: Tokeni.space4),
        const CardActualizari(),
      ],
    );
  }
}
