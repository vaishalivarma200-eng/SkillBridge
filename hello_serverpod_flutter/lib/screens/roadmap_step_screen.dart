import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/lesson_curriculum.dart';
import '../core/resource_resolver.dart';
import '../core/safe_url.dart';
import '../core/skill_progress_sync.dart';
import '../repositories/roadmap_repository.dart';
import '../repositories/skills_repository.dart';
import '../widgets/guest_sign_in_sheet.dart';
import '../widgets/skillbridge_ui.dart';

/// Dedicated, magazine-quality **Learning Step Experience**.
///
/// Turns any [LearningRoadmapStep] into a complete guided study session:
/// 1. Overview (learning objective, rationale, skill connection, prerequisites)
/// 2. Lesson (ordered concepts with explanations, key points, code, use case,
///    and tap-to-reveal checkpoints)
/// 3. Resources (topic-specific links grouped by kind, honestly distinguishing
///    curated pages from provider search results)
/// 4. Practice (progressive Understand -> Try -> Apply -> Build exercises with
///    manual verification and reflection)
/// 5. Complete (study notes, explicit checklist, PostgreSQL completion +
///    honest self-reported Skills sync, and clear "What's Next")
class RoadmapStepScreen extends StatefulWidget {
  final int? roadmapId;
  final String roadmapTitle;
  final LearningRoadmapStep step;
  final int stepIndex;
  final int totalSteps;
  final List<LearningRoadmapStep> allSteps;
  final List<RoadmapStepHistory> history;
  final List<LearningResource> attachedResources;
  final bool isPreview;

  const RoadmapStepScreen({
    super.key,
    required this.roadmapId,
    required this.roadmapTitle,
    required this.step,
    required this.stepIndex,
    required this.totalSteps,
    this.allSteps = const [],
    this.history = const [],
    this.attachedResources = const [],
    this.isPreview = false,
  });

  @override
  State<RoadmapStepScreen> createState() => _RoadmapStepScreenState();
}

class _RoadmapStepScreenState extends State<RoadmapStepScreen> {
  static const _tabs = <String>[
    'Overview',
    'Lesson',
    'Resources',
    'Practice',
    'Complete',
  ];

  RoadmapRepository? _roadmapRepo;
  SkillsRepository? _skillsRepo;
  late final StepLessonPlan _lesson;
  late LearningRoadmapStep _step;

  int _activeTab = 0;
  late Set<String> _doneConcepts;
  late Set<String> _openedResources;
  late Set<String> _doneExercises;
  late Map<String, String> _reflections;
  final Set<String> _revealedAnswers = <String>{};
  final Set<String> _revealedHints = <String>{};
  late final TextEditingController _notesController;
  late final TextEditingController _evidenceController;

  bool _checklistConfirmed = false;
  bool _savingProgress = false;
  bool _completing = false;
  bool _justCompleted = false;
  bool _dirty = false;
  String? _statusMessage;
  String? _errorMessage;
  String? _skillSyncNote;
  bool _roadmapFinished = false;

  @override
  void initState() {
    super.initState();
    if (!widget.isPreview) {
      _roadmapRepo = RoadmapRepository(client: client);
      _skillsRepo = SkillsRepository(client: client);
    }
    _step = widget.step;
    _lesson = LessonCurriculum.forStep(
      step: widget.step,
      roadmapTitle: widget.roadmapTitle,
    );

    final restored = StepStudyProgress.decodeLatest(
      widget.history,
      widget.step.id,
    );
    _doneConcepts = Set<String>.from(restored.completedConcepts);
    _openedResources = Set<String>.from(restored.openedResources);
    _doneExercises = Set<String>.from(restored.completedExercises);
    _reflections = Map<String, String>.from(restored.reflections);
    _notesController = TextEditingController(text: restored.notes);
    _evidenceController = TextEditingController(
      text: widget.step.completionEvidence ?? '',
    );
    _justCompleted = widget.step.status == RoadmapStepStatus.completed;
  }

  @override
  void dispose() {
    _notesController.dispose();
    _evidenceController.dispose();
    super.dispose();
  }

  bool get _canPersist =>
      !widget.isPreview &&
      _roadmapRepo != null &&
      _skillsRepo != null &&
      !authState.isGuest &&
      _step.id != null;

  bool get _hasConceptsRequirement =>
      _lesson.concepts.isEmpty ||
      _doneConcepts.length >= (_lesson.concepts.length > 2 ? 2 : 1);

  bool get _hasPracticeRequirement =>
      _lesson.exercises.isEmpty || _doneExercises.isNotEmpty;

  bool get _hasEvidenceRequirement =>
      _evidenceController.text.trim().isNotEmpty;

  bool get _readyToComplete =>
      _hasConceptsRequirement &&
      _hasPracticeRequirement &&
      _hasEvidenceRequirement &&
      _checklistConfirmed;

  StepStudyProgress _currentProgress() => StepStudyProgress(
    completedConcepts: _doneConcepts,
    openedResources: _openedResources,
    completedExercises: _doneExercises,
    reflections: _reflections,
    notes: _notesController.text,
  );

  Future<void> _saveProgress() async {
    if (!_canPersist) {
      await showGuestSignInSheet(
        context,
        featureName: 'saving step study progress',
      );
      return;
    }
    if (_savingProgress) return;
    setState(() {
      _savingProgress = true;
      _errorMessage = null;
      _statusMessage = null;
    });
    try {
      final updated = await _roadmapRepo!.updateStep(
        stepId: _step.id!,
        historyNote: _currentProgress().encode(),
      );
      if (!mounted) return;
      setState(() {
        _step = updated;
        _dirty = false;
        _statusMessage = 'Study progress saved to your roadmap history.';
      });
    } on ApiError catch (e) {
      if (mounted) setState(() => _errorMessage = e.message);
    } finally {
      if (mounted) setState(() => _savingProgress = false);
    }
  }

  Future<void> _completeStep() async {
    if (!_canPersist) {
      await showGuestSignInSheet(
        context,
        featureName: 'completing roadmap steps',
      );
      return;
    }
    if (!_readyToComplete || _completing) return;

    final evidence = _evidenceController.text.trim();
    setState(() {
      _completing = true;
      _errorMessage = null;
      _statusMessage = null;
    });

    try {
      final completed = await _roadmapRepo!.completeStep(
        stepId: _step.id!,
        completionEvidence: evidence,
        note: _currentProgress().encode(),
      );

      final skillName = (_step.relatedSkillName?.trim().isNotEmpty ?? false)
          ? _step.relatedSkillName!.trim()
          : _lesson.technology;
      String? syncNote;
      try {
        final sync = await SkillProgressSync.upsertSelfReportedSkill(
          skillName: skillName,
          fallbackCategory: 'Software Development',
          progressNote:
              'Completed step "${_step.title}" in "${widget.roadmapTitle}" (self-reported: $evidence).',
          evidenceType: SkillEvidenceType.completedExercise,
          listSkills: _skillsRepo!.getSkills,
          createSkill:
              ({
                required String skillName,
                required String technologyCategory,
                required String proficiencyDescription,
                required SkillVerificationStatus verificationStatus,
                required SkillEvidenceType evidenceType,
                String? evidenceReference,
                String? evidenceDescription,
              }) => _skillsRepo!.addSkill(
                skillName: skillName,
                technologyCategory: technologyCategory,
                proficiencyDescription: proficiencyDescription,
                verificationStatus: verificationStatus,
                evidenceType: evidenceType,
                evidenceReference: evidenceReference,
                evidenceDescription: evidenceDescription,
              ),
          updateSkill:
              ({
                required int id,
                String? proficiencyDescription,
                SkillVerificationStatus? verificationStatus,
                SkillEvidenceType? evidenceType,
                String? evidenceReference,
                String? evidenceDescription,
              }) => _skillsRepo!.updateSkill(
                id: id,
                proficiencyDescription: proficiencyDescription,
                verificationStatus: verificationStatus,
                evidenceType: evidenceType,
                evidenceReference: evidenceReference,
                evidenceDescription: evidenceDescription,
              ),
        );
        if (sync.created) {
          syncNote = 'Added "$skillName" to Your Skills (self-reported).';
        } else if (sync.updated) {
          syncNote = 'Updated "$skillName" in Your Skills (self-reported).';
        } else if (sync.skippedAlreadyVerified) {
          syncNote =
              '"$skillName" is already independently verified — kept untouched.';
        }
      } catch (_) {
        syncNote =
            'Step saved. Could not refresh Your Skills right now — check it when back online.';
      }

      var finishedRoadmap = false;
      if (widget.roadmapId != null) {
        try {
          final latest = await _roadmapRepo!.getRoadmapById(widget.roadmapId!);
          final allDone =
              latest.steps.isNotEmpty &&
              latest.steps.any(
                (s) => s.status == RoadmapStepStatus.completed,
              ) &&
              latest.steps.every(
                (s) =>
                    s.status == RoadmapStepStatus.completed ||
                    s.status == RoadmapStepStatus.skipped,
              );
          if (allDone && latest.roadmap.status != RoadmapStatus.completed) {
            await _roadmapRepo!.updateRoadmapStatus(
              widget.roadmapId!,
              RoadmapStatus.completed,
            );
            finishedRoadmap = true;
          }
        } catch (_) {}
      }

      if (!mounted) return;
      setState(() {
        _step = completed;
        _justCompleted = true;
        _dirty = false;
        _skillSyncNote = syncNote;
        _roadmapFinished = finishedRoadmap;
        _statusMessage =
            'Step completed and persisted to PostgreSQL (self-reported evidence).';
      });
    } on ApiError catch (e) {
      if (mounted) setState(() => _errorMessage = e.message);
    } finally {
      if (mounted) setState(() => _completing = false);
    }
  }

  Future<void> _openResource(ResolvedResource resource) async {
    await openSafeResourceUrl(
      context,
      title: resource.title,
      rawUrl: resource.url,
    );
    if (!mounted) return;
    setState(() {
      _openedResources.add(resource.url);
      _dirty = true;
    });
  }

  Future<void> _openNextStep() async {
    if (widget.stepIndex + 1 >= widget.allSteps.length) {
      Navigator.of(context).pop(true);
      return;
    }
    final nextStep = widget.allSteps[widget.stepIndex + 1];
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => RoadmapStepScreen(
          roadmapId: widget.roadmapId,
          roadmapTitle: widget.roadmapTitle,
          step: nextStep,
          stepIndex: widget.stepIndex + 1,
          totalSteps: widget.totalSteps,
          allSteps: widget.allSteps,
          history: widget.history,
          attachedResources: const [],
          isPreview: widget.isPreview,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 900;
    final completed = _step.status == RoadmapStepStatus.completed;

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {},
      child: Scaffold(
        backgroundColor: SkillBridgePalette.linen,
        appBar: AppBar(
          backgroundColor: SkillBridgePalette.linen,
          foregroundColor: SkillBridgePalette.forest,
          elevation: 0,
          titleSpacing: 4,
          title: Text(
            widget.roadmapTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: SkillBridgeType.eyebrow(
              size: 11,
              color: SkillBridgePalette.sage,
            ),
          ),
          actions: [
            if (_canPersist)
              TextButton.icon(
                onPressed: _savingProgress ? null : _saveProgress,
                icon: _savingProgress
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: SkillBridgePalette.forest,
                        ),
                      )
                    : Icon(
                        _dirty
                            ? Icons.bookmark_add_outlined
                            : Icons.bookmark_added_outlined,
                        size: 17,
                      ),
                label: Text(
                  _dirty ? 'Save' : 'Saved',
                  style: SkillBridgeType.label(size: 12.5),
                ),
              ),
            const SizedBox(width: 6),
          ],
        ),
        body: Column(
          children: [
            _buildMasthead(completed),
            if (!isWide) _buildUnderlineTabs(),
            const Divider(
              height: 1,
              thickness: 1,
              color: SkillBridgePalette.rule,
            ),
            Expanded(
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDesktopOutlineRail(),
                        const VerticalDivider(
                          width: 1,
                          thickness: 1,
                          color: SkillBridgePalette.rule,
                        ),
                        Expanded(child: _buildActiveContent(completed)),
                      ],
                    )
                  : _buildActiveContent(completed),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMasthead(bool completed) {
    final stepNum = widget.stepIndex + 1;
    final total = widget.totalSteps <= 0 ? 1 : widget.totalSteps;
    return Container(
      width: double.infinity,
      color: SkillBridgePalette.linen,
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1020),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'STEP $stepNum OF $total · ${_lesson.technology.toUpperCase()}',
                    style: SkillBridgeType.eyebrow(
                      color: SkillBridgePalette.ochre,
                    ),
                  ),
                  if (completed)
                    const SkillBridgePill(
                      label: 'Completed (self-reported)',
                      background: SkillBridgePalette.softSage,
                      foreground: SkillBridgePalette.forest,
                      icon: Icons.check_circle_outline,
                    )
                  else if (widget.isPreview)
                    const SkillBridgePill(
                      label: 'Preview',
                      background: SkillBridgePalette.amberBg,
                      foreground: SkillBridgePalette.amberFg,
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                _step.title,
                style: SkillBridgeType.display(size: 27),
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 560;
                  final rails = [
                    SkillBridgeProgressRail(
                      completed: _doneConcepts.length,
                      total: _lesson.concepts.length,
                      label: 'Concepts studied',
                    ),
                    SkillBridgeProgressRail(
                      completed: _openedResources.length,
                      total: _lesson.resources.length,
                      label: 'Resources opened',
                      fillColor: SkillBridgePalette.ochre,
                    ),
                    SkillBridgeProgressRail(
                      completed: _doneExercises.length,
                      total: _lesson.exercises.length,
                      label: 'Practice checked',
                      fillColor: SkillBridgePalette.sage,
                    ),
                  ];
                  if (wide) {
                    return Row(
                      children: [
                        for (int i = 0; i < rails.length; i++) ...[
                          Expanded(child: rails[i]),
                          if (i < rails.length - 1) const SizedBox(width: 20),
                        ],
                      ],
                    );
                  }
                  return Column(
                    children: [
                      rails[0],
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(child: rails[1]),
                          const SizedBox(width: 14),
                          Expanded(child: rails[2]),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUnderlineTabs() {
    return SizedBox(
      height: 44,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        scrollDirection: Axis.horizontal,
        itemCount: _tabs.length,
        itemBuilder: (context, i) {
          final active = i == _activeTab;
          return InkWell(
            onTap: () => setState(() => _activeTab = i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: active
                        ? SkillBridgePalette.forest
                        : Colors.transparent,
                    width: 2.5,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  _tabs[i],
                  style: SkillBridgeType.label(
                    size: 13,
                    weight: active ? FontWeight.w700 : FontWeight.w500,
                    color: active
                        ? SkillBridgePalette.forest
                        : SkillBridgePalette.muted,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDesktopOutlineRail() {
    return SizedBox(
      width: 240,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 16, 28),
        children: [
          Text(
            'STUDY OUTLINE',
            style: SkillBridgeType.eyebrow(size: 10),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < _tabs.length; i++) ...[
            InkWell(
              borderRadius: BorderRadius.circular(6),
              onTap: () => setState(() => _activeTab = i),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: _activeTab == i
                      ? SkillBridgePalette.softSage
                      : Colors.transparent,
                  border: Border(
                    left: BorderSide(
                      color: _activeTab == i
                          ? SkillBridgePalette.forest
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      '0${i + 1}',
                      style: SkillBridgeType.mono(
                        size: 11,
                        color: _activeTab == i
                            ? SkillBridgePalette.forest
                            : SkillBridgePalette.muted,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _tabs[i],
                        style: SkillBridgeType.label(
                          size: 13.5,
                          weight: _activeTab == i
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: _activeTab == i
                              ? SkillBridgePalette.forest
                              : SkillBridgePalette.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 2),
          ],
          const SizedBox(height: 24),
          const Divider(color: SkillBridgePalette.rule),
          const SizedBox(height: 14),
          Text(
            'PACING',
            style: SkillBridgeType.eyebrow(size: 9.5),
          ),
          const SizedBox(height: 6),
          Text(
            (_step.estimatedDuration?.trim().isNotEmpty ?? false)
                ? _step.estimatedDuration!.trim()
                : 'Self-paced study session',
            style: SkillBridgeType.body(
              size: 12.5,
              color: SkillBridgePalette.muted,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveContent(bool completed) {
    final child = switch (_activeTab) {
      0 => _buildOverviewTab(),
      1 => _buildLessonTab(),
      2 => _buildResourcesTab(),
      3 => _buildPracticeTab(),
      _ => _buildCompleteTab(completed),
    };

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 740),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_statusMessage != null) ...[
                SkillBridgeBanner(
                  message: _statusMessage!,
                  onDismiss: () => setState(() => _statusMessage = null),
                ),
                const SizedBox(height: 16),
              ],
              if (_errorMessage != null) ...[
                SkillBridgeBanner(
                  message: _errorMessage!,
                  isError: true,
                  onDismiss: () => setState(() => _errorMessage = null),
                ),
                const SizedBox(height: 16),
              ],
              child,
            ],
          ),
        ),
      ),
    );
  }

  // ── 1. OVERVIEW TAB ────────────────────────────────────────────────────────
  Widget _buildOverviewTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_lesson.isCustomFallback) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: SkillBridgePalette.amberBg,
              border: Border(
                left: BorderSide(color: SkillBridgePalette.ochre, width: 3),
              ),
            ),
            child: Text(
              'Custom roadmap step — SkillBridge pairs your step objective with a structured study guide and topic-specific resource links below.',
              style: SkillBridgeType.body(
                size: 12.8,
                color: SkillBridgePalette.amberFg,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(height: 22),
        ],
        const SkillBridgeSectionHeader(
          eyebrow: 'A · Learning Objective',
          title: 'What you are learning here',
        ),
        const SizedBox(height: 18),
        _overviewRow('What is this topic?', _lesson.whatIsIt),
        _overviewRow('Why is it needed?', _lesson.whyNeeded),
        _overviewRow('What you will understand', _lesson.afterThisStep),
        _overviewRow('How it connects to the skill', _lesson.skillConnection),
        const SizedBox(height: 26),
        const SkillBridgeSectionHeader(
          eyebrow: 'B · Prerequisites',
          title: 'Before you begin',
        ),
        const SizedBox(height: 14),
        for (final prereq in _lesson.prerequisites)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Icon(
                    Icons.circle,
                    size: 5,
                    color: SkillBridgePalette.sage,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    prereq,
                    style: SkillBridgeType.body(size: 14),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: const BoxDecoration(
            color: SkillBridgePalette.warmPaper,
            border: Border(
              left: BorderSide(color: SkillBridgePalette.forest, width: 3),
            ),
          ),
          child: Text(
            'Study tip: ${_lesson.beginnerTip}',
            style: SkillBridgeType.body(
              size: 13.2,
              color: SkillBridgePalette.forest,
              height: 1.48,
            ),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            ElevatedButton.icon(
              onPressed: () => setState(() => _activeTab = 1),
              icon: const Icon(Icons.menu_book_outlined, size: 18),
              label: Text(
                'Start lesson (${_lesson.concepts.length})',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 13,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _overviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: SkillBridgeType.eyebrow(
              size: 10,
              color: SkillBridgePalette.sage,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: SkillBridgeType.body(size: 14.5, height: 1.55),
          ),
        ],
      ),
    );
  }

  // ── 2. LESSON TAB ──────────────────────────────────────────────────────────
  Widget _buildLessonTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SkillBridgeSectionHeader(
          eyebrow: 'C · Structured Lesson',
          title: '${_lesson.concepts.length} ordered concepts',
        ),
        const SizedBox(height: 18),
        for (int i = 0; i < _lesson.concepts.length; i++) ...[
          _buildConceptSection(_lesson.concepts[i], i),
          if (i < _lesson.concepts.length - 1) ...[
            const SizedBox(height: 28),
            const Divider(color: SkillBridgePalette.rule),
            const SizedBox(height: 28),
          ],
        ],
        const SizedBox(height: 30),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => setState(() => _activeTab = 2),
              icon: const Icon(Icons.link_rounded, size: 17),
              label: const Text('Open Resources'),
              style: OutlinedButton.styleFrom(
                foregroundColor: SkillBridgePalette.forest,
                side: const BorderSide(color: SkillBridgePalette.rule),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () => setState(() => _activeTab = 3),
              icon: const Icon(Icons.arrow_forward, size: 17),
              label: const Text('Go to Practice'),
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildConceptSection(LessonConcept c, int index) {
    final understood = _doneConcepts.contains(c.id);
    final answerShown = _revealedAnswers.contains(c.id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                c.title,
                style: SkillBridgeType.heading(
                  size: 22,
                  color: SkillBridgePalette.forest,
                ),
              ),
            ),
            const SizedBox(width: 12),
            InkWell(
              borderRadius: BorderRadius.circular(6),
              onTap: () {
                setState(() {
                  if (understood) {
                    _doneConcepts.remove(c.id);
                  } else {
                    _doneConcepts.add(c.id);
                  }
                  _dirty = true;
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      understood
                          ? Icons.check_box_rounded
                          : Icons.check_box_outline_blank_rounded,
                      size: 20,
                      color: understood
                          ? SkillBridgePalette.forest
                          : SkillBridgePalette.muted,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      understood ? 'Understood' : 'Mark done',
                      style: SkillBridgeType.label(
                        size: 12,
                        color: understood
                            ? SkillBridgePalette.forest
                            : SkillBridgePalette.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          c.explanation,
          style: SkillBridgeType.body(size: 14.5, height: 1.6),
        ),
        const SizedBox(height: 14),
        Text(
          'KEY POINTS',
          style: SkillBridgeType.eyebrow(
            size: 10,
            color: SkillBridgePalette.sage,
          ),
        ),
        const SizedBox(height: 6),
        for (final kp in c.keyPoints)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 7),
                  child: Icon(
                    Icons.circle,
                    size: 4.5,
                    color: SkillBridgePalette.forest,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(kp, style: SkillBridgeType.body(size: 13.6)),
                ),
              ],
            ),
          ),
        const SizedBox(height: 14),
        SkillBridgeCodeBlock(
          code: c.exampleCode,
          language: c.exampleLanguage,
          caption: c.exampleExplanation,
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(14, 11, 14, 11),
          decoration: const BoxDecoration(
            color: SkillBridgePalette.warmPaper,
            border: Border(
              left: BorderSide(color: SkillBridgePalette.ochre, width: 2.5),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WHERE THIS SHOWS UP',
                style: SkillBridgeType.eyebrow(
                  size: 9.6,
                  color: SkillBridgePalette.ochre,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                c.realWorldUseCase,
                style: SkillBridgeType.body(size: 13.2, height: 1.48),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: () => setState(() {
            if (answerShown) {
              _revealedAnswers.remove(c.id);
            } else {
              _revealedAnswers.add(c.id);
            }
          }),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: SkillBridgePalette.softSage.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'QUICK CHECKPOINT',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: SkillBridgeType.eyebrow(
                          size: 9.6,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        answerShown ? 'Hide' : 'Answer',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: SkillBridgeType.label(
                          size: 11.5,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  c.checkpointQuestion,
                  style: SkillBridgeType.body(
                    size: 13.5,
                    weight: FontWeight.w600,
                    color: SkillBridgePalette.forest,
                  ),
                ),
                if (answerShown) ...[
                  const SizedBox(height: 8),
                  const Divider(color: SkillBridgePalette.rule),
                  const SizedBox(height: 8),
                  Text(
                    c.checkpointAnswer,
                    style: SkillBridgeType.body(
                      size: 13.2,
                      color: SkillBridgePalette.ink,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── 3. RESOURCES TAB ───────────────────────────────────────────────────────
  Widget _buildResourcesTab() {
    final grouped = ResourceResolver.groupByKind(_lesson.resources);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SkillBridgeSectionHeader(
          eyebrow: 'D · Topic-Specific Resources',
          title: 'Where to study this step',
        ),
        const SizedBox(height: 10),
        Text(
          'Links below point directly to curated topic pages wherever verified, or to a provider-specific search pre-filled with this topic (clearly labeled "Search results").',
          style: SkillBridgeType.body(
            size: 13.2,
            color: SkillBridgePalette.muted,
          ),
        ),
        const SizedBox(height: 22),
        for (final entry in grouped.entries) ...[
          Text(
            entry.key.label.toUpperCase(),
            style: SkillBridgeType.eyebrow(
              color: SkillBridgePalette.sage,
            ),
          ),
          const SizedBox(height: 8),
          const Divider(color: SkillBridgePalette.rule),
          for (final res in entry.value) _resourceRow(res),
          const SizedBox(height: 22),
        ],
        if (widget.attachedResources.isNotEmpty) ...[
          Text(
            'ATTACHED TO THIS STEP',
            style: SkillBridgeType.eyebrow(color: SkillBridgePalette.ochre),
          ),
          const SizedBox(height: 8),
          const Divider(color: SkillBridgePalette.rule),
          for (final attached in widget.attachedResources)
            _resourceRow(
              ResolvedResource(
                title: attached.title,
                provider: attached.sourceName,
                url: attached.resourceUrl,
                teaches: attached.description,
                kind: ResourceKind.officialDocs,
              ),
            ),
        ],
      ],
    );
  }

  Widget _resourceRow(ResolvedResource res) {
    final opened = _openedResources.contains(res.url);
    return InkWell(
      onTap: () => _openResource(res),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: SkillBridgePalette.border),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        res.provider,
                        style: SkillBridgeType.eyebrow(
                          size: 10,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                      SkillBridgePill(
                        label: res.badgeLabel,
                        background: res.isSearchLink
                            ? SkillBridgePalette.amberBg
                            : SkillBridgePalette.softSage,
                        foreground: res.isSearchLink
                            ? SkillBridgePalette.amberFg
                            : SkillBridgePalette.forest,
                      ),
                      if (opened)
                        const SkillBridgePill(
                          label: 'Opened',
                          background: Color(0xFFDCE7DF),
                          foreground: SkillBridgePalette.forest,
                          icon: Icons.check,
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    res.title,
                    style: SkillBridgeType.heading(
                      size: 17.5,
                      color: SkillBridgePalette.ink,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    res.teaches,
                    style: SkillBridgeType.body(
                      size: 13,
                      color: SkillBridgePalette.muted,
                      height: 1.44,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            IconButton(
              tooltip: 'Preview / copy URL',
              onPressed: () => showSafeUrlDialog(
                context,
                title: res.title,
                rawUrl: res.url,
              ),
              icon: const Icon(
                Icons.copy_rounded,
                size: 17,
                color: SkillBridgePalette.muted,
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Icon(
                Icons.open_in_new_rounded,
                size: 18,
                color: SkillBridgePalette.forest,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── 4. PRACTICE TAB ────────────────────────────────────────────────────────
  Widget _buildPracticeTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SkillBridgeSectionHeader(
          eyebrow: 'E · Progressive Practice',
          title: 'Try it yourself',
        ),
        const SizedBox(height: 10),
        Text(
          'Work through these exercises in your editor, browser playground, or notebook. SkillBridge does not fake code execution or auto-grade solutions — verify each result honestly with the manual check.',
          style: SkillBridgeType.body(
            size: 13.2,
            color: SkillBridgePalette.muted,
          ),
        ),
        const SizedBox(height: 22),
        for (int i = 0; i < _lesson.exercises.length; i++) ...[
          _buildExerciseBlock(_lesson.exercises[i], i),
          if (i < _lesson.exercises.length - 1) ...[
            const SizedBox(height: 24),
            const Divider(color: SkillBridgePalette.rule),
            const SizedBox(height: 24),
          ],
        ],
        const SizedBox(height: 28),
        ElevatedButton.icon(
          onPressed: () => setState(() => _activeTab = 4),
          icon: const Icon(Icons.fact_check_outlined, size: 18),
          label: const Text('Review completion checklist'),
          style: ElevatedButton.styleFrom(
            backgroundColor: SkillBridgePalette.forest,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExerciseBlock(StepPracticeExercise ex, int index) {
    final checked = _doneExercises.contains(ex.id);
    final hintVisible = _revealedHints.contains(ex.id);
    final stageColor = switch (ex.stage) {
      PracticeStage.understand => SkillBridgePalette.sage,
      PracticeStage.tryIt => SkillBridgePalette.ochre,
      PracticeStage.apply => SkillBridgePalette.forest,
      PracticeStage.buildSmall => SkillBridgePalette.terracotta,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SkillBridgePill(
              label: ex.stage.shortLabel,
              background: stageColor.withValues(alpha: 0.13),
              foreground: stageColor,
            ),
            Text(
              'Exercise ${index + 1}',
              style: SkillBridgeType.eyebrow(size: 10),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          ex.title,
          style: SkillBridgeType.heading(size: 20),
        ),
        const SizedBox(height: 6),
        Text(
          ex.objective,
          style: SkillBridgeType.body(size: 13.8),
        ),
        const SizedBox(height: 12),
        for (int i = 0; i < ex.instructions.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${i + 1}.',
                  style: SkillBridgeType.mono(
                    size: 12,
                    color: SkillBridgePalette.forest,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    ex.instructions[i],
                    style: SkillBridgeType.body(size: 13.5),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        SkillBridgeCodeBlock(
          code: ex.exampleInputOutput,
          language: 'expected output',
        ),
        const SizedBox(height: 10),
        if (ex.hints.isNotEmpty) ...[
          TextButton.icon(
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              visualDensity: VisualDensity.compact,
              foregroundColor: SkillBridgePalette.ochre,
            ),
            onPressed: () => setState(() {
              if (hintVisible) {
                _revealedHints.remove(ex.id);
              } else {
                _revealedHints.add(ex.id);
              }
            }),
            icon: Icon(
              hintVisible
                  ? Icons.lightbulb_rounded
                  : Icons.lightbulb_outline_rounded,
              size: 16,
            ),
            label: Text(hintVisible ? 'Hide hint' : 'Show hint'),
          ),
          if (hintVisible)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                ex.hints.join(' '),
                style: SkillBridgeType.body(
                  size: 13,
                  color: SkillBridgePalette.amberFg,
                ),
              ),
            ),
        ],
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: SkillBridgePalette.warmPaper,
            border: Border.all(color: SkillBridgePalette.border),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'EXPECTED RESULT',
                style: SkillBridgeType.eyebrow(size: 9.5),
              ),
              const SizedBox(height: 3),
              Text(
                ex.expectedResult,
                style: SkillBridgeType.body(size: 13),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: () => setState(() {
                  if (checked) {
                    _doneExercises.remove(ex.id);
                  } else {
                    _doneExercises.add(ex.id);
                  }
                  _dirty = true;
                }),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      checked
                          ? Icons.check_box_rounded
                          : Icons.check_box_outline_blank_rounded,
                      size: 20,
                      color: checked
                          ? SkillBridgePalette.forest
                          : SkillBridgePalette.muted,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Manual check: ${ex.manualCheck}',
                        style: SkillBridgeType.label(
                          size: 12.6,
                          color: checked
                              ? SkillBridgePalette.forest
                              : SkillBridgePalette.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                initialValue: _reflections[ex.id] ?? '',
                onChanged: (v) {
                  _reflections[ex.id] = v;
                  _dirty = true;
                },
                maxLines: 2,
                style: SkillBridgeType.body(size: 13),
                decoration: InputDecoration(
                  isDense: true,
                  labelText: 'Reflection: ${ex.reflectionQuestion}',
                  filled: true,
                  fillColor: SkillBridgePalette.purePaper,
                  border: const OutlineInputBorder(
                    borderSide: BorderSide(color: SkillBridgePalette.border),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── 5. COMPLETE TAB ────────────────────────────────────────────────────────
  Widget _buildCompleteTab(bool completed) {
    final hasNext = widget.stepIndex + 1 < widget.allSteps.length;
    final nextTitle = hasNext
        ? widget.allSteps[widget.stepIndex + 1].title
        : null;

    if (_justCompleted && completed) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: const BoxDecoration(
              color: SkillBridgePalette.softSage,
              border: Border(
                left: BorderSide(color: SkillBridgePalette.forest, width: 4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'STEP COMPLETED · SELF-REPORTED',
                  style: SkillBridgeType.eyebrow(
                    color: SkillBridgePalette.forest,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _step.title,
                  style: SkillBridgeType.heading(size: 24),
                ),
                if (_step.completionEvidence != null &&
                    _step.completionEvidence!.trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Saved evidence: ${_step.completionEvidence!}',
                    style: SkillBridgeType.body(size: 13.5),
                  ),
                ],
                if (_skillSyncNote != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _skillSyncNote!,
                    style: SkillBridgeType.label(
                      size: 12.6,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                ],
                if (_roadmapFinished) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Every step in "${widget.roadmapTitle}" is complete — the roadmap status is now Completed.',
                    style: SkillBridgeType.label(
                      size: 12.8,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          SkillBridgeSectionHeader(
            eyebrow: 'What Comes Next',
            title: hasNext ? nextTitle! : 'Build or deepen your proof',
          ),
          const SizedBox(height: 12),
          Text(
            hasNext
                ? 'Continue straight into Step ${widget.stepIndex + 2} while these concepts are fresh.'
                : 'You finished this roadmap. Review your saved self-reported skills in Grow or start a small project in Build to collect stronger evidence.',
            style: SkillBridgeType.body(
              size: 14,
              color: SkillBridgePalette.muted,
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: _openNextStep,
            icon: Icon(
              hasNext ? Icons.arrow_forward : Icons.check,
              size: 18,
            ),
            label: Text(
              hasNext
                  ? 'Continue to Step ${widget.stepIndex + 2}'
                  : 'Back to Roadmap',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: SkillBridgePalette.forest,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SkillBridgeSectionHeader(
          eyebrow: 'F · Progress & Completion',
          title: 'Record what you learned',
        ),
        const SizedBox(height: 14),
        Text(
          'Personal study notes',
          style: SkillBridgeType.label(size: 13),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _notesController,
          maxLines: 4,
          onChanged: (_) => setState(() => _dirty = true),
          style: SkillBridgeType.body(size: 13.5),
          decoration: const InputDecoration(
            hintText:
                'Key ideas to remember, questions left open, or links to snippets you tried.',
            filled: true,
            fillColor: SkillBridgePalette.purePaper,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: SkillBridgePalette.border),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Completion checklist',
          style: SkillBridgeType.label(size: 13),
        ),
        const SizedBox(height: 8),
        _checklistRow(
          _hasConceptsRequirement,
          _lesson.concepts.length > 2
              ? 'Mark at least 2 concepts understood (${_doneConcepts.length}/${_lesson.concepts.length})'
              : 'Mark at least 1 concept understood (${_doneConcepts.length}/${_lesson.concepts.length})',
          onTap: () => setState(() => _activeTab = 1),
        ),
        _checklistRow(
          _hasPracticeRequirement,
          'Verify at least 1 practice exercise (${_doneExercises.length}/${_lesson.exercises.length})',
          onTap: () => setState(() => _activeTab = 3),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _evidenceController,
          maxLines: 2,
          onChanged: (_) => setState(() {}),
          style: SkillBridgeType.body(size: 13.5),
          decoration: const InputDecoration(
            labelText: 'Completion evidence (required) *',
            hintText:
                'Example: Built LearningTask class in DartPad and tested markDone().',
            filled: true,
            fillColor: SkillBridgePalette.purePaper,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: SkillBridgePalette.border),
            ),
          ),
        ),
        const SizedBox(height: 12),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          activeColor: SkillBridgePalette.forest,
          value: _checklistConfirmed,
          onChanged: (v) => setState(() => _checklistConfirmed = v ?? false),
          title: Text(
            'I practiced these concepts myself. Save this honestly as self-reported progress (not independently verified).',
            style: SkillBridgeType.body(size: 13),
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            if (_canPersist)
              OutlinedButton.icon(
                onPressed: _savingProgress ? null : _saveProgress,
                icon: const Icon(Icons.bookmark_outline, size: 17),
                label: const Text('Save notes only'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: SkillBridgePalette.forest,
                  side: const BorderSide(color: SkillBridgePalette.rule),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ElevatedButton.icon(
              onPressed: (!_canPersist || (_readyToComplete && !_completing))
                  ? _completeStep
                  : null,
              icon: _completing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.check_circle_outline, size: 18),
              label: Text(
                _canPersist
                    ? 'Complete step & update Skills'
                    : 'Sign in to save & complete',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 13,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _checklistRow(bool done, String label, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(
              done
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              size: 18,
              color: done
                  ? SkillBridgePalette.forest
                  : SkillBridgePalette.muted,
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                label,
                style: SkillBridgeType.body(
                  size: 13.4,
                  color: done
                      ? SkillBridgePalette.forest
                      : SkillBridgePalette.ink,
                ),
              ),
            ),
            if (!done && onTap != null)
              const Icon(
                Icons.arrow_forward,
                size: 14,
                color: SkillBridgePalette.muted,
              ),
          ],
        ),
      ),
    );
  }
}
