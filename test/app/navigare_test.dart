import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/aplicatie.dart';

void main() {
  late AplicatieTest app;
  setUp(() => app = AplicatieTest());

  testWidgets('fără profiluri → intro', (tester) async {
    await app.porneste(tester);
    expect(find.text('Hai să ne jucăm!'), findsOneWidget);
    await app.inchide(tester);
  });

  testWidgets('pe intro, „Hai să ne jucăm!” deschide poarta pe loc', (tester) async {
    await app.porneste(tester);
    final inainte = app.motor.spuse.length;
    await app.atinge(tester, 'hai-sa-ne-jucam');
    expect(find.text('Pentru părinți'), findsOneWidget);
    final dupa = app.motor.spuse.sublist(inainte);
    expect(dupa.first, startsWith('Roagă un adult să te ajute.'));
    await app.inchide(tester);
  });

  testWidgets('„Scrie alt nume” încape la 1280×800', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    await app.atinge(tester, 'profil-1');
    await app.atinge(tester, 'setarile-mele');
    await app.atinge(tester, 'scrie-nume-educatoare');
    expect(find.byKey(const ValueKey('buton-gata-nume')), findsOneWidget);
    await app.inchide(tester);
  });

  for (final m in const [Size(1024, 600), Size(1180, 740)]) {
    testWidgets('Acasă încape la ${m.width.toInt()}×${m.height.toInt()}', (tester) async {
      await app.porneste(tester, copii: ['Carla'], marime: m);
      await app.atinge(tester, 'profil-1');
      expect(find.text('Bună, Carla!'), findsOneWidget);
      await app.inchide(tester);
    });
  }

  testWidgets('cu un profil → alege profilul', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    expect(find.text('Cine se joacă azi?'), findsOneWidget);
    expect(find.text('Carla'), findsOneWidget);
    await app.inchide(tester);
  });

  testWidgets('pe Acasă, Înapoi nu iese; din Setările mele, Înapoi → Acasă', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    await app.atinge(tester, 'profil-1');
    expect(find.text('Bună, Carla!'), findsOneWidget);
    expect(app.motor.spuse, contains('Bună, Carla! Ce vrei să facem azi?'));

    await tester.binding.handlePopRoute();
    await app.asteapta(tester);
    expect(find.text('Bună, Carla!'), findsOneWidget);

    await app.atinge(tester, 'setarile-mele');
    expect(find.text('Setările mele'), findsWidgets);
    await tester.binding.handlePopRoute();
    await app.asteapta(tester);
    expect(find.text('Bună, Carla!'), findsOneWidget);
    await app.inchide(tester);
  });

  testWidgets('intrările din etapele viitoare deschid „În curând”', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    await app.atinge(tester, 'profil-1');
    await app.atinge(tester, 'telefon');
    expect(app.motor.spuse.last, 'Pregătesc asta pentru tine!');
    await app.inchide(tester);
  });

  testWidgets('aplicația în fundal → vocea tace', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    final inainte = app.motor.opriri;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(app.motor.opriri, greaterThan(inainte));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await app.inchide(tester);
  });
}
