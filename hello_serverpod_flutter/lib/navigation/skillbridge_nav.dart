import 'package:flutter/material.dart';

import '../client.dart';
import '../core/notification_stream_manager.dart';
import '../screens/goals_screen.dart';
import '../screens/growth_screen.dart';
import '../screens/guidance_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/opportunities_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/projects_screen.dart';
import '../screens/roadmaps_screen.dart';
import '../screens/skills_screen.dart';
import '../screens/technology_screen.dart';
import '../widgets/guest_sign_in_sheet.dart';
import '../widgets/skillbridge_intro_sheet.dart';
import '../widgets/skillbridge_ui.dart';

/// All primary SkillBridge sections accessible from navigation.
enum SkillBridgeSection {
  dashboard,
  goals,
  skills,
  guidance,
  technologyIntelligence,
  learningRoadmaps,
  projects,
  growth,
  opportunities,
  notifications,
  profile,
}

/// Opens the screen mapped to [section].
void navigateToSkillBridgeSection(
  BuildContext context,
  SkillBridgeSection section, {
  NotificationStreamManager? notificationStreamManager,
}) {
  if (section == SkillBridgeSection.dashboard) {
    Navigator.of(context).popUntil((route) => route.isFirst);
    return;
  }

  final isGuest = authState.isGuest;
  if (isGuest &&
      section != SkillBridgeSection.technologyIntelligence &&
      section != SkillBridgeSection.opportunities) {
    final featureName = switch (section) {
      SkillBridgeSection.goals => 'Your Goals',
      SkillBridgeSection.skills => 'Your Skills',
      SkillBridgeSection.guidance => 'Suggestions For You',
      SkillBridgeSection.learningRoadmaps => 'Your Learning Plan',
      SkillBridgeSection.projects => 'Your Projects',
      SkillBridgeSection.growth => 'Your Work & Progress',
      SkillBridgeSection.notifications => 'Updates & Alerts',
      SkillBridgeSection.profile => 'Profile',
      _ => 'this feature',
    };
    showGuestSignInSheet(context, featureName: featureName);
    return;
  }

  final Widget destination = switch (section) {
    SkillBridgeSection.dashboard => const SizedBox.shrink(),
    SkillBridgeSection.goals => const GoalsScreen(),
    SkillBridgeSection.skills => const SkillsScreen(),
    SkillBridgeSection.guidance => const GuidanceScreen(),
    SkillBridgeSection.technologyIntelligence => TechnologyScreen(
      isGuest: isGuest,
    ),
    SkillBridgeSection.learningRoadmaps => const RoadmapsScreen(),
    SkillBridgeSection.projects => const ProjectsScreen(),
    SkillBridgeSection.growth => const GrowthScreen(),
    SkillBridgeSection.opportunities => OpportunitiesScreen(isGuest: isGuest),
    SkillBridgeSection.notifications => NotificationsScreen(
      streamManager: notificationStreamManager,
    ),
    SkillBridgeSection.profile => const ProfileScreen(isOnboarding: false),
  };

  Navigator.of(context).push(MaterialPageRoute(builder: (_) => destination));
}

/// Nature-inspired navigation drawer exposing all 10 SkillBridge sections.
class SkillBridgeDrawer extends StatelessWidget {
  final SkillBridgeSection currentSection;

  const SkillBridgeDrawer({
    super.key,
    this.currentSection = SkillBridgeSection.dashboard,
  });

  @override
  Widget build(BuildContext context) {
    final items = const <(SkillBridgeSection, IconData, String, String)>[
      (
        SkillBridgeSection.dashboard,
        Icons.route_outlined,
        'Home',
        'Your overview & journey',
      ),
      (
        SkillBridgeSection.goals,
        Icons.flag_outlined,
        'Your Goals',
        'What you want to achieve',
      ),
      (
        SkillBridgeSection.skills,
        Icons.psychology_outlined,
        'Your Skills',
        'What you know & are building',
      ),
      (
        SkillBridgeSection.guidance,
        Icons.assistant_direction_outlined,
        'Suggestions For You',
        'Personalized next actions',
      ),
      (
        SkillBridgeSection.technologyIntelligence,
        Icons.auto_awesome_outlined,
        'Latest Tech Updates',
        "What's changing in tech",
      ),
      (
        SkillBridgeSection.learningRoadmaps,
        Icons.school_outlined,
        'Your Learning Plan',
        'Step-by-step learning plans',
      ),
      (
        SkillBridgeSection.projects,
        Icons.lightbulb_outline,
        'Your Projects',
        "Ideas & work you're building",
      ),
      (
        SkillBridgeSection.growth,
        Icons.fact_check_outlined,
        'Your Work & Progress',
        'Milestones & proof of work',
      ),
      (
        SkillBridgeSection.opportunities,
        Icons.public,
        'Opportunities for You',
        'Hackathons, jobs & events',
      ),
      (
        SkillBridgeSection.notifications,
        Icons.notifications_outlined,
        'Updates & Alerts',
        'Reminders & summaries',
      ),
      (
        SkillBridgeSection.profile,
        Icons.person_outline,
        'Profile',
        'Your interests & preferences',
      ),
    ];

    return Drawer(
      backgroundColor: SkillBridgePalette.linen,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
              child: Row(
                children: [
                  Container(
                    height: 38,
                    width: 38,
                    decoration: BoxDecoration(
                      color: SkillBridgePalette.forest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.eco, color: Color(0xFFE8E8D8)),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SkillBridge',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                      Text(
                        'LIVING LEARNING ECOSYSTEM',
                        style: TextStyle(
                          fontSize: 8.5,
                          letterSpacing: 1.1,
                          color: SkillBridgePalette.muted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(color: SkillBridgePalette.border, height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 10,
                ),
                children: [
                  for (final item in items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        selected: currentSection == item.$1,
                        selectedTileColor: SkillBridgePalette.softSage,
                        leading: Icon(
                          item.$2,
                          color: currentSection == item.$1
                              ? SkillBridgePalette.forest
                              : SkillBridgePalette.sage,
                        ),
                        title: Text(
                          item.$3,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: currentSection == item.$1
                                ? FontWeight.w800
                                : FontWeight.w600,
                            color: SkillBridgePalette.ink,
                          ),
                        ),
                        subtitle: Text(
                          item.$4,
                          style: const TextStyle(
                            fontSize: 11,
                            color: SkillBridgePalette.muted,
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).pop();
                          if (item.$1 != currentSection) {
                            navigateToSkillBridgeSection(context, item.$1);
                          }
                        },
                      ),
                    ),
                ],
              ),
            ),
            const Divider(color: SkillBridgePalette.border, height: 1),
            if (authState.isGuest)
              ListTile(
                leading: const Icon(
                  Icons.login_rounded,
                  color: SkillBridgePalette.forest,
                ),
                title: const Text(
                  'Sign in / Create account',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: SkillBridgePalette.forest,
                  ),
                ),
                subtitle: const Text(
                  'Save goals, plans & personal progress',
                  style: TextStyle(
                    fontSize: 11,
                    color: SkillBridgePalette.muted,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  authState.exitGuestMode();
                },
              ),
            ListTile(
              leading: const Icon(
                Icons.help_outline_rounded,
                color: SkillBridgePalette.sage,
              ),
              title: const Text(
                'Take a quick tour',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: SkillBridgePalette.forest,
                ),
              ),
              subtitle: const Text(
                'See how SkillBridge works in 4 steps',
                style: TextStyle(
                  fontSize: 11,
                  color: SkillBridgePalette.muted,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                showSkillBridgeIntroSheet(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
