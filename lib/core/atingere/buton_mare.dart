import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../tema/tema.dart';
import '../tema/tokeni.dart';
import 'atingere_provider.dart';
import 'inel_numaratoare.dart';

/// Butonul mare al copilului: icoană + etichetă. Prima atingere rostește
/// numele și pornește inelul; a doua, în fereastră, îl activează.
class ButonMare extends ConsumerStatefulWidget {
  const ButonMare({
    super.key,
    required this.id,
    required this.eticheta,
    required this.icoana,
    required this.laActivare,
    this.culoare,
    this.culoareText,
    this.latime,
    this.inaltime,
    this.arataEticheta = true,
  });

  final String id;
  final String eticheta;
  final Widget icoana;
  final VoidCallback laActivare;
  final Color? culoare;
  final Color? culoareText;
  final double? latime;
  final double? inaltime;
  final bool arataEticheta;

  @override
  ConsumerState<ButonMare> createState() => _ButonMareState();
}

class _ButonMareState extends ConsumerState<ButonMare>
    with SingleTickerProviderStateMixin {
  late final AnimationController _inel =
      AnimationController(vsync: this, duration: Tokeni.armDuration);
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

  @override
  Widget build(BuildContext context) {
    final jt = Theme.of(context).extension<JocTema>()!;
    final scheme = Theme.of(context).colorScheme;
    ref.listen(atingereProvider, (a, b) {
      final era = a?.id == widget.id, este = b?.id == widget.id;
      if (era != este || (este && a?.la != b?.la)) _armare(este);
    });
    final armat = ref.watch(atingereProvider)?.id == widget.id;
    final l = widget.latime ?? jt.tintaMare;
    final h = widget.inaltime ?? jt.tintaMare;
    final fundal = widget.culoare ?? scheme.secondaryContainer;
    final text = widget.culoareText ?? scheme.onSecondaryContainer;
    const raza = Tokeni.radiusXl;
    const exterior = Tokeni.ringW + Tokeni.ringGap;

    return Semantics(
      key: ValueKey('buton-${widget.id}'),
      button: true,
      label: widget.eticheta,
      excludeSemantics: true,
      onTap: _apasa,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _apasat = true),
        onTapCancel: () => setState(() => _apasat = false),
        onTapUp: (_) => setState(() => _apasat = false),
        onTap: _apasa,
        child: SizedBox(
          width: l,
          height: h,
          child: Stack(clipBehavior: Clip.none, children: [
            Positioned.fill(
              child: AnimatedScale(
                scale: _apasat ? Tokeni.pressScale : 1,
                duration: Tokeni.durShort,
                curve: Tokeni.easeStandard,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: fundal,
                    borderRadius: BorderRadius.circular(raza),
                    boxShadow: [
                      BoxShadow(
                          color: Tokeni.shadow.withValues(alpha: .09),
                          blurRadius: 16,
                          offset: const Offset(0, 6)),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(Tokeni.space3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconTheme(
                          data: IconThemeData(color: text, size: Tokeni.iconChild),
                          child: widget.icoana,
                        ),
                        if (widget.arataEticheta) ...[
                          const SizedBox(height: Tokeni.space2),
                          Text(
                            widget.eticheta,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(color: text),
                          ),
                        ],
                      ],
                    ),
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
                child: InelNumaratoare(
                  key: ValueKey('inel-${widget.id}'),
                  progres: _inel,
                  culoare: jt.inel,
                  culoareFundal: Tokeni.outlineVariant,
                  raza: raza + exterior,
                  grosime: Tokeni.ringW,
                ),
              ),
          ]),
        ),
      ),
    );
  }

  void _apasa() => ref.read(atingereProvider.notifier).apasa(
        id: widget.id,
        eticheta: widget.eticheta,
        laActivare: widget.laActivare,
      );
}
