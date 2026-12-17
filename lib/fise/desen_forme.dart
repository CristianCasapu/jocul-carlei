import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'forme/generator.dart';

/// Desenează o formă plină, cu un contur mai închis.
class DesenForma extends CustomPainter {
  const DesenForma(this.forma, this.culoare, {this.scara = 1});

  final Forma forma;
  final Color culoare;

  /// 1 = mare, ~0,6 = mic.
  final double scara;

  @override
  void paint(Canvas c, Size s) {
    final l = math.min(s.width, s.height) * .86 * scara;
    final centru = s.center(Offset.zero);
    final p = switch (forma) {
      Forma.cerc => Path()..addOval(Rect.fromCircle(center: centru, radius: l / 2)),
      Forma.patrat =>
        Path()..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: centru, width: l * .9, height: l * .9),
            Radius.circular(l * .06),
          ),
        ),
      Forma.dreptunghi =>
        Path()..addRRect(
          RRect.fromRectAndRadius(Rect.fromCenter(center: centru, width: l, height: l * .56), Radius.circular(l * .05)),
        ),
      Forma.triunghi =>
        Path()
          ..moveTo(centru.dx, centru.dy - l * .48)
          ..lineTo(centru.dx + l * .52, centru.dy + l * .42)
          ..lineTo(centru.dx - l * .52, centru.dy + l * .42)
          ..close(),
    };
    c.drawPath(p, Paint()..color = culoare);
    c.drawPath(
      p,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeJoin = StrokeJoin.round
        ..color = Color.lerp(culoare, const Color(0xFF3E2C1F), .35)!,
    );
  }

  @override
  bool shouldRepaint(DesenForma old) => old.forma != forma || old.culoare != culoare || old.scara != scara;
}
