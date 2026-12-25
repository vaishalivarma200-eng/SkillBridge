import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import 'client.dart';
import 'core/api_error.dart';
import 'core/notification_stream_manager.dart';
import 'navigation/skillbridge_nav.dart';
import 'repositories/dashboard_repository.dart';
import 'repositories/guidance_repository.dart';
import 'repositories/notification_repository.dart';
import 'screens/profile_screen.dart';
import 'widgets/guest_sign_in_sheet.dart';
import 'widgets/skillbridge_intro_sheet.dart';

class SkillBridgeStreamPage extends StatelessWidget {
  final bool isGuest;

  const SkillBridgeStreamPage({super.key, this.isGuest = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F1E8),
      drawer: const SkillBridgeDrawer(
        currentSection: SkillBridgeSection.dashboard,
      ),
      body: SafeArea(
        child: SkillBridgeHome(isGuest: isGuest),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFFFAF9F5),
        indicatorColor: const Color(0xFFEAF0E8),
        selectedIndex: 0,
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              return;
            case 1:
              navigateToSkillBridgeSection(context, SkillBridgeSection.goals);
            case 2:
              navigateToSkillBridgeSection(context, SkillBridgeSection.skills);
            case 3:
              navigateToSkillBridgeSection(context, SkillBridgeSection.profile);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.route_outlined),
            selectedIcon: Icon(Icons.route, color: Color(0xFF244B3A)),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.flag_outlined),
            selectedIcon: Icon(Icons.flag, color: Color(0xFF244B3A)),
            label: 'Goals',
          ),
          NavigationDestination(
            icon: Icon(Icons.psychology_outlined),
            selectedIcon: Icon(Icons.psychology, color: Color(0xFF244B3A)),
            label: 'Skills',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: Color(0xFF244B3A)),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class SkillBridgeHome extends StatefulWidget {
  final bool isGuest;

  const SkillBridgeHome({super.key, this.isGuest = false});

  @override
  State<SkillBridgeHome> createState() => _SkillBridgeHomeState();
}

class _SkillBridgeHomeState extends State<SkillBridgeHome> {
  int selectedStage = 0;

  late final DashboardRepository _dashboardRepository;
  late final GuidanceRepository _guidanceRepository;
  late final NotificationStreamManager _notificationStreamManager;

  DashboardSnapshot? _snapshot;
  GuidanceRecommendation? _topRecommendation;
  bool _loadingContext = true;
  bool _refreshingAi = false;
  bool _contextUnavailable = false;
  bool _autoIntroChecked = false;
  String? _aiMessage;
  String? _aiError;

  @override
  void initState() {
    super.initState();
    _dashboardRepository = DashboardRepository(client: client);
    _guidanceRepository = GuidanceRepository(client: client);
    _notificationStreamManager = NotificationStreamManager(
      repository: NotificationRepository(client: client),
    );
    if (widget.isGuest) {
      _loadingContext = false;
      _autoIntroChecked = true;
    } else {
      _notificationStreamManager.start();
      _loadLiveContext();
    }
  }

  @override
  void dispose() {
    _notificationStreamManager.dispose();
    super.dispose();
  }

  Future<void> _loadLiveContext() async {
    if (widget.isGuest) return;
    setState(() {
      _loadingContext = true;
      _contextUnavailable = false;
    });
    try {
      final results = await Future.wait([
        _dashboardRepository.getSnapshot(),
        _guidanceRepository.getRecommendations(),
      ]);
      if (!mounted) return;
      final snapshot = results[0] as DashboardSnapshot;
      final recs = results[1] as List<GuidanceRecommendation>;

      final activeRecs =
          recs
              .where(
                (r) =>
                    r.status == RecommendationStatus.accepted ||
                    r.status == RecommendationStatus.suggested,
              )
              .toList()
            ..sort(
              (a, b) => _priorityRank(
                b.priority,
              ).compareTo(_priorityRank(a.priority)),
            );

      setState(() {
        _snapshot = snapshot;
        _topRecommendation = activeRecs.isNotEmpty ? activeRecs.first : null;
        _loadingContext = false;
      });
      if (!_autoIntroChecked &&
          snapshot.context.goals.isEmpty &&
          snapshot.context.skills.isEmpty) {
        _autoIntroChecked = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) showSkillBridgeIntroSheet(context);
        });
      } else {
        _autoIntroChecked = true;
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _contextUnavailable = true;
        _loadingContext = false;
      });
    }
  }

  Future<void> _refreshAiInsights() async {
    if (widget.isGuest) {
      await showGuestSignInSheet(
        context,
        featureName: 'personalized AI insights',
      );
      return;
    }
    if (_refreshingAi) return;
    setState(() {
      _refreshingAi = true;
      _aiError = null;
      _aiMessage = 'Refreshing personalized Gemini insights…';
    });
    try {
      await _dashboardRepository.refreshAiInsights();
      if (!mounted) return;
      setState(() => _aiMessage = 'Gemini insights updated.');
      await _loadLiveContext();
    } on ApiError catch (e) {
      if (!mounted) return;
      setState(() {
        _aiMessage = null;
        _aiError = e.message;
      });
    } finally {
      if (mounted) setState(() => _refreshingAi = false);
    }
  }

  int _priorityRank(RecommendationPriority priority) => switch (priority) {
    RecommendationPriority.important => 3,
    RecommendationPriority.normal => 2,
    RecommendationPriority.low => 1,
  };

  final List<JourneyStage> stages = const [
    JourneyStage(
      title: 'Explore',
      subtitle: 'Discover emerging technologies',
      detail: 'Explore AI, software, cybersecurity and new technology trends.',
      action: 'Explore technology discoveries',
      icon: Icons.explore_outlined,
    ),
    JourneyStage(
      title: 'Learn',
      subtitle: 'Understand new concepts',
      detail:
          'Find useful tutorials, documentation and structured learning paths.',
      action: 'Find learning resources',
      icon: Icons.menu_book_outlined,
    ),
    JourneyStage(
      title: 'Practice',
      subtitle: 'Apply what you learn',
      detail: 'Strengthen your understanding through practical exercises.',
      action: 'Discover practical activities',
      icon: Icons.psychology_outlined,
    ),
    JourneyStage(
      title: 'Build',
      subtitle: 'Create real projects',
      detail:
          'Turn your ideas into projects with suitable technologies and tools.',
      action: 'Explore project ideas',
      icon: Icons.rocket_launch_outlined,
    ),
    JourneyStage(
      title: 'Validate',
      subtitle: 'Improve your work',
      detail: 'Review your project, identify gaps and discover improvements.',
      action: 'Review your project',
      icon: Icons.fact_check_outlined,
    ),
    JourneyStage(
      title: 'Connect',
      subtitle: 'Discover opportunities',
      detail:
          'Find hackathons, internships, communities and open-source projects.',
      action: 'Explore opportunities',
      icon: Icons.groups_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final selected = stages[selectedStage];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),

            if (widget.isGuest) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF0E8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFD5DFCF)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.explore_outlined,
                      size: 16,
                      color: Color(0xFF244B3A),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Browsing as Guest — sign in anytime to save goals and plans.',
                        style: TextStyle(
                          fontSize: 11.8,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF244B3A),
                        ),
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                      ),
                      onPressed: () => authState.exitGuestMode(),
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF244B3A),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 22),

            const Text(
              'Your growth,',
              style: TextStyle(
                fontSize: 30,
                height: 1.08,
                fontWeight: FontWeight.w800,
                color: Color(0xFF244B3A),
              ),
            ),

            const Text(
              'in motion.',
              style: TextStyle(
                fontSize: 30,
                height: 1.08,
                fontWeight: FontWeight.w800,
                color: Color(0xFF9B855B),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Stay up to date with tech, pick what to learn, and grow at your own pace.',
              style: TextStyle(
                fontSize: 13.5,
                height: 1.45,
                color: Color(0xFF65665D),
              ),
            ),

            const SizedBox(height: 14),

            _buildFirstTimeIntroCard(context),

            const SizedBox(height: 22),

            const Row(
              children: [
                Icon(
                  Icons.route_outlined,
                  size: 19,
                  color: Color(0xFF456B55),
                ),
                SizedBox(width: 9),
                Text(
                  'YOUR GROWTH JOURNEY',
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF315641),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Container(
              height: 380,
              decoration: BoxDecoration(
                color: const Color(0xFF203D30),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF203D30).withValues(alpha: 0.16),
                    blurRadius: 20,
                    offset: const Offset(0, 9),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: NatureBackgroundPainter(),
                      ),
                    ),

                    const Positioned(
                      left: 20,
                      top: 20,
                      child: Row(
                        children: [
                          Icon(
                            Icons.eco_outlined,
                            size: 17,
                            color: Color(0xFFC6D8B8),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'YOUR LEARNING PATH',
                            style: TextStyle(
                              color: Color(0xFFE5EAD9),
                              fontWeight: FontWeight.w800,
                              fontSize: 11,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned.fill(
                      top: 55,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SizedBox(
                          width: stages.length * 160.0,
                          height: 310,
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: CustomPaint(
                                  painter: JourneyPainter(),
                                ),
                              ),

                              for (int i = 0; i < stages.length; i++)
                                Positioned(
                                  left: i * 160.0 + 8,
                                  top: i.isEven ? 12 : 188,
                                  child: JourneyNodeCard(
                                    stage: stages[i],
                                    index: i,
                                    selected: selectedStage == i,
                                    onTap: () {
                                      setState(() {
                                        selectedStage = i;
                                      });
                                    },
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      left: 18,
                      right: 18,
                      bottom: 16,
                      child: Row(
                        children: [
                          const Text(
                            'START',
                            style: TextStyle(
                              color: Color(0xFFC6D8B8),
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            selected.title.toUpperCase(),
                            style: const TextStyle(
                              color: Color(0xFFF0D69A),
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                            ),
                          ),
                          const Spacer(),
                          const Text(
                            'YOUR DESTINATION',
                            style: TextStyle(
                              color: Color(0xFFC6D8B8),
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Your next step',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: Color(0xFF244B3A),
              ),
            ),

            const SizedBox(height: 12),

            _buildLiveGuidanceCard(),

            const SizedBox(height: 12),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: Container(
                key: ValueKey(selectedStage),
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(19),
                  border: Border.all(
                    color: const Color(0xFFE5E0D4),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 43,
                          width: 43,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE9EFE7),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            selected.icon,
                            color: const Color(0xFF42694F),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selected.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF294B39),
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                selected.subtitle,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF858478),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Text(
                      selected.detail,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: Color(0xFF65665D),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Material(
                      color: const Color(0xFFEAF0E8),
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => navigateToSkillBridgeSection(
                          context,
                          _stageDestination(selectedStage),
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 13,
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.auto_awesome,
                                color: Color(0xFF42694F),
                                size: 17,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  selected.action,
                                  style: const TextStyle(
                                    color: Color(0xFF315641),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios,
                                color: Color(0xFF42694F),
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            _buildDashboardIntelligenceSection(),

            const SizedBox(height: 25),

            const Text(
              'Keep exploring',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: Color(0xFF244B3A),
              ),
            ),

            const SizedBox(height: 12),

            _exploreTile(
              Icons.auto_awesome,
              'Latest Tech Updates',
              "See what's new and changing in technology.",
              () => navigateToSkillBridgeSection(
                context,
                SkillBridgeSection.technologyIntelligence,
              ),
            ),

            _exploreTile(
              Icons.school_outlined,
              'Your Learning Plan',
              'Follow clear step-by-step plans for your goals.',
              () => navigateToSkillBridgeSection(
                context,
                SkillBridgeSection.learningRoadmaps,
              ),
            ),

            _exploreTile(
              Icons.lightbulb_outline,
              'Your Projects',
              'Turn ideas into real projects you can share.',
              () => navigateToSkillBridgeSection(
                context,
                SkillBridgeSection.projects,
              ),
            ),

            _exploreTile(
              Icons.public,
              'Opportunities for You',
              'Find hackathons, internships, and events.',
              () => navigateToSkillBridgeSection(
                context,
                SkillBridgeSection.opportunities,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFirstTimeIntroCard(BuildContext context) {
    Widget miniTile(
      IconData icon,
      String title,
      String hint,
      VoidCallback onTap,
    ) {
      return Expanded(
        child: Material(
          color: const Color(0xFFF6F4EE),
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
              child: Row(
                children: [
                  Icon(icon, size: 17, color: const Color(0xFF244B3A)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF244B3A),
                          ),
                        ),
                        Text(
                          hint,
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: Color(0xFF6F7166),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E0D4)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF203D30).withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              miniTile(
                Icons.auto_awesome_outlined,
                'Tech Updates',
                "What's new",
                () => navigateToSkillBridgeSection(
                  context,
                  SkillBridgeSection.technologyIntelligence,
                ),
              ),
              const SizedBox(width: 8),
              miniTile(
                Icons.route_outlined,
                'Learning Plan',
                'Step by step',
                () => navigateToSkillBridgeSection(
                  context,
                  SkillBridgeSection.learningRoadmaps,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              miniTile(
                Icons.build_outlined,
                'Projects',
                'Build & track',
                () => navigateToSkillBridgeSection(
                  context,
                  SkillBridgeSection.projects,
                ),
              ),
              const SizedBox(width: 8),
              miniTile(
                Icons.public,
                'Opportunities',
                'Events & jobs',
                () => navigateToSkillBridgeSection(
                  context,
                  SkillBridgeSection.opportunities,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => navigateToSkillBridgeSection(
                    context,
                    SkillBridgeSection.technologyIntelligence,
                  ),
                  icon: const Icon(Icons.trending_up_rounded, size: 16),
                  label: const Text(
                    'Explore Tech Updates',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF244B3A),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: () => showSkillBridgeIntroSheet(context),
                icon: const Icon(Icons.help_outline_rounded, size: 16),
                label: const Text(
                  'Tour',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF244B3A),
                  side: const BorderSide(color: Color(0xFFD5DFCF)),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLiveGuidanceCard() {
    final rec = _topRecommendation;
    final ctx = _snapshot?.context;
    final firstGoal = ctx != null && ctx.goals.isNotEmpty
        ? ctx.goals.first
        : null;
    final firstRoadmap = ctx != null && ctx.activeRoadmaps.isNotEmpty
        ? ctx.activeRoadmaps.first
        : null;
    final milestonesCount = ctx?.activeMilestones.length ?? 0;
    final oppsCount = ctx?.upcomingOpportunities.length ?? 0;
    final hasContext =
        firstGoal != null ||
        firstRoadmap != null ||
        milestonesCount > 0 ||
        oppsCount > 0;
    final isGemini = rec?.dedupKey.contains('|gemini:') ?? false;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0E8),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD5DFCF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.assistant_direction_outlined,
                color: Color(0xFF244B3A),
                size: 18,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'YOUR NEXT STEP',
                  style: TextStyle(
                    fontSize: 10.5,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF315641),
                  ),
                ),
              ),
              if (rec != null)
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: _smallBadge(
                    isGemini ? 'Gemini AI' : 'Rule-based',
                    isGemini
                        ? const Color(0xFFD5E4DA)
                        : const Color(0xFFE7E4DA),
                    const Color(0xFF244B3A),
                  ),
                ),
              TextButton(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                onPressed: () {
                  navigateToSkillBridgeSection(
                    context,
                    SkillBridgeSection.guidance,
                  );
                },
                child: const Text(
                  'Open',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF244B3A),
                  ),
                ),
              ),
            ],
          ),
          if (_loadingContext)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: Text(
                'Loading your current guidance…',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF5D6B4A)),
              ),
            )
          else if (_contextUnavailable)
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Unable to reach backend for live guidance right now.',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFF65665D)),
                  ),
                ),
                IconButton(
                  tooltip: 'Retry',
                  visualDensity: VisualDensity.compact,
                  onPressed: _loadLiveContext,
                  icon: const Icon(Icons.refresh, size: 18),
                ),
              ],
            )
          else if (rec != null) ...[
            Text(
              rec.title,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF244B3A),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              rec.suggestedAction,
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.4,
                color: Color(0xFF42694F),
              ),
            ),
          ] else
            const Text(
              'No active recommendations yet. Open Guidance to generate rule-based or Gemini suggestions from your profile and goals.',
              style: TextStyle(
                fontSize: 12.5,
                height: 1.4,
                color: Color(0xFF5D6B4A),
              ),
            ),
          if (!_loadingContext && !_contextUnavailable && hasContext) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                if (firstGoal != null)
                  _contextChip(Icons.flag_outlined, firstGoal.title),
                if (firstRoadmap != null)
                  _contextChip(Icons.school_outlined, firstRoadmap.title),
                if (milestonesCount > 0)
                  _contextChip(
                    Icons.fact_check_outlined,
                    '$milestonesCount active milestone(s)',
                  ),
                if (oppsCount > 0)
                  _contextChip(
                    Icons.public,
                    '$oppsCount upcoming opportunit${oppsCount == 1 ? "y" : "ies"}',
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDashboardIntelligenceSection() {
    if (widget.isGuest) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE5E0D4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Want personalized suggestions?',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF244B3A),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'As a Guest you can freely explore Latest Tech Updates and public Opportunities. Create a free account to save goals, track progress, and unlock personalized learning plans.',
              style: TextStyle(
                fontSize: 12.8,
                height: 1.45,
                color: Color(0xFF65665D),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => authState.exitGuestMode(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF244B3A),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Sign in or create account',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      );
    }

    final snapshot = _snapshot;
    final ctx = snapshot?.context;
    final insight = snapshot?.latestInsight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Your Growth Overview',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF244B3A),
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: _refreshingAi ? null : _refreshAiInsights,
              icon: _refreshingAi
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.auto_awesome, size: 15),
              label: Text(
                _refreshingAi ? 'Updating…' : 'Update insights',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF244B3A),
                side: const BorderSide(color: Color(0xFFC6D2BF)),
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          insight != null
              ? 'Updated ${_fmtShortDateTime(insight.createdAt)} · Provenance: ${insight.provenance}'
              : snapshot == null
              ? 'Live context synced from your SkillBridge database.'
              : snapshot.aiConfigured
              ? 'Tap Update insights to synthesize personalized insights with ${snapshot.aiModel}.'
              : 'Gemini AI not configured on server · Live database facts shown below.',
          style: const TextStyle(fontSize: 11.5, color: Color(0xFF77766C)),
        ),
        if (_aiMessage != null) ...[
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF0E8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _aiMessage!,
              style: const TextStyle(fontSize: 12, color: Color(0xFF244B3A)),
            ),
          ),
        ],
        if (_aiError != null) ...[
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFFF6E6E4),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _aiError!,
              style: const TextStyle(fontSize: 12, color: Color(0xFF8C362D)),
            ),
          ),
        ],
        const SizedBox(height: 12),
        if (ctx == null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE5E0D4)),
            ),
            child: Text(
              _loadingContext
                  ? 'Gathering your live growth context…'
                  : 'Dashboard context unavailable right now.',
              style: const TextStyle(fontSize: 12.5, color: Color(0xFF77766C)),
            ),
          )
        else ...[
          _insightCard(
            icon: Icons.compass_calibration_outlined,
            title: 'Your current direction',
            badgeLabel: insight != null ? 'Gemini AI' : 'Live data',
            isAi: insight != null,
            body: insight != null
                ? insight.currentDirection
                : ctx.goals.isNotEmpty
                ? 'Active goal: "${ctx.goals.first.title}" (${ctx.goals.first.category}).'
                : 'No learning goals recorded yet. Add a goal to anchor your direction.',
            onTap: () => navigateToSkillBridgeSection(
              context,
              SkillBridgeSection.goals,
            ),
          ),
          _insightCard(
            icon: Icons.assistant_direction_outlined,
            title: 'What should I do next?',
            badgeLabel: insight != null ? 'Gemini AI' : 'Rule-based',
            isAi: insight != null,
            body: insight != null
                ? insight.recommendedNextAction
                : (_topRecommendation?.suggestedAction ??
                      'Open Suggestions For You or tap Update insights to generate your next step.'),
            onTap: () => navigateToSkillBridgeSection(
              context,
              SkillBridgeSection.guidance,
            ),
          ),
          _insightCard(
            icon: Icons.auto_awesome_outlined,
            title: 'Technology worth exploring',
            badgeLabel: insight != null ? 'Gemini AI' : 'Live feed',
            isAi: insight != null,
            body: insight != null
                ? insight.technologyToExplore
                : ctx.recentTechnologyUpdates.isNotEmpty
                ? '${ctx.recentTechnologyUpdates.first.title} (${ctx.recentTechnologyUpdates.first.sourceName} · ${ctx.recentTechnologyUpdates.first.evidenceStatus.name}).'
                : 'No technology updates synced yet.',
            onTap: () => navigateToSkillBridgeSection(
              context,
              SkillBridgeSection.technologyIntelligence,
            ),
          ),
          _insightCard(
            icon: Icons.public,
            title: 'Relevant opportunities',
            badgeLabel: insight != null ? 'Gemini AI' : 'Live source',
            isAi: insight != null,
            body: insight != null
                ? insight.relevantOpportunities
                : ctx.upcomingOpportunities.isNotEmpty
                ? '${ctx.upcomingOpportunities.first.title} (${ctx.upcomingOpportunities.first.organization}). ${ctx.upcomingOpportunities.length} upcoming item(s) tracked.'
                : 'No upcoming opportunities tracked yet.',
            onTap: () => navigateToSkillBridgeSection(
              context,
              SkillBridgeSection.opportunities,
            ),
          ),
          _insightCard(
            icon: Icons.psychology_outlined,
            title: 'Skills to develop',
            badgeLabel:
                '${ctx.evidencedSkillsCount} evidenced · ${ctx.selfReportedSkillsCount} self-reported',
            isAi: false,
            body: insight != null
                ? insight.skillGaps
                : ctx.skills.isNotEmpty
                ? 'Recorded: ${ctx.skills.take(3).map((s) => '${s.skillName} (${s.verificationStatus.name})').join(', ')}.'
                : 'No skills recorded yet.',
            onTap: () => navigateToSkillBridgeSection(
              context,
              SkillBridgeSection.skills,
            ),
          ),
          _insightCard(
            icon: Icons.school_outlined,
            title: 'Active learning roadmap',
            badgeLabel: '${ctx.incompleteRoadmapStepsCount} pending step(s)',
            isAi: false,
            body: insight != null
                ? insight.roadmapPriority
                : ctx.activeRoadmaps.isNotEmpty
                ? '${ctx.activeRoadmaps.first.title} (${ctx.activeRoadmaps.first.status.name}).'
                : 'No learning roadmaps created yet.',
            onTap: () => navigateToSkillBridgeSection(
              context,
              SkillBridgeSection.learningRoadmaps,
            ),
          ),
          _insightCard(
            icon: Icons.lightbulb_outline,
            title: 'Project progress',
            badgeLabel: '${ctx.projects.length} workspace(s)',
            isAi: false,
            body: insight != null
                ? insight.projectSuggestion
                : ctx.projects.isNotEmpty
                ? '${ctx.projects.first.title} (${ctx.projects.first.projectStage.name}).'
                : 'No project workspaces created yet.',
            onTap: () => navigateToSkillBridgeSection(
              context,
              SkillBridgeSection.projects,
            ),
          ),
          _insightCard(
            icon: Icons.event_outlined,
            title: 'Upcoming deadlines',
            badgeLabel: insight != null ? 'Gemini AI' : 'Source dates',
            isAi: insight != null,
            body: insight != null
                ? insight.upcomingDeadlines
                : _buildRealDeadlinesLine(ctx),
            onTap: () => navigateToSkillBridgeSection(
              context,
              SkillBridgeSection.opportunities,
            ),
          ),
          if (insight != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 2),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFAF9F5),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5E0D4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Facts vs Unknowns (AI Transparency)',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF244B3A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Facts: ${insight.factsSummary}',
                    style: const TextStyle(
                      fontSize: 11.5,
                      height: 1.4,
                      color: Color(0xFF42694F),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Unknowns: ${insight.unknownsSummary}',
                    style: const TextStyle(
                      fontSize: 11.5,
                      height: 1.4,
                      color: Color(0xFF77766C),
                    ),
                  ),
                ],
              ),
            )
          else if (ctx.missingDataNotes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Missing / unverified: ${ctx.missingDataNotes.first}',
                style: const TextStyle(
                  fontSize: 11.5,
                  color: Color(0xFF858478),
                ),
              ),
            ),
        ],
      ],
    );
  }

  Widget _insightCard({
    required IconData icon,
    required String title,
    required String badgeLabel,
    required bool isAi,
    required String body,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE5E0D4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 17, color: const Color(0xFF42694F)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF294B39),
                        ),
                      ),
                    ),
                    _smallBadge(
                      badgeLabel,
                      isAi ? const Color(0xFFDDE8E1) : const Color(0xFFF0ECE2),
                      isAi ? const Color(0xFF244B3A) : const Color(0xFF65665D),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: Color(0xFF65665D),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _smallBadge(String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }

  String _buildRealDeadlinesLine(DashboardContext ctx) {
    final dated = ctx.upcomingOpportunities
        .where((o) => o.applicationDeadline != null)
        .toList();
    if (dated.isEmpty) return 'No upcoming deadlines recorded yet.';
    final next = dated.first;
    final d = next.applicationDeadline!.toUtc();
    final dateStr =
        '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    return 'Next: ${next.title} — due $dateStr (${next.sourceName}).';
  }

  String _fmtShortDateTime(DateTime date) {
    final l = date.toLocal();
    final m = l.month.toString().padLeft(2, '0');
    final d = l.day.toString().padLeft(2, '0');
    final hh = l.hour.toString().padLeft(2, '0');
    final mm = l.minute.toString().padLeft(2, '0');
    return '${l.year}-$m-$d $hh:$mm';
  }

  Widget _contextChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE5E0D4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: const Color(0xFF42694F)),
          const SizedBox(width: 5),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 180),
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF294B39),
              ),
            ),
          ),
        ],
      ),
    );
  }

  SkillBridgeSection _stageDestination(int index) => switch (index) {
    0 => SkillBridgeSection.technologyIntelligence,
    1 => SkillBridgeSection.learningRoadmaps,
    2 => SkillBridgeSection.skills,
    3 => SkillBridgeSection.projects,
    4 => SkillBridgeSection.growth,
    _ => SkillBridgeSection.opportunities,
  };

  Widget _buildHeader() {
    return Row(
      children: [
        Builder(
          builder: (context) => IconButton(
            tooltip: 'Open navigation menu',
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(
              Icons.menu,
              color: Color(0xFF244B3A),
            ),
          ),
        ),
        const SizedBox(width: 4),
        Container(
          height: 37,
          width: 37,
          decoration: BoxDecoration(
            color: const Color(0xFF244B3A),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.eco,
            color: Color(0xFFE8E8D8),
          ),
        ),
        const SizedBox(width: 10),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SkillBridge',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Color(0xFF244B3A),
              ),
            ),
            Text(
              'GROW WITH TECHNOLOGY',
              style: TextStyle(
                fontSize: 8,
                letterSpacing: 1.4,
                color: Color(0xFF77766C),
              ),
            ),
          ],
        ),
        const Spacer(),
        if (widget.isGuest)
          OutlinedButton(
            onPressed: () => authState.exitGuestMode(),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF244B3A),
              side: const BorderSide(color: Color(0xFFC6D2BF)),
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Sign in',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
          )
        else
          ListenableBuilder(
            listenable: _notificationStreamManager,
            builder: (context, _) {
              final unread = _notificationStreamManager.unreadCount;
              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => navigateToSkillBridgeSection(
                  context,
                  SkillBridgeSection.notifications,
                  notificationStreamManager: _notificationStreamManager,
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6EADF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.notifications_outlined,
                        color: Color(0xFF315641),
                      ),
                    ),
                    if (unread > 0)
                      Positioned(
                        right: -4,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF244B3A),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            unread > 99 ? '99+' : '$unread',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        const SizedBox(width: 8),
        InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const ProfileScreen(isOnboarding: false),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE6EADF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.person_outline,
              color: Color(0xFF315641),
            ),
          ),
        ),
      ],
    );
  }

  Widget _exploreTile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        child: InkWell(
          borderRadius: BorderRadius.circular(17),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17),
              border: Border.all(
                color: const Color(0xFFE5E0D4),
              ),
            ),
            child: Row(
              children: [
                Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9EFE7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: const Color(0xFF42694F),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xFF294B39),
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Color(0xFF858478),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF77766C),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class JourneyStage {
  final String title;
  final String subtitle;
  final String detail;
  final String action;
  final IconData icon;

  const JourneyStage({
    required this.title,
    required this.subtitle,
    required this.detail,
    required this.action,
    required this.icon,
  });
}

class JourneyNodeCard extends StatelessWidget {
  final JourneyStage stage;
  final int index;
  final bool selected;
  final VoidCallback onTap;

  const JourneyNodeCard({
    super.key,
    required this.stage,
    required this.index,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 144,
        height: 105,
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE9EEDB) : const Color(0xFF365545),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: selected ? const Color(0xFFE6D19B) : const Color(0xFF78917B),
            width: selected ? 2 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 10,
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              stage.icon,
              size: 19,
              color: selected
                  ? const Color(0xFF315641)
                  : const Color(0xFFD8E1CE),
            ),
            const SizedBox(height: 6),
            Text(
              stage.title,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: selected ? const Color(0xFF244B3A) : Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              stage.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 9,
                height: 1.3,
                color: selected
                    ? const Color(0xFF667360)
                    : const Color(0xFFD1D9CC),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NatureBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xFFB6C7AE).withValues(alpha: 0.09)
      ..strokeWidth = 0.7;

    for (double x = 0; x < size.width; x += 38) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
      );
    }

    for (double y = 0; y < size.height; y += 38) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    final glowPaint = Paint()
      ..shader =
          const RadialGradient(
            colors: [
              Color(0x334E8060),
              Color(0x004E8060),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.5, size.height * 0.5),
              radius: size.width * 0.65,
            ),
          );

    canvas.drawRect(
      Offset.zero & size,
      glowPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class JourneyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final lineY = size.height * 0.52;

    final linePaint = Paint()
      ..color = const Color(0xFF9EBC9E)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path()..moveTo(0, lineY);

    for (double x = 0; x <= size.width; x += 8) {
      final wave = math.sin(x / 55);
      path.lineTo(x, lineY + wave * 4);
    }

    canvas.drawPath(path, linePaint);

    final glowPaint = Paint()
      ..color = const Color(0xFFB9D3A8).withValues(alpha: 0.25)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    canvas.drawPath(path, glowPaint);

    for (int i = 0; i < 6; i++) {
      final x = i * 160.0 + 80;
      final y = lineY;

      final connectorPaint = Paint()
        ..color = const Color(0xFF91AB91)
        ..strokeWidth = 1.3;

      final cardY = i.isEven ? 12.0 + 105 : 188.0;
      final startY = i.isEven ? cardY : lineY + 12;
      final endY = i.isEven ? lineY - 12 : cardY;

      canvas.drawLine(
        Offset(x, startY),
        Offset(x, endY),
        connectorPaint,
      );

      final outer = Paint()
        ..color = const Color(0xFFB8CBAA)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;

      final inner = Paint()..color = const Color(0xFF203D30);

      canvas.drawCircle(
        Offset(x, y),
        9,
        outer,
      );

      canvas.drawCircle(
        Offset(x, y),
        5,
        inner,
      );

      canvas.drawCircle(
        Offset(x, y),
        2.5,
        Paint()..color = const Color(0xFFE8D19A),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
