import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/text/gramatica.dart';

enum Categorie {
  fructe('un fruct'),
  legume('o legumă'),
  animaleDomestice('un animal de la fermă'),
  animaleSalbatice('un animal din pădure'),
  vehicule('un vehicul'),
  natura('o plantă'),
  iarna('un lucru de iarnă'),
  jucarii('o jucărie');

  const Categorie(this.unul);

  /// Forma rostită cu articol nehotărât („Vaporul nu e un fruct.”).
  final String unul;
}

/// Obiecte care țin, pe bună dreptate, și de altă categorie decât cea din catalog:
/// bradul e și o plantă, iepurele se crește și la fermă.
const _siDe = {
  'brad': {Categorie.natura},
  'iepure': {Categorie.animaleDomestice},
};

/// Dacă [o] ține de [c]: categoria lui, fructele și legumele sunt și plante, plus [_siDe].
bool apartine(Obiect o, Categorie c) =>
    o.categorie == c ||
    (c == Categorie.natura && (o.categorie == Categorie.fructe || o.categorie == Categorie.legume)) ||
    (_siDe[o.id]?.contains(c) ?? false);

/// Un obiect ilustrat folosit în fișe (numărat, sortat, perechi, intrus).
class Obiect {
  const Obiect({
    required this.id,
    required this.singular,
    required this.plural,
    required this.articulat,
    required this.gen,
    required this.categorie,
    this.numarabil = true,
  });

  factory Obiect.dinJson(Map<String, Object?> j) => Obiect(
    id: j['id']! as String,
    singular: j['singular']! as String,
    plural: j['plural']! as String,
    articulat: j['articulat']! as String,
    gen: GenGramatical.values.byName(j['gen']! as String),
    categorie: Categorie.values.byName(j['categorie']! as String),
    numarabil: j['numarabil'] as bool? ?? true,
  );

  final String id;
  final String singular;
  final String plural;
  final String articulat;
  final GenGramatical gen;
  final Categorie categorie;

  /// Fals pentru ilustrațiile cu mai multe bucăți (cireșele), care ar încurca numărarea.
  final bool numarabil;

  String get svg => 'assets/obiecte/$id.svg';

  @override
  String toString() => id;
}

Future<List<Obiect>> incarcaObiecte(AssetBundle b) async {
  final l = jsonDecode(await b.loadString('assets/data/obiecte.json', cache: false)) as List<Object?>;
  return [for (final j in l) Obiect.dinJson(j! as Map<String, Object?>)];
}

final obiecteProvider = FutureProvider<List<Obiect>>((ref) => incarcaObiecte(rootBundle));

/// „un măr”, „o pară”, „trei urși”.
String cantitate(int n, Obiect o) => '${numarInLitere(n, gen: o.gen)} ${n == 1 ? o.singular : o.plural}';
