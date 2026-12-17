import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'semver.dart';

const urlUltimaVersiune = 'https://api.github.com/repos/CristianCasapu/jocul-carlei/releases/latest';

@immutable
class VersiuneNoua {
  const VersiuneNoua({required this.versiune, required this.note, required this.apk});
  final String versiune;
  final String note;

  /// APK-ul variantei `github`, deschis în browser pentru instalare.
  final Uri apk;
}

/// Caută în GitHub Releases o versiune de producție mai nouă decât
/// [versiuneCurenta]. Orice problemă (rețea, răspuns neașteptat, release fără
/// APK) dă `null`, fără excepții. Doar varianta `github`, doar din zona
/// părintelui. [laEsec] e chemat când verificarea n-a putut afla nimic
/// (rețea, răspuns HTTP greșit, JSON stricat), ca să nu pară „la zi”.
Future<VersiuneNoua?> verificaActualizari(http.Client c, String versiuneCurenta, {void Function()? laEsec}) async {
  try {
    final r = await c
        .get(Uri.parse(urlUltimaVersiune), headers: {'Accept': 'application/vnd.github+json'})
        .timeout(const Duration(seconds: 15));
    if (r.statusCode != 200) {
      laEsec?.call();
      return null;
    }
    final j = jsonDecode(utf8.decode(r.bodyBytes));
    if (j is! Map) {
      laEsec?.call();
      return null;
    }
    if (j['draft'] == true || j['prerelease'] == true) return null;
    final tag = j['tag_name'];
    if (tag is! String || !RegExp(r'^v?\d+\.\d+\.\d+$').hasMatch(tag)) return null;
    final cmp = comparaSemver(tag, versiuneCurenta);
    if (cmp == null || cmp <= 0) return null;
    final versiune = tag.startsWith('v') ? tag.substring(1) : tag;
    final assets = j['assets'];
    if (assets is! List) return null;
    final nume = 'jocul-carlei-$versiune-github.apk';
    final apk = assets.whereType<Map>().where((a) => a['name'] == nume).firstOrNull;
    final url = apk?['browser_download_url'];
    if (url is! String) return null;
    return VersiuneNoua(versiune: versiune, note: j['body'] is String ? j['body'] as String : '', apk: Uri.parse(url));
  } on Object {
    laEsec?.call();
    return null;
  }
}
