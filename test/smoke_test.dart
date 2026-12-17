import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/aplicatie.dart';

void main() {
  testWidgets('pornește', (tester) async {
    final app = AplicatieTest();
    await app.porneste(tester);
    expect(find.byType(MaterialApp), findsOneWidget);
    await app.inchide(tester);
  });
}
