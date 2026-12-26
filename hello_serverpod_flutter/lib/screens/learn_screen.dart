import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/learning_catalog.dart';
import '../core/safe_url.dart';
import '../core/skill_progress_sync.dart';
import '../navigation/skillbridge_nav.dart';
import '../repositories/goals_repository.dart';
import '../repositories/profile_repository.dart';
import '../repositories/roadmap_repository.dart';
import '../repositories/skills_repository.dart';
import '../repositories/technology_repository.dart';
import '../widgets/guest_sign_in_sheet.dart';
import '../widgets/skillbridge_ui.dart';
import 'practice_screen.dart';
import 'roadmap_detail_screen.dart';

/// Dedicated beginner-friendly **Learn** hub connected directly to the
/// existing `profile`, `skill`, `learningGoal`, `roadmap`, and
/// `technologyUpdate` backend modules.
///
/// Helps beginners discover WHAT to learn and WHY without starting from a
/// blank screen. Selecting a path creates a real [LearningGoal],
/// [LearningRoadmap], and ordered [LearningRoadmapStep] rows.
class LearnScreen extends StatefulWidget {
  final bool isGuest;

  const LearnScreen({super.key, this.isGuest = false});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  late final ProfileRepository _profileRepo;
  late final SkillsRepository _skillsRepo;
  late final GoalsRepository _goalsRepo;
  late final RoadmapRepository _roadmapRepo;
  late final TechnologyRepository _techRepo;

  List<RecommendedLearningPath> _recommendations = const [];
  List<LearningGoal> _goals = const [];
  List<LearningRoadmap> _roadmaps = const [];
  int _liveUpdateCount = 0;
  bool _loading = true;
  bool _startingPath = false;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _profileRepo = ProfileRepository(client: client);
    _skillsRepo = SkillsRepository(client: client);
    _goalsRepo = GoalsRepository(client: client);
    _roadmapRepo = RoadmapRepository(client: client);
    _techRepo = TechnologyRepository(client: client);
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (widget.isGuest) {
        List<TechnologyUpdate> publicUpdates = const [];
        try {
          publicUpdates = await client.publicExplore.getPublicTechUpdates();
        } catch (_) {}
        if (!mounted) return;
        setState(() {
          _liveUpdateCount = publicUpdates.length;
          _recommendations = SkillBridgeCatalog.recommendLearningPaths(
            updates: publicUpdates,
          );
          _loading = false;
        });
        return;
      }

      final results = await Future.wait([
        _profileRepo.getProfileOrNull(),
        _skillsRepo.getSkills(),
        _goalsRepo.getAllGoals(),
        _roadmapRepo.getRoadmaps(),
        _techRepo.getUpdates(),
      ]);
      if (!mounted) return;

      final profile = results[0] as LearnerProfile?;
      final skills = results[1] as List<UserSkill>;
      final goals = results[2] as List<LearningGoal>;
      final roadmaps = results[3] as List<LearningRoadmap>;
      final updates = results[4] as List<TechnologyUpdate>;

      setState(() {
        _goals = goals;
        _roadmaps = roadmaps;
        _liveUpdateCount = updates.length;
        _recommendations = SkillBridgeCatalog.recommendLearningPaths(
          profile: profile,
          skills: skills,
          goals: goals,
          roadmaps: roadmaps,
          updates: updates,
        );
        _loading = false;
      });
    } on ApiError catch (e) {
      if (!mounted) return;
      if (!widget.isGuest && e.isUnauthorized) {
        await authState.signOutDevice();
        return;
      }
      setState(() {
        _error = e;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = ApiError.from(e);
        _loading = false;
      });
    }
  }

  Future<void> _startPath(LearningPathTemplate template) async {
    if (widget.isGuest) {
      await showGuestSignInSheet(
        context,
        featureName: 'starting a learning path',
        reason:
            'Sign in to turn "${template.title}" into a saved Learning Goal and step-by-step Roadmap you can track.',
      );
      return;
    }
    if (_startingPath) return;

    setState(() {
      _startingPath = true;
      _error = null;
      _statusMessage =
          'Creating your goal and roadmap for "${template.title}"…';
    });

    try {
      LearningGoal? goal;
      for (final g in _goals) {
        if (g.title.trim().toLowerCase() ==
            template.title.trim().toLowerCase()) {
          goal = g;
          break;
        }
      }
      goal ??= await _goalsRepo.createGoal(
        title: template.title,
        description: template.summary,
        category: template.domainLabel,
        status: GoalStatus.active,
      );

      final existingRoadmap = SkillProgressSync.findExistingRoadmap(
        _roadmaps,
        template,
        goalId: goal.id,
      );
      if (existingRoadmap?.id != null) {
        if (!mounted) return;
        setState(() {
          _statusMessage =
              'Resuming your existing "${existingRoadmap!.title}" roadmap.';
        });
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) =>
                RoadmapDetailScreen(roadmapId: existingRoadmap!.id!),
          ),
        );
        if (mounted) await _load();
        return;
      }

      final roadmap = await _roadmapRepo.createRoadmap(
        title: template.title,
        description:
            '${template.summary}\n\nNext step: ${template.suggestedNextStep}',
        relatedLearningGoalId: goal.id,
        status: RoadmapStatus.active,
      );

      final roadmapId = roadmap.id;
      if (roadmapId != null) {
        for (int i = 0; i < template.topics.length; i++) {
          final topic = template.topics[i];
          final createdStep = await _roadmapRepo.addStep(
            roadmapId: roadmapId,
            title: topic.title,
            description: topic.checkpointTask.isNotEmpty
                ? '${topic.studyHint}\n\nCheckpoint: ${topic.checkpointTask}'
                : topic.studyHint,
            learningObjective: topic.objective,
            rationale: topic.rationale,
            relatedSkillName: topic.relatedSkillName,
            estimatedDuration: topic.estimatedDuration,
          );
          if (i == 0 &&
              createdStep.id != null &&
              template.officialDocsUrl.isNotEmpty) {
            try {
              await _roadmapRepo.attachResourceToStep(
                stepId: createdStep.id!,
                title: template.officialDocsLabel,
                description: 'Official documentation for ${template.title}.',
                resourceUrl: template.officialDocsUrl,
                resourceType: ResourceType.officialDocumentation,
                technologyDomain: template.domain,
                sourceName: template.officialDocsLabel,
                verificationStatus: EvidenceStatus.sourceProvided,
              );
            } catch (_) {
              // Optional resource attach must not block roadmap creation.
            }
          }
        }
      }

      if (!mounted) return;
      setState(() {
        _statusMessage =
            'Started "${template.title}" with ${template.topics.length} steps.';
      });
      await _load();
      if (mounted && roadmapId != null) {
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => RoadmapDetailScreen(roadmapId: roadmapId),
          ),
        );
      }
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = null;
          _error = e;
        });
      }
    } finally {
      if (mounted) setState(() => _startingPath = false);
    }
  }

  Future<void> _openPathPreview(RecommendedLearningPath rec) async {
    final startNow = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => _LearningPathDetailSheet(
        recommendation: rec,
        isGuest: widget.isGuest,
      ),
    );
    if (startNow == true && mounted) {
      await _startPath(rec.template);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SkillBridgePalette.linen,
      drawer: const SkillBridgeDrawer(currentSection: SkillBridgeSection.learn),
      appBar: AppBar(
        backgroundColor: SkillBridgePalette.linen,
        foregroundColor: SkillBridgePalette.forest,
        elevation: 0,
        title: const Text(
          'Learn',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19),
        ),
        actions: [
          IconButton(
            tooltip: 'Open Practice',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => PracticeScreen(isGuest: widget.isGuest),
                ),
              );
            },
            icon: const Icon(Icons.psychology_outlined),
          ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          const MyLearningSectionSwitch(
            currentSection: SkillBridgeSection.learn,
          ),
          if (_statusMessage != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: SkillBridgeBanner(
                message: _statusMessage!,
                onDismiss: () => setState(() => _statusMessage = null),
              ),
            ),
          if (_error != null && !_loading)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: SkillBridgeBanner(
                message: _error!.message,
                isError: true,
                onDismiss: () => setState(() => _error = null),
              ),
            ),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : _error != null && _recommendations.isEmpty
                ? SkillBridgeErrorView(message: _error!.message, onRetry: _load)
                : RefreshIndicator(
                    color: SkillBridgePalette.forest,
                    onRefresh: _load,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: SkillBridgePalette.softSage,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: const Color(0xFFD5DFCF)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'NOT SURE WHERE TO START?',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  letterSpacing: 1.1,
                                  fontWeight: FontWeight.w800,
                                  color: SkillBridgePalette.sage,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                _goals.isEmpty
                                    ? 'Pick a guided path below — SkillBridge turns it into a real goal and step-by-step roadmap for you.'
                                    : 'You have ${_goals.length} goal(s) and ${_roadmaps.length} roadmap(s). Explore more beginner paths or jump straight into Practice.',
                                style: const TextStyle(
                                  fontSize: 13,
                                  height: 1.42,
                                  color: SkillBridgePalette.forest,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _liveUpdateCount > 0
                                    ? 'Recommendations consider your saved profile interests, skills, goals, and $_liveUpdateCount fetched tech update(s).'
                                    : 'Recommendations consider your saved profile, skills, and goals. Sync Discover feeds to include live tech trends.',
                                style: const TextStyle(
                                  fontSize: 11.4,
                                  height: 1.35,
                                  color: SkillBridgePalette.muted,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  if (!widget.isGuest)
                                    OutlinedButton.icon(
                                      onPressed: () =>
                                          navigateToSkillBridgeSection(
                                            context,
                                            SkillBridgeSection.profile,
                                          ),
                                      icon: const Icon(Icons.tune, size: 15),
                                      label: const Text(
                                        'Edit tech interests',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor:
                                            SkillBridgePalette.forest,
                                        side: const BorderSide(
                                          color: Color(0xFFC6D2BF),
                                        ),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                    ),
                                  OutlinedButton.icon(
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) => PracticeScreen(
                                            isGuest: widget.isGuest,
                                          ),
                                        ),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.psychology_outlined,
                                      size: 16,
                                    ),
                                    label: const Text(
                                      'Go to Practice',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor:
                                          SkillBridgePalette.forest,
                                      side: const BorderSide(
                                        color: Color(0xFFC6D2BF),
                                      ),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Recommended Learning Paths',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: SkillBridgePalette.forest,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Rule-based suggestions built from your interests, skills, and fetched updates (not fake AI scores).',
                          style: TextStyle(
                            fontSize: 12,
                            color: SkillBridgePalette.muted,
                          ),
                        ),
                        const SizedBox(height: 12),
                        for (final rec in _recommendations)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _PathCard(
                              rec: rec,
                              busy: _startingPath,
                              onPreview: () => _openPathPreview(rec),
                              onStart: () => _startPath(rec.template),
                            ),
                          ),
                        const SizedBox(height: 8),
                        _buildCoreResourcesCard(context),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoreResourcesCard(BuildContext context) {
    final topPath = _recommendations.isNotEmpty
        ? _recommendations.first.template
        : SkillBridgeCatalog.learningPaths.first;
    final resources = SkillBridgeCatalog.resourcesForPath(topPath);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SkillBridgePalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TRUSTED LEARNING RESOURCES',
            style: TextStyle(
              fontSize: 10.5,
              letterSpacing: 1.1,
              fontWeight: FontWeight.w800,
              color: SkillBridgePalette.sage,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tap any resource to preview and copy the verified official URL.',
            style: TextStyle(
              fontSize: 12,
              color: SkillBridgePalette.muted,
            ),
          ),
          const SizedBox(height: 10),
          for (final res in resources)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: SkillBridgePalette.warmPaper,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => showSafeUrlDialog(
                    context,
                    title: res.name,
                    rawUrl: res.url,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.menu_book_outlined,
                          size: 18,
                          color: SkillBridgePalette.forest,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${res.name} · ${res.kindLabel}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: SkillBridgePalette.forest,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                res.description,
                                style: const TextStyle(
                                  fontSize: 11.6,
                                  height: 1.35,
                                  color: SkillBridgePalette.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.open_in_new,
                          size: 16,
                          color: SkillBridgePalette.sage,
                        ),
                      ],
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

class _PathCard extends StatelessWidget {
  final RecommendedLearningPath rec;
  final bool busy;
  final VoidCallback onPreview;
  final VoidCallback onStart;

  const _PathCard({
    required this.rec,
    required this.busy,
    required this.onPreview,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final path = rec.template;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onPreview,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: rec.matchedInterestCount > 0 && !rec.alreadyStarted
                  ? const Color(0xFF9EB59B)
                  : SkillBridgePalette.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  SkillBridgePill(
                    label: path.domainLabel,
                    background: SkillBridgePalette.softSage,
                    foreground: SkillBridgePalette.forest,
                  ),
                  SkillBridgePill(
                    label: '${path.difficulty} · ${path.topics.length} steps',
                    background: SkillBridgePalette.warmPaper,
                    foreground: SkillBridgePalette.muted,
                  ),
                  if (rec.alreadyStarted)
                    const SkillBridgePill(
                      label: 'Started',
                      background: Color(0xFFDDE8E1),
                      foreground: SkillBridgePalette.forest,
                      icon: Icons.check_circle_outline,
                    )
                  else if (rec.matchedLiveUpdateCount > 0)
                    SkillBridgePill(
                      label: '${rec.matchedLiveUpdateCount} trend match(es)',
                      background: SkillBridgePalette.amberBg,
                      foreground: SkillBridgePalette.amberFg,
                      icon: Icons.trending_up_rounded,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                path.title,
                style: const TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                path.summary,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.42,
                  color: SkillBridgePalette.ink,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: SkillBridgePalette.warmPaper,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Why suggested: ${rec.whySuggested}',
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.38,
                    color: SkillBridgePalette.sage,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton.icon(
                    onPressed: busy ? null : onStart,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SkillBridgePalette.forest,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                    icon: const Icon(Icons.play_arrow_rounded, size: 18),
                    label: Text(
                      rec.alreadyStarted
                          ? 'Continue this path'
                          : 'Start this path',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: onPreview,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: SkillBridgePalette.forest,
                      side: const BorderSide(color: SkillBridgePalette.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                    child: const Text(
                      'View topics',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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

class _LearningPathDetailSheet extends StatelessWidget {
  final RecommendedLearningPath recommendation;
  final bool isGuest;

  const _LearningPathDetailSheet({
    required this.recommendation,
    required this.isGuest,
  });

  @override
  Widget build(BuildContext context) {
    final path = recommendation.template;
    final resources = SkillBridgeCatalog.resourcesForPath(path);
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.9,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: SkillBridgePalette.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  SkillBridgePill(
                    label: path.domainLabel,
                    background: SkillBridgePalette.softSage,
                    foreground: SkillBridgePalette.forest,
                  ),
                  SkillBridgePill(
                    label: path.levelRange,
                    background: Colors.white,
                    foreground: SkillBridgePalette.sage,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                path.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                path.summary,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.42,
                  color: SkillBridgePalette.ink,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: SkillBridgePalette.softSage,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Why suggested: ${recommendation.whySuggested}',
                  style: const TextStyle(
                    fontSize: 12.2,
                    height: 1.38,
                    color: SkillBridgePalette.forest,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              _sectionTitle('Why it matters'),
              Text(
                path.whyRelevant,
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.4,
                  color: SkillBridgePalette.ink,
                ),
              ),
              if (path.whoShouldLearn.isNotEmpty) ...[
                const SizedBox(height: 10),
                _sectionTitle('Who should learn it'),
                Text(
                  path.whoShouldLearn,
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: SkillBridgePalette.muted,
                  ),
                ),
              ],
              const SizedBox(height: 10),
              _sectionTitle('Prerequisites'),
              for (final item in path.prerequisites) _bullet(item),
              const SizedBox(height: 10),
              _sectionTitle('What you will learn'),
              for (final item in path.whatYouWillLearn) _bullet(item),
              const SizedBox(height: 12),
              _sectionTitle(
                'Guided topic sequence (${path.topics.length} steps)',
              ),
              const SizedBox(height: 6),
              for (int i = 0; i < path.topics.length; i++) ...[
                Builder(
                  builder: (_) {
                    final topic = path.topics[i];
                    final nextLabel = i < path.topics.length - 1
                        ? 'Next topic: ${path.topics[i + 1].title}'
                        : (topic.nextTopicHint ??
                              'Next: build the connected project below.');
                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: SkillBridgePalette.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${i + 1}. ${topic.title}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                              color: SkillBridgePalette.forest,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'What to study: ${topic.studyHint}',
                            style: const TextStyle(
                              fontSize: 12.2,
                              height: 1.38,
                              color: SkillBridgePalette.ink,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'After this topic: ${topic.objective}',
                            style: const TextStyle(
                              fontSize: 12.1,
                              height: 1.38,
                              color: SkillBridgePalette.muted,
                            ),
                          ),
                          if (topic.checkpointTask.isNotEmpty) ...[
                            const SizedBox(height: 5),
                            Text(
                              'Checkpoint task: ${topic.checkpointTask}',
                              style: const TextStyle(
                                fontSize: 12,
                                height: 1.38,
                                fontWeight: FontWeight.w700,
                                color: SkillBridgePalette.sage,
                              ),
                            ),
                          ],
                          const SizedBox(height: 5),
                          Text(
                            '${topic.estimatedDuration} · $nextLabel',
                            style: const TextStyle(
                              fontSize: 11.2,
                              height: 1.35,
                              color: SkillBridgePalette.muted,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
              const SizedBox(height: 6),
              _sectionTitle('Learning resources'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final res in resources)
                    ActionChip(
                      avatar: const Icon(
                        Icons.open_in_new,
                        size: 14,
                        color: SkillBridgePalette.forest,
                      ),
                      label: Text(
                        res.name,
                        style: const TextStyle(
                          fontSize: 11.8,
                          fontWeight: FontWeight.w700,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: SkillBridgePalette.border),
                      onPressed: () => showSafeUrlDialog(
                        context,
                        title: res.name,
                        rawUrl: res.url,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              _sectionTitle('Practical project idea after this path'),
              Text(
                path.projectIdeaAfter,
                style: const TextStyle(
                  fontSize: 12.6,
                  height: 1.4,
                  color: SkillBridgePalette.ink,
                ),
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop(false);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PracticeScreen(isGuest: isGuest),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: SkillBridgePalette.forest,
                  side: const BorderSide(color: SkillBridgePalette.border),
                  minimumSize: const Size(double.infinity, 44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.psychology_outlined, size: 18),
                label: const Text(
                  'Open Practice Tasks',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pop(true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SkillBridgePalette.forest,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  icon: const Icon(Icons.play_arrow_rounded, size: 19),
                  label: Text(
                    isGuest
                        ? 'Sign in to start this path'
                        : 'Create Goal & Roadmap',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w800,
        color: SkillBridgePalette.forest,
      ),
    ),
  );

  Widget _bullet(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 3),
    child: Text(
      '• $text',
      style: const TextStyle(
        fontSize: 12.4,
        height: 1.38,
        color: SkillBridgePalette.muted,
      ),
    ),
  );
}
