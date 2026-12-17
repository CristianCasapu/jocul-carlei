import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/fise/compara/generator.dart';
import 'package:jocul_carlei/fise/culori/generator.dart';
import 'package:jocul_carlei/fise/fisa.dart';
import 'package:jocul_carlei/fise/forme/generator.dart';
import 'package:jocul_carlei/fise/generatoare.dart';
import 'package:jocul_carlei/fise/intrus/generator.dart';
import 'package:jocul_carlei/fise/labirint/generator.dart';
import 'package:jocul_carlei/fise/numara/generator.dart';
import 'package:jocul_carlei/fise/perechi/generator.dart';
import 'package:jocul_carlei/motor/aleator.dart';
import 'package:jocul_carlei/motor/calendar.dart';
import 'package:jocul_carlei/motor/set_zilnic_model.dart';
import 'package:material_ui/material_ui.dart' show Offset, ValueKey;

import 'obiecte.dart';

Calendar calendarTest() =>
    Calendar.dinJson(jsonDecode(File('assets/data/calendar.json').readAsStringSync()) as Map<String, Object?>);

/// Fișa pe care o arată ecranul pentru [i] (azi, cu tema zilei).
Fisa fisaDin(ItemSet i, {DateTime? zi}) => generatoare[i.generator]!.genereaza(
  i.nivel,
  Aleator(i.samanta),
  contextTest(tema: temaZilei(calendarTest(), zi ?? DateTime.now()).categorii),
);

int corectul(Fisa f) => switch (f) {
  FisaNumara f => f.variante.indexOf(f.n),
  FisaIntrus f => f.intrus,
  FisaCompara f => f.corect,
  FisaForme f => f.corect,
  FisaCulori f => f.corect,
  _ => throw ArgumentError(f.generator),
};

/// Rezolvă fișa de pe ecran fără greșeli (nu apasă „Mai departe”).
Future<void> rezolva(WidgetTester tester, Fisa f, Future<void> Function() asteapta) async {
  switch (f) {
    case FisaPerechi f:
      for (var k = 0; k < f.obiecte.length; k++) {
        await tester.tap(find.byKey(ValueKey('sus-$k')));
        await tester.pump();
        await tester.tap(find.byKey(ValueKey('jos-${f.ordineDreapta.indexOf(k)}')));
        await tester.pump(const Duration(milliseconds: 300));
      }
    case FisaLabirint f:
      final r = tester.getRect(find.byKey(const ValueKey('labirint')));
      for (final c in f.drum.skip(1)) {
        await tester.tapAt(Offset(r.left + (c.x + .5) * r.width / f.lat, r.top + (c.y + .5) * r.height / f.inalt));
        await tester.pump(const Duration(milliseconds: 300));
      }
    default:
      await tester.tap(find.byKey(ValueKey('varianta-${corectul(f)}')));
  }
  await asteapta();
}
