import 'package:flutter/material.dart';

import '../client.dart';
import 'skillbridge_ui.dart';

/// Friendly modal explaining when an action requires a SkillBridge account.
///
/// Never creates fake accounts or persists guest data under another user.
Future<void> showGuestSignInSheet(
  BuildContext context, {
  required String featureName,
  String? reason,
}) {
  void transitionToAuth({required bool register}) {
    authState.exitGuestMode(startRegistration: register);
  }

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: SkillBridgePalette.linen,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetCtx) {
      final bottomInset = MediaQuery.of(sheetCtx).padding.bottom;
      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(sheetCtx).height * 0.85,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(22, 18, 22, 20 + bottomInset),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: SkillBridgePalette.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: SkillBridgePalette.softSage,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.lock_outline_rounded,
                        color: SkillBridgePalette.forest,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Sign in to use $featureName',
                        style: const TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  reason ??
                      'Guests can read Technology Updates and Public Opportunities. Personal Goals, Skills, Roadmaps, Projects, AI Explanations, and Saved Alerts require an account.',
                  style: const TextStyle(
                    fontSize: 13.2,
                    height: 1.45,
                    color: SkillBridgePalette.ink,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: SkillBridgePalette.warmPaper,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: SkillBridgePalette.border),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Guest browsing is temporary',
                        style: TextStyle(
                          fontSize: 12.2,
                          fontWeight: FontWeight.w700,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Nothing is saved in Guest Mode and nothing carries over when you create or sign into an account.',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.4,
                          color: SkillBridgePalette.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(sheetCtx).pop();
                    transitionToAuth(register: true);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SkillBridgePalette.forest,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Create free account',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () {
                    Navigator.of(sheetCtx).pop();
                    transitionToAuth(register: false);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: SkillBridgePalette.forest,
                    side: const BorderSide(color: SkillBridgePalette.border),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Sign in to existing account',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 6),
                TextButton(
                  onPressed: () => Navigator.of(sheetCtx).pop(),
                  child: const Text(
                    'Keep browsing as Guest',
                    style: TextStyle(color: SkillBridgePalette.sage),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
