/// Cum răspund butoanele copilului la atingere.
enum ModAtingere {
  /// Prima atingere rostește numele, a doua (în fereastră) activează.
  dubla,

  /// Activează la prima atingere, fără rostire.
  simpla,

  /// Activează la prima atingere și rostește numele.
  simplaCuRostire;

  static ModAtingere dinText(String s) => values.where((v) => v.name == s).firstOrNull ?? dubla;
}

sealed class Reactie {
  const Reactie();
}

final class Rosteste extends Reactie {
  const Rosteste(this.idButon);
  final String idButon;
  @override
  bool operator ==(Object other) => other is Rosteste && other.idButon == idButon;
  @override
  int get hashCode => Object.hash('Rosteste', idButon);
  @override
  String toString() => 'Rosteste($idButon)';
}

final class Activeaza extends Reactie {
  const Activeaza(this.idButon);
  final String idButon;
  @override
  bool operator ==(Object other) => other is Activeaza && other.idButon == idButon;
  @override
  int get hashCode => Object.hash('Activeaza', idButon);
  @override
  String toString() => 'Activeaza($idButon)';
}

final class Ignora extends Reactie {
  const Ignora();
  @override
  bool operator ==(Object other) => other is Ignora;
  @override
  int get hashCode => 'Ignora'.hashCode;
  @override
  String toString() => 'Ignora()';
}

final class Dezarmeaza extends Reactie {
  const Dezarmeaza();
  @override
  bool operator ==(Object other) => other is Dezarmeaza;
  @override
  int get hashCode => 'Dezarmeaza'.hashCode;
  @override
  String toString() => 'Dezarmeaza()';
}

/// „Ascultă, apoi apasă”: un singur buton armat pe ecran. Pur Dart; timpul
/// vine din afară, ca să poată fi testat.
class ControllerAtingere {
  ControllerAtingere({required this.mod, required this.fereastra, this.minimDublu = const Duration(milliseconds: 450)});

  ModAtingere mod;
  Duration fereastra;
  final Duration minimDublu;

  String? _armat;
  DateTime? _armatLa;

  String? get armat => _armat;

  bool _expirat(DateTime acum) => _armatLa == null || acum.difference(_armatLa!) >= fereastra;

  Reactie apasa(String id, DateTime acum, {required bool vorbesteInca}) {
    if (mod != ModAtingere.dubla) {
      dezarmeaza();
      return Activeaza(id);
    }
    if (_armat == id && !_expirat(acum)) {
      if (acum.difference(_armatLa!) < minimDublu || vorbesteInca) {
        return const Ignora();
      }
      dezarmeaza();
      return Activeaza(id);
    }
    _armat = id;
    _armatLa = acum;
    return Rosteste(id);
  }

  /// De chemat periodic sau la expirarea ferestrei.
  /// Cât încă vorbește, butonul nu expiră: fereastra curge de la sfârșitul
  /// rostirii (vezi [sfarsitRostire]).
  Reactie? timp(DateTime acum, {bool vorbesteInca = false}) {
    if (_armat == null || vorbesteInca || !_expirat(acum)) return null;
    dezarmeaza();
    return const Dezarmeaza();
  }

  /// Rostirea s-a terminat: fereastra pentru a doua atingere pornește acum.
  void sfarsitRostire(DateTime acum) {
    if (_armat != null) _armatLa = acum;
  }

  double progres(DateTime acum) {
    if (_armat == null) return 0;
    final f = acum.difference(_armatLa!).inMicroseconds / fereastra.inMicroseconds;
    return f.clamp(0.0, 1.0);
  }

  void dezarmeaza() {
    _armat = null;
    _armatLa = null;
  }
}
