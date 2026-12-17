import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jocul_carlei/app/flavor.dart';
import 'package:jocul_carlei/parinte/card_actualizari.dart';
import 'package:material_ui/material_ui.dart';

Widget gazda({required String tag, Varianta v = Varianta.github}) => ProviderScope(
  overrides: [
    clientHttpProvider.overrideWithValue(
      MockClient(
        (_) async => http.Response(
          jsonEncode({
            'tag_name': tag,
            'body': 'Ce e nou',
            'assets': [
              {
                'name': 'jocul-carlei-${tag.substring(1)}-github.apk',
                'browser_download_url': 'https://example.test/a.apk',
              },
            ],
          }),
          200,
        ),
      ),
    ),
    versiuneCurentaProvider.overrideWith((ref) async => '0.1.0'),
  ],
  child: MaterialApp(
    home: Scaffold(body: CardActualizari(varianta: v)),
  ),
);

void main() {
  testWidgets('găsește versiunea nouă și oferă descărcarea', (tester) async {
    await tester.pumpWidget(gazda(tag: 'v0.2.0'));
    await tester.tap(find.text('Verifică actualizări'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.text('Versiunea 0.2.0 e disponibilă.'), findsOneWidget);
    expect(find.text('Descarcă'), findsOneWidget);
  });

  testWidgets('fără versiune nouă spune asta', (tester) async {
    await tester.pumpWidget(gazda(tag: 'v0.1.0'));
    await tester.tap(find.text('Verifică actualizări'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.text('Nu am găsit o versiune mai nouă.'), findsOneWidget);
  });

  testWidgets('în varianta play nu apare deloc', (tester) async {
    await tester.pumpWidget(gazda(tag: 'v0.2.0', v: Varianta.play));
    expect(find.text('Verifică actualizări'), findsNothing);
  });

  testWidgets('fără internet spune că nu a putut verifica', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          clientHttpProvider.overrideWithValue(MockClient((_) async => throw http.ClientException('fără rețea'))),
          versiuneCurentaProvider.overrideWith((ref) async => '0.1.0'),
        ],
        child: const MaterialApp(
          home: Scaffold(body: CardActualizari(varianta: Varianta.github)),
        ),
      ),
    );
    await tester.tap(find.text('Verifică actualizări'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.text('Nu am putut verifica. Tableta e conectată la internet?'), findsOneWidget);
  });
}
