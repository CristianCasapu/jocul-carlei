import 'dart:convert';

import 'package:flutter/services.dart';

import '../core/text/diacritice.dart';
import '../core/text/gramatica.dart';

class NumePropus {
  const NumePropus(this.nume, this.gen);
  final String nume;
  final Gen gen;
}

/// Listele de prenume pentru copii și de nume pentru doamna educatoare
/// (din `assets/data`, CC0).
class ListeNume {
  ListeNume(this._bundle);
  final AssetBundle _bundle;

  List<NumePropus>? _prenume;
  List<String>? _educatoare;
  List<(String, NumePropus)> _index = const [];

  Future<void> incarca() async {
    await prenume();
    await educatoare();
  }

  Future<List<NumePropus>> prenume() async {
    if (_prenume != null) return _prenume!;
    final date = jsonDecode(await _bundle.loadString('assets/data/prenume.json')) as List<dynamic>;
    _prenume = [
      for (final e in date.cast<Map<String, dynamic>>())
        NumePropus(e['nume'] as String, Gen.dinText(e['gen'] as String)),
    ];
    _index = [for (final n in _prenume!) (faraDiacritice(n.nume), n)];
    return _prenume!;
  }

  /// Numele pentru educatoare deja încărcate (gol înainte de [incarca]).
  List<String> get numeEducatoare => _educatoare ?? const [];

  Future<List<String>> educatoare() async => _educatoare ??=
      (jsonDecode(await _bundle.loadString('assets/data/educatoare.json')) as List<dynamic>).cast<String>();

  /// Numele care încep cu [prefix], ignorând majusculele și diacriticele.
  /// Cere [incarca] sau [prenume] înainte.
  List<NumePropus> cauta(String prefix, {Gen? gen}) {
    final p = faraDiacritice(prefix.trim());
    if (p.isEmpty) return const [];
    return [
      for (final (cheie, n) in _index)
        if (cheie.startsWith(p) && (gen == null || n.gen == gen)) n,
    ];
  }
}
