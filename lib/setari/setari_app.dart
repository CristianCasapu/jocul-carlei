import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../core/atingere/controller_atingere.dart';

import 'package:drift/drift.dart' show InsertMode;

import '../core/db/baza.dart';

/// Setările generale (ale tabletei), salvate în tabela `Setari`.
@immutable
class SetariApp {
  const SetariApp({
    this.modAtingere = ModAtingere.dubla,
    this.fereastraMs = 4000,
    this.voceViteza = 0.45,
    this.voceTon = 1.05,
    this.voceVolum = 1.0,
    this.voceId,
    this.volumButoane = 0.8,
    this.volumMuzica = 0.4,
  });

  final ModAtingere modAtingere;
  final int fereastraMs;
  final double voceViteza, voceTon, voceVolum;
  final String? voceId;
  final double volumButoane, volumMuzica;

  Duration get fereastra => Duration(milliseconds: fereastraMs);

  SetariApp copyWith({
    ModAtingere? modAtingere,
    int? fereastraMs,
    double? voceViteza,
    double? voceTon,
    double? voceVolum,
    String? voceId,
    double? volumButoane,
    double? volumMuzica,
  }) => SetariApp(
    modAtingere: modAtingere ?? this.modAtingere,
    fereastraMs: fereastraMs ?? this.fereastraMs,
    voceViteza: voceViteza ?? this.voceViteza,
    voceTon: voceTon ?? this.voceTon,
    voceVolum: voceVolum ?? this.voceVolum,
    voceId: voceId ?? this.voceId,
    volumButoane: volumButoane ?? this.volumButoane,
    volumMuzica: volumMuzica ?? this.volumMuzica,
  );

  Map<String, String> laChei() => {
    'atingere.mod': jsonEncode(modAtingere.name),
    'atingere.fereastraMs': jsonEncode(fereastraMs),
    'voce.viteza': jsonEncode(voceViteza),
    'voce.ton': jsonEncode(voceTon),
    'voce.volum': jsonEncode(voceVolum),
    if (voceId != null) 'voce.id': jsonEncode(voceId),
    'sunete.volumButoane': jsonEncode(volumButoane),
    'sunete.volumMuzica': jsonEncode(volumMuzica),
  };

  static SetariApp dinChei(Map<String, String> m) {
    T? v<T>(String k) {
      final s = m[k];
      if (s == null) return null;
      try {
        final d = jsonDecode(s);
        if (T == double && d is num) return d.toDouble() as T;
        return d is T ? d : null;
      } on FormatException {
        return null;
      }
    }

    const implicit = SetariApp();
    final fereastra = v<int>('atingere.fereastraMs') ?? implicit.fereastraMs;
    return SetariApp(
      modAtingere: ModAtingere.dinText(v<String>('atingere.mod') ?? ''),
      fereastraMs: const [3000, 4000, 5000].contains(fereastra) ? fereastra : 4000,
      voceViteza: v<double>('voce.viteza') ?? implicit.voceViteza,
      voceTon: v<double>('voce.ton') ?? implicit.voceTon,
      voceVolum: v<double>('voce.volum') ?? implicit.voceVolum,
      voceId: v<String>('voce.id'),
      volumButoane: v<double>('sunete.volumButoane') ?? implicit.volumButoane,
      volumMuzica: v<double>('sunete.volumMuzica') ?? implicit.volumMuzica,
    );
  }
}

class SetariRepo {
  SetariRepo(this._baza);
  final BazaJoc _baza;

  Future<SetariApp> citeste() async {
    final randuri = await _baza.select(_baza.setari).get();
    return SetariApp.dinChei({for (final r in randuri) r.cheie: r.valoare});
  }

  Future<void> scrie(SetariApp s) => _baza.batch((b) {
    for (final e in s.laChei().entries) {
      b.insert(
        _baza.setari,
        SetariCompanion.insert(cheie: e.key, valoare: e.value),
        mode: InsertMode.insertOrReplace,
      );
    }
  });
}
