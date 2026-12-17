import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../actualizari/verificare.dart';
import '../app/flavor.dart';
import '../core/tema/tokeni.dart';
import 'zona_comun.dart';

final clientHttpProvider = Provider<http.Client>((ref) {
  final c = http.Client();
  ref.onDispose(c.close);
  return c;
});

/// Versiunea instalată (`X.Y.Z`), pentru comparația cu ultimul release.
final versiuneCurentaProvider = FutureProvider<String>((ref) async => (await PackageInfo.fromPlatform()).version);

enum _Stare { inactiv, caut, laZi, esec, noua }

/// „Verifică actualizări” (doar varianta `github`, doar la cererea părintelui):
/// APK-ul nou se deschide în browser, fără permisiunea de instalare.
class CardActualizari extends ConsumerStatefulWidget {
  const CardActualizari({super.key, this.varianta});
  final Varianta? varianta;

  @override
  ConsumerState<CardActualizari> createState() => _CardActualizariState();
}

class _CardActualizariState extends ConsumerState<CardActualizari> {
  _Stare _stare = _Stare.inactiv;
  VersiuneNoua? _noua;

  Future<void> _verifica() async {
    setState(() => _stare = _Stare.caut);
    final curenta = await ref.read(versiuneCurentaProvider.future);
    var esec = false;
    final v = await verificaActualizari(ref.read(clientHttpProvider), curenta, laEsec: () => esec = true);
    if (!mounted) return;
    setState(() {
      _noua = v;
      _stare = v != null
          ? _Stare.noua
          : esec
          ? _Stare.esec
          : _Stare.laZi;
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.varianta ?? varianta) != Varianta.github) return const SizedBox.shrink();
    final t = Theme.of(context).textTheme;
    final noua = _noua;
    return CardZona(
      children: [
        Text('Actualizări', style: t.titleLarge),
        const SizedBox(height: Tokeni.space2),
        Text(
          'Versiunile noi apar pe GitHub. „Descarcă” deschide APK-ul în browser; Android cere confirmarea la '
          'instalare, iar profilurile și setările rămân.',
          style: t.bodyLarge!.copyWith(color: Tokeni.onSurfaceVariant),
        ),
        const SizedBox(height: Tokeni.space4),
        switch (_stare) {
          _Stare.caut => const Row(
            children: [
              SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 3)),
              SizedBox(width: Tokeni.space3),
              Text('Caut…'),
            ],
          ),
          _Stare.noua when noua != null => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Versiunea ${noua.versiune} e disponibilă.', style: t.titleMedium),
              if (noua.note.trim().isNotEmpty) ...[
                const SizedBox(height: Tokeni.space2),
                Text(noua.note.trim(), style: t.bodyMedium),
              ],
              const SizedBox(height: Tokeni.space3),
              FilledButton.icon(
                onPressed: () => launchUrl(noua.apk, mode: LaunchMode.externalApplication),
                icon: const Icon(Icons.download_rounded),
                label: const Text('Descarcă'),
              ),
            ],
          ),
          _ => Wrap(
            spacing: Tokeni.space3,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: _verifica,
                icon: const Icon(Icons.system_update_rounded),
                label: const Text('Verifică actualizări'),
              ),
              if (_stare == _Stare.laZi) Text('Nu am găsit o versiune mai nouă.', style: t.bodyLarge),
              if (_stare == _Stare.esec)
                Text('Nu am putut verifica. Tableta e conectată la internet?', style: t.bodyLarge),
            ],
          ),
        },
      ],
    );
  }
}
