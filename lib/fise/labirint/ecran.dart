import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/tema/tokeni.dart';
import '../ui_fisa.dart';
import 'generator.dart';

/// Fișa 14: personajul urmează degetul prin celulele vecine deschise.
class JocLabirint extends StatefulWidget {
  const JocLabirint({super.key, required this.fisa, required this.stare, required this.mutare, required this.gata});

  final FisaLabirint fisa;
  final StareVariante stare;
  final void Function(bool corect) mutare;
  final VoidCallback gata;

  /// Latura unei celule, ca grila să încapă în zona de joc.
  static double celula(FisaLabirint f) => math.min(150, math.min(1040 / f.lat, 440 / f.inalt));

  @override
  State<JocLabirint> createState() => _JocLabirintState();
}

class _JocLabirintState extends State<JocLabirint> {
  late Celula _aici = widget.fisa.start;
  late final _drum = <Celula>[widget.fisa.start];
  bool _ajuns = false;

  Celula _celulaLa(Offset p) {
    final l = JocLabirint.celula(widget.fisa);
    return Celula((p.dx / l).floor(), (p.dy / l).floor());
  }

  void _mergi(Offset p, {required bool atingere}) {
    if (_ajuns) return;
    final c = _celulaLa(p);
    final f = widget.fisa;
    if (c == _aici || !f.inauntru(c)) return;
    if (f.deschis(_aici, c)) {
      setState(() {
        final inapoi = _drum.length >= 2 && _drum[_drum.length - 2] == c;
        if (inapoi) {
          _drum.removeLast();
        } else {
          _drum.add(c);
        }
        _aici = c;
        _ajuns = c == f.tinta;
      });
      widget.mutare(true);
      if (_ajuns) widget.gata();
    } else if (atingere && c.vecinCu(_aici)) {
      widget.mutare(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.fisa;
    final l = JocLabirint.celula(f);
    final indiciu = widget.stare.ajutor ? _restulDrumului() : const <Celula>[];
    Widget asezat(Celula c, Widget w) =>
        Positioned(left: c.x * l + l * .1, top: c.y * l + l * .1, width: l * .8, height: l * .8, child: w);
    return GestureDetector(
      key: const ValueKey('labirint'),
      behavior: HitTestBehavior.opaque,
      onTapUp: (d) => _mergi(d.localPosition, atingere: true),
      onPanUpdate: (d) => _mergi(d.localPosition, atingere: false),
      child: SizedBox(
        width: f.lat * l,
        height: f.inalt * l,
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _Grila(f, l, _drum, indiciu))),
            asezat(f.tinta, DesenObiect(f.unde, marime: l * .8)),
            AnimatedPositioned(
              duration: Tokeni.durMedium,
              curve: Tokeni.easeStandard,
              left: _aici.x * l + l * .08,
              top: _aici.y * l + l * .08,
              width: l * .84,
              height: l * .84,
              child: DesenObiect(f.cine, marime: l * .84),
            ),
          ],
        ),
      ),
    );
  }

  /// Drumul bun de aici până la țintă (pentru indiciu).
  List<Celula> _restulDrumului() {
    final d = widget.fisa.drum;
    final i = d.indexOf(_aici);
    if (i >= 0) return d.sublist(i + 1);
    // în afara drumului bun: înapoi pe urma proprie până îl întâlnește
    for (var k = _drum.length - 1; k >= 0; k--) {
      final j = d.indexOf(_drum[k]);
      if (j >= 0) return [..._drum.sublist(k, _drum.length - 1).reversed, ...d.sublist(j + 1)];
    }
    return d;
  }
}

class _Grila extends CustomPainter {
  _Grila(this.f, this.l, this.urma, this.indiciu);

  final FisaLabirint f;
  final double l;
  final List<Celula> urma;
  final List<Celula> indiciu;

  @override
  void paint(Canvas c, Size s) {
    final r = RRect.fromRectAndRadius(Offset.zero & s, const Radius.circular(Tokeni.radiusM));
    c.drawRRect(r, Paint()..color = Tokeni.surfaceContainerLowest);
    final pUrma = Paint()..color = Tokeni.secondaryContainer;
    for (final x in urma) {
      c.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(x.x * l + 4, x.y * l + 4, l - 8, l - 8), const Radius.circular(14)),
        pUrma,
      );
    }
    final pIndiciu = Paint()..color = Tokeni.hint;
    for (final x in indiciu) {
      c.drawCircle(Offset((x.x + .5) * l, (x.y + .5) * l), l * .12, pIndiciu);
    }
    final perete = Paint()
      ..color = Tokeni.primaryInk
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    for (final p in f.pereti) {
      if (p.a.x == p.b.x) {
        // a deasupra lui b: perete orizontal
        final y = p.b.y * l;
        c.drawLine(Offset(p.a.x * l, y), Offset((p.a.x + 1) * l, y), perete);
      } else {
        final x = p.b.x * l;
        c.drawLine(Offset(x, p.a.y * l), Offset(x, (p.a.y + 1) * l), perete);
      }
    }
    c.drawRRect(
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..color = Tokeni.primaryInk,
    );
  }

  @override
  bool shouldRepaint(_Grila old) => true;
}
