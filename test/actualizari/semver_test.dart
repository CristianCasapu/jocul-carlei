import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/actualizari/semver.dart';

void main() {
  test('ordinea versiunilor 0.1.0 < 0.1.1 < 0.2.0 < 1.0.0', () {
    expect(comparaSemver('0.1.0', '0.1.1'), lessThan(0));
    expect(comparaSemver('0.1.1', '0.2.0'), lessThan(0));
    expect(comparaSemver('0.2.0', '1.0.0'), lessThan(0));
    expect(comparaSemver('v1.0.0', '1.0.0'), 0);
    expect(comparaSemver('0.10.0', '0.9.9'), greaterThan(0));
  });

  test('sufixul face versiunea mai mică; formele greșite dau null', () {
    expect(comparaSemver('0.1.1-test', '0.1.1'), lessThan(0));
    expect(comparaSemver('0.1', '0.1.0'), isNull);
    expect(comparaSemver('abc', '0.1.0'), isNull);
  });
}
