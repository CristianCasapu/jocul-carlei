import 'package:material_ui/material_ui.dart';

import '../../core/tema/tokeni.dart';
import '../ui_fisa.dart';
import 'generator.dart';

/// Fișa 1: obiectele se pot atinge ca să le numărăm împreună; dedesubt, cifrele.
class JocNumara extends StatefulWidget {
  const JocNumara({super.key, required this.fisa, required this.stare, required this.alege, required this.spune});

  final FisaNumara fisa;
  final StareVariante stare;
  final ValueChanged<int> alege;
  final ValueChanged<String> spune;

  @override
  State<JocNumara> createState() => _JocNumaraState();
}

class _JocNumaraState extends State<JocNumara> {
  final _numarate = <int, int>{};

  void _numara(int i) {
    if (_numarate.containsKey(i)) return;
    setState(() => _numarate[i] = _numarate.length + 1);
    widget.spune(numarNumarat(_numarate[i]!));
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.fisa;
    final t = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox.fromSize(
          size: GeneratorNumara.zona,
          child: Stack(
            children: [
              for (var i = 0; i < f.n; i++)
                Positioned(
                  left: f.pozitii[i].dx - f.diametru / 2,
                  top: f.pozitii[i].dy - f.diametru / 2,
                  child: GestureDetector(
                    key: ValueKey('obiect-$i'),
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _numara(i),
                    child: SizedBox.square(
                      dimension: f.diametru,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          DesenObiect(f.obiect, marime: f.diametru),
                          if (_numarate[i] case final k?)
                            Positioned(
                              right: -6,
                              top: -6,
                              child: Container(
                                width: 44,
                                height: 44,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(color: Tokeni.primary, shape: BoxShape.circle),
                                child: Text('$k', style: t.titleLarge!.copyWith(color: Tokeni.onPrimary)),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: Tokeni.space5),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < f.variante.length; i++) ...[
              if (i > 0) const SizedBox(width: Tokeni.space6),
              VariantaRaspuns(
                index: i,
                stare: widget.stare,
                laAtingere: widget.alege,
                culoare: Tokeni.accentSoft[0],
                eticheta: '${f.variante[i]}',
                child: Text(
                  '${f.variante[i]}',
                  style: t.displayLarge!.copyWith(color: Tokeni.onAccent[0], fontSize: 96, height: 1),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
