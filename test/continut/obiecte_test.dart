import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/continut/obiecte.dart';
import 'package:jocul_carlei/core/text/gramatica.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<Obiect> toate;
  Obiect o(String id) => toate.firstWhere((x) => x.id == id);

  setUpAll(() async => toate = await incarcaObiecte(rootBundle));

  test('fiecare obiect are fișier, id unic și forme gramaticale', () {
    expect(toate.length, greaterThanOrEqualTo(30));
    expect(toate.map((x) => x.id).toSet().length, toate.length);
    for (final x in toate) {
      expect(File(x.svg).existsSync(), isTrue, reason: x.svg);
      expect(x.singular, isNotEmpty);
      expect(x.plural, isNotEmpty);
      expect(x.articulat, isNotEmpty);
    }
  });

  test('cel puțin cinci categorii au câte trei obiecte numărabile', () {
    final pe = <Categorie, int>{};
    for (final x in toate.where((x) => x.numarabil)) {
      pe[x.categorie] = (pe[x.categorie] ?? 0) + 1;
    }
    expect(pe.values.where((n) => n >= 3).length, greaterThanOrEqualTo(5));
  });

  test('cantitate acordă numeralul cu obiectul', () {
    expect(cantitate(1, o('mar')), 'un măr');
    expect(cantitate(1, o('para')), 'o pară');
    expect(cantitate(2, o('mar')), 'două mere');
    expect(cantitate(2, o('urs')), 'doi urși');
    expect(cantitate(3, o('urs')), 'trei urși');
    expect(cantitate(12, o('para')), 'douăsprezece pere');
  });

  test('cate', () {
    expect(cate(GenGramatical.masculin), 'Câți');
    expect(cate(GenGramatical.feminin), 'Câte');
    expect(cate(GenGramatical.neutru), 'Câte');
    expect(multe(GenGramatical.masculin), 'mulți');
    expect(multe(GenGramatical.neutru), 'multe');
    expect(putine(GenGramatical.masculin), 'puțini');
    expect(atatea(GenGramatical.masculin), 'atâția');
    expect(atatea(GenGramatical.neutru), 'atâtea');
    expect(putine(GenGramatical.feminin), 'puține');
  });

  test('categoriile au o formă rostită cu articol nehotărât', () {
    expect(Categorie.fructe.unul, 'un fruct');
    expect(Categorie.vehicule.unul, 'un vehicul');
  });
}
