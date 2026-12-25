import 'package:flutter/material.dart';

import '../widgets/skillbridge_ui.dart';

/// Serene, beginner-friendly 4-step guided introduction to SkillBridge.
///
/// Always skippable and safe to revisit from the Dashboard or Drawer.
Future<void> showSkillBridgeIntroSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: SkillBridgePalette.linen,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) => const _SkillBridgeIntroSheet(),
  );
}

class _SkillBridgeIntroSheet extends StatefulWidget {
  const _SkillBridgeIntroSheet();

  @override
  State<_SkillBridgeIntroSheet> createState() => _SkillBridgeIntroSheetState();
}

class _SkillBridgeIntroSheetState extends State<_SkillBridgeIntroSheet> {
  final _pageController = PageController();
  int _index = 0;

  static const _slides =
      <
        ({
          IconData icon,
          String stepLabel,
          String title,
          String body,
          String example,
        })
      >[
        (
          icon: Icons.eco_outlined,
          stepLabel: 'Welcome · 1 of 4',
          title: 'A calm guide for learning technology',
          body:
              'SkillBridge helps you keep up with what is changing in technology, choose skills worth exploring, and grow at your own pace — without needing any technical background to start.',
          example:
              'No scores, no rankings, and no pressure. You are always in charge of what you learn next.',
        ),
        (
          icon: Icons.auto_awesome_outlined,
          stepLabel: 'What you can do · 2 of 4',
          title: 'Everything you need in four simple spaces',
          body:
              'Read plain-English Latest Tech Updates, follow a step-by-step Learning Plan, shape your own Projects & Work, and browse Opportunities for You like hackathons, internships, and events.',
          example:
              'Start with one topic that sounds interesting — you do not need to learn everything at once.',
        ),
        (
          icon: Icons.assistant_direction_outlined,
          stepLabel: 'How suggestions work · 3 of 4',
          title: 'Suggestions are helpful ideas, never commands',
          body:
              'Whenever you see an AI badge, it means SkillBridge generated an optional idea based on what you wrote and real articles it fetched. You can accept, skip, edit, or ignore any suggestion.',
          example:
              'Example: AI may explain a tech article in simple words or suggest a first mini-project step.',
        ),
        (
          icon: Icons.flag_outlined,
          stepLabel: 'Start small · 4 of 4',
          title: 'Your first simple step',
          body:
              'Set one short goal (like "Try building a small app"), or open Latest Tech Updates to see what is new. SkillBridge saves your progress privately and suggests what to try next.',
          example:
              'You can reopen this quick tour anytime from the Home screen or menu.',
        ),
      ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _next() {
    if (_index >= _slides.length - 1) {
      Navigator.of(context).pop();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final bottomInset = media.padding.bottom;
    final pageHeight = (media.size.height * 0.42).clamp(240.0, 320.0);
    final isLast = _index == _slides.length - 1;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 12, 20, 18 + bottomInset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 40,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: SkillBridgePalette.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          color: SkillBridgePalette.muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: pageHeight,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (value) => setState(() => _index = value),
                itemBuilder: (context, i) {
                  final slide = _slides[i];
                  return Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: SkillBridgePalette.softSage,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              slide.icon,
                              color: SkillBridgePalette.forest,
                              size: 25,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            slide.stepLabel.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: SkillBridgePalette.sage,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            slide.title,
                            style: const TextStyle(
                              fontSize: 20,
                              height: 1.2,
                              fontWeight: FontWeight.w800,
                              color: SkillBridgePalette.forest,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            slide.body,
                            style: const TextStyle(
                              fontSize: 13.5,
                              height: 1.48,
                              color: SkillBridgePalette.ink,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(11),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: SkillBridgePalette.border,
                              ),
                            ),
                            child: Text(
                              slide.example,
                              style: const TextStyle(
                                fontSize: 12,
                                height: 1.4,
                                color: SkillBridgePalette.muted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (int i = 0; i < _slides.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.only(right: 6),
                    width: i == _index ? 22 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: i == _index
                          ? SkillBridgePalette.forest
                          : SkillBridgePalette.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                const Spacer(),
                if (_index > 0)
                  TextButton(
                    onPressed: () => _pageController.previousPage(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOutCubic,
                    ),
                    child: const Text('Back'),
                  ),
                const SizedBox(width: 6),
                ElevatedButton(
                  onPressed: _next,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SkillBridgePalette.forest,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    isLast ? 'Start exploring' : 'Next',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
