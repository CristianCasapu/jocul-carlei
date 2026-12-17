import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/tema/tokeni.dart';
import '../core/voce/voce_provider.dart';
import 'poarta.dart';

/// Arată poarta pentru părinte. `true` doar la răspunsul corect; un singur
/// răspuns greșit sau „Închide” o închid cu `false`.
Future<bool> cerePoarta(BuildContext context, {IntrebarePoarta? intrebare}) async {
  final q = intrebare ?? genereazaPoarta(Random());
  final voce = ProviderScope.containerOf(context, listen: false).read(voceProvider);
  voce.spune('Roagă un adult să te ajute. Cât fac ${q.a} plus ${q.b}?');
  final r = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    barrierColor: Tokeni.shadow.withValues(alpha: .45),
    builder: (_) => _DialogPoarta(q),
  );
  await voce.opreste();
  return r ?? false;
}

class _DialogPoarta extends StatelessWidget {
  const _DialogPoarta(this.q);
  final IntrebarePoarta q;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Stack(
      children: [
        Positioned(
          top: Tokeni.edgeSafe + Tokeni.space2,
          right: Tokeni.edgeSafe + Tokeni.space2,
          child: SizedBox.square(
            dimension: Tokeni.targetMin,
            child: IconButton.filled(
              tooltip: 'Închide',
              style: IconButton.styleFrom(
                backgroundColor: Tokeni.surfaceContainerLowest,
                foregroundColor: Tokeni.primaryInk,
              ),
              iconSize: Tokeni.iconChild,
              onPressed: () => Navigator.of(context).pop(false),
              icon: const Icon(Icons.close_rounded),
            ),
          ),
        ),
        Center(
          child: Material(
            color: Tokeni.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(Tokeni.radiusXl),
            child: Padding(
              padding: const EdgeInsets.all(Tokeni.space6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.lock_outline_rounded, color: Tokeni.onSurfaceVariant),
                      const SizedBox(width: Tokeni.space2),
                      Text('Pentru părinți', style: t.titleMedium!.copyWith(color: Tokeni.onSurfaceVariant)),
                    ],
                  ),
                  const SizedBox(height: Tokeni.space4),
                  Text('${q.a} + ${q.b} = ?', style: t.displaySmall),
                  const SizedBox(height: Tokeni.space5),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final v in q.variante) ...[
                        if (v != q.variante.first) const SizedBox(width: Tokeni.space4),
                        _Varianta(v, () => Navigator.of(context).pop(v == q.corect)),
                      ],
                    ],
                  ),
                  const SizedBox(height: Tokeni.space5),
                  Text('Roagă un adult să te ajute.', style: t.bodyMedium!.copyWith(color: Tokeni.onSurfaceVariant)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Varianta extends StatelessWidget {
  const _Varianta(this.valoare, this.laApasare);
  final int valoare;
  final VoidCallback laApasare;

  @override
  Widget build(BuildContext context) => Material(
    color: Tokeni.primary,
    borderRadius: BorderRadius.circular(Tokeni.radiusL),
    child: InkWell(
      borderRadius: BorderRadius.circular(Tokeni.radiusL),
      onTap: laApasare,
      child: SizedBox.square(
        dimension: Tokeni.targetMin,
        child: Center(
          child: Text('$valoare', style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Tokeni.onPrimary)),
        ),
      ),
    ),
  );
}
