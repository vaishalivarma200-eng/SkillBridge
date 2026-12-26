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

/// Segmented 1-tap switch shared across My Learning screens (Goals, Skills, Plan)
/// so learners can move smoothly without duplicating screens or routes.
class MyLearningSectionSwitch extends StatelessWidget {
  final SkillBridgeSection currentSection;

  const MyLearningSectionSwitch({
    super.key,
    required this.currentSection,
  });

  void _switchTo(BuildContext context, SkillBridgeSection target) {
    if (target == currentSection) return;
    final Widget destination = switch (target) {
      SkillBridgeSection.goals => const GoalsScreen(),
      SkillBridgeSection.skills => const SkillsScreen(),
      SkillBridgeSection.learningRoadmaps => const RoadmapsScreen(),
      _ => const GoalsScreen(),
    };
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => destination,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const tabs = <(SkillBridgeSection, String)>[
      (SkillBridgeSection.goals, 'Goals'),
      (SkillBridgeSection.skills, 'Skills'),
      (SkillBridgeSection.learningRoadmaps, 'Plan'),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: SkillBridgePalette.warmPaper,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: SkillBridgePalette.border),
        ),
        child: Row(
          children: [
            for (final tab in tabs)
              Expanded(
                child: Material(
                  color: currentSection == tab.$1
                      ? SkillBridgePalette.forest
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => _switchTo(context, tab.$1),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Center(
                        child: Text(
                          tab.$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: currentSection == tab.$1
                                ? Colors.white
                                : SkillBridgePalette.forest,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Nature-inspired navigation drawer organized around the 5 primary pillars
/// with secondary tools cleanly accessible below.
class SkillBridgeDrawer extends StatelessWidget {
  final SkillBridgeSection currentSection;

  const SkillBridgeDrawer({
    super.key,
    this.currentSection = SkillBridgeSection.dashboard,
  });

  bool _isMyLearningSelected() =>
      currentSection == SkillBridgeSection.goals ||
      currentSection == SkillBridgeSection.skills ||
      currentSection == SkillBridgeSection.learningRoadmaps;

  @override
  Widget build(BuildContext context) {
    final isGuest = authState.isGuest;
    const primaryItems = <(SkillBridgeSection, IconData, String, String, bool)>[
      (
        SkillBridgeSection.dashboard,
        Icons.route_outlined,
        'Dashboard',
        'What should I do next?',
        false,
      ),
      (
        SkillBridgeSection.technologyIntelligence,
        Icons.auto_awesome_outlined,
        'Technology Updates',
        'What is happening in tech?',
        false,
      ),
      (
        SkillBridgeSection.goals,
        Icons.school_outlined,
        'My Learning',
        'Goals, skills & learning plan',
        true,
      ),
      (
        SkillBridgeSection.projects,
        Icons.lightbulb_outline,
        'Projects',
        'Build & improve projects',
        false,
      ),
      (
        SkillBridgeSection.opportunities,
        Icons.public,
        'Opportunities',
        'Hackathons, jobs & events',
        false,
      ),
    ];

    const secondaryItems = <(SkillBridgeSection, IconData, String, String)>[
      (
        SkillBridgeSection.guidance,
        Icons.assistant_direction_outlined,
        'Suggestions For You',
        'Personalized next actions',
      ),
      (
        SkillBridgeSection.growth,
        Icons.fact_check_outlined,
        'Work & Progress',
        'Milestones & proof of work',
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
        'Profile & Preferences',
        'Interests, cadence & sign out',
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
                  const Expanded(
                    child: Column(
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
                  ),
                ],
              ),
            ),
            if (isGuest)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: SkillBridgePalette.warmPaper,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: SkillBridgePalette.border),
                  ),
                  child: const Text(
                    'Guest Mode · Temporary read-only preview (Tech Updates & Public Opportunities)',
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.35,
                      color: SkillBridgePalette.muted,
                    ),
                  ),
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
                  const Padding(
                    padding: EdgeInsets.fromLTRB(12, 4, 12, 6),
                    child: Text(
                      'START HERE · CORE',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                        color: SkillBridgePalette.muted,
                      ),
                    ),
                  ),
                  for (final item in primaryItems)
                    Builder(
                      builder: (ctx) {
                        final isSelected = item.$5
                            ? _isMyLearningSelected()
                            : currentSection == item.$1;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 2),
                          child: ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            selected: isSelected,
                            selectedTileColor: SkillBridgePalette.softSage,
                            leading: Icon(
                              item.$2,
                              color: isSelected
                                  ? SkillBridgePalette.forest
                                  : SkillBridgePalette.sage,
                            ),
                            title: Text(
                              item.$3,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: isSelected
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
                              if (!isSelected) {
                                navigateToSkillBridgeSection(context, item.$1);
                              }
                            },
                          ),
                        );
                      },
                    ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(12, 12, 12, 6),
                    child: Text(
                      'MORE TOOLS',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                        color: SkillBridgePalette.muted,
                      ),
                    ),
                  ),
                  for (final item in secondaryItems)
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
            if (isGuest) ...[
              ListTile(
                leading: const Icon(
                  Icons.person_add_outlined,
                  color: SkillBridgePalette.forest,
                ),
                title: const Text(
                  'Create free account',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: SkillBridgePalette.forest,
                  ),
                ),
                subtitle: const Text(
                  'Guest data does not carry over',
                  style: TextStyle(
                    fontSize: 11,
                    color: SkillBridgePalette.muted,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  authState.exitGuestMode(startRegistration: true);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.login_rounded,
                  color: SkillBridgePalette.sage,
                ),
                title: const Text(
                  'Sign in to existing account',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: SkillBridgePalette.forest,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  authState.exitGuestMode(startRegistration: false);
                },
              ),
            ],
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
