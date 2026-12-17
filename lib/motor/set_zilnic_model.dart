import 'dart:convert';

/// Un item din setul zilei: ce generator, la ce nivel, cu ce sămânță.
class ItemSet {
  const ItemSet({required this.abilitate, required this.generator, required this.nivel, required this.samanta});

  factory ItemSet.dinJson(Map<String, Object?> j) => ItemSet(
    abilitate: j['a']! as String,
    generator: j['g']! as String,
    nivel: j['n']! as int,
    samanta: j['s']! as int,
  );

  final String abilitate;
  final String generator;
  final int nivel;
  final int samanta;

  Map<String, Object?> toJson() => {'a': abilitate, 'g': generator, 'n': nivel, 's': samanta};

  @override
  String toString() => '$generator@$nivel';
}

class SetZilnic {
  const SetZilnic({
    required this.profilId,
    required this.zi,
    required this.temaId,
    required this.itemi,
    this.progres = 0,
    this.autoevaluare,
    this.stickerId,
  });

  final int profilId;

  /// `yyyy-mm-dd`
  final String zi;
  final String temaId;
  final List<ItemSet> itemi;

  /// Câte fișe sunt gata.
  final int progres;
  final int? autoevaluare;
  final String? stickerId;

  bool get terminat => progres >= itemi.length;

  static String itemiInJson(List<ItemSet> l) => jsonEncode([for (final i in l) i.toJson()]);

  static List<ItemSet> itemiDinJson(String s) => [
    for (final j in jsonDecode(s) as List<Object?>) ItemSet.dinJson(j! as Map<String, Object?>),
  ];
}
