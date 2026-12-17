import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jocul_carlei/actualizari/verificare.dart';

Map<String, Object?> release({String tag = 'v0.2.0', bool prerelease = false, List<String>? apk}) => {
  'tag_name': tag,
  'draft': false,
  'prerelease': prerelease,
  'body': 'Ce e nou',
  'html_url': 'https://github.com/CristianCasapu/jocul-carlei/releases/tag/$tag',
  'assets': [
    for (final n in apk ?? ['jocul-carlei-${tag.substring(1)}-play.apk', 'jocul-carlei-${tag.substring(1)}-github.apk'])
      {'name': n, 'browser_download_url': 'https://example.test/$n', 'size': 1234},
  ],
};

http.Client client(Object body, {int status = 200}) => MockClient((r) async {
  expect(r.url.toString(), urlUltimaVersiune);
  return http.Response(jsonEncode(body), status, headers: {'content-type': 'application/json; charset=utf-8'});
});

void main() {
  test('release mai nou → VersiuneNoua cu APK-ul variantei github', () async {
    final v = await verificaActualizari(client(release()), '0.1.0');
    expect(v, isNotNull);
    expect(v!.versiune, '0.2.0');
    expect(v.apk.toString(), 'https://example.test/jocul-carlei-0.2.0-github.apk');
    expect(v.note, 'Ce e nou');
  });

  test('aceeași versiune sau mai veche → null', () async {
    expect(await verificaActualizari(client(release(tag: 'v0.1.0')), '0.1.0'), isNull);
    expect(await verificaActualizari(client(release(tag: 'v0.0.9')), '0.1.0'), isNull);
  });

  test('prerelease, tag cu sufix sau fără APK github → null', () async {
    expect(await verificaActualizari(client(release(prerelease: true)), '0.1.0'), isNull);
    expect(await verificaActualizari(client(release(tag: 'v0.2.0-rc1')), '0.1.0'), isNull);
    expect(await verificaActualizari(client(release(apk: ['jocul-carlei-0.2.0-play.apk'])), '0.1.0'), isNull);
  });

  test('eroare de rețea, 404 sau JSON stricat → null, fără excepție', () async {
    final cad = MockClient((_) async => throw http.ClientException('fără rețea'));
    expect(await verificaActualizari(cad, '0.1.0'), isNull);
    expect(await verificaActualizari(client({'message': 'Not Found'}, status: 404), '0.1.0'), isNull);
    final stricat = MockClient((_) async => http.Response('<html>', 200));
    expect(await verificaActualizari(stricat, '0.1.0'), isNull);
  });

  test('eșecul verificării se anunță prin laEsec, „la zi” nu', () async {
    var esecuri = 0;
    final cad = MockClient((_) async => throw http.ClientException('fără rețea'));
    expect(await verificaActualizari(cad, '0.1.0', laEsec: () => esecuri++), isNull);
    expect(esecuri, 1);
    expect(await verificaActualizari(client(release(tag: 'v0.1.0')), '0.1.0', laEsec: () => esecuri++), isNull);
    expect(esecuri, 1);
  });
}
