import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/voce/alegere_voce.dart';

Map<String, String> v(String name, String locale, {bool net = false, String? gen}) =>
    {
      'name': name,
      'locale': locale,
      if (net) 'network_required': '1' else 'network_required': '0',
      'gender': ?gen,
    };

void main() {
  test('fără română → null', () {
    expect(alegeVoceFeminina([v('en-us-x-sfg-local', 'en-US')]), isNull);
    expect(alegeVoceFeminina([]), isNull);
  });

  test('preferă vocea locală celei din rețea', () {
    final r = alegeVoceFeminina([
      v('ro-ro-x-abc-network', 'ro-RO', net: true),
      v('ro-ro-x-abc-local', 'ro-RO'),
    ]);
    expect(r!['name'], 'ro-ro-x-abc-local');
  });

  test('preferă marcajul feminin vfv', () {
    final r = alegeVoceFeminina([
      v('ro-ro-x-abc-local', 'ro-RO'),
      v('ro-ro-x-vfv-local', 'ro_RO'),
    ]);
    expect(r!['name'], 'ro-ro-x-vfv-local');
  });

  test('gender female contează', () {
    final r = alegeVoceFeminina([
      v('ro-ro-x-abc-local', 'ro-RO', gen: 'male'),
      v('ro-ro-x-xyz-local', 'ro-RO', gen: 'female'),
    ]);
    expect(r!['name'], 'ro-ro-x-xyz-local');
  });

  test('locală bate feminină din rețea', () {
    final r = alegeVoceFeminina([
      v('ro-ro-x-vfv-network', 'ro-RO', net: true),
      v('ro-ro-x-abc-local', 'ro-RO'),
    ]);
    expect(r!['name'], 'ro-ro-x-abc-local');
  });

  test('altfel prima ro', () {
    expect(alegeVoceFeminina([v('en', 'en-US'), v('ro-a', 'ro-RO'), v('ro-b', 'ro-RO')])!['name'],
        'ro-a');
  });
}
