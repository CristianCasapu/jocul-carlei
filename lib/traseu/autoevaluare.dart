import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../core/tema/tokeni.dart';

/// „Cum ți s-a părut?” — trei fețe mari, o singură atingere.
class Autoevaluare extends StatelessWidget {
  const Autoevaluare({super.key, required this.laAlegere});

  final ValueChanged<int> laAlegere;

  static const fete = [
    (Icons.sentiment_very_satisfied_rounded, 'Ușor', Tokeni.secondaryContainer),
    (Icons.sentiment_satisfied_rounded, 'Potrivit', Tokeni.tertiaryContainer),
    (Icons.sentiment_dissatisfied_rounded, 'Greu', Tokeni.primaryContainer),
  ];

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 0; i < fete.length; i++) ...[
        if (i > 0) const SizedBox(width: Tokeni.space7),
        Semantics(
          key: ValueKey('fata-$i'),
          button: true,
          label: fete[i].$2,
          onTap: () => laAlegere(i),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => laAlegere(i),
            child: Container(
              width: 220,
              height: 240,
              decoration: BoxDecoration(
                color: fete[i].$3,
                borderRadius: BorderRadius.circular(Tokeni.radiusXl),
                boxShadow: [
                  BoxShadow(color: Tokeni.shadow.withValues(alpha: .08), blurRadius: 16, offset: const Offset(0, 6)),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(fete[i].$1, size: 140, color: Tokeni.onSurface),
                  Text(fete[i].$2, style: Theme.of(context).textTheme.headlineSmall),
                ],
              ),
            ),
          ),
        ),
      ],
    ],
  );
}

/// Stickerul primit, cu câteva bucățele de confetti care cad încet.
class StickerNou extends StatefulWidget {
  const StickerNou({super.key, required this.fisier, this.confetti = true});

  final String fisier;
  final bool confetti;

  @override
  State<StickerNou> createState() => _StickerNouState();
}

class _StickerNouState extends State<StickerNou> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400));

  @override
  void initState() {
    super.initState();
    if (widget.confetti) _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 420,
    height: 340,
    child: Stack(
      alignment: Alignment.center,
      children: [
        if (widget.confetti)
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _c,
                builder: (context, _) => CustomPaint(painter: _Confetti(_c.value)),
              ),
            ),
          ),
        ScaleTransition(
          scale: CurvedAnimation(
            parent: _c,
            curve: const Interval(0, .4, curve: Tokeni.easeSpring),
          ).drive(Tween(begin: widget.confetti ? .6 : 1, end: 1)),
          child: Container(
            width: 280,
            height: 280,
            padding: const EdgeInsets.all(Tokeni.space5),
            decoration: BoxDecoration(
              color: Tokeni.surfaceContainerLowest,
              shape: BoxShape.circle,
              border: Border.all(color: Tokeni.tertiary, width: 10),
            ),
            child: SvgPicture.asset(widget.fisier),
          ),
        ),
      ],
    ),
  );
}

class _Confetti extends CustomPainter {
  const _Confetti(this.t);
  final double t;

  @override
  void paint(Canvas c, Size s) {
    if (t == 0 || t == 1) return;
    final r = math.Random(3);
    for (var i = 0; i < 22; i++) {
      final x = r.nextDouble() * s.width;
      final y = -20 + (s.height + 40) * ((t * (0.6 + r.nextDouble() * .5) + r.nextDouble() * .2) % 1);
      final p = Paint()..color = Tokeni.accent[i % Tokeni.accent.length].withValues(alpha: 1 - t);
      c.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(x, y), width: 14, height: 9), const Radius.circular(3)),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_Confetti old) => old.t != t;
}
