import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reorderable_tabbar/reorderable_tabbar.dart';

void main() {
  testWidgets('dragging tabs reports their final indices in both directions', (
    tester,
  ) async {
    final tabs = ['A', 'B', 'C'];
    final moves = <(int, int)>[];

    await tester.pumpWidget(
      MaterialApp(
        home: DefaultTabController(
          length: tabs.length,
          child: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) => ReorderableTabBar(
                tabs: [for (final label in tabs) Tab(text: label)],
                buildDefaultDragHandles: false,
                onReorder: (from, to) {
                  moves.add((from, to));
                  setState(() => tabs.insert(to, tabs.removeAt(from)));
                },
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    Future<void> moveAto(Offset destination) async {
      final start = tester.getCenter(find.text('A'));
      await tester.timedDragFrom(
        start,
        destination - start,
        const Duration(milliseconds: 600),
      );
      await tester.pumpAndSettle();
    }

    final left = tester.getTopLeft(find.byType(ReorderableTabBar)).dx + 1;
    final right = tester.getTopRight(find.byType(ReorderableTabBar)).dx - 1;
    final y = tester.getCenter(find.text('A')).dy;

    await moveAto(Offset(right, y));
    expect(moves, [(0, 2)]);
    expect(tabs, ['B', 'C', 'A']);

    await moveAto(Offset(left, y));
    expect(moves, [(0, 2), (2, 0)]);
    expect(tabs, ['A', 'B', 'C']);
  });
}
