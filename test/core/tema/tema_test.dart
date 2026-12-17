import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/tema/tema.dart';
import 'package:jocul_carlei/core/tema/tokeni.dart';
import 'package:material_ui/material_ui.dart';

double contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  final tema = temaJoc();
  final jt = tema.extension<JocTema>()!;

  test('ținte și margini pentru copii', () {
    expect(jt.tintaMin, 128);
    expect(jt.margineSigura, 28);
  });

  test('contrastul textului pe primary și pe suprafață ≥ 4.5', () {
    final s = tema.colorScheme;
    expect(contrast(s.onPrimary, s.primary), greaterThanOrEqualTo(4.5));
    expect(contrast(s.onSurface, s.surface), greaterThanOrEqualTo(4.5));
    expect(contrast(s.onSecondary, s.secondary), greaterThanOrEqualTo(4.5));
  });

  test('fiecare domeniu are culoare proprie, cu text lizibil', () {
    final culori = Domeniu.values.map(jt.accent).toSet();
    expect(culori.length, Domeniu.values.length);
    for (final d in Domeniu.values) {
      expect(contrast(jt.peAccent(d), jt.accent(d)), greaterThanOrEqualTo(4.5),
          reason: d.name);
    }
  });

  test('inelul se vede pe suprafață (≥ 3:1)', () {
    expect(contrast(jt.inel, Tokeni.surface), greaterThanOrEqualTo(3));
  });

  test('fonturi: Andika pentru text, Baloo2 pentru titluri', () {
    expect(tema.textTheme.bodyLarge!.fontFamily, 'Andika');
    expect(tema.textTheme.headlineLarge!.fontFamily, 'Baloo2');
    expect(tema.textTheme.titleLarge!.fontFamily, 'Andika');
  });
}
