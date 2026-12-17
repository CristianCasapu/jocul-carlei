import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Inelul care se golește în fereastra „ascultă, apoi apasă”: arată cât
/// timp mai are copilul ca să apese a doua oară.
class InelNumaratoare extends StatelessWidget {
  const InelNumaratoare({
    super.key,
    required this.progres,
    required this.culoare,
    required this.raza,
    this.grosime = 8,
    this.culoareFundal,
  });

  /// 0 = abia armat (inel plin), 1 = fereastra s-a terminat (inel gol).
  final Animation<double> progres;
  final Color culoare;
  final Color? culoareFundal;
  final double raza;
  final double grosime;

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: CustomPaint(
          painter: _Pictor(progres, culoare, culoareFundal, raza, grosime),
        ),
      );
}

class _Pictor extends CustomPainter {
  _Pictor(this.progres, this.culoare, this.fundal, this.raza, this.grosime)
      : super(repaint: progres);
  final Animation<double> progres;
  final Color culoare;
  final Color? fundal;
  final double raza, grosime;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rr = RRect.fromRectAndRadius(
        rect.deflate(grosime / 2), Radius.circular(math.max(0, raza - grosime / 2)));
    final cale = Path()..addRRect(rr);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosime
      ..strokeCap = StrokeCap.round;
    if (fundal != null) canvas.drawPath(cale, p..color = fundal!);
    final ramas = 1 - progres.value;
    if (ramas <= 0) return;
    for (final m in cale.computeMetrics()) {
      // pornește de sus, la mijloc
      final start = m.length * 0.0;
      final lung = m.length * ramas;
      final segment = m.extractPath(start, start + lung);
      canvas.drawPath(segment, p..color = culoare);
    }
  }

  @override
  bool shouldRepaint(_Pictor old) =>
      old.culoare != culoare || old.raza != raza || old.grosime != grosime;
}
