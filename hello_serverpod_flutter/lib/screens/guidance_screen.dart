import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/learning_catalog.dart';
import '../navigation/skillbridge_nav.dart';
import '../repositories/ai_repository.dart';
import '../repositories/goals_repository.dart';
import '../repositories/growth_repository.dart';
import '../repositories/guidance_repository.dart';
import '../repositories/profile_repository.dart';
import '../repositories/roadmap_repository.dart';
import '../repositories/skills_repository.dart';
import '../repositories/technology_repository.dart';
import '../widgets/skillbridge_ui.dart';
import 'goals_screen.dart';
import 'technology_screen.dart';

/// Personalised Guidance screen connected to `client.guidance`.
///
/// Backed by the backend's deterministic rule-based provider (not an external
/// LLM). Explains why each recommendation exists and links to actual owned
/// learning goals or technology updates.
class GuidanceScreen extends StatefulWidget {
  const GuidanceScreen({super.key});

  @override
  State<GuidanceScreen> createState() => _GuidanceScreenState();
}

class _GuidanceScreenState extends State<GuidanceScreen> {
  late final GuidanceRepository _repository;
  late final AiRepository _aiRepository;
  late final GoalsRepository _goalsRepository;
  late final TechnologyRepository _techRepository;
  late final ProfileRepository _profileRepository;
  late final SkillsRepository _skillsRepository;
  late final RoadmapRepository _roadmapRepository;
  late final GrowthRepository _growthRepository;

  List<GuidanceRecommendation> _recommendations = const [];
  SixQuestionGuidance? _sixAnswers;
  AiStatus? _aiStatus;
  RecommendationStatus? _statusFilter;
  bool _loading = true;
  bool _busy = false;
  bool _aiBusy = false;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _repository = GuidanceRepository(client: client);
    _aiRepository = AiRepository(client: client);
    _goalsRepository = GoalsRepository(client: client);
    _techRepository = TechnologyRepository(client: client);
    _profileRepository = ProfileRepository(client: client);
    _skillsRepository = SkillsRepository(client: client);
    _roadmapRepository = RoadmapRepository(client: client);
    _growthRepository = GrowthRepository(client: client);
    _load();
    _loadAiStatus();
    _loadSixQuestionGuide();
  }

  Future<void> _loadSixQuestionGuide() async {
    try {
      final results = await Future.wait([
        _profileRepository.getProfileOrNull(),
        _skillsRepository.getSkills(),
        _goalsRepository.getAllGoals(),
        _roadmapRepository.getRoadmaps(),
        _techRepository.getUpdates(),
        _growthRepository.getEvidenceList(
          evidenceType: SkillEvidenceType.completedExercise,
        ),
      ]);
      if (!mounted) return;
      setState(() {
        _sixAnswers = SkillBridgeCatalog.buildSixQuestionGuidance(
          profile: results[0] as LearnerProfile?,
          skills: results[1] as List<UserSkill>,
          goals: results[2] as List<LearningGoal>,
          roadmaps: results[3] as List<LearningRoadmap>,
          updates: results[4] as List<TechnologyUpdate>,
          completedExercises: results[5] as List<GrowthEvidence>,
        );
      });
    } catch (_) {
      // Keep recommendations working even if optional context fails.
    }
  }

  Future<void> _loadAiStatus() async {
    try {
      final status = await _aiRepository.getStatus();
      if (mounted) setState(() => _aiStatus = status);
    } catch (_) {
      // Keep status null if unreachable; AI trigger still reports honest errors.
    }
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final items = await _repository.getRecommendations(status: _statusFilter);
      if (!mounted) return;
      setState(() {
        _recommendations = items;
        _loading = false;
      });
    } on ApiError catch (e) {
      if (!mounted) return;
      if (e.isUnauthorized) {
        await authState.signOutDevice();
        return;
      }
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  Future<void> _generate() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
      _statusMessage = null;
    });
    try {
      final added = await _repository.generateRecommendations();
      if (!mounted) return;
      setState(() {
        _statusMessage = added.isEmpty
            ? 'No new rule-based recommendations for your current profile and goals.'
            : 'Generated ${added.length} new recommendation(s).';
      });
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _generateAi() async {
    if (_busy || _aiBusy) return;
    setState(() {
      _aiBusy = true;
      _error = null;
      _statusMessage = 'Requesting Gemini AI guidance…';
    });
    try {
      final added = await _repository.generateAiRecommendations();
      if (!mounted) return;
      setState(() {
        _statusMessage = added.isEmpty
            ? 'Gemini returned no new non-duplicate recommendations.'
            : 'Generated ${added.length} Gemini AI recommendation(s).';
      });
      await _load();
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = null;
          _error = e;
        });
      }
    } finally {
      if (mounted) setState(() => _aiBusy = false);
    }
  }

  Future<void> _refreshRecommendations() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
      _statusMessage = null;
    });
    try {
      await _repository.refreshRecommendations();
      if (!mounted) return;
      setState(() {
        _statusMessage =
            'Recommendations refreshed while preserving your history.';
      });
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openDetail(GuidanceRecommendation rec) async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _GuidanceDetailSheet(
        recommendation: rec,
        goalsRepository: _goalsRepository,
        techRepository: _techRepository,
      ),
    );
    if (!mounted || result == null) return;

    if (result == 'open_goal') {
      await Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const GoalsScreen()));
      return;
    }
    if (result == 'open_tech') {
      await Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const TechnologyScreen()));
      return;
    }
    if (result == 'dismiss') {
      await _applyDismiss(rec);
      return;
    }
    if (result.startsWith('status:')) {
      final status = RecommendationStatus.fromJson(
        result.substring('status:'.length),
      );
      await _applyStatus(rec, status);
    }
  }

  Future<void> _applyStatus(
    GuidanceRecommendation rec,
    RecommendationStatus status,
  ) async {
    final id = rec.id;
    if (id == null || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
      _statusMessage = null;
    });
    try {
      await _repository.updateStatus(id, status);
      if (!mounted) return;
      setState(
        () => _statusMessage = 'Marked as ${_statusLabel(status)}.',
      );
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _applyDismiss(GuidanceRecommendation rec) async {
    final id = rec.id;
    if (id == null || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
      _statusMessage = null;
    });
    try {
      await _repository.dismiss(id);
      if (!mounted) return;
      setState(() => _statusMessage = 'Recommendation dismissed.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SkillBridgePalette.linen,
      appBar: AppBar(
        backgroundColor: SkillBridgePalette.linen,
        foregroundColor: SkillBridgePalette.forest,
        elevation: 0,
        title: const Text(
          'Suggestions For You',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
        actions: [
          IconButton(
            tooltip: 'Generate with Gemini AI',
            onPressed: (_busy || _aiBusy) ? null : _generateAi,
            icon: _aiBusy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : const Icon(Icons.auto_awesome),
          ),
          IconButton(
            tooltip: 'Refresh guidance rules',
            onPressed: (_busy || _aiBusy) ? null : _refreshRecommendations,
            icon: const Icon(Icons.sync),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _busy ? null : _generate,
        backgroundColor: SkillBridgePalette.forest,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.auto_fix_high_outlined),
        label: const Text(
          'Find New Suggestions',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                _aiStatus == null
                    ? 'These are optional suggestions — never commands. Checking smart suggestion status…'
                    : _aiStatus!.configured
                    ? 'Suggestions are optional ideas you choose whether to use. Smart AI (${_aiStatus!.model}) and simple built-in suggestions are both ready.'
                    : 'These are optional suggestions based on your goals and skills — accept, skip, or explore whatever fits you.',
                style: const TextStyle(
                  fontSize: 11.8,
                  height: 1.35,
                  color: SkillBridgePalette.muted,
                ),
              ),
            ),
          ),
          if (_statusMessage != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: SkillBridgeBanner(
                message: _statusMessage!,
                onDismiss: () => setState(() => _statusMessage = null),
              ),
            ),
          if (_error != null && !_loading)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: SkillBridgeBanner(
                message: _error!.message,
                isError: true,
                onDismiss: () => setState(() => _error = null),
              ),
            ),
          _buildFilterChips(),
          if (_sixAnswers != null && _statusFilter == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
              child: _SixQuestionGuideCard(answers: _sixAnswers!),
            ),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : _error != null && _recommendations.isEmpty
                ? SkillBridgeErrorView(
                    message: _error!.message,
                    onRetry: _load,
                  )
                : _recommendations.isEmpty
                ? SkillBridgeEmptyState(
                    icon: Icons.assistant_direction_outlined,
                    title: 'No suggestions yet',
                    description:
                        'This space gives you personalized next steps based on your goals, skills, and tech trends. Tap below to get your first suggestions.',
                    actionLabel: 'Find New Suggestions',
                    onAction: _generate,
                  )
                : RefreshIndicator(
                    color: SkillBridgePalette.forest,
                    onRefresh: _load,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 96),
                      children: [
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 840),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final rec in _recommendations)
                                  _GuidanceCard(
                                    recommendation: rec,
                                    onTap: () => _openDetail(rec),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = <RecommendationStatus?>[
      null,
      ...RecommendationStatus.values,
    ];
    return SizedBox(
      height: 46,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final value = filters[index];
          final selected = _statusFilter == value;
          return ChoiceChip(
            label: Text(value == null ? 'All' : _statusLabel(value)),
            selected: selected,
            selectedColor: SkillBridgePalette.softSage,
            backgroundColor: Colors.white,
            side: const BorderSide(color: SkillBridgePalette.border),
            labelStyle: TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: SkillBridgePalette.forest,
            ),
            onSelected: (_) {
              setState(() => _statusFilter = value);
              _load();
            },
          );
        },
      ),
    );
  }
}

class _SixQuestionGuideCard extends StatefulWidget {
  final SixQuestionGuidance answers;

  const _SixQuestionGuideCard({required this.answers});

  @override
  State<_SixQuestionGuideCard> createState() => _SixQuestionGuideCardState();
}

class _SixQuestionGuideCardState extends State<_SixQuestionGuideCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final a = widget.answers;
    final rows = <(String, String, SkillBridgeSection)>[
      (
        'What should I learn next?',
        a.whatToLearnNext,
        SkillBridgeSection.learn,
      ),
      ('Why should I learn it?', a.whyLearnIt, SkillBridgeSection.learn),
      ('Which skill am I missing?', a.missingSkill, SkillBridgeSection.skills),
      (
        'Which trend matters to me?',
        a.relevantTrend,
        SkillBridgeSection.technologyIntelligence,
      ),
      (
        'What should I practice now?',
        a.whatToPracticeNow,
        SkillBridgeSection.practice,
      ),
      (
        'What can I build after this?',
        a.whatToBuildNext,
        SkillBridgeSection.projects,
      ),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: SkillBridgePalette.purePaper,
        border: Border(
          left: BorderSide(color: SkillBridgePalette.forest, width: 3.5),
          top: BorderSide(color: SkillBridgePalette.rule),
          right: BorderSide(color: SkillBridgePalette.rule),
          bottom: BorderSide(color: SkillBridgePalette.rule),
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'BEGINNER GUIDE',
                          style: SkillBridgeType.eyebrow(
                            size: 9.5,
                            color: SkillBridgePalette.ochre,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '6 answers grounded in your real data',
                          style: SkillBridgeType.heading(
                            size: 16.5,
                            color: SkillBridgePalette.forest,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _expanded ? Icons.expand_less : Icons.expand_more,
                    color: SkillBridgePalette.forest,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final row in rows)
                    InkWell(
                      onTap: () =>
                          navigateToSkillBridgeSection(context, row.$3),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              row.$1,
                              style: const TextStyle(
                                fontSize: 11.4,
                                fontWeight: FontWeight.w800,
                                color: SkillBridgePalette.sage,
                              ),
                            ),
                            const SizedBox(height: 1),
                            Text(
                              row.$2,
                              style: const TextStyle(
                                fontSize: 12.2,
                                height: 1.38,
                                color: SkillBridgePalette.ink,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _GuidanceCard extends StatelessWidget {
  final GuidanceRecommendation recommendation;
  final VoidCallback onTap;

  const _GuidanceCard({required this.recommendation, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final priority = _priorityStyle(recommendation.priority);
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: SkillBridgePalette.border),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 5,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  _typeLabel(recommendation.recommendationType).toUpperCase(),
                  style: SkillBridgeType.eyebrow(
                    size: 9.8,
                    color: SkillBridgePalette.sage,
                  ),
                ),
                SkillBridgePill(
                  label: priority.$1,
                  background: priority.$2,
                  foreground: priority.$3,
                ),
                SkillBridgePill(
                  label: _isGeminiGuidance(recommendation)
                      ? 'Gemini AI'
                      : 'Rule-based',
                  background: _isGeminiGuidance(recommendation)
                      ? SkillBridgePalette.softSage
                      : SkillBridgePalette.warmPaper,
                  foreground: _isGeminiGuidance(recommendation)
                      ? SkillBridgePalette.forest
                      : SkillBridgePalette.muted,
                  icon: _isGeminiGuidance(recommendation)
                      ? Icons.auto_awesome
                      : Icons.rule_outlined,
                ),
                SkillBridgePill(
                  label: _statusLabel(recommendation.status),
                  background: SkillBridgePalette.softSage,
                  foreground: SkillBridgePalette.forest,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              recommendation.title,
              style: SkillBridgeType.heading(
                size: 20,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              recommendation.suggestedAction,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: SkillBridgeType.body(
                size: 13.4,
                height: 1.46,
                color: SkillBridgePalette.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GuidanceDetailSheet extends StatefulWidget {
  final GuidanceRecommendation recommendation;
  final GoalsRepository goalsRepository;
  final TechnologyRepository techRepository;

  const _GuidanceDetailSheet({
    required this.recommendation,
    required this.goalsRepository,
    required this.techRepository,
  });

  @override
  State<_GuidanceDetailSheet> createState() => _GuidanceDetailSheetState();
}

class _GuidanceDetailSheetState extends State<_GuidanceDetailSheet> {
  LearningGoal? _relatedGoal;
  TechnologyUpdate? _relatedUpdate;

  @override
  void initState() {
    super.initState();
    _loadLinks();
  }

  Future<void> _loadLinks() async {
    final goalId = widget.recommendation.relatedLearningGoalId;
    final techId = widget.recommendation.relatedTechnologyUpdateId;
    if (goalId != null) {
      try {
        final goal = await widget.goalsRepository.getGoalById(goalId);
        if (mounted) setState(() => _relatedGoal = goal);
      } catch (_) {}
    }
    if (techId != null) {
      try {
        final update = await widget.techRepository.getUpdateById(techId);
        if (mounted) setState(() => _relatedUpdate = update);
      } catch (_) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    final rec = widget.recommendation;
    final priority = _priorityStyle(rec.priority);
    final canAccept = rec.status == RecommendationStatus.suggested;
    final canComplete = rec.status == RecommendationStatus.accepted;
    final canDismiss =
        rec.status == RecommendationStatus.suggested ||
        rec.status == RecommendationStatus.accepted;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.88,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                rec.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  SkillBridgePill(
                    label: priority.$1,
                    background: priority.$2,
                    foreground: priority.$3,
                  ),
                  SkillBridgePill(
                    label: _typeLabel(rec.recommendationType),
                    background: Colors.white,
                    foreground: SkillBridgePalette.olive,
                  ),
                  SkillBridgePill(
                    label: _isGeminiGuidance(rec) ? 'Gemini AI' : 'Rule-based',
                    background: _isGeminiGuidance(rec)
                        ? const Color(0xFFDDE8E1)
                        : const Color(0xFFECEAE2),
                    foreground: _isGeminiGuidance(rec)
                        ? SkillBridgePalette.forest
                        : SkillBridgePalette.muted,
                    icon: _isGeminiGuidance(rec)
                        ? Icons.auto_awesome
                        : Icons.rule_outlined,
                  ),
                  SkillBridgePill(
                    label: _statusLabel(rec.status),
                    background: SkillBridgePalette.softSage,
                    foreground: SkillBridgePalette.forest,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text(
                'Why this is recommended',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                rec.explanation,
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.5,
                  color: SkillBridgePalette.ink,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SkillBridgePalette.softSage,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Suggested next action',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: SkillBridgePalette.forest,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rec.suggestedAction,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.45,
                        color: SkillBridgePalette.ink,
                      ),
                    ),
                  ],
                ),
              ),
              if (_relatedGoal != null || _relatedUpdate != null) ...[
                const SizedBox(height: 14),
                if (_relatedGoal != null)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.flag_outlined,
                      color: SkillBridgePalette.sage,
                    ),
                    title: Text(
                      'Related goal: ${_relatedGoal!.title}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).pop('open_goal'),
                  ),
                if (_relatedUpdate != null)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.auto_awesome_outlined,
                      color: SkillBridgePalette.sage,
                    ),
                    title: Text(
                      'Related update: ${_relatedUpdate!.title}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).pop('open_tech'),
                  ),
              ],
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  if (canAccept)
                    ElevatedButton(
                      onPressed: () =>
                          Navigator.of(context).pop('status:accepted'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: SkillBridgePalette.forest,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Accept'),
                    ),
                  if (canComplete)
                    ElevatedButton(
                      onPressed: () =>
                          Navigator.of(context).pop('status:completed'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: SkillBridgePalette.forest,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Mark completed'),
                    ),
                  if (canDismiss)
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).pop('dismiss'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: SkillBridgePalette.muted,
                        side: const BorderSide(
                          color: SkillBridgePalette.border,
                        ),
                      ),
                      child: const Text('Dismiss'),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

(String, Color, Color) _priorityStyle(RecommendationPriority priority) =>
    switch (priority) {
      RecommendationPriority.important => (
        'Important',
        SkillBridgePalette.amberBg,
        SkillBridgePalette.amberFg,
      ),
      RecommendationPriority.normal => (
        'Normal',
        SkillBridgePalette.softSage,
        SkillBridgePalette.forest,
      ),
      RecommendationPriority.low => (
        'Low',
        const Color(0xFFECEAE2),
        SkillBridgePalette.muted,
      ),
    };

String _typeLabel(RecommendationType type) => switch (type) {
  RecommendationType.learnSkill => 'Learn skill',
  RecommendationType.exploreTechnology => 'Explore tech',
  RecommendationType.improveProject => 'Improve project',
  RecommendationType.pursueOpportunity => 'Opportunity',
  RecommendationType.reviewGoal => 'Review goal',
  RecommendationType.generalGuidance => 'General',
};

String _statusLabel(RecommendationStatus status) => switch (status) {
  RecommendationStatus.suggested => 'Suggested',
  RecommendationStatus.accepted => 'Accepted',
  RecommendationStatus.dismissed => 'Dismissed',
  RecommendationStatus.completed => 'Completed',
};

bool _isGeminiGuidance(GuidanceRecommendation rec) =>
    rec.dedupKey.contains('|gemini:');
