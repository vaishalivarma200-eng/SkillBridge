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
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: SkillBridgePalette.linen,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetCtx) {
      final bottomInset = MediaQuery.of(sheetCtx).padding.bottom;
      return SafeArea(
        child: Padding(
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
                    'You are browsing as a Guest. Create a free account or sign in so SkillBridge can save your personal data privately and tailor suggestions to you.',
                style: const TextStyle(
                  fontSize: 13.2,
                  height: 1.45,
                  color: SkillBridgePalette.muted,
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(sheetCtx).pop();
                  authState.exitGuestMode();
                  Navigator.of(context).popUntil((route) => route.isFirst);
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
                  'Sign in or create account',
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
      );
    },
  );
}
