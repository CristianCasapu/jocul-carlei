import 'dart:math';

import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

enum SetSunete {
  bule,
  xilofon,
  animalute,
  boing,
  clopotei,
  fara;

  static SetSunete dinText(String s) =>
      values.where((v) => v.name == s).firstOrNull ?? bule;
}

/// Adaptor peste redarea audio, înlocuibil în teste.
abstract class AdaptorAudio {
  Future<void> preincarca(List<String> assets);
  Future<void> reda(String asset, double volum);
  Future<void> seteazaVolumMuzica(double v);
  Future<void> dispose();
}

/// Un player preîncărcat pentru fiecare fișier al setului curent, ca
/// sunetul să pornească imediat la atingere.
class AudioJustAudio implements AdaptorAudio {
  final _playere = <String, AudioPlayer>{};

  @override
  Future<void> preincarca(List<String> assets) async {
    for (final cheie in _playere.keys.toList()) {
      if (!assets.contains(cheie)) await _playere.remove(cheie)!.dispose();
    }
    for (final a in assets) {
      if (_playere.containsKey(a)) continue;
      final p = AudioPlayer(handleInterruptions: false);
      try {
        await p.setAsset(a);
        _playere[a] = p;
      } on Object {
        await p.dispose();
      }
    }
  }

  @override
  Future<void> reda(String asset, double volum) async {
    try {
      var p = _playere[asset];
      if (p == null) {
        await preincarca([..._playere.keys, asset]);
        p = _playere[asset];
        if (p == null) return;
      }
      await p.setVolume(volum);
      await p.seek(Duration.zero);
      if (!p.playing) await p.play();
    } on Object {
      // un sunet pierdut nu oprește jocul
    }
  }

  @override
  Future<void> seteazaVolumMuzica(double v) async {
    // Muzica de fundal vine într-o etapă ulterioară.
  }

  @override
  Future<void> dispose() async {
    for (final p in _playere.values) {
      await p.dispose();
    }
    _playere.clear();
  }
}

class Sunete {
  Sunete(this._audio,
      {required this.fisiere, Random? random})
      : _random = random ?? Random();

  static const _radacina = 'assets/sunete/butoane/';
  static const factorMuzicaInTimpulVocii = 0.3;

  final AdaptorAudio _audio;
  final Map<SetSunete, List<String>> fisiere;
  final Random _random;
  final _ultimul = <SetSunete, int>{};

  double volumButoane = 0.8;
  double _volumMuzica = 0.4;
  bool _vorbeste = false;

  /// Fișierele fiecărui set, din manifestul de asset-uri.
  static Future<Map<SetSunete, List<String>>> fisiereDinManifest(
      AssetBundle bundle) async {
    final manifest = await AssetManifest.loadFromAssetBundle(bundle);
    final rezultat = <SetSunete, List<String>>{};
    for (final a in manifest.listAssets()) {
      if (!a.startsWith(_radacina) || !a.endsWith('.ogg')) continue;
      final set = a.substring(_radacina.length).split('/').first;
      final s = SetSunete.values.where((v) => v.name == set).firstOrNull;
      if (s != null) (rezultat[s] ??= []).add(a);
    }
    for (final l in rezultat.values) {
      l.sort();
    }
    return rezultat;
  }

  double get volumMuzica => _volumMuzica;
  set volumMuzica(double v) {
    _volumMuzica = v;
    _aplicaMuzica();
  }

  void coboaraMuzica(bool vorbeste) {
    _vorbeste = vorbeste;
    _aplicaMuzica();
  }

  void _aplicaMuzica() => _audio.seteazaVolumMuzica(
      _vorbeste ? _volumMuzica * factorMuzicaInTimpulVocii : _volumMuzica);

  Future<void> alegeSet(SetSunete s) =>
      _audio.preincarca(fisiere[s] ?? const []);

  /// Sunetul unei atingeri: o variantă aleatoare din set, alta decât
  /// cea de data trecută.
  Future<void> buton(SetSunete s) async {
    if (s == SetSunete.fara || volumButoane <= 0) return;
    final l = fisiere[s];
    if (l == null || l.isEmpty) return;
    var i = _random.nextInt(l.length);
    if (l.length > 1 && i == _ultimul[s]) i = (i + 1) % l.length;
    _ultimul[s] = i;
    await _audio.reda(l[i], volumButoane);
  }

  Future<void> dispose() => _audio.dispose();
}
