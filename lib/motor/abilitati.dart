/// Domeniile, în ordinea culorilor `Tokeni.accent`.
enum Domeniu { numere, litere, logica, grafisme, lumea, colorat }

class Abilitate {
  const Abilitate(this.id, this.domeniu, this.generator, {this.cere = const []});

  final String id;
  final Domeniu domeniu;

  /// Id-ul generatorului de fișe care o exersează.
  final String generator;

  /// Abilitățile care trebuie stăpânite înainte.
  final List<String> cere;

  /// Nivelul de pornire din vârstă (calibrare manuală, de reglat după testele în familie).
  double theta0(int varsta) => switch (varsta) {
    <= 3 => -1.0,
    4 => -0.3,
    5 => 0.4,
    6 => 1.0,
    _ => 1.4,
  };
}

/// Graful etapei 2. Treptele fine (subitizare → numărare → cardinalitate…)
/// sunt nivelurile generatorului, nu abilități separate.
const abilitati = <Abilitate>[
  Abilitate('numere.numarare', Domeniu.numere, 'numara'),
  Abilitate('numere.comparare', Domeniu.numere, 'compara', cere: ['numere.numarare']),
  Abilitate('logica.forme', Domeniu.logica, 'forme'),
  Abilitate('logica.culori', Domeniu.logica, 'culori'),
  Abilitate('logica.intrus', Domeniu.logica, 'intrus'),
  Abilitate('logica.perechi', Domeniu.logica, 'perechi'),
  Abilitate('grafisme.labirint', Domeniu.grafisme, 'labirint'),
];

Abilitate abilitate(String id) => abilitati.firstWhere((a) => a.id == id);

/// Starea copilului pe o abilitate (θ, numărul de răspunsuri, cutia Leitner).
class StareAbilitate {
  const StareAbilitate({
    required this.id,
    required this.theta,
    this.n = 0,
    this.ultimaData,
    this.cutie = 1,
    this.scadenta,
  });

  factory StareAbilitate.initiala(String id, int varsta) =>
      StareAbilitate(id: id, theta: abilitate(id).theta0(varsta));

  /// Id-ul abilității.
  final String id;
  final double theta;
  final int n;
  final DateTime? ultimaData;
  final int cutie;
  final DateTime? scadenta;

  StareAbilitate copyWith({double? theta, int? n, DateTime? ultimaData, int? cutie, DateTime? scadenta}) =>
      StareAbilitate(
        id: id,
        theta: theta ?? this.theta,
        n: n ?? this.n,
        ultimaData: ultimaData ?? this.ultimaData,
        cutie: cutie ?? this.cutie,
        scadenta: scadenta ?? this.scadenta,
      );
}
