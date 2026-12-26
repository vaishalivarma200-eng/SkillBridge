import 'package:flutter/material.dart';

import '../client.dart';
import '../core/notification_stream_manager.dart';
import '../screens/goals_screen.dart';
import '../screens/growth_screen.dart';
import '../screens/guidance_screen.dart';
import '../screens/learn_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/opportunities_screen.dart';
import '../screens/practice_screen.dart';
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
  learn,
  practice,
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
      section != SkillBridgeSection.opportunities &&
      section != SkillBridgeSection.learn &&
      section != SkillBridgeSection.practice) {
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
    SkillBridgeSection.learn => LearnScreen(isGuest: isGuest),
    SkillBridgeSection.practice => PracticeScreen(isGuest: isGuest),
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
      SkillBridgeSection.learn => LearnScreen(isGuest: authState.isGuest),
      SkillBridgeSection.goals => const GoalsScreen(),
      SkillBridgeSection.skills => const SkillsScreen(),
      SkillBridgeSection.learningRoadmaps => const RoadmapsScreen(),
      _ => LearnScreen(isGuest: authState.isGuest),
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
      (SkillBridgeSection.learn, 'Learn'),
      (SkillBridgeSection.goals, 'Goals'),
      (SkillBridgeSection.skills, 'Skills'),
      (SkillBridgeSection.learningRoadmaps, 'Plan'),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: SkillBridgePalette.linen,
        border: Border(
          bottom: BorderSide(color: SkillBridgePalette.rule),
        ),
      ),
      child: Row(
        children: [
          for (final tab in tabs)
            Expanded(
              child: InkWell(
                onTap: () => _switchTo(context, tab.$1),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: currentSection == tab.$1
                            ? SkillBridgePalette.forest
                            : Colors.transparent,
                        width: 2.5,
                      ),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      tab.$2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: SkillBridgeType.label(
                        size: 12.8,
                        weight: currentSection == tab.$1
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: currentSection == tab.$1
                            ? SkillBridgePalette.forest
                            : SkillBridgePalette.muted,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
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
      currentSection == SkillBridgeSection.learn ||
      currentSection == SkillBridgeSection.goals ||
      currentSection == SkillBridgeSection.skills ||
      currentSection == SkillBridgeSection.learningRoadmaps;

  @override
  Widget build(BuildContext context) {
    final isGuest = authState.isGuest;
    const primaryItems = <(SkillBridgeSection, IconData, String, String, bool)>[
      (
        SkillBridgeSection.dashboard,
        Icons.home_outlined,
        'Dashboard',
        'Overview & next step',
        false,
      ),
      (
        SkillBridgeSection.technologyIntelligence,
        Icons.explore_outlined,
        'Discover · Tech Updates',
        'What is changing in tech',
        false,
      ),
      (
        SkillBridgeSection.learn,
        Icons.school_outlined,
        'Learn',
        'Guided paths, goals & roadmap',
        true,
      ),
      (
        SkillBridgeSection.practice,
        Icons.psychology_outlined,
        'Practice',
        'Hands-on beginner exercises',
        false,
      ),
      (
        SkillBridgeSection.projects,
        Icons.rocket_launch_outlined,
        'Build · Projects',
        'Turn ideas into real work',
        false,
      ),
      (
        SkillBridgeSection.growth,
        Icons.fact_check_outlined,
        'Grow · Progress',
        'Milestones & saved evidence',
        false,
      ),
    ];

    const secondaryItems = <(SkillBridgeSection, IconData, String, String)>[
      (
        SkillBridgeSection.guidance,
        Icons.assistant_direction_outlined,
        'Guidance',
        'Next-step answers & AI ideas',
      ),
      (
        SkillBridgeSection.opportunities,
        Icons.public,
        'Opportunities',
        'Hackathons, internships & events',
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
        'Profile & Tech Interests',
        'Domains, skills & preferences',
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
