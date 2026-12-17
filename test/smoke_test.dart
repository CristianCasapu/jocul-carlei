import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/app/app.dart';

void main() {
  testWidgets('pornește', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: JoculCarleiApp()));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
