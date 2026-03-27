import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pr_1/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('full grade flow', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byKey(const Key('studentField')), '1');
    await tester.enterText(find.byKey(const Key('gradeField')), '95');

    await tester.tap(find.byKey(const Key('addButton')));
    await tester.pump();

    expect(find.textContaining('95'), findsOneWidget);
  });
}
