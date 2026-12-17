import 'dart:async';

import 'package:jocul_carlei/core/sunete/sunete.dart';
import 'package:jocul_carlei/core/voce/voce.dart';

class MotorFals implements MotorTts {
  MotorFals({this.motoare_ = const ['com.google.android.tts'], this.areRomana = true});
  final List<String> motoare_;
  final bool areRomana;
  final spuse = <String>[];
  int opriri = 0;
  Map<String, String>? voceAleasa;
  double? viteza, ton;
  Completer<void>? _curent;

  @override
  Future<List<String>> motoare() async => motoare_;
  @override
  Future<void> folosesteMotor(String motor) async {}
  @override
  Future<bool> limbaDisponibila(String limba) async => areRomana;
  @override
  Future<void> seteazaLimba(String limba) async {}
  @override
  Future<List<Map<String, String>>> voci() async => [
        {'name': 'ro-ro-x-vfv-local', 'locale': 'ro-RO'},
      ];
  @override
  Future<void> seteazaVoce(Map<String, String> voce) async => voceAleasa = voce;
  @override
  Future<void> seteazaViteza(double v) async => viteza = v;
  @override
  Future<void> seteazaTon(double t) async => ton = t;
  @override
  Future<void> seteazaVolum(double v) async {}
  @override
  Future<void> rosteste(String text) {
    spuse.add(text);
    _curent = Completer<void>();
    return _curent!.future;
  }

  void termina() => _curent?.complete();

  @override
  Future<void> opreste() async {
    opriri++;
    if (_curent != null && !_curent!.isCompleted) _curent!.complete();
  }
}

class AudioFals implements AdaptorAudio {
  final redate = <(String, double)>[];
  final preincarcate = <String>[];
  double? muzica;
  @override
  Future<void> reda(String asset, double volum) async => redate.add((asset, volum));
  @override
  Future<void> preincarca(List<String> assets) async => preincarcate
    ..clear()
    ..addAll(assets);
  @override
  Future<void> seteazaVolumMuzica(double v) async => muzica = v;
  @override
  Future<void> dispose() async {}
}

