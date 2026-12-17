import '../../motor/aleator.dart';
import '../culori_joc.dart';
import '../fisa.dart';

/// Fișa 7: „Atinge bulina roșie.”
class FisaCulori extends Fisa {
  const FisaCulori({required super.nivel, required super.instructiune, required this.tinta, required this.buline})
    : super(generator: 'culori');

  final CuloareJoc tinta;
  final List<CuloareJoc> buline;

  int get corect => buline.indexOf(tinta);
}

class GeneratorCulori extends GeneratorFisa<FisaCulori> {
  static const _primare = [CuloareJoc.rosu, CuloareJoc.galben, CuloareJoc.albastru];

  @override
  String get id => 'culori';

  @override
  final niveluri = const [Nivel(-2.0, 2), Nivel(-1.2, 3), Nivel(-0.5, 4), Nivel(0.3, 6), Nivel(0.8, 4)];

  @override
  FisaCulori genereaza(int nivel, Aleator a, ContextFisa c) {
    final k = niveluri[nivel].k;
    final List<CuloareJoc> buline;
    final CuloareJoc tinta;
    if (nivel <= 1) {
      buline = a.amesteca(_primare).take(k).toList();
      tinta = a.alege(buline);
    } else if (nivel == 4) {
      tinta = a.alege(CuloareJoc.values);
      final rest = a.amesteca(CuloareJoc.values.where((x) => x != tinta && x != apropiata(tinta))).take(k - 2);
      buline = a.amesteca([tinta, apropiata(tinta), ...rest]);
    } else {
      buline = a.amesteca(CuloareJoc.values).take(k).toList();
      tinta = a.alege(buline);
    }
    return FisaCulori(nivel: nivel, instructiune: 'Atinge bulina ${tinta.feminin}.', tinta: tinta, buline: buline);
  }
}
