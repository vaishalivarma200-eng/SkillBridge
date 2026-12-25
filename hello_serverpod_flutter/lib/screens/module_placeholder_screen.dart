import 'package:flutter/material.dart';

import '../widgets/skillbridge_ui.dart';

/// Honest placeholder screen for SkillBridge backend modules whose Flutter UI
/// is scheduled in subsequent Phase 9 tasks.
///
/// Displays no fake data, dummy records, or simulated AI output.
class ModuleComingSoonScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final String endpointSummary;
  final IconData icon;

  const ModuleComingSoonScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.endpointSummary,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SkillBridgePalette.linen,
      appBar: AppBar(
        backgroundColor: SkillBridgePalette.linen,
        foregroundColor: SkillBridgePalette.forest,
        elevation: 0,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: SkillBridgePalette.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 58,
                    width: 58,
                    decoration: BoxDecoration(
                      color: SkillBridgePalette.softSage,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(icon, size: 28, color: SkillBridgePalette.sage),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: SkillBridgePalette.muted,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SkillBridgePill(
                    label: endpointSummary,
                    background: SkillBridgePalette.softSage,
                    foreground: SkillBridgePalette.forest,
                    icon: Icons.cloud_done_outlined,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
