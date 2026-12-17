import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tabele.dart';

export 'tabele.dart';

part 'baza.g.dart';

@DriftDatabase(tables: [Profiluri, Setari])
class BazaJoc extends _$BazaJoc {
  BazaJoc(super.e);

  /// Fișierul `jocul_carlei.sqlite` din directorul `databases` al aplicației,
  /// singurul inclus în Auto Backup.
  factory BazaJoc.deschide() => BazaJoc(driftDatabase(
        name: 'jocul_carlei',
        native: const DriftNativeOptions(databaseDirectory: _directorBaze),
      ));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}

Future<Directory> _directorBaze() async {
  final suport = await getApplicationSupportDirectory(); // …/files
  final dir = Directory(p.join(p.dirname(suport.path), 'databases'));
  await dir.create(recursive: true);
  return dir;
}

/// Vârsta de azi: din data nașterii dacă e dată, altfel vârsta declarată plus
/// anii întregi trecuți de la declarare. Limitată la 3–7.
int varstaCurenta(Profil profil, DateTime azi) {
  int ani(DateTime de) {
    var n = azi.year - de.year;
    if (azi.month < de.month || (azi.month == de.month && azi.day < de.day)) n--;
    return n;
  }

  final nastere = profil.dataNasterii;
  final v = nastere != null
      ? ani(nastere)
      : profil.varstaDeclarata + ani(profil.declaratLa);
  return v.clamp(3, 7);
}
