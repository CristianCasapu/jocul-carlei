import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/atingere/atingere_provider.dart';
import '../core/tema/tokeni.dart';

const _randuri = [
  ['A', 'Ă', 'Â', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I'],
  ['Î', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S'],
  ['Ș', 'T', 'Ț', 'U', 'V', 'W', 'X', 'Y', 'Z', '-', '⌫'],
];

/// Tastatura mare cu diacritice românești, scrie în [controller].
/// Literele reacționează din prima atingere (cu sunet).
class Tastatura extends ConsumerWidget {
  const Tastatura({super.key, required this.controller, this.maxim = 20});
  final TextEditingController controller;
  final int maxim;

  void _scrie(String k) {
    final t = controller.text;
    if (k == '⌫') {
      if (t.isEmpty) return;
      final r = t.runes.toList()..removeLast();
      controller.text = String.fromCharCodes(r);
    } else if (t.runes.length < maxim) {
      final inceput = t.isEmpty || t.endsWith(' ') || t.endsWith('-');
      controller.text = t + (inceput ? k : k.toLowerCase());
    }
    controller.selection = TextSelection.collapsed(offset: controller.text.length);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stil = Theme.of(context).textTheme.headlineMedium!;
    // 11 taste pe rând: într-un spațiu mai îngust, tastatura se micșorează
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final rand in _randuri)
            Padding(
              padding: const EdgeInsets.only(bottom: Tokeni.space2),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final k in rand)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Tokeni.space1),
                      child: Semantics(
                        key: ValueKey('tasta-$k'),
                        button: true,
                        label: k == '⌫' ? 'Șterge' : k,
                        child: Material(
                          color: k == '⌫' ? Tokeni.tertiaryContainer : Tokeni.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(Tokeni.radiusM),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(Tokeni.radiusM),
                            onTap: () {
                              ref.read(atingereProvider.notifier).sunet();
                              _scrie(k);
                            },
                            child: SizedBox(
                              width: 100,
                              height: 76,
                              child: Center(
                                child: k == '⌫'
                                    ? const Icon(Icons.backspace_outlined, size: 36, color: Tokeni.onSurface)
                                    : Text(k, style: stil),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
