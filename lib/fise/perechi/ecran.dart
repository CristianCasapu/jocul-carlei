import 'package:material_ui/material_ui.dart';

import '../../core/tema/tokeni.dart';
import '../ui_fisa.dart';
import 'generator.dart';

/// Fișa 12: desenele sus, perechile (sau umbrele) jos; atinge unul, apoi perechea lui.
class JocPerechi extends StatefulWidget {
  const JocPerechi({super.key, required this.fisa, required this.stare, required this.mutare, required this.gata});

  final FisaPerechi fisa;
  final StareVariante stare;
  final void Function(bool corect) mutare;
  final VoidCallback gata;

  static const latura = 150.0, spatiu = 28.0, intre = 170.0;

  @override
  State<JocPerechi> createState() => _JocPerechiState();
}

class _JocPerechiState extends State<JocPerechi> {
  int? _sus, _jos;
  final _potrivite = <int>{};

  int get _n => widget.fisa.obiecte.length;

  void _incearca() {
    final s = _sus, j = _jos;
    if (s == null || j == null) return;
    final bine = widget.fisa.ordineDreapta[j] == s;
    setState(() {
      if (bine) _potrivite.add(s);
      _sus = null;
      _jos = null;
    });
    widget.mutare(bine);
    if (bine && _potrivite.length == _n) widget.gata();
  }

  void _atingeSus(int i) {
    if (_potrivite.contains(i)) return;
    setState(() => _sus = i);
    _incearca();
  }

  void _atingeJos(int r) {
    if (_potrivite.contains(widget.fisa.ordineDreapta[r])) return;
    setState(() => _jos = r);
    _incearca();
  }

  Widget _plansa({
    required Key key,
    required int obiect,
    required bool selectat,
    required bool potrivit,
    required bool indiciu,
    required bool umbra,
    required VoidCallback atingere,
  }) => Semantics(
    key: key,
    button: true,
    label: widget.fisa.obiecte[obiect].singular,
    onTap: atingere,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: atingere,
      child: AnimatedContainer(
        duration: Tokeni.durMedium,
        width: JocPerechi.latura,
        height: JocPerechi.latura,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: potrivit ? Tokeni.successSoft : Tokeni.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(Tokeni.radiusL),
          border: Border.all(color: selectat ? Tokeni.ring : (indiciu ? Tokeni.hint : Colors.transparent), width: 8),
          boxShadow: [
            BoxShadow(color: Tokeni.shadow.withValues(alpha: .08), blurRadius: 14, offset: const Offset(0, 5)),
          ],
        ),
        child: DesenObiect(widget.fisa.obiecte[obiect], marime: 112, umbra: umbra),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final f = widget.fisa;
    final latime = _n * JocPerechi.latura + (_n - 1) * JocPerechi.spatiu;
    final inaltime = JocPerechi.latura * 2 + JocPerechi.intre;
    double x(int i) => i * (JocPerechi.latura + JocPerechi.spatiu) + JocPerechi.latura / 2;
    final linii = [
      for (var r = 0; r < _n; r++)
        if (_potrivite.contains(f.ordineDreapta[r]))
          (Offset(x(f.ordineDreapta[r]), JocPerechi.latura), Offset(x(r), JocPerechi.latura + JocPerechi.intre)),
    ];
    final partener = _sus == null ? null : f.ordineDreapta.indexOf(_sus!);
    return SizedBox(
      width: latime,
      height: inaltime,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _Linii(linii))),
          for (var i = 0; i < _n; i++)
            Positioned(
              left: i * (JocPerechi.latura + JocPerechi.spatiu),
              top: 0,
              child: _plansa(
                key: ValueKey('sus-$i'),
                obiect: i,
                selectat: _sus == i,
                potrivit: _potrivite.contains(i),
                indiciu: false,
                umbra: false,
                atingere: () => _atingeSus(i),
              ),
            ),
          for (var r = 0; r < _n; r++)
            Positioned(
              left: r * (JocPerechi.latura + JocPerechi.spatiu),
              top: JocPerechi.latura + JocPerechi.intre,
              child: _plansa(
                key: ValueKey('jos-$r'),
                obiect: f.ordineDreapta[r],
                selectat: _jos == r,
                potrivit: _potrivite.contains(f.ordineDreapta[r]),
                indiciu: widget.stare.ajutor && partener == r,
                umbra: f.umbre,
                atingere: () => _atingeJos(r),
              ),
            ),
        ],
      ),
    );
  }
}

class _Linii extends CustomPainter {
  const _Linii(this.linii);
  final List<(Offset, Offset)> linii;

  @override
  void paint(Canvas c, Size s) {
    final p = Paint()
      ..color = Tokeni.success
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    for (final (a, b) in linii) {
      c.drawLine(a, b, p);
    }
  }

  @override
  bool shouldRepaint(_Linii old) => old.linii.length != linii.length;
}
