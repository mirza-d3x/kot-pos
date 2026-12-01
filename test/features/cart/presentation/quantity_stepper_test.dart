import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/features/cart/presentation/widgets/quantity_stepper.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const tick = Duration(milliseconds: 100);
  late int quantity;

  Future<void> showStepper(WidgetTester tester, {int startAt = 1}) {
    quantity = startAt;

    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              final shown = quantity;
              return QuantityStepper(
                quantity: shown,
                onDecrease: () => setState(() => quantity = shown - 1),
                onIncrease: () => setState(() => quantity = shown + 1),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<TestGesture> hold(
    WidgetTester tester,
    IconData button, {
    required int ticks,
  }) async {
    final gesture = await tester.startGesture(
      tester.getCenter(find.byIcon(button)),
    );
    await tester.pump(kLongPressTimeout);
    for (var count = 0; count < ticks; count++) {
      await tester.pump(tick);
    }
    return gesture;
  }

  testWidgets('changes by one for each tap', (tester) async {
    await showStepper(tester, startAt: 3);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    expect(quantity, 3);
  });

  testWidgets('keeps increasing while held and stops on release', (
    tester,
  ) async {
    await showStepper(tester);

    final gesture = await hold(tester, Icons.add, ticks: 5);
    await gesture.up();
    final atRelease = quantity;
    await tester.pump(const Duration(seconds: 1));

    expect(atRelease, 7);
    expect(quantity, atRelease);
  });

  testWidgets('holding minus stops at one', (tester) async {
    await showStepper(tester, startAt: 4);

    final gesture = await hold(tester, Icons.remove, ticks: 10);
    await gesture.up();

    expect(quantity, 1);
  });

  testWidgets('holding minus at one changes nothing', (tester) async {
    await showStepper(tester);

    final gesture = await hold(tester, Icons.remove, ticks: 5);
    await gesture.up();

    expect(quantity, 1);
  });

  testWidgets('stops repeating when it leaves the screen', (tester) async {
    await showStepper(tester);
    final gesture = await hold(tester, Icons.add, ticks: 2);

    await tester.pumpWidget(const SizedBox.shrink());
    final atRemoval = quantity;
    await tester.pump(const Duration(seconds: 1));
    await gesture.up();

    expect(quantity, atRemoval);
  });
}
