import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/safe_url.dart';
import '../core/skill_progress_sync.dart';
import '../repositories/roadmap_repository.dart';
import '../repositories/skills_repository.dart';
import '../widgets/skillbridge_ui.dart';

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
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: SkillBridgePalette.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          detail.roadmap.description,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.45,
                            color: SkillBridgePalette.ink,
                          ),
                        ),
                        const SizedBox(height: 12),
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
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Steps',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (detail.steps.isEmpty)
                    const Text(
                      'No steps added yet.',
                      style: TextStyle(color: SkillBridgePalette.muted),
                    )
                  else
                    for (int i = 0; i < detail.steps.length; i++) ...[
                      _StepCard(
                        step: detail.steps[i],
                        index: i,
                        total: detail.steps.length,
                        onMoveUp: i > 0 ? () => _moveStep(i, i - 1) : null,
                        onMoveDown: i < detail.steps.length - 1
                            ? () => _moveStep(i, i + 1)
                            : null,
                        onEdit: () => _openStepForm(existing: detail.steps[i]),
                        onComplete: () => _completeStep(detail.steps[i]),
                        onAttachResource: () =>
                            _attachResource(detail.steps[i]),
                      ),
                      const SizedBox(height: 10),
                    ],
                  const SizedBox(height: 12),
                  const Text(
                    'Attached resources',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (_resources.isEmpty)
                    const Text(
                      'No learning resources attached yet.',
                      style: TextStyle(color: SkillBridgePalette.muted),
                    )
                  else
                    for (final res in _resources) ...[
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: SkillBridgePalette.border),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    res.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: SkillBridgePalette.ink,
                                    ),
                                  ),
                                  Text(
                                    '${res.sourceName} · ${res.resourceType.name}',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: SkillBridgePalette.muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Open / copy link',
                              onPressed: () => showSafeUrlDialog(
                                context,
                                title: res.title,
                                rawUrl: res.resourceUrl,
                              ),
                              icon: const Icon(
                                Icons.open_in_new,
                                size: 18,
                                color: SkillBridgePalette.sage,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  const SizedBox(height: 12),
                  const Text(
                    'Step history (read-only)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (detail.history.isEmpty)
                    const Text(
                      'No step history recorded yet.',
                      style: TextStyle(color: SkillBridgePalette.muted),
                    )
                  else
                    for (final entry in detail.history) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: SkillBridgePalette.warmPaper,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: SkillBridgePalette.border),
                        ),
                        child: Text(
                          '${entry.previousStatus?.name ?? "new"} → ${entry.newStatus.name}'
                          '${entry.note != null ? " · ${entry.note}" : ""}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: SkillBridgePalette.ink,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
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
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;
  final VoidCallback onEdit;
  final VoidCallback onComplete;
  final VoidCallback onAttachResource;

  const _StepCard({
    required this.step,
    required this.index,
    required this.total,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onEdit,
    required this.onComplete,
    required this.onAttachResource,
  });

  @override
  Widget build(BuildContext context) {
    final completed = step.status == RoadmapStepStatus.completed;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SkillBridgePalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor: completed
                    ? SkillBridgePalette.forest
                    : SkillBridgePalette.softSage,
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: completed ? Colors.white : SkillBridgePalette.forest,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  step.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: SkillBridgePalette.ink,
                  ),
                ),
              ),
              if (onMoveUp != null)
                IconButton(
                  tooltip: 'Move up',
                  visualDensity: VisualDensity.compact,
                  onPressed: onMoveUp,
                  icon: const Icon(Icons.arrow_upward, size: 17),
                ),
              if (onMoveDown != null)
                IconButton(
                  tooltip: 'Move down',
                  visualDensity: VisualDensity.compact,
                  onPressed: onMoveDown,
                  icon: const Icon(Icons.arrow_downward, size: 17),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            step.learningObjective,
            style: const TextStyle(
              fontSize: 12.5,
              color: SkillBridgePalette.muted,
              height: 1.4,
            ),
          ),
          if (step.completionEvidence != null) ...[
            const SizedBox(height: 6),
            Text(
              'Evidence (user-provided): ${step.completionEvidence}',
              style: const TextStyle(
                fontSize: 11.5,
                color: SkillBridgePalette.sage,
              ),
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              SkillBridgePill(
                label: step.status.name,
                background: completed
                    ? const Color(0xFFDDE8E1)
                    : SkillBridgePalette.warmPaper,
                foreground: completed
                    ? SkillBridgePalette.forest
                    : SkillBridgePalette.olive,
              ),
              TextButton.icon(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, size: 15),
                label: const Text('Edit'),
              ),
              TextButton.icon(
                onPressed: onAttachResource,
                icon: const Icon(Icons.link, size: 15),
                label: const Text('Resource'),
              ),
              if (!completed)
                TextButton.icon(
                  onPressed: onComplete,
                  icon: const Icon(Icons.check_circle_outline, size: 15),
                  label: const Text('Complete'),
                ),
            ],
          ),
        ],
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
