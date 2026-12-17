import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../tema/tema.dart';
import '../tema/tokeni.dart';
import 'atingere_provider.dart';
import 'inel_numaratoare.dart';

/// Orice element atins de copil: „ascultă, apoi apasă”, inel de numărătoare,
/// sunet, rostire, micșorare la apăsare și semantică de buton.
class Armabil extends ConsumerStatefulWidget {
  const Armabil({
    super.key,
    required this.id,
    required this.eticheta,
    required this.laActivare,
    required this.child,
    this.raza = Tokeni.radiusXl,
    this.cerc = false,
    this.selectat = false,
    this.imediat = false,
  });

  final String id;
  final String eticheta;
  final VoidCallback laActivare;
  final Widget child;
  final double raza;
  final bool cerc;
  final bool selectat;

  /// Reacționează din prima atingere (ecranele pentru adult).
  final bool imediat;

  @override
  ConsumerState<Armabil> createState() => _ArmabilState();
}

class _ArmabilState extends ConsumerState<Armabil> with SingleTickerProviderStateMixin {
  late final AnimationController _inel = AnimationController(vsync: this, duration: Tokeni.armDuration);
  bool _apasat = false;

  @override
  void dispose() {
    _inel.dispose();
    super.dispose();
  }

  void _armare(bool armat) {
    if (armat) {
      _inel.duration = ref.read(atingereProvider.notifier).fereastra;
      _inel.forward(from: 0);
    } else {
      _inel.stop();
      _inel.value = 0;
    }
  }

  void _apasa() => widget.imediat
      ? ref.read(atingereProvider.notifier).apasaImediat(widget.laActivare)
      : ref
            .read(atingereProvider.notifier)
            .apasa(id: widget.id, eticheta: widget.eticheta, laActivare: widget.laActivare);

  @override
  Widget build(BuildContext context) {
    final jt = Theme.of(context).extension<JocTema>()!;
    ref.listen(atingereProvider, (a, b) {
      final era = a?.id == widget.id, este = b?.id == widget.id;
      if (era != este || (este && a?.la != b?.la)) _armare(este);
    });
    final armat = ref.watch(atingereProvider)?.id == widget.id;
    const exterior = Tokeni.ringW + Tokeni.ringGap;
    final raza = widget.cerc ? Tokeni.radiusFull : widget.raza;

    return Semantics(
      key: ValueKey('buton-${widget.id}'),
      button: true,
      selected: widget.selectat ? true : null,
      label: widget.eticheta,
      excludeSemantics: true,
      onTap: _apasa,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _apasat = true),
        onTapCancel: () => setState(() => _apasat = false),
        onTapUp: (_) => setState(() => _apasat = false),
        onTap: _apasa,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedScale(
              scale: _apasat ? Tokeni.pressScale : 1,
              duration: Tokeni.durShort,
              curve: Tokeni.easeStandard,
              child: widget.child,
            ),
            if (widget.selectat && !armat)
              Positioned.fill(
                left: -Tokeni.ringGap,
                top: -Tokeni.ringGap,
                right: -Tokeni.ringGap,
                bottom: -Tokeni.ringGap,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(color: jt.inel, width: 6),
                      borderRadius: BorderRadius.circular(widget.cerc ? Tokeni.radiusFull : raza + Tokeni.ringGap),
                    ),
                  ),
                ),
              ),
            if (armat)
              Positioned(
                left: -exterior,
                top: -exterior,
                right: -exterior,
                bottom: -exterior,
                child: LayoutBuilder(
                  builder: (context, c) => InelNumaratoare(
                    key: ValueKey('inel-${widget.id}'),
                    progres: _inel,
                    culoare: jt.inel,
                    culoareFundal: Tokeni.outlineVariant,
                    raza: widget.cerc ? c.maxWidth / 2 : raza + exterior,
                    grosime: Tokeni.ringW,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
