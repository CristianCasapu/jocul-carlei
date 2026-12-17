import 'dart:ui';

import '../../continut/obiecte.dart';
import '../../core/text/gramatica.dart';
import '../../motor/aleator.dart';
import '../asezare.dart';
import '../fisa.dart';

enum Intrebare { maiMulte, maiPutine, totAtatea }

/// Fișa 3: „Mai multe / mai puține / tot atâtea”.
class FisaCompara extends Fisa {
  const FisaCompara({
    required super.nivel,
    required super.instructiune,
    required this.obiect,
    required this.intrebare,
    required this.grupuri,
    required this.pozitii,
    required this.corect,
    this.model,
    this.pozitiiModel = const [],
  }) : super(generator: 'compara');

  final Obiect obiect;
  final Intrebare intrebare;

  /// Câte obiecte are fiecare cartonaș de ales.
  final List<int> grupuri;
  final List<List<Offset>> pozitii;

  /// Indicele cartonașului corect.
  final int corect;

  /// La „tot atâtea”: grupul-model, arătat separat.
  final int? model;
  final List<Offset> pozitiiModel;
}

class GeneratorCompara extends GeneratorFisa<FisaCompara> {
  static const zona = Size(300, 300);
  static const diametru = 72.0;
  static const maxim = [5, 5, 7, 10, 8];

  @override
  String get id => 'compara';

  @override
  final niveluri = const [Nivel(-1.5, 2), Nivel(-0.9, 2), Nivel(-0.2, 2), Nivel(0.6, 2), Nivel(1.2, 3)];

  @override
  FisaCompara genereaza(int nivel, Aleator a, ContextFisa c) {
    final o = alegeObiect(a, c);
    final max = maxim[nivel];
    if (nivel == 4) {
      final m = a.intre(2, max);
      final altele = a
          .amesteca([
            for (var x = 1; x <= max; x++)
              if (x != m) x,
          ])
          .take(2);
      final gr = a.amesteca([m, ...altele]);
      return FisaCompara(
        nivel: nivel,
        instructiune: 'Unde sunt tot ${atatea(o.gen)} ${o.plural} ca aici?',
        obiect: o,
        intrebare: Intrebare.totAtatea,
        grupuri: gr,
        pozitii: [for (final x in gr) aseaza(x, zona, diametru, a)],
        corect: gr.indexOf(m),
        model: m,
        pozitiiModel: aseaza(m, zona, diametru, a),
      );
    }
    final (difMin, difMax) = switch (nivel) {
      0 || 1 => (3, max - 1),
      2 => (2, max - 1),
      _ => (1, 1),
    };
    final dif = a.intre(difMin, difMax);
    final mic = a.intre(1, max - dif);
    final gr = a.real() < 0.5 ? [mic, mic + dif] : [mic + dif, mic];
    final intrebare = switch (nivel) {
      0 => Intrebare.maiMulte,
      1 => Intrebare.maiPutine,
      _ => a.real() < 0.5 ? Intrebare.maiMulte : Intrebare.maiPutine,
    };
    final mare = gr[0] > gr[1] ? 0 : 1;
    return FisaCompara(
      nivel: nivel,
      instructiune: 'Unde sunt mai ${intrebare == Intrebare.maiMulte ? multe(o.gen) : putine(o.gen)} ${o.plural}?',
      obiect: o,
      intrebare: intrebare,
      grupuri: gr,
      pozitii: [for (final x in gr) aseaza(x, zona, diametru, a)],
      corect: intrebare == Intrebare.maiMulte ? mare : 1 - mare,
    );
  }
}
