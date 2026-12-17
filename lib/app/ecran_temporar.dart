import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/atingere/buton_mare.dart';
import '../core/sunete/sunete.dart';
import '../core/sunete/sunete_provider.dart';
import '../core/voce/voce.dart';
import '../core/voce/voce_provider.dart';

/// Ecran provizoriu până la Task 1.9: verifică vocea.
class EcranTemporar extends ConsumerStatefulWidget {
  const EcranTemporar({super.key});
  @override
  ConsumerState<EcranTemporar> createState() => _EcranTemporarState();
}

class _EcranTemporarState extends ConsumerState<EcranTemporar> {
  StareVoce? _stare;

  @override
  void initState() {
    super.initState();
    _porneste();
  }

  Future<void> _porneste() async {
    final voce = ref.read(voceProvider);
    final stare = await ref.read(stareVoceProvider.future);
    debugPrint('VOCE stare=$stare aleasa=${voce.voceCurenta}');
    for (final v in voce.vociRomanesti) {
      debugPrint('VOCE ro: $v');
    }
    if (!mounted) return;
    setState(() => _stare = stare);
    await voce.spune('Bună, Carla! Eu sunt doamna educatoare Ana.');
  }

  @override
  Widget build(BuildContext context) {
    final voce = ref.read(voceProvider);
    return Scaffold(
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Jocul Carlei', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 24),
          Text('Vocea: ${_stare?.name ?? '…'}'),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => voce.spune('Bună, Carla! Eu sunt doamna educatoare Ana.'),
            child: const Text('Ascultă'),
          ),
          const SizedBox(height: 24),
          Row(mainAxisSize: MainAxisSize.min, children: [
            ButonMare(
                id: 'fise', eticheta: 'Fișele zilei', icoana: const Icon(Icons.description_outlined),
                culoare: Theme.of(context).colorScheme.primary,
                culoareText: Theme.of(context).colorScheme.onPrimary,
                laActivare: () => voce.spune('Am deschis fișele zilei.')),
            const SizedBox(width: 40),
            ButonMare(
                id: 'telefon', eticheta: 'Telefonul', icoana: const Icon(Icons.phone_outlined),
                laActivare: () => voce.spune('Am deschis telefonul.')),
          ]),
          const SizedBox(height: 16),
          Wrap(spacing: 12, children: [
            for (final s in SetSunete.values)
              TextButton(
                onPressed: () async {
                  final sunete = await ref.read(suneteProvider.future);
                  await sunete.alegeSet(s);
                  debugPrint('SUNET ${s.name}');
                  await sunete.buton(s);
                },
                child: Text(s.name),
              ),
          ]),
          if (_stare == StareVoce.lipsesteLimba || _stare == StareVoce.lipsesteMotorul)
            TextButton(onPressed: voce.instaleazaRomana, child: const Text('Instalează vocea')),
        ]),
      ),
    );
  }
}
