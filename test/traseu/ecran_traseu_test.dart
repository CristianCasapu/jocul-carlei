import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/motor/aleator.dart';
import 'package:jocul_carlei/motor/motor_repo.dart';
import 'package:jocul_carlei/motor/set_zilnic_model.dart';
import 'package:material_ui/material_ui.dart' show ValueKey;

import '../helpers/aplicatie.dart';
import '../helpers/fise.dart';

void main() {
  final app = AplicatieTest();
  String azi() => cheieZi(DateTime.now());

  const cinci = [
    ItemSet(abilitate: 'logica.culori', generator: 'culori', nivel: 0, samanta: 11),
    ItemSet(abilitate: 'numere.numarare', generator: 'numara', nivel: 1, samanta: 12),
    ItemSet(abilitate: 'logica.forme', generator: 'forme', nivel: 1, samanta: 13),
    ItemSet(abilitate: 'logica.intrus', generator: 'intrus', nivel: 0, samanta: 14),
    ItemSet(abilitate: 'grafisme.labirint', generator: 'labirint', nivel: 0, samanta: 15),
  ];

  Future<void> cuSet(WidgetTester tester, List<ItemSet> itemi, {int progres = 0, String? zi}) => tester.runAsync(
    () =>
        MotorRepo(app.baza)
            .salveazaSet(SetZilnic(profilId: 1, zi: zi ?? azi(), temaId: 'test', itemi: itemi, progres: progres)),
  );

  Future<SetZilnic> setul(WidgetTester tester) async =>
      (await tester.runAsync(() => MotorRepo(app.baza).setul(1, azi())))!;

  testWidgets('din Acasă, „Fișele zilei” → traseul cu toate stațiile setului', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    await app.atinge(tester, 'profil-1');
    await app.atinge(tester, 'fise');
    final s = await setul(tester);
    expect(s.itemi.length, inInclusiveRange(6, 8));
    for (var i = 0; i < s.itemi.length; i++) {
      expect(find.byKey(ValueKey('statie-$i-${i == 0 ? 'curenta' : 'urmeaza'}')), findsOneWidget);
    }
    expect(app.motor.spuse.last, contains('Hai la prima fișă!'));
    await app.inchide(tester);
  });

  testWidgets('o fișă terminată avansează progresul și revine pe traseu la stația următoare', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    await cuSet(tester, cinci);
    await app.atinge(tester, 'profil-1');
    await app.atinge(tester, 'fise');
    expect(app.motor.spuse.last, 'Azi avem cinci fișe. Hai la prima fișă!');
    await app.atinge(tester, 'hai-la-fisa');
    // educatoarea termină instrucțiunea înainte ca fetița să răspundă
    app.motor.termina();
    await app.asteapta(tester);
    await rezolva(tester, fisaDin(cinci[0]), () => app.asteapta(tester));
    await app.atinge(tester, 'mai-departe');
    expect((await setul(tester)).progres, 1);
    expect(find.byKey(const ValueKey('statie-0-facuta')), findsOneWidget);
    expect(find.byKey(const ValueKey('statie-1-curenta')), findsOneWidget);
    expect(app.motor.spuse.last, 'Azi avem cinci fișe. Hai la fișa a doua!');
    final stari = await tester.runAsync(() => MotorRepo(app.baza).stari(1));
    expect(stari!['logica.culori']!.n, 1);
    await app.inchide(tester);
  });

  testWidgets('după ultima fișă: autoevaluarea, stickerul salvat, apoi Acasă', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    await cuSet(tester, cinci, progres: 4);
    await app.atinge(tester, 'profil-1');
    await app.atinge(tester, 'fise');
    await app.atinge(tester, 'hai-la-fisa');
    await rezolva(tester, fisaDin(cinci[4]), () => app.asteapta(tester));
    await app.atinge(tester, 'mai-departe');
    expect(find.text('Cum ți s-a părut?'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('fata-1')));
    await app.asteapta(tester);
    final s = await setul(tester);
    expect(s.autoevaluare, 1);
    expect(s.stickerId, isNotNull);
    expect(await tester.runAsync(() => MotorRepo(app.baza).stickere(1).first), [s.stickerId]);
    expect(find.text('Ai primit un sticker!'), findsOneWidget);
    await app.atinge(tester, 'acasa');
    expect(find.text('Bună, Carla!'), findsOneWidget);
    // a doua intrare pe traseu arată ziua încheiată, fără autoevaluare din nou
    await app.atinge(tester, 'fise');
    expect(find.text('Cum ți s-a părut?'), findsNothing);
    expect(find.text('Gata pe azi!'), findsOneWidget);
    await app.inchide(tester);
  });

  testWidgets('repornirea reia la aceeași stație, cu aceeași fișă', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    await cuSet(tester, cinci, progres: 2);
    await app.atinge(tester, 'profil-1');
    await app.atinge(tester, 'fise');
    expect(find.byKey(const ValueKey('statie-2-curenta')), findsOneWidget);
    await app.atinge(tester, 'hai-la-fisa');
    expect(find.text(fisaDin(cinci[2]).instructiune), findsWidgets);
    await app.inchide(tester);
  });

  testWidgets('Înapoi din fișă → traseu; din traseu → Acasă', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    await cuSet(tester, cinci);
    await app.atinge(tester, 'profil-1');
    await app.atinge(tester, 'fise');
    await app.atinge(tester, 'hai-la-fisa');
    await tester.binding.handlePopRoute();
    await app.asteapta(tester);
    expect(find.byKey(const ValueKey('statie-0-curenta')), findsOneWidget);
    await tester.binding.handlePopRoute();
    await app.asteapta(tester);
    expect(find.text('Bună, Carla!'), findsOneWidget);
    await app.inchide(tester);
  });

  testWidgets('tableta trezită a doua zi cu aplicația deschisă → setul zilei noi', (tester) async {
    await app.porneste(tester, copii: ['Carla']);
    await cuSet(tester, cinci, progres: 5);
    await tester.runAsync(() async {
      await MotorRepo(app.baza).autoevaluare(1, azi(), 1);
      await MotorRepo(app.baza).daSticker(1, azi(), 'urs');
    });
    await app.atinge(tester, 'profil-1');
    await app.atinge(tester, 'fise');
    expect(app.motor.spuse.last, 'Gata pe azi! Ne vedem mâine cu fișe noi.');
    app.decalaj = const Duration(days: 1);
    await app.fundalSiInapoi(tester);
    expect(app.motor.spuse.last, startsWith('Azi avem '));
    await app.inchide(tester);
  });

  testWidgets('ultima fișă terminată după miezul nopții → autoevaluarea și stickerul setului început ieri', (
    tester,
  ) async {
    await app.porneste(tester, copii: ['Carla']);
    final ieri = cheieZi(DateTime.now().subtract(const Duration(days: 1)));
    app.decalaj = const Duration(days: -1);
    await cuSet(tester, cinci, progres: 4, zi: ieri);
    await app.atinge(tester, 'profil-1');
    await app.atinge(tester, 'fise');
    await app.atinge(tester, 'hai-la-fisa');
    app.decalaj = Duration.zero; // a trecut miezul nopții
    app.motor.termina();
    await app.asteapta(tester);
    await rezolva(tester, fisaDin(cinci[4]), () => app.asteapta(tester));
    await app.atinge(tester, 'mai-departe');
    expect(find.text('Cum ți s-a părut?'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('fata-1')));
    await app.asteapta(tester);
    expect(find.text('Ai primit un sticker!'), findsOneWidget);
    final vechi = (await tester.runAsync(() => MotorRepo(app.baza).setul(1, ieri)))!;
    expect(vechi.autoevaluare, 1);
    expect(vechi.stickerId, isNotNull);
    await app.inchide(tester);
  });
}
