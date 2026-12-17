import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/sunete/sunete.dart';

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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Map<SetSunete, List<String>> fisiere;
  setUpAll(() async => fisiere = await Sunete.fisiereDinManifest(rootBundle));

  test('fiecare set are cel puțin 3 fișiere', () {
    for (final s in SetSunete.values.where((s) => s != SetSunete.fara)) {
      expect(fisiere[s]!.length, greaterThanOrEqualTo(3), reason: s.name);
    }
    expect(fisiere[SetSunete.fara] ?? const [], isEmpty);
  });

  test('fara nu redă nimic', () async {
    final a = AudioFals();
    await Sunete(a, fisiere: fisiere).buton(SetSunete.fara);
    expect(a.redate, isEmpty);
  });

  test('bule redă un fișier din dosarul bule, cu volumul butoanelor', () async {
    final a = AudioFals();
    final s = Sunete(a, fisiere: fisiere, random: Random(3))..volumButoane = 0.6;
    await s.buton(SetSunete.bule);
    expect(a.redate.single.$1, startsWith('assets/sunete/butoane/bule/'));
    expect(a.redate.single.$2, 0.6);
  });

  test('volum 0 la butoane → nu redă', () async {
    final a = AudioFals();
    final s = Sunete(a, fisiere: fisiere)..volumButoane = 0;
    await s.buton(SetSunete.xilofon);
    expect(a.redate, isEmpty);
  });

  test('variantele se schimbă (nu mereu același fișier)', () async {
    final a = AudioFals();
    final s = Sunete(a, fisiere: fisiere, random: Random(7));
    for (var i = 0; i < 12; i++) {
      await s.buton(SetSunete.clopotei);
    }
    expect(a.redate.map((r) => r.$1).toSet().length, greaterThan(1));
  });

  test('alegeSet preîncarcă fișierele setului', () async {
    final a = AudioFals();
    await Sunete(a, fisiere: fisiere).alegeSet(SetSunete.boing);
    expect(a.preincarcate, fisiere[SetSunete.boing]);
  });

  test('muzica scade la 30% cât vorbește educatoarea', () async {
    final a = AudioFals();
    final s = Sunete(a, fisiere: fisiere)..volumMuzica = 0.5;
    await Future<void>.delayed(Duration.zero);
    expect(a.muzica, 0.5);
    s.coboaraMuzica(true);
    await Future<void>.delayed(Duration.zero);
    expect(a.muzica, closeTo(0.15, 1e-9));
    s.coboaraMuzica(false);
    await Future<void>.delayed(Duration.zero);
    expect(a.muzica, 0.5);
  });

  test('SetSunete din text, cu rezervă', () {
    expect(SetSunete.dinText('xilofon'), SetSunete.xilofon);
    expect(SetSunete.dinText('necunoscut'), SetSunete.bule);
  });
}
