import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/lesson_curriculum.dart';
import '../core/safe_url.dart';
import '../core/skill_progress_sync.dart';
import '../repositories/roadmap_repository.dart';
import '../repositories/skills_repository.dart';
import '../widgets/skillbridge_ui.dart';
import 'roadmap_step_screen.dart';

/// Detailed roadmap screen with ordered step management, drag/button
/// reordering, completion evidence, attributed resources, and immutable step
/// history.
class RoadmapDetailScreen extends StatefulWidget {
  final int roadmapId;

  const RoadmapDetailScreen({super.key, required this.roadmapId});

  @override
  State<RoadmapDetailScreen> createState() => _RoadmapDetailScreenState();
}

class _RoadmapDetailScreenState extends State<RoadmapDetailScreen> {
  late final RoadmapRepository _repository;
  late final SkillsRepository _skillsRepository;

  RoadmapDetail? _detail;
  List<LearningResource> _resources = const [];
  bool _loading = true;
  bool _busy = false;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _repository = RoadmapRepository(client: client);
    _skillsRepository = SkillsRepository(client: client);
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final detail = await _repository.getRoadmapById(widget.roadmapId);
      final resources = await _repository.getRoadmapResources(
        roadmapId: widget.roadmapId,
      );
      if (!mounted) return;
      setState(() {
        _detail = detail;
        _resources = resources;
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

  Future<void> _updateRoadmapStatus(RoadmapStatus status) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
      _statusMessage = null;
    });
    try {
      await _repository.updateRoadmapStatus(widget.roadmapId, status);
      if (!mounted) return;
      setState(() => _statusMessage = 'Roadmap status set to ${status.name}.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteRoadmap() async {
    final roadmap = _detail?.roadmap;
    if (roadmap == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: SkillBridgePalette.warmPaper,
        title: const Text(
          'Delete roadmap?',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: SkillBridgePalette.forest,
          ),
        ),
        content: Text(
          'Permanently delete "${roadmap.title}" and its steps?',
          style: const TextStyle(color: SkillBridgePalette.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: SkillBridgePalette.errorFg,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy = true);
    try {
      await _repository.deleteRoadmap(widget.roadmapId);
      if (mounted) Navigator.of(context).pop();
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
          _busy = false;
        });
      }
    }
  }

  Future<void> _openStepForm({LearningRoadmapStep? existing}) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _StepFormSheet(
        repository: _repository,
        roadmapId: widget.roadmapId,
        existing: existing,
      ),
    );
    if (saved == true && mounted) {
      setState(
        () => _statusMessage = existing == null ? 'Step added.' : 'Step saved.',
      );
      await _load();
    }
  }

  Future<void> _completeStep(LearningRoadmapStep step) async {
    if (step.id == null) return;
    final result = await showDialog<({String evidence, String note})>(
      context: context,
      builder: (_) => _CompleteStepDialog(
        initialEvidence: step.completionEvidence ?? '',
      ),
    );
    if (result == null || !mounted) return;
    if (result.evidence.isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'Completion evidence is required.',
        );
      });
      return;
    }

    setState(() {
      _busy = true;
      _error = null;
      _statusMessage = null;
    });
    try {
      await _repository.completeStep(
        stepId: step.id!,
        completionEvidence: result.evidence,
        note: result.note.isEmpty ? null : result.note,
      );

      final relatedSkill = step.relatedSkillName?.trim() ?? '';
      String skillNote = '';
      if (relatedSkill.isNotEmpty) {
        try {
          final syncResult = await SkillProgressSync.upsertSelfReportedSkill(
            skillName: relatedSkill,
            fallbackCategory: 'Software Development',
            progressNote:
                'Completed roadmap step "${step.title}" (self-reported evidence: ${result.evidence}).',
            evidenceType: SkillEvidenceType.completedExercise,
            listSkills: _skillsRepository.getSkills,
            createSkill:
                ({
                  required String skillName,
                  required String technologyCategory,
                  required String proficiencyDescription,
                  required SkillVerificationStatus verificationStatus,
                  required SkillEvidenceType evidenceType,
                  String? evidenceReference,
                  String? evidenceDescription,
                }) => _skillsRepository.addSkill(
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
                }) => _skillsRepository.updateSkill(
                  id: id,
                  proficiencyDescription: proficiencyDescription,
                  verificationStatus: verificationStatus,
                  evidenceType: evidenceType,
                  evidenceReference: evidenceReference,
                  evidenceDescription: evidenceDescription,
                ),
          );
          if (syncResult.created) {
            skillNote = ' Added "$relatedSkill" to Skills (self-reported).';
          } else if (syncResult.updated) {
            skillNote = ' Updated "$relatedSkill" in Skills (self-reported).';
          }
        } catch (_) {
          // Never fail step completion if optional skill sync hits a transient error.
        }
      }

      // If all steps are now completed/skipped (with at least 1 completed),
      // mark the roadmap completed automatically.
      final updatedDetail = await _repository.getRoadmapById(widget.roadmapId);
      final steps = updatedDetail.steps;
      final allDone =
          steps.isNotEmpty &&
          steps.any((s) => s.status == RoadmapStepStatus.completed) &&
          steps.every(
            (s) =>
                s.status == RoadmapStepStatus.completed ||
                s.status == RoadmapStepStatus.skipped,
          );
      var pathFinishedNote = '';
      if (allDone && updatedDetail.roadmap.status != RoadmapStatus.completed) {
        try {
          await _repository.updateRoadmapStatus(
            widget.roadmapId,
            RoadmapStatus.completed,
          );
          pathFinishedNote = ' Learning path marked completed!';
        } catch (_) {}
      }

      if (!mounted) return;
      setState(
        () => _statusMessage =
            'Step marked completed.$skillNote$pathFinishedNote',
      );
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _moveStep(int oldIndex, int newIndex) async {
    final steps = List<LearningRoadmapStep>.of(_detail?.steps ?? const []);
    if (oldIndex < 0 ||
        oldIndex >= steps.length ||
        newIndex < 0 ||
        newIndex >= steps.length ||
        _busy) {
      return;
    }
    final moved = steps.removeAt(oldIndex);
    steps.insert(newIndex, moved);
    final orderedIds = steps.map((s) => s.id).whereType<int>().toList();
    if (orderedIds.length != steps.length) return;

    setState(() => _busy = true);
    try {
      await _repository.reorderSteps(
        roadmapId: widget.roadmapId,
        orderedStepIds: orderedIds,
      );
      if (!mounted) return;
      setState(() => _statusMessage = 'Step order updated.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openStepLesson(int index) async {
    final detail = _detail;
    if (detail == null || index < 0 || index >= detail.steps.length) return;
    final step = detail.steps[index];
    List<LearningResource> stepResources = _resources;
    if (step.id != null) {
      try {
        stepResources = await _repository.getRoadmapResources(
          roadmapId: widget.roadmapId,
          stepId: step.id,
        );
      } catch (_) {}
    }
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RoadmapStepScreen(
          roadmapId: widget.roadmapId,
          roadmapTitle: detail.roadmap.title,
          step: step,
          stepIndex: index,
          totalSteps: detail.steps.length,
          allSteps: detail.steps,
          history: detail.history,
          attachedResources: stepResources,
        ),
      ),
    );
    if (mounted) await _load();
  }

  Future<void> _attachResource(LearningRoadmapStep step) async {
    if (step.id == null) return;
    final attached = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _AttachResourceSheet(
        repository: _repository,
        stepId: step.id!,
      ),
    );
    if (attached == true && mounted) {
      setState(() => _statusMessage = 'Resource attached.');
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final detail = _detail;
    return Scaffold(
      backgroundColor: SkillBridgePalette.linen,
      appBar: AppBar(
        backgroundColor: SkillBridgePalette.linen,
        foregroundColor: SkillBridgePalette.forest,
        elevation: 0,
        title: Text(
          detail?.roadmap.title ?? 'Roadmap',
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
        ),
        actions: [
          if (detail != null)
            IconButton(
              tooltip: 'Delete roadmap',
              onPressed: _busy ? null : _deleteRoadmap,
              icon: const Icon(
                Icons.delete_outline,
                color: SkillBridgePalette.errorFg,
              ),
            ),
        ],
      ),
      floatingActionButton: detail == null
          ? null
          : FloatingActionButton.extended(
              onPressed: _busy ? null : () => _openStepForm(),
              backgroundColor: SkillBridgePalette.forest,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: const Text(
                'Add step',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(
                color: SkillBridgePalette.forest,
              ),
            )
          : _error != null && detail == null
          ? SkillBridgeErrorView(message: _error!.message, onRetry: _load)
          : detail == null
          ? const SizedBox.shrink()
          : RefreshIndicator(
              color: SkillBridgePalette.forest,
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                children: [
                  if (_statusMessage != null) ...[
                    SkillBridgeBanner(
                      message: _statusMessage!,
                      onDismiss: () => setState(() => _statusMessage = null),
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (_error != null) ...[
                    SkillBridgeBanner(
                      message: _error!.message,
                      isError: true,
                      onDismiss: () => setState(() => _error = null),
                    ),
                    const SizedBox(height: 10),
                  ],
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 820),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'LEARNING ROADMAP',
                            style: SkillBridgeType.eyebrow(
                              color: SkillBridgePalette.ochre,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            detail.roadmap.title,
                            style: SkillBridgeType.display(size: 30),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            detail.roadmap.description,
                            style: SkillBridgeType.body(
                              size: 14,
                              color: SkillBridgePalette.muted,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 16),
                          SkillBridgeProgressRail(
                            completed: detail.steps
                                .where(
                                  (s) =>
                                      s.status == RoadmapStepStatus.completed,
                                )
                                .length,
                            total: detail.steps.length,
                            label: 'Steps completed (self-reported)',
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: RoadmapStatus.values
                                .map(
                                  (status) => ChoiceChip(
                                    label: Text(status.name),
                                    selected: detail.roadmap.status == status,
                                    selectedColor: SkillBridgePalette.softSage,
                                    onSelected: (_) {
                                      if (detail.roadmap.status != status) {
                                        _updateRoadmapStatus(status);
                                      }
                                    },
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 28),
                          const SkillBridgeSectionHeader(
                            eyebrow: 'Study Syllabus',
                            title: 'Open any step to start learning',
                          ),
                          const SizedBox(height: 8),
                          if (detail.steps.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 18),
                              child: Text(
                                'No steps added yet. Add your first step below.',
                                style: TextStyle(
                                  color: SkillBridgePalette.muted,
                                ),
                              ),
                            )
                          else
                            for (int i = 0; i < detail.steps.length; i++)
                              _StepCard(
                                step: detail.steps[i],
                                index: i,
                                total: detail.steps.length,
                                lesson: LessonCurriculum.forStep(
                                  step: detail.steps[i],
                                  roadmapTitle: detail.roadmap.title,
                                ),
                                onOpenLesson: () => _openStepLesson(i),
                                onMoveUp: i > 0
                                    ? () => _moveStep(i, i - 1)
                                    : null,
                                onMoveDown: i < detail.steps.length - 1
                                    ? () => _moveStep(i, i + 1)
                                    : null,
                                onEdit: () =>
                                    _openStepForm(existing: detail.steps[i]),
                                onComplete: () =>
                                    _completeStep(detail.steps[i]),
                                onAttachResource: () =>
                                    _attachResource(detail.steps[i]),
                              ),
                          const SizedBox(height: 28),
                          const SkillBridgeSectionHeader(
                            eyebrow: 'Attached',
                            title: 'Saved step resources',
                          ),
                          if (_resources.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 14),
                              child: Text(
                                'No custom links attached yet. Every step already includes curated topic-specific resources inside its lesson.',
                                style: TextStyle(
                                  color: SkillBridgePalette.muted,
                                ),
                              ),
                            )
                          else
                            for (final res in _resources)
                              InkWell(
                                onTap: () => openSafeResourceUrl(
                                  context,
                                  title: res.title,
                                  rawUrl: res.resourceUrl,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: SkillBridgePalette.border,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              res.title,
                                              style: SkillBridgeType.label(
                                                size: 13.8,
                                                color: SkillBridgePalette.ink,
                                                weight: FontWeight.w700,
                                              ),
                                            ),
                                            Text(
                                              '${res.sourceName} · ${res.resourceType.name}',
                                              style: SkillBridgeType.body(
                                                size: 11.8,
                                                color: SkillBridgePalette.muted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(
                                        Icons.open_in_new,
                                        size: 16,
                                        color: SkillBridgePalette.forest,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          const SizedBox(height: 28),
                          const SkillBridgeSectionHeader(
                            eyebrow: 'Audit Log',
                            title: 'Step history (read-only)',
                          ),
                          const SizedBox(height: 8),
                          if (detail.history.isEmpty)
                            const Text(
                              'No step history recorded yet.',
                              style: TextStyle(color: SkillBridgePalette.muted),
                            )
                          else
                            for (final entry in detail.history.where(
                              (h) =>
                                  !(h.note?.startsWith(
                                        StepStudyProgress.markerPrefix,
                                      ) ??
                                      false),
                            ))
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                decoration: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: SkillBridgePalette.border,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  '${entry.previousStatus?.name ?? "new"} → ${entry.newStatus.name}'
                                  '${entry.note != null ? " · ${entry.note}" : ""}',
                                  style: SkillBridgeType.body(
                                    size: 12.2,
                                    color: SkillBridgePalette.muted,
                                  ),
                                ),
                              ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _CompleteStepDialog extends StatefulWidget {
  final String initialEvidence;

  const _CompleteStepDialog({required this.initialEvidence});

  @override
  State<_CompleteStepDialog> createState() => _CompleteStepDialogState();
}

class _CompleteStepDialogState extends State<_CompleteStepDialog> {
  late final TextEditingController _evidenceController;
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _evidenceController = TextEditingController(text: widget.initialEvidence);
  }

  @override
  void dispose() {
    _evidenceController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: SkillBridgePalette.warmPaper,
      title: const Text(
        'Complete step',
        style: TextStyle(
          fontWeight: FontWeight.w800,
          color: SkillBridgePalette.forest,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Provide honest user-supplied evidence (not automatically verified).',
            style: TextStyle(fontSize: 12, color: SkillBridgePalette.muted),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _evidenceController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Completion evidence',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _noteController,
            decoration: const InputDecoration(
              labelText: 'Optional note',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop((
            evidence: _evidenceController.text.trim(),
            note: _noteController.text.trim(),
          )),
          style: ElevatedButton.styleFrom(
            backgroundColor: SkillBridgePalette.forest,
            foregroundColor: Colors.white,
          ),
          child: const Text('Mark complete'),
        ),
      ],
    );
  }
}

class _StepCard extends StatelessWidget {
  final LearningRoadmapStep step;
  final int index;
  final int total;
  final StepLessonPlan lesson;
  final VoidCallback onOpenLesson;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;
  final VoidCallback onEdit;
  final VoidCallback onComplete;
  final VoidCallback onAttachResource;

  const _StepCard({
    required this.step,
    required this.index,
    required this.total,
    required this.lesson,
    required this.onOpenLesson,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onEdit,
    required this.onComplete,
    required this.onAttachResource,
  });

  @override
  Widget build(BuildContext context) {
    final completed = step.status == RoadmapStepStatus.completed;
    return InkWell(
      onTap: onOpenLesson,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 4),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: SkillBridgePalette.border),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: completed
                        ? SkillBridgePalette.forest
                        : SkillBridgePalette.warmPaper,
                    border: Border.all(
                      color: completed
                          ? SkillBridgePalette.forest
                          : SkillBridgePalette.rule,
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: completed
                        ? const Icon(Icons.check, size: 15, color: Colors.white)
                        : Text(
                            '0${index + 1}',
                            style: SkillBridgeType.mono(
                              size: 10.5,
                              color: SkillBridgePalette.forest,
                            ),
                          ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 14),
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
                        '${lesson.concepts.length} concepts · ${lesson.resources.length} resources · ${lesson.exercises.length} practice',
                        style: SkillBridgeType.eyebrow(
                          size: 9.8,
                          color: SkillBridgePalette.sage,
                        ),
                      ),
                      if (completed)
                        const SkillBridgePill(
                          label: 'Completed',
                          background: SkillBridgePalette.softSage,
                          foreground: SkillBridgePalette.forest,
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    step.title,
                    style: SkillBridgeType.heading(
                      size: 20,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    step.learningObjective,
                    style: SkillBridgeType.body(
                      size: 13.4,
                      color: SkillBridgePalette.muted,
                      height: 1.44,
                    ),
                  ),
                  if (step.completionEvidence != null &&
                      step.completionEvidence!.trim().isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Evidence (self-reported): ${step.completionEvidence}',
                      style: SkillBridgeType.body(
                        size: 12,
                        color: SkillBridgePalette.sage,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: onOpenLesson,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SkillBridgePalette.forest,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        icon: const Icon(Icons.menu_book_outlined, size: 15),
                        label: Text(
                          completed ? 'Review lesson' : 'Open lesson',
                          style: SkillBridgeType.label(
                            size: 12,
                            color: Colors.white,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (!completed)
                        TextButton(
                          onPressed: onComplete,
                          child: const Text('Quick complete'),
                        ),
                      PopupMenuButton<String>(
                        tooltip: 'Step actions',
                        icon: const Icon(
                          Icons.more_horiz,
                          size: 18,
                          color: SkillBridgePalette.muted,
                        ),
                        onSelected: (value) {
                          switch (value) {
                            case 'edit':
                              onEdit();
                            case 'resource':
                              onAttachResource();
                            case 'up':
                              onMoveUp?.call();
                            case 'down':
                              onMoveDown?.call();
                          }
                        },
                        itemBuilder: (_) => [
                          const PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit step'),
                          ),
                          const PopupMenuItem(
                            value: 'resource',
                            child: Text('Attach resource link'),
                          ),
                          if (onMoveUp != null)
                            const PopupMenuItem(
                              value: 'up',
                              child: Text('Move up'),
                            ),
                          if (onMoveDown != null)
                            const PopupMenuItem(
                              value: 'down',
                              child: Text('Move down'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepFormSheet extends StatefulWidget {
  final RoadmapRepository repository;
  final int roadmapId;
  final LearningRoadmapStep? existing;

  const _StepFormSheet({
    required this.repository,
    required this.roadmapId,
    this.existing,
  });

  @override
  State<_StepFormSheet> createState() => _StepFormSheetState();
}

class _StepFormSheetState extends State<_StepFormSheet> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _objective = TextEditingController();
  final _rationale = TextEditingController();
  final _skill = TextEditingController();
  final _duration = TextEditingController();
  bool _saving = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    final step = widget.existing;
    if (step != null) {
      _title.text = step.title;
      _desc.text = step.description;
      _objective.text = step.learningObjective;
      _rationale.text = step.rationale ?? '';
      _skill.text = step.relatedSkillName ?? '';
      _duration.text = step.estimatedDuration ?? '';
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    _objective.dispose();
    _rationale.dispose();
    _skill.dispose();
    _duration.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_title.text.trim().isEmpty ||
        _desc.text.trim().isEmpty ||
        _objective.text.trim().isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'Title, description, and learning objective are required.',
        );
      });
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final existing = widget.existing;
      if (existing == null) {
        await widget.repository.addStep(
          roadmapId: widget.roadmapId,
          title: _title.text,
          description: _desc.text,
          learningObjective: _objective.text,
          rationale: _rationale.text,
          relatedSkillName: _skill.text,
          estimatedDuration: _duration.text,
        );
      } else {
        await widget.repository.updateStep(
          stepId: existing.id!,
          title: _title.text,
          description: _desc.text,
          learningObjective: _objective.text,
          rationale: _rationale.text,
          relatedSkillName: _skill.text,
          estimatedDuration: _duration.text,
        );
      }
      if (mounted) Navigator.of(context).pop(true);
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset =
        MediaQuery.of(context).viewInsets.bottom +
        MediaQuery.of(context).viewPadding.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.existing == null ? 'Add step' : 'Edit step',
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 12),
            if (_error != null) ...[
              SkillBridgeBanner(message: _error!.message, isError: true),
              const SizedBox(height: 12),
            ],
            TextField(controller: _title, decoration: _input('Step title')),
            const SizedBox(height: 10),
            TextField(
              controller: _desc,
              maxLines: 2,
              decoration: _input('Description'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _objective,
              maxLines: 2,
              decoration: _input('Learning objective'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _rationale,
              decoration: _input('Why this step exists (optional)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _skill,
              decoration: _input('Related skill name (optional)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _duration,
              decoration: _input('Estimated duration (optional)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                widget.existing == null ? 'Add step' : 'Save changes',
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _input(String label) => InputDecoration(
    labelText: label,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: SkillBridgePalette.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: SkillBridgePalette.border),
    ),
  );
}

class _AttachResourceSheet extends StatefulWidget {
  final RoadmapRepository repository;
  final int stepId;

  const _AttachResourceSheet({
    required this.repository,
    required this.stepId,
  });

  @override
  State<_AttachResourceSheet> createState() => _AttachResourceSheetState();
}

class _AttachResourceSheetState extends State<_AttachResourceSheet> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _url = TextEditingController();
  final _source = TextEditingController();
  ResourceType _type = ResourceType.officialDocumentation;
  TechnologyDomain _domain = TechnologyDomain.softwareDevelopment;
  bool _saving = false;
  ApiError? _error;

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    _url.dispose();
    _source.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_title.text.trim().isEmpty ||
        _url.text.trim().isEmpty ||
        _source.text.trim().isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'Title, source name, and valid resource URL are required.',
        );
      });
      return;
    }
    if (parseSafeWebUrl(_url.text) == null) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'Use a valid http:// or https:// resource URL.',
        );
      });
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.repository.attachResourceToStep(
        stepId: widget.stepId,
        title: _title.text,
        description: _desc.text.trim().isEmpty ? _title.text : _desc.text,
        resourceUrl: _url.text,
        resourceType: _type,
        technologyDomain: _domain,
        sourceName: _source.text,
        verificationStatus: EvidenceStatus.sourceProvided,
      );
      if (mounted) Navigator.of(context).pop(true);
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset =
        MediaQuery.of(context).viewInsets.bottom +
        MediaQuery.of(context).viewPadding.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Attach learning resource',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 12),
            if (_error != null) ...[
              SkillBridgeBanner(message: _error!.message, isError: true),
              const SizedBox(height: 12),
            ],
            TextField(controller: _title, decoration: _input('Resource title')),
            const SizedBox(height: 10),
            TextField(
              controller: _source,
              decoration: _input('Source name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _url,
              keyboardType: TextInputType.url,
              decoration: _input('Resource URL (https://...)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _desc,
              decoration: _input('Notes / description (optional)'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<ResourceType>(
              initialValue: _type,
              decoration: _input('Resource type'),
              items: ResourceType.values
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.name)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _type = v);
              },
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<TechnologyDomain>(
              initialValue: _domain,
              decoration: _input('Domain'),
              items: TechnologyDomain.values
                  .map((d) => DropdownMenuItem(value: d, child: Text(d.name)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _domain = v);
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Attach resource'),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _input(String label) => InputDecoration(
    labelText: label,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: SkillBridgePalette.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: SkillBridgePalette.border),
    ),
  );
}
