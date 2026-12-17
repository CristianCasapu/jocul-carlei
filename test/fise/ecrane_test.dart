import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/app/providers.dart';
import 'package:jocul_carlei/continut/obiecte.dart';
import 'package:jocul_carlei/core/atingere/controller_atingere.dart';
import 'package:jocul_carlei/core/db/baza.dart';
import 'package:jocul_carlei/core/sunete/sunete.dart';
import 'package:jocul_carlei/core/sunete/sunete_provider.dart';
import 'package:jocul_carlei/core/tema/tema.dart';
import 'package:jocul_carlei/core/voce/voce.dart';
import 'package:jocul_carlei/core/voce/voce_provider.dart';
import 'package:jocul_carlei/fise/ecran_fisa.dart';
import 'package:jocul_carlei/fise/fisa.dart';
import 'package:jocul_carlei/fise/compara/generator.dart';
import 'package:jocul_carlei/fise/culori/generator.dart';
import 'package:jocul_carlei/fise/forme/generator.dart';
import 'package:jocul_carlei/fise/generatoare.dart';
import 'package:jocul_carlei/fise/intrus/generator.dart';
import 'package:jocul_carlei/fise/labirint/generator.dart';
import 'package:jocul_carlei/fise/numara/generator.dart';
import 'package:jocul_carlei/fise/perechi/generator.dart';
import 'package:jocul_carlei/motor/aleator.dart';
import 'package:jocul_carlei/motor/evaluare.dart';
import 'package:jocul_carlei/motor/set_zilnic_model.dart';
import 'package:jocul_carlei/setari/setari_app.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/falsuri.dart';
import '../helpers/obiecte.dart';

class Banc {
  late Voce voce;
  late BazaJoc baza;
  final gata = <JurnalItem>[];

  Future<void> porneste(WidgetTester tester, ItemSet item, {Size marime = const Size(1280, 800)}) async {
    voce = Voce(MotorFals());
    await tester.runAsync(() async {
      baza = BazaJoc(NativeDatabase.memory());
      await voce.init();
    });
    await tester.binding.setSurfaceSize(marime);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          bazaProvider.overrideWithValue(baza),
          voceProvider.overrideWithValue(voce),
          // catalogul citit direct: activele încărcate de un test rămân în cache-ul altei zone
          obiecteProvider.overrideWith((ref) async => obiecteTest()),
          suneteProvider.overrideWith((ref) async => Sunete(AudioFals(), fisiere: const {})),
          setariInitialeProvider.overrideWithValue(const SetariApp(modAtingere: ModAtingere.simpla)),
        ],
        child: MaterialApp(
          theme: temaJoc(),
          home: EcranFisa(item: item, index: 2, total: 7, laGata: gata.add),
        ),
      ),
    );
    await asteapta(tester);
  }

  Future<void> asteapta(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  Future<void> inchide(WidgetTester tester) async {
    await voce.opreste();
    await tester.pumpWidget(const SizedBox());
    await asteapta(tester);
    await tester.runAsync(() => baza.close());
  }
}

Fisa fisa(ItemSet i) => generatoare[i.generator]!.genereaza(i.nivel, Aleator(i.samanta), contextTest());

int corect(Fisa f) => switch (f) {
  FisaNumara f => f.variante.indexOf(f.n),
  FisaIntrus f => f.intrus,
  FisaCompara f => f.corect,
  FisaForme f => f.corect,
  FisaCulori f => f.corect,
  _ => throw ArgumentError(f.generator),
};

void main() {
  const alegere = {'numara': 6, 'compara': 4, 'forme': 4, 'culori': 4, 'intrus': 3};
  const abil = {
    'numara': 'numere.numarare',
    'compara': 'numere.comparare',
    'forme': 'logica.forme',
    'culori': 'logica.culori',
    'intrus': 'logica.intrus',
    'perechi': 'logica.perechi',
    'labirint': 'grafisme.labirint',
  };
  ItemSet it(String g, int nivel, [int s = 7]) => ItemSet(abilitate: abil[g]!, generator: g, nivel: nivel, samanta: s);

  for (final marime in const [Size(1280, 800), Size(1024, 600)]) {
    for (final g in abil.keys) {
      for (var nivel = 0; nivel < generatoare[g]!.niveluri.length; nivel++) {
        testWidgets('$g nivelul $nivel se vede întreg la ${marime.width.toInt()}×${marime.height.toInt()}', (
          tester,
        ) async {
          final b = Banc();
          await b.porneste(tester, it(g, nivel), marime: marime);
          expect(find.text(fisa(it(g, nivel)).instructiune), findsOneWidget);
          expect(tester.takeException(), isNull);
          await b.inchide(tester);
        });
      }
    }
  }

  for (final MapEntry(key: g, value: nivel) in alegere.entries) {
    testWidgets('$g: răspunsul corect arată „Mai departe” și trimite jurnalul', (tester) async {
      final b = Banc();
      final i = it(g, nivel == 6 ? 3 : 2);
      await b.porneste(tester, i);
      expect(find.byKey(const ValueKey('buton-mai-departe')), findsNothing);
      await tester.tap(find.byKey(ValueKey('varianta-${corect(fisa(i))}')));
      await b.asteapta(tester);
      expect(find.byKey(const ValueKey('buton-mai-departe')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('buton-mai-departe')));
      await b.asteapta(tester);
      expect(b.gata, hasLength(1));
      expect(b.gata.single.ajutoare, 0);
      await b.inchide(tester);
    });
  }

  testWidgets('numără: două greșeli evidențiază răspunsul corect', (tester) async {
    final b = Banc();
    final i = it('numara', 3);
    final f = fisa(i) as FisaNumara;
    final c = f.variante.indexOf(f.n);
    final gresit = c == 0 ? 1 : 0;
    await b.porneste(tester, i);
    await tester.tap(find.byKey(ValueKey('varianta-$gresit')));
    await b.asteapta(tester);
    await tester.tap(find.byKey(ValueKey('varianta-$gresit')));
    await b.asteapta(tester);
    final cutie = tester.widget<AnimatedContainer>(
      find.descendant(of: find.byKey(ValueKey('varianta-$c')), matching: find.byType(AnimatedContainer)),
    );
    final border = (cutie.decoration! as BoxDecoration).border! as Border;
    expect(border.top.color, const Color(0xFFF7DD7D));
    await tester.tap(find.byKey(ValueKey('varianta-$c')));
    await b.asteapta(tester);
    await tester.tap(find.byKey(const ValueKey('buton-mai-departe')));
    await b.asteapta(tester);
    expect(b.gata.single.ajutoare, 1);
    expect(b.gata.single.atingeri.where((a) => !a.corecta), hasLength(2));
    await b.inchide(tester);
  });

  testWidgets('numără: atingerea obiectelor le numerotează', (tester) async {
    final b = Banc();
    final i = it('numara', 2);
    final f = fisa(i) as FisaNumara;
    await b.porneste(tester, i);
    for (var k = 0; k < f.n; k++) {
      await tester.tap(find.byKey(ValueKey('obiect-$k')));
      await tester.pump();
    }
    expect(find.text('${f.n}'), findsNWidgets(2));
    await b.inchide(tester);
  });

  testWidgets('labirintul: personajul ajunge la țintă prin atingeri pe celule', (tester) async {
    final b = Banc();
    final i = it('labirint', 3);
    final f = fisa(i) as FisaLabirint;
    await b.porneste(tester, i);
    final r = tester.getRect(find.byKey(const ValueKey('labirint')));
    Offset centru(Celula c) => Offset(r.left + (c.x + .5) * r.width / f.lat, r.top + (c.y + .5) * r.height / f.inalt);
    for (final c in f.drum.skip(1)) {
      await tester.tapAt(centru(c));
      await tester.pump(const Duration(milliseconds: 300));
    }
    await b.asteapta(tester);
    expect(find.byKey(const ValueKey('buton-mai-departe')), findsOneWidget);
    await b.inchide(tester);
  });

  testWidgets('perechile: toate se potrivesc', (tester) async {
    final b = Banc();
    final i = it('perechi', 3);
    final f = fisa(i) as FisaPerechi;
    await b.porneste(tester, i);
    // o greșeală întâi
    await tester.tap(find.byKey(const ValueKey('sus-0')));
    await tester.tap(find.byKey(ValueKey('jos-${f.ordineDreapta.indexOf(1)}')));
    await b.asteapta(tester);
    for (var k = 0; k < f.obiecte.length; k++) {
      await tester.tap(find.byKey(ValueKey('sus-$k')));
      await tester.pump();
      await tester.tap(find.byKey(ValueKey('jos-${f.ordineDreapta.indexOf(k)}')));
      await tester.pump(const Duration(milliseconds: 300));
    }
    await b.asteapta(tester);
    expect(find.byKey(const ValueKey('buton-mai-departe')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('buton-mai-departe')));
    await b.asteapta(tester);
    expect(b.gata.single.atingeri, hasLength(1));
    expect(b.gata.single.variante, 1);
    await b.inchide(tester);
  });
}
