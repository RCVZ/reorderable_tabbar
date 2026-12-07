import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reorderable_tabbar_example/main.dart';

void main() {
  testWidgets('selects tabs and updates the controller when adding a tab', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tab 2'));
    await tester.pumpAndSettle();
    expect(find.text('2. Page'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Tab 4'));
    await tester.tap(find.text('Tab 4'));
    await tester.pumpAndSettle();
    expect(find.text('4. Page'), findsOneWidget);
  });
}
