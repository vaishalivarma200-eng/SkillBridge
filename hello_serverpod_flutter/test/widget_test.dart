import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hello_serverpod/navigation/skillbridge_nav.dart';
import 'package:hello_serverpod/widgets/skillbridge_ui.dart';

void main() {
  testWidgets(
    'SkillBridgePill truncates long labels cleanly without overflow',
    (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 160,
              child: Row(
                children: [
                  Flexible(
                    child: SkillBridgePill(
                      label: '0 evidenced · 12 self-reported skills tracked',
                      background: SkillBridgePalette.softSage,
                      foreground: SkillBridgePalette.forest,
                      icon: Icons.verified_outlined,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(
        find.text('0 evidenced · 12 self-reported skills tracked'),
        findsOneWidget,
      );
    },
  );

  testWidgets('MyLearningSectionSwitch fits narrow 320px viewport cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                MyLearningSectionSwitch(
                  currentSection: SkillBridgeSection.goals,
                ),
                Expanded(
                  child: SkillBridgeEmptyState(
                    icon: Icons.flag_outlined,
                    title: 'No learning goals yet',
                    description: 'Add your first learning goal to begin.',
                    actionLabel: 'Add goal',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Goals'), findsOneWidget);
    expect(find.text('Skills'), findsOneWidget);
    expect(find.text('Plan'), findsOneWidget);
    expect(find.text('No learning goals yet'), findsOneWidget);
  });
}
