import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import 'client.dart';
import 'core/notification_stream_manager.dart';
import 'navigation/skillbridge_nav.dart';
import 'repositories/dashboard_repository.dart';
import 'repositories/growth_repository.dart';
import 'repositories/guidance_repository.dart';
import 'repositories/notification_repository.dart';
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
              navigateToSkillBridgeSection(
                context,
                SkillBridgeSection.technologyIntelligence,
              );
            case 2:
              navigateToSkillBridgeSection(context, SkillBridgeSection.learn);
            case 3:
              navigateToSkillBridgeSection(
                context,
                SkillBridgeSection.practice,
              );
            case 4:
              navigateToSkillBridgeSection(
                context,
                SkillBridgeSection.projects,
              );
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Color(0xFF244B3A)),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore, color: Color(0xFF244B3A)),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school, color: Color(0xFF244B3A)),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.psychology_outlined),
            selectedIcon: Icon(Icons.psychology, color: Color(0xFF244B3A)),
            label: 'Practice',
          ),
          NavigationDestination(
            icon: Icon(Icons.rocket_launch_outlined),
            selectedIcon: Icon(Icons.rocket_launch, color: Color(0xFF244B3A)),
            label: 'Build',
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

class _SkillBridgeHomeState extends State<SkillBridgeHome>
    with SingleTickerProviderStateMixin {
  int selectedStage = 0;

  final ScrollController _journeyScrollController = ScrollController();
  late final AnimationController _arrowHintController;
  late final Animation<double> _arrowHintOffset;
  Timer? _autoScrollTimer;
  Timer? _resumeAutoScrollTimer;
  bool _canScrollJourneyRight = false;
  bool _journeyInteractionPaused = false;
  bool _journeyScrollForward = true;
  bool _journeyNavOpen = false;
  bool _journeyHovered = false;

  late final DashboardRepository _dashboardRepository;
  late final GuidanceRepository _guidanceRepository;
  late final GrowthRepository _growthRepository;
  late final NotificationStreamManager _notificationStreamManager;

  DashboardSnapshot? _snapshot;
  GuidanceRecommendation? _topRecommendation;
  List<TechnologyUpdate> _guestUpdates = const [];
  int _completedPracticeCount = 0;
  int _totalRecommendationsCount = 0;
  bool _loadingContext = true;
  bool _contextUnavailable = false;

  @override
  void initState() {
    super.initState();
    _arrowHintController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
    _arrowHintOffset = Tween<double>(begin: 0, end: 5).animate(
      CurvedAnimation(
        parent: _arrowHintController,
        curve: Curves.easeInOut,
      ),
    );
    _journeyScrollController.addListener(_updateJourneyScrollHint);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateJourneyScrollHint();
      _startJourneyAutoScroll();
    });

    _dashboardRepository = DashboardRepository(client: client);
    _guidanceRepository = GuidanceRepository(client: client);
    _growthRepository = GrowthRepository(client: client);
    _notificationStreamManager = NotificationStreamManager(
      repository: NotificationRepository(client: client),
    );
    if (widget.isGuest) {
      _loadGuestUpdates();
    } else {
      _notificationStreamManager.start();
      _loadLiveContext();
    }
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _resumeAutoScrollTimer?.cancel();
    _journeyScrollController.removeListener(_updateJourneyScrollHint);
    _journeyScrollController.dispose();
    _arrowHintController.dispose();
    _notificationStreamManager.dispose();
    super.dispose();
  }

  void _updateJourneyScrollHint() {
    if (!mounted || !_journeyScrollController.hasClients) return;
    final pos = _journeyScrollController.position;
    final hasMoreRight = (pos.maxScrollExtent - pos.pixels) > 8.0;
    if (hasMoreRight != _canScrollJourneyRight) {
      setState(() => _canScrollJourneyRight = hasMoreRight);
    }
  }

  void _pauseJourneyAutoScroll({bool scheduleResume = true}) {
    _journeyInteractionPaused = true;
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
    _resumeAutoScrollTimer?.cancel();
    _resumeAutoScrollTimer = null;
    if (scheduleResume && !_journeyNavOpen && !_journeyHovered) {
      _resumeAutoScrollTimer = Timer(const Duration(seconds: 5), () {
        if (!mounted || _journeyNavOpen || _journeyHovered) return;
        _journeyInteractionPaused = false;
        _startJourneyAutoScroll();
      });
    }
  }

  void _startJourneyAutoScroll() {
    if (_autoScrollTimer != null ||
        _journeyInteractionPaused ||
        _journeyNavOpen ||
        _journeyHovered) {
      return;
    }
    _autoScrollTimer = Timer.periodic(const Duration(milliseconds: 32), (_) {
      if (!mounted ||
          _journeyInteractionPaused ||
          _journeyNavOpen ||
          _journeyHovered ||
          !_journeyScrollController.hasClients) {
        return;
      }
      final pos = _journeyScrollController.position;
      if (pos.maxScrollExtent <= 4.0) return;

      const stepPx = 0.55; // Gentle calm drift (~17 px/s)
      final nextOffset = _journeyScrollForward
          ? pos.pixels + stepPx
          : pos.pixels - stepPx;
      if (nextOffset >= pos.maxScrollExtent) {
        _journeyScrollForward = false;
        _journeyScrollController.jumpTo(pos.maxScrollExtent);
      } else if (nextOffset <= 0.0) {
        _journeyScrollForward = true;
        _journeyScrollController.jumpTo(0.0);
      } else {
        _journeyScrollController.jumpTo(nextOffset);
      }
    });
  }

  void _openJourneyStage(int index) {
    _pauseJourneyAutoScroll(scheduleResume: false);
    _journeyNavOpen = true;
    setState(() => selectedStage = index);
    final destination = _stageDestination(index);
    final routeObserverFuture = WidgetsBinding.instance.endOfFrame;
    routeObserverFuture.then((_) {
      if (!mounted) return;
      navigateToSkillBridgeSection(context, destination);
      // Resume gently only after the user returns / idle period passes.
      _resumeAutoScrollTimer?.cancel();
      _resumeAutoScrollTimer = Timer(const Duration(seconds: 5), () {
        if (!mounted) return;
        _journeyNavOpen = false;
        if (!_journeyHovered) {
          _journeyInteractionPaused = false;
          _startJourneyAutoScroll();
        }
      });
    });
  }

  Future<void> _loadGuestUpdates() async {
    setState(() => _loadingContext = true);
    try {
      final items = await client.publicExplore.getPublicTechUpdates();
      if (!mounted) return;
      setState(() {
        _guestUpdates = items.take(2).toList();
        _loadingContext = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingContext = false);
    }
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
        _growthRepository.getEvidenceList(
          evidenceType: SkillEvidenceType.completedExercise,
        ),
      ]);
      if (!mounted) return;
      final snapshot = results[0] as DashboardSnapshot;
      final recs = results[1] as List<GuidanceRecommendation>;
      final exercises = results[2] as List<GrowthEvidence>;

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
        _totalRecommendationsCount = activeRecs.length;
        _completedPracticeCount = exercises.length;
        _loadingContext = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _contextUnavailable = true;
        _loadingContext = false;
      });
    }
  }

  int _priorityRank(RecommendationPriority priority) => switch (priority) {
    RecommendationPriority.important => 3,
    RecommendationPriority.normal => 2,
    RecommendationPriority.low => 1,
  };

  /// Clean 5-stage beginner journey aligned directly with navigation:
  /// Discover -> Learn -> Practice -> Build -> Grow.
  final List<JourneyStage> stages = const [
    JourneyStage(
      title: 'Discover',
      subtitle: 'Spot what is changing in tech',
      detail: 'Read plain-English updates from official engineering sources.',
      action: 'Open Tech Updates',
      icon: Icons.explore_outlined,
    ),
    JourneyStage(
      title: 'Learn',
      subtitle: 'Follow a guided path',
      detail: 'Pick a beginner-friendly path tailored to your interests.',
      action: 'Explore Learning Paths',
      icon: Icons.school_outlined,
    ),
    JourneyStage(
      title: 'Practice',
      subtitle: 'Apply with small exercises',
      detail: 'Work through practical tasks and log real completion notes.',
      action: 'Open Practice Tasks',
      icon: Icons.psychology_outlined,
    ),
    JourneyStage(
      title: 'Build',
      subtitle: 'Create real projects',
      detail: 'Shape project plans and validate what you build step by step.',
      action: 'Open Projects',
      icon: Icons.rocket_launch_outlined,
    ),
    JourneyStage(
      title: 'Grow',
      subtitle: 'Track milestones & proof',
      detail:
          'Keep honest evidence of your learning and explore opportunities.',
      action: 'View Progress',
      icon: Icons.fact_check_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final selected = stages[selectedStage];
    final ctx = _snapshot?.context;
    final displayName = ctx?.profile?.displayName.trim() ?? '';
    final greeting = widget.isGuest
        ? 'Welcome, Guest'
        : displayName.isNotEmpty
        ? 'Welcome back, $displayName'
        : 'Welcome to SkillBridge';

    final recentUpdates = widget.isGuest
        ? _guestUpdates
        : (ctx?.recentTechnologyUpdates.take(2).toList() ??
              const <TechnologyUpdate>[]);

    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),

                if (widget.isGuest) ...[
                  const SizedBox(height: 12),
                  _buildGuestBanner(),
                ],

                const SizedBox(height: 20),

                // 1. Personalized greeting
                Text(
                  greeting,
                  style: const TextStyle(
                    fontSize: 28,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF244B3A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.isGuest
                      ? 'Browse Discover, Learn paths, Practice tasks, and public Opportunities — create a free account whenever you want to save progress.'
                      : 'Discover what is changing, learn with clear paths, practice by doing, and build real projects.',
                  style: const TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
                    color: Color(0xFF65665D),
                  ),
                ),

                const SizedBox(height: 16),

                // 2. Single primary "Your Next Step" action
                _buildPrimaryNextStepCard(ctx),

                const SizedBox(height: 22),

                // 3. Current learning journey (nature-inspired animated stream)
                const Row(
                  children: [
                    Icon(
                      Icons.route_outlined,
                      size: 19,
                      color: Color(0xFF456B55),
                    ),
                    SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        'YOUR LEARNING JOURNEY',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF315641),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildJourneyStream(selected),

                const SizedBox(height: 12),
                _buildSelectedStageAction(selected),

                const SizedBox(height: 24),

                // 4. Small selection of relevant technology updates (max 2)
                _buildUpdatesPreview(recentUpdates),

                const SizedBox(height: 22),

                // 5. Compact learning & practice progress (single card, zero repeats)
                if (!widget.isGuest) ...[
                  _buildCompactProgressCard(ctx),
                  const SizedBox(height: 16),
                ],

                // 6. Relevant guidance link (never repeats "Your Next Step")
                _buildGuidanceLinkCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGuestBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0E8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD5DFCF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.explore_outlined,
                  size: 16,
                  color: Color(0xFF244B3A),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Guest Mode (temporary preview): Nothing is saved or carried over when you sign in.',
                  style: TextStyle(
                    fontSize: 11.8,
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF244B3A),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                onPressed: () =>
                    authState.exitGuestMode(startRegistration: true),
                child: const Text(
                  'Create free account',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF244B3A),
                  ),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                onPressed: () => authState.exitGuestMode(),
                child: const Text(
                  'Sign in',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF42694F),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryNextStepCard(DashboardContext? ctx) {
    if (widget.isGuest) {
      return _nextStepShell(
        badge: 'START HERE',
        title: 'Explore guided learning paths',
        body:
            'See beginner-friendly technology paths and practice exercises right now. Sign in only when you want to save your roadmap or progress.',
        primaryLabel: 'Open Learn Paths',
        primaryAction: () =>
            navigateToSkillBridgeSection(context, SkillBridgeSection.learn),
        secondaryLabel: 'Quick tour',
        secondaryAction: () => showSkillBridgeIntroSheet(context),
      );
    }

    if (_loadingContext) {
      return _nextStepShell(
        badge: 'YOUR NEXT STEP',
        title: 'Checking your learning space…',
        body: 'Loading your current goal, recommendations, and updates.',
        primaryLabel: 'Open Learn',
        primaryAction: () =>
            navigateToSkillBridgeSection(context, SkillBridgeSection.learn),
      );
    }

    if (_contextUnavailable) {
      return _nextStepShell(
        badge: 'OFFLINE RIGHT NOW',
        title: 'Could not refresh your dashboard',
        body: 'Tap retry to reconnect, or browse your Learn paths anytime.',
        primaryLabel: 'Retry',
        primaryAction: _loadLiveContext,
        secondaryLabel: 'Open Learn',
        secondaryAction: () =>
            navigateToSkillBridgeSection(context, SkillBridgeSection.learn),
      );
    }

    final rec = _topRecommendation;
    if (rec != null) {
      final isGemini = rec.dedupKey.contains('|gemini:');
      return _nextStepShell(
        badge: isGemini ? 'YOUR NEXT STEP · GEMINI AI' : 'YOUR NEXT STEP',
        title: rec.title,
        body: rec.suggestedAction,
        primaryLabel: 'View recommendation',
        primaryAction: () =>
            navigateToSkillBridgeSection(context, SkillBridgeSection.guidance),
        secondaryLabel: 'Open Learn',
        secondaryAction: () =>
            navigateToSkillBridgeSection(context, SkillBridgeSection.learn),
      );
    }

    if (ctx == null || ctx.goals.isEmpty) {
      return _nextStepShell(
        badge: 'START HERE',
        title: 'Pick your first guided learning path',
        body:
            'You do not need to build a roadmap from scratch. Choose a path tailored to your interests and turn it into a real goal and plan in one tap.',
        primaryLabel: 'Choose a learning path',
        primaryAction: () =>
            navigateToSkillBridgeSection(context, SkillBridgeSection.learn),
        secondaryLabel: 'Quick tour',
        secondaryAction: () => showSkillBridgeIntroSheet(context),
      );
    }

    if (ctx.activeRoadmaps.isEmpty) {
      return _nextStepShell(
        badge: 'YOUR NEXT STEP',
        title: 'Turn your goal into a clear plan',
        body:
            'Open Learn to start a guided sequence of beginner steps connected to your goal.',
        primaryLabel: 'Open Learn',
        primaryAction: () =>
            navigateToSkillBridgeSection(context, SkillBridgeSection.learn),
      );
    }

    return _nextStepShell(
      badge: 'YOUR NEXT STEP',
      title: 'Practice what you are learning',
      body:
          'Complete one small hands-on exercise and record your notes as self-reported progress.',
      primaryLabel: 'Open Practice',
      primaryAction: () =>
          navigateToSkillBridgeSection(context, SkillBridgeSection.practice),
      secondaryLabel: 'Quick tour',
      secondaryAction: () => showSkillBridgeIntroSheet(context),
    );
  }

  Widget _nextStepShell({
    required String badge,
    required String title,
    required String body,
    required String primaryLabel,
    required VoidCallback primaryAction,
    String? secondaryLabel,
    VoidCallback? secondaryAction,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0E8),
        borderRadius: BorderRadius.circular(20),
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
                size: 17,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  badge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF315641),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF244B3A),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            body,
            style: const TextStyle(
              fontSize: 13,
              height: 1.44,
              color: Color(0xFF42694F),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton(
                onPressed: primaryAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF244B3A),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  primaryLabel,
                  style: const TextStyle(
                    fontSize: 12.8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (secondaryLabel != null && secondaryAction != null)
                OutlinedButton(
                  onPressed: secondaryAction,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF244B3A),
                    side: const BorderSide(color: Color(0xFFC6D2BF)),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    secondaryLabel,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildJourneyStream(JourneyStage selected) {
    return Container(
      height: 365,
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
              right: 20,
              top: 18,
              child: Row(
                children: [
                  Icon(
                    Icons.eco_outlined,
                    size: 16,
                    color: Color(0xFFC6D8B8),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'DISCOVER → LEARN → PRACTICE → BUILD → GROW',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Color(0xFFE5EAD9),
                        fontWeight: FontWeight.w800,
                        fontSize: 10.2,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned.fill(
              top: 50,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  WidgetsBinding.instance.addPostFrameCallback(
                    (_) => _updateJourneyScrollHint(),
                  );
                  return MouseRegion(
                    onEnter: (_) {
                      _journeyHovered = true;
                      _pauseJourneyAutoScroll(scheduleResume: false);
                    },
                    onExit: (_) {
                      _journeyHovered = false;
                      _pauseJourneyAutoScroll(scheduleResume: true);
                    },
                    child: Listener(
                      onPointerDown: (_) =>
                          _pauseJourneyAutoScroll(scheduleResume: false),
                      onPointerUp: (_) =>
                          _pauseJourneyAutoScroll(scheduleResume: true),
                      onPointerCancel: (_) =>
                          _pauseJourneyAutoScroll(scheduleResume: true),
                      child: NotificationListener<ScrollNotification>(
                        onNotification: (notification) {
                          if (notification is ScrollStartNotification &&
                              notification.dragDetails != null) {
                            _pauseJourneyAutoScroll(scheduleResume: false);
                          } else if (notification is UserScrollNotification) {
                            _pauseJourneyAutoScroll(scheduleResume: true);
                          } else if (notification is ScrollEndNotification) {
                            _updateJourneyScrollHint();
                          }
                          return false;
                        },
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: SingleChildScrollView(
                                controller: _journeyScrollController,
                                scrollDirection: Axis.horizontal,
                                physics: const ClampingScrollPhysics(),
                                child: SizedBox(
                                  width: stages.length * 160.0,
                                  height: 295,
                                  child: Stack(
                                    children: [
                                      Positioned.fill(
                                        child: CustomPaint(
                                          painter: JourneyPainter(
                                            nodeCount: stages.length,
                                          ),
                                        ),
                                      ),
                                      for (int i = 0; i < stages.length; i++)
                                        Positioned(
                                          left: i * 160.0 + 8,
                                          top: i.isEven ? 12 : 178,
                                          child: JourneyNodeCard(
                                            stage: stages[i],
                                            index: i,
                                            selected: selectedStage == i,
                                            onTap: () => _openJourneyStage(i),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (_canScrollJourneyRight)
                              Positioned(
                                right: 0,
                                top: 0,
                                bottom: 0,
                                width: 58,
                                child: IgnorePointer(
                                  child: DecoratedBox(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          Color(0x00203D30),
                                          Color(0xCC203D30),
                                        ],
                                      ),
                                    ),
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          right: 8,
                                        ),
                                        child: AnimatedBuilder(
                                          animation: _arrowHintOffset,
                                          builder: (context, child) =>
                                              Transform.translate(
                                                offset: Offset(
                                                  _arrowHintOffset.value,
                                                  0,
                                                ),
                                                child: child,
                                              ),
                                          child: Container(
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              color: const Color(
                                                0xFFE5EAD9,
                                              ).withValues(alpha: 0.92),
                                              shape: BoxShape.circle,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withValues(alpha: 0.2),
                                                  blurRadius: 6,
                                                ),
                                              ],
                                            ),
                                            child: const Icon(
                                              Icons.chevron_right_rounded,
                                              color: Color(0xFF203D30),
                                              size: 20,
                                            ),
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
                    ),
                  );
                },
              ),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 14,
              child: Row(
                children: [
                  const Flexible(
                    child: Text(
                      'START',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Color(0xFFC6D8B8),
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      selected.title.toUpperCase(),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFFF0D69A),
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'YOUR DESTINATION',
                      textAlign: TextAlign.right,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Color(0xFFC6D8B8),
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedStageAction(JourneyStage selected) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => navigateToSkillBridgeSection(
          context,
          _stageDestination(selectedStage),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E0D4)),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF0E8),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(selected.icon, color: const Color(0xFF42694F)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selected.title,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF244B3A),
                      ),
                    ),
                    Text(
                      selected.detail,
                      style: const TextStyle(
                        fontSize: 11.8,
                        color: Color(0xFF65665D),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_ios,
                size: 13,
                color: Color(0xFF42694F),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUpdatesPreview(List<TechnologyUpdate> updates) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Latest Tech Updates',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF244B3A),
                ),
              ),
            ),
            TextButton(
              onPressed: () => navigateToSkillBridgeSection(
                context,
                SkillBridgeSection.technologyIntelligence,
              ),
              child: const Text(
                'See all',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF42694F),
                ),
              ),
            ),
          ],
        ),
        if (updates.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE5E0D4)),
            ),
            child: const Text(
              'No updates loaded yet. Open Discover and tap Check for New Trends to read real official tech feeds.',
              style: TextStyle(
                fontSize: 12.6,
                height: 1.4,
                color: Color(0xFF65665D),
              ),
            ),
          )
        else
          for (final item in updates)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => navigateToSkillBridgeSection(
                    context,
                    SkillBridgeSection.technologyIntelligence,
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE5E0D4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.8,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF294B39),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${item.sourceName} · ${item.evidenceStatus.name == 'sourceProvided' ? 'Source provided' : item.evidenceStatus.name}',
                          style: const TextStyle(
                            fontSize: 11.4,
                            color: Color(0xFF77766C),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
      ],
    );
  }

  Widget _buildCompactProgressCard(DashboardContext? ctx) {
    final goalsCount = ctx?.goals.length ?? 0;
    final skillsCount = ctx?.skills.length ?? 0;
    final pendingSteps = ctx?.incompleteRoadmapStepsCount ?? 0;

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
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Learning & Practice Progress',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF244B3A),
                  ),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: () => navigateToSkillBridgeSection(
                  context,
                  SkillBridgeSection.growth,
                ),
                child: const Text(
                  'Grow',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF42694F),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _statChip(
                Icons.flag_outlined,
                '$goalsCount goal${goalsCount == 1 ? '' : 's'}',
              ),
              _statChip(
                Icons.psychology_outlined,
                '$skillsCount skill${skillsCount == 1 ? '' : 's'}',
              ),
              _statChip(
                Icons.school_outlined,
                '$pendingSteps pending step${pendingSteps == 1 ? '' : 's'}',
              ),
              _statChip(
                Icons.check_circle_outline,
                '$_completedPracticeCount practice logged',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGuidanceLinkCard() {
    final subtitle = widget.isGuest
        ? 'See how SkillBridge answers what to learn, practice, and build next once you sign in.'
        : _totalRecommendationsCount > 1
        ? 'You have ${_totalRecommendationsCount - 1} more suggestion(s) plus a 6-question beginner guide.'
        : 'Open your 6-question beginner guide for missing skills, relevant trends, and project ideas.';
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () =>
            navigateToSkillBridgeSection(context, SkillBridgeSection.guidance),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE5E0D4)),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF0E8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.assistant_direction_outlined,
                  color: Color(0xFF42694F),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Personalized Guidance',
                      style: TextStyle(
                        color: Color(0xFF294B39),
                        fontSize: 13.8,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF77766C),
                        fontSize: 11.8,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Color(0xFF77766C)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF9F5),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE5E0D4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.5, color: const Color(0xFF42694F)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.6,
              fontWeight: FontWeight.w700,
              color: Color(0xFF294B39),
            ),
          ),
        ],
      ),
    );
  }

  SkillBridgeSection _stageDestination(int index) => switch (index) {
    0 => SkillBridgeSection.technologyIntelligence,
    1 => SkillBridgeSection.learn,
    2 => SkillBridgeSection.practice,
    3 => SkillBridgeSection.projects,
    _ => SkillBridgeSection.growth,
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
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SkillBridge',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF244B3A),
                ),
              ),
              Text(
                'GROW WITH TECHNOLOGY',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 8,
                  letterSpacing: 1.4,
                  color: Color(0xFF77766C),
                ),
              ),
            ],
          ),
        ),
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
            if (widget.isGuest) {
              showGuestSignInSheet(context, featureName: 'Profile');
              return;
            }
            navigateToSkillBridgeSection(
              context,
              SkillBridgeSection.profile,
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

class JourneyNodeCard extends StatefulWidget {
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
  State<JourneyNodeCard> createState() => _JourneyNodeCardState();
}

class _JourneyNodeCardState extends State<JourneyNodeCard> {
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected;
    final stage = widget.stage;
    final highlighted = selected || _focused;

    return Semantics(
      button: true,
      selected: selected,
      label: '${stage.title}. ${stage.subtitle}',
      hint: 'Opens ${stage.action}',
      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),
        scale: _pressed ? 0.97 : 1.0,
        child: Material(
          color: selected ? const Color(0xFFE9EEDB) : const Color(0xFF365545),
          borderRadius: BorderRadius.circular(15),
          elevation: selected ? 4 : 0,
          child: InkWell(
            borderRadius: BorderRadius.circular(15),
            splashColor: const Color(0xFFE6D19B).withValues(alpha: 0.25),
            highlightColor: const Color(0xFFE6D19B).withValues(alpha: 0.14),
            onTap: widget.onTap,
            onHighlightChanged: (v) {
              if (_pressed != v) setState(() => _pressed = v);
            },
            onFocusChange: (v) {
              if (_focused != v) setState(() => _focused = v);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: 144,
              height: 105,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: highlighted
                      ? const Color(0xFFE6D19B)
                      : const Color(0xFF78917B),
                  width: highlighted ? 2 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        stage.icon,
                        size: 19,
                        color: selected
                            ? const Color(0xFF315641)
                            : const Color(0xFFD8E1CE),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 14,
                        color: selected
                            ? const Color(0xFF315641)
                            : const Color(0xFFC6D8B8),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    stage.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                      fontSize: 9.5,
                      height: 1.28,
                      color: selected
                          ? const Color(0xFF667360)
                          : const Color(0xFFD1D9CC),
                    ),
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

class NatureBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xFFB6C7AE).withValues(alpha: 0.09)
      ..strokeWidth = 0.7;

    for (double x = 0; x < size.width; x += 38) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 38) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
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

    canvas.drawRect(Offset.zero & size, glowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class JourneyPainter extends CustomPainter {
  final int nodeCount;

  const JourneyPainter({this.nodeCount = 5});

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

    for (int i = 0; i < nodeCount; i++) {
      final x = i * 160.0 + 80;
      final y = lineY;

      final connectorPaint = Paint()
        ..color = const Color(0xFF91AB91)
        ..strokeWidth = 1.3;

      final cardY = i.isEven ? 12.0 + 105 : 178.0;
      final startY = i.isEven ? cardY : lineY + 12;
      final endY = i.isEven ? lineY - 12 : cardY;

      canvas.drawLine(Offset(x, startY), Offset(x, endY), connectorPaint);

      final outer = Paint()
        ..color = const Color(0xFFB8CBAA)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;

      final inner = Paint()..color = const Color(0xFF203D30);

      canvas.drawCircle(Offset(x, y), 9, outer);
      canvas.drawCircle(Offset(x, y), 5, inner);
      canvas.drawCircle(
        Offset(x, y),
        2.5,
        Paint()..color = const Color(0xFFE8D19A),
      );
    }
  }

  @override
  bool shouldRepaint(covariant JourneyPainter oldDelegate) =>
      oldDelegate.nodeCount != nodeCount;
}
