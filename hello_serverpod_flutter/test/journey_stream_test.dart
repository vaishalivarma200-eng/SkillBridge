import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_serverpod/horizontal_stream.dart';

void main() {
  testWidgets(
    'JourneyNodeCard fires onTap via tap and keyboard Enter without overflow',
    (tester) async {
      var taps = 0;
      const stage = JourneyStage(
        title: 'Discover',
        subtitle: 'Spot what is changing in tech',
        detail: 'Read plain-English updates from official engineering sources.',
        action: 'Open Tech Updates',
        icon: Icons.explore_outlined,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: JourneyNodeCard(
                stage: stage,
                index: 0,
                selected: false,
                onTap: () => taps++,
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('Discover'), findsOneWidget);

      await tester.tap(find.byType(JourneyNodeCard));
      await tester.pumpAndSettle();
      expect(taps, equals(1));

      // Verify keyboard activation works cleanly on Web/desktop.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(taps, greaterThanOrEqualTo(2));
    },
  );
}
