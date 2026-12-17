import 'dart:convert';
import 'dart:io';

import 'package:jocul_carlei/continut/obiecte.dart';
import 'package:jocul_carlei/core/text/gramatica.dart';
import 'package:jocul_carlei/fise/fisa.dart';

/// Catalogul real, citit direct de pe disc (fără bundle), pentru testele pure.
List<Obiect> obiecteTest() => [
  for (final j in jsonDecode(File('assets/data/obiecte.json').readAsStringSync()) as List<Object?>)
    Obiect.dinJson(j! as Map<String, Object?>),
];

ContextFisa contextTest({List<Categorie> tema = const [], Gen gen = Gen.fata}) =>
    ContextFisa(obiecte: obiecteTest(), categoriiTema: tema, gen: gen, numeCopil: 'Carla');
