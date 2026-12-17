import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../continut/obiecte.dart';
import '../core/tema/tokeni.dart';

/// Ce știe o zonă de joc despre ajutor și despre răspuns.
class StareVariante {
  const StareVariante({
    this.ascunse = const {},
    this.evidentiat,
    this.pulseaza = false,
    this.corectAles,
    this.ajutor = false,
  });

  final Set<int> ascunse;
  final int? evidentiat;
  final bool pulseaza;

  /// După reușită: varianta corectă, colorată în verde.
  final int? corectAles;

  /// Fișele cu mișcări (perechi, labirint): copilul a greșit de destule ori ca să primească un indiciu.
  final bool ajutor;

  bool get rezolvat => corectAles != null;
}

/// O variantă de răspuns, atinsă o singură dată (în activități atingerea e simplă).
class VariantaRaspuns extends StatefulWidget {
  const VariantaRaspuns({
    super.key,
    required this.index,
    required this.stare,
    required this.laAtingere,
    required this.child,
    this.latime = Tokeni.targetL,
    this.inaltime = Tokeni.targetL,
    this.culoare = Tokeni.surfaceContainerLowest,
    this.raza = Tokeni.radiusL,
    this.eticheta,
  });

  final int index;
  final StareVariante stare;
  final ValueChanged<int> laAtingere;
  final Widget child;
  final double latime;
  final double inaltime;
  final Color culoare;
  final double raza;
  final String? eticheta;

  @override
  State<VariantaRaspuns> createState() => _VariantaRaspunsState();
}

class _VariantaRaspunsState extends State<VariantaRaspuns> with SingleTickerProviderStateMixin {
  late final AnimationController _puls = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));

  @override
  void didUpdateWidget(VariantaRaspuns old) {
    super.didUpdateWidget(old);
    final trebuie = widget.stare.pulseaza && widget.stare.evidentiat == widget.index && !widget.stare.rezolvat;
    if (trebuie && !_puls.isAnimating) _puls.repeat(reverse: true);
    if (!trebuie && _puls.isAnimating) _puls.stop();
  }

  @override
  void dispose() {
    _puls.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.stare;
    final ascuns = s.ascunse.contains(widget.index);
    final corect = s.corectAles == widget.index;
    final evidentiat = s.evidentiat == widget.index && !s.rezolvat;
    return IgnorePointer(
      ignoring: ascuns || s.rezolvat,
      child: AnimatedOpacity(
        opacity: ascuns ? 0 : (s.rezolvat && !corect ? .45 : 1),
        duration: Tokeni.durLong,
        child: ScaleTransition(
          scale: Tween(begin: 1.0, end: 1.08).animate(CurvedAnimation(parent: _puls, curve: Curves.easeInOut)),
          child: Semantics(
            key: ValueKey('varianta-${widget.index}'),
            button: true,
            label: widget.eticheta,
            onTap: () => widget.laAtingere(widget.index),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => widget.laAtingere(widget.index),
              child: AnimatedContainer(
                duration: Tokeni.durMedium,
                width: widget.latime,
                height: widget.inaltime,
                decoration: BoxDecoration(
                  color: corect ? Tokeni.successSoft : widget.culoare,
                  borderRadius: BorderRadius.circular(widget.raza),
                  border: Border.all(
                    color: corect ? Tokeni.success : (evidentiat ? Tokeni.hint : Colors.transparent),
                    width: 8,
                  ),
                  boxShadow: [
                    BoxShadow(color: Tokeni.shadow.withValues(alpha: .08), blurRadius: 14, offset: const Offset(0, 5)),
                  ],
                ),
                alignment: Alignment.center,
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Ilustrația unui obiect din catalog.
class DesenObiect extends StatelessWidget {
  const DesenObiect(this.obiect, {super.key, required this.marime, this.umbra = false});

  final Obiect obiect;
  final double marime;
  final bool umbra;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    obiect.svg,
    width: marime,
    height: marime,
    colorFilter: umbra ? const ColorFilter.mode(Color(0xFF6B5A4C), BlendMode.srcIn) : null,
    semanticsLabel: obiect.singular,
  );
}

/// „unu, doi, trei…” când numărăm cu voce tare.
String numarNumarat(int n) => switch (n) {
  1 => 'unu',
  _ => const [
    'zero',
    'unu',
    'doi',
    'trei',
    'patru',
    'cinci',
    'șase',
    'șapte',
    'opt',
    'nouă',
    'zece',
    'unsprezece',
    'doisprezece',
    'treisprezece',
    'paisprezece',
    'cincisprezece',
    'șaisprezece',
    'șaptesprezece',
    'optsprezece',
    'nouăsprezece',
    'douăzeci',
  ][n.clamp(0, 20)],
};
