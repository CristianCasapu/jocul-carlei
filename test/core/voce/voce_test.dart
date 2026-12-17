import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/voce/voce.dart';

import '../../helpers/falsuri.dart';

void main() {
  test('fără motorul Google → lipsesteMotorul', () async {
    final voce = Voce(MotorFals(motoare_: const ['com.samsung.SMT']));
    expect(await voce.init(), StareVoce.lipsesteMotorul);
  });

  test('fără română → lipsesteLimba', () async {
    final voce = Voce(MotorFals(areRomana: false));
    expect(await voce.init(), StareVoce.lipsesteLimba);
  });

  test('gata: alege vocea feminină și setează viteza și tonul implicite', () async {
    final m = MotorFals();
    final voce = Voce(m);
    expect(voce.stare, StareVoce.initializare);
    expect(await voce.init(), StareVoce.gata);
    expect(m.voceAleasa!['name'], 'ro-ro-x-vfv-local');
    expect(m.viteza, 0.45);
    expect(m.ton, 1.05);
  });

  test('spune normalizează diacriticele cu sedilă', () async {
    final m = MotorFals();
    final voce = Voce(m);
    await voce.init();
    final f = voce.spune('\u015Ftefan');
    m.termina();
    await f;
    expect(m.spuse.single, 'ștefan');
  });

  test('vorbeste emite true apoi false', () async {
    final m = MotorFals();
    final voce = Voce(m);
    await voce.init();
    final stari = <bool>[];
    final sub = voce.vorbeste.listen(stari.add);
    final f = voce.spune('Bună!');
    await Future<void>.delayed(Duration.zero);
    expect(voce.vorbesteAcum, isTrue);
    m.termina();
    await f;
    await Future<void>.delayed(Duration.zero);
    expect(stari, [true, false]);
    expect(voce.vorbesteAcum, isFalse);
    await sub.cancel();
  });

  test('spune în timp ce vorbește oprește rostirea anterioară', () async {
    final m = MotorFals();
    final voce = Voce(m);
    await voce.init();
    final opririInit = m.opriri;
    unawaited(voce.spune('Unu'));
    await Future<void>.delayed(Duration.zero);
    final f2 = voce.spune('Doi');
    await Future<void>.delayed(Duration.zero);
    expect(m.opriri, opririInit + 1);
    m.termina();
    await f2;
    expect(m.spuse, ['Unu', 'Doi']);
  });

  test('o rostire care nu se mai termină eliberează vorbesteAcum după limită', () {
    fakeAsync((fa) {
      final m = MotorFals();
      final voce = Voce(m);
      voce.init();
      fa.flushMicrotasks();
      voce.spune('Hai să ne jucăm!');
      fa.flushMicrotasks();
      expect(voce.vorbesteAcum, isTrue);
      fa.elapse(const Duration(seconds: 20));
      expect(voce.vorbesteAcum, isFalse);
    });
  });

  test('două spune rapide în timpul rostirii: se aude doar ultima', () async {
    final m = MotorFals();
    final voce = Voce(m);
    await voce.init();
    unawaited(voce.spune('Salut'));
    await Future<void>.delayed(Duration.zero);
    unawaited(voce.spune('A'));
    final fb = voce.spune('B');
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    expect(m.spuse, ['Salut', 'B']);
    expect(voce.vorbesteAcum, isTrue);
    m.termina();
    await fb;
    expect(voce.vorbesteAcum, isFalse);
  });

  test('spune fără voce gata nu aruncă și nu rostește', () async {
    final m = MotorFals(areRomana: false);
    final voce = Voce(m);
    await voce.init();
    await voce.spune('Bună!');
    expect(m.spuse, isEmpty);
  });

  test('instaleazaRomana cheamă canalul nativ, cu magazinul ca rezervă', () async {
    final apeluri = <String>[];
    final voce = Voce(
      MotorFals(),
      canal: (metoda) async {
        apeluri.add(metoda);
        return metoda == 'deschideMagazinTts';
      },
    );
    await voce.instaleazaRomana();
    expect(apeluri, ['instaleazaDate', 'deschideMagazinTts']);
  });
}
