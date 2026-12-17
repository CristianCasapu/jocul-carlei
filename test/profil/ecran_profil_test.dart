import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/aplicatie.dart';

void main() {
  late AplicatieTest app;
  setUp(() => app = AplicatieTest());

  testWidgets('salvarea cu numele gol e blocată', (tester) async {
    await app.porneste(tester, ruta: '/profil/nou');
    await app.atinge(tester, 'mai-departe');
    expect(find.text('Scrie sau alege un nume'), findsOneWidget);
    expect(app.motor.spuse.last, 'Scrie mai întâi numele copilului.');
    final profiluri = await tester.runAsync(() => app.baza.select(app.baza.profiluri).get());
    expect(profiluri, isEmpty);
    await app.inchide(tester);
  });

  testWidgets('numele cu sedilă se salvează cu virgulă', (tester) async {
    await app.porneste(tester, ruta: '/profil/nou');
    await tester.enterText(find.byType(TextField), '\u015Etefan');
    await app.asteapta(tester);
    await app.atinge(tester, 'mai-departe');
    await app.atinge(tester, 'varsta-5');
    await app.atinge(tester, 'gen-baiat');
    await app.atinge(tester, 'mai-departe');
    await app.atinge(tester, 'salveaza');
    final profiluri = await tester.runAsync(() => app.baza.select(app.baza.profiluri).get());
    expect(profiluri!.single.nume, 'Ștefan');
    expect(profiluri.single.varstaDeclarata, 5);
    expect(profiluri.single.gen, 'baiat');
    expect(find.text('Bună, Ștefan!'), findsOneWidget);
    await app.inchide(tester);
  });

  testWidgets('alegerea din listă completează numele', (tester) async {
    await app.porneste(tester, ruta: '/profil/nou');
    await tester.enterText(find.byType(TextField), 'Car');
    await app.asteapta(tester);
    await app.atinge(tester, 'nume-Carla');
    expect(find.widgetWithText(TextField, 'Carla'), findsOneWidget);
    await app.inchide(tester);
  });
}
