import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/db/baza.dart';
import 'package:jocul_carlei/profil/liste_nume.dart';
import 'package:jocul_carlei/profil/profil_repo.dart';

ProfiluriCompanion profil(String nume) => ProfiluriCompanion.insert(
      nume: nume,
      gen: 'fata',
      varstaDeclarata: 4,
      declaratLa: DateTime(2026, 12, 17),
      avatar: 'vulpita',
      culoare: 0,
      numeEducatoare: 'Doamna Ana',
      infatisareEducatoare: 'educatoare-1',
      setSunete: 'blande',
      ordine: 0,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ProfilRepo', () {
    late BazaJoc baza;
    late ProfilRepo repo;
    setUp(() {
      baza = BazaJoc(NativeDatabase.memory());
      repo = ProfilRepo(baza);
    });
    tearDown(() => baza.close());

    test('creează, ordonează, actualizează, șterge', () async {
      final a = await repo.creeaza(profil('Carla'));
      await repo.creeaza(profil('Matei'));
      var toate = await repo.toate().first;
      expect(toate.map((p) => p.nume), ['Carla', 'Matei']);
      expect(toate[1].ordine, 1);
      await repo.actualizeaza(toate.first.copyWith(nume: 'Carlița'));
      await repo.sterge(toate[1].id);
      toate = await repo.toate().first;
      expect(toate.single.id, a);
      expect(toate.single.nume, 'Carlița');
    });

    test('al 7-lea profil → LimitaProfiluri', () async {
      for (var i = 0; i < 6; i++) {
        await repo.creeaza(profil('Copil$i'));
      }
      await expectLater(repo.creeaza(profil('Al7lea')),
          throwsA(isA<LimitaProfiluri>()));
      expect((await repo.toate().first).length, 6);
    });

    test('numele se curăță la creare (sedilă, spații)', () async {
      await repo.creeaza(profil('  \u015Ftefan '));
      expect((await repo.toate().first).single.nume, 'Ștefan');
    });

    test('nume gol → NumeInvalid', () async {
      await expectLater(repo.creeaza(profil('   ')), throwsA(isA<NumeInvalid>()));
    });
  });

  group('ListeNume', () {
    final liste = ListeNume(rootBundle);

    test('căutare fără diacritice', () async {
      await liste.incarca();
      expect(liste.cauta('stef').map((n) => n.nume), contains('Ștefan'));
      expect(liste.cauta('STEF').map((n) => n.nume), contains('Ștefania'));
      expect(liste.cauta(''), isEmpty);
    });

    test('liste mari, fără duplicate, fără sedilă', () async {
      final prenume = await liste.prenume();
      expect(prenume.length, greaterThanOrEqualTo(600));
      expect(prenume.map((n) => n.nume).toSet().length, prenume.length);
      expect(prenume.where((n) => n.gen.name == 'fata').length, greaterThan(250));
      expect(prenume.where((n) => n.gen.name == 'baiat').length, greaterThan(250));
      final educatoare = await liste.educatoare();
      expect(educatoare.length, 18);
      for (final f in ['assets/data/prenume.json', 'assets/data/educatoare.json']) {
        final text = File(f).readAsStringSync();
        expect(RegExp('[\u015E\u015F\u0162\u0163]').hasMatch(text), isFalse, reason: f);
        jsonDecode(text);
      }
    });
  });
}
