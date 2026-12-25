import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../repositories/ai_repository.dart';
import '../repositories/project_repository.dart';
import '../widgets/attachments_sheet.dart';
import '../widgets/skillbridge_ui.dart';
import 'roadmap_detail_screen.dart';

/// Project workspace detail screen with structured analyses (facts /
/// assumptions / limitations), project plans, plan status controls, and
/// transactional draft roadmap creation.
class ProjectDetailScreen extends StatefulWidget {
  final int workspaceId;

  const ProjectDetailScreen({super.key, required this.workspaceId});

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  late final ProjectRepository _repository;
  late final AiRepository _aiRepository;

  ProjectWorkspaceDetail? _detail;
  AiStatus? _aiStatus;
  bool _loading = true;
  bool _busy = false;
  bool _aiAnalysisBusy = false;
  bool _aiPlanBusy = false;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _repository = ProjectRepository(client: client);
    _aiRepository = AiRepository(client: client);
    _load();
    _loadAiStatus();
  }

  Future<void> _loadAiStatus() async {
    try {
      final status = await _aiRepository.getStatus();
      if (mounted) setState(() => _aiStatus = status);
    } catch (_) {}
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final detail = await _repository.getWorkspaceById(widget.workspaceId);
      if (!mounted) return;
      setState(() {
        _detail = detail;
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

  Future<void> _deleteWorkspace() async {
    final ws = _detail?.workspace;
    if (ws == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: SkillBridgePalette.warmPaper,
        title: const Text(
          'Delete workspace?',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: SkillBridgePalette.forest,
          ),
        ),
        content: Text(
          'Remove "${ws.title}" along with its analyses and plans?',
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
      await _repository.deleteWorkspace(widget.workspaceId);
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

  Future<void> _openAddAnalysis() async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _AnalysisFormSheet(
        repository: _repository,
        workspaceId: widget.workspaceId,
      ),
    );
    if (saved == true && mounted) {
      setState(() => _statusMessage = 'Analysis recorded.');
      await _load();
    }
  }

  Future<void> _generateAiAnalysis() async {
    if (_busy || _aiAnalysisBusy) return;
    setState(() {
      _aiAnalysisBusy = true;
      _error = null;
      _statusMessage = 'Running Gemini AI project analysis…';
    });
    try {
      await _repository.generateAiAnalysis(workspaceId: widget.workspaceId);
      if (!mounted) return;
      setState(() => _statusMessage = 'Gemini AI analysis saved.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = null;
          _error = e;
        });
      }
    } finally {
      if (mounted) setState(() => _aiAnalysisBusy = false);
    }
  }

  Future<void> _generateAiPlan() async {
    if (_busy || _aiPlanBusy) return;
    setState(() {
      _aiPlanBusy = true;
      _error = null;
      _statusMessage = 'Drafting MVP project plan with Gemini AI…';
    });
    try {
      await _repository.generateAiPlan(workspaceId: widget.workspaceId);
      if (!mounted) return;
      setState(() => _statusMessage = 'Gemini AI draft plan saved.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = null;
          _error = e;
        });
      }
    } finally {
      if (mounted) setState(() => _aiPlanBusy = false);
    }
  }

  Future<void> _openCreatePlan({ProjectPlan? existing}) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _PlanFormSheet(
        repository: _repository,
        workspaceId: widget.workspaceId,
        existing: existing,
      ),
    );
    if (saved == true && mounted) {
      setState(
        () => _statusMessage = existing == null
            ? 'Project plan created.'
            : 'Project plan updated.',
      );
      await _load();
    }
  }

  Future<void> _updatePlanStatus(
    ProjectPlan plan,
    ProjectPlanStatus status,
  ) async {
    if (plan.id == null || _busy) return;
    setState(() => _busy = true);
    try {
      await _repository.updatePlanStatus(plan.id!, status);
      if (!mounted) return;
      setState(() => _statusMessage = 'Plan status updated to ${status.name}.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _createRoadmapDraft(ProjectPlan plan) async {
    if (plan.id == null || _busy) return;
    setState(() => _busy = true);
    try {
      final detail = await _repository.createRoadmapDraftFromPlan(
        projectPlanId: plan.id!,
      );
      if (!mounted) return;
      setState(
        () => _statusMessage =
            'Draft roadmap created from "${plan.title}". Active roadmaps remain unchanged.',
      );
      if (detail.roadmap.id != null) {
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => RoadmapDetailScreen(roadmapId: detail.roadmap.id!),
          ),
        );
      }
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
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
          detail?.workspace.title ?? 'Project',
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
        ),
        actions: [
          if (detail != null)
            IconButton(
              tooltip: 'Delete workspace',
              onPressed: _busy ? null : _deleteWorkspace,
              icon: const Icon(
                Icons.delete_outline,
                color: SkillBridgePalette.errorFg,
              ),
            ),
        ],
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
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 36),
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
                  if (_aiStatus != null) ...[
                    Text(
                      _aiStatus!.configured
                          ? 'Gemini AI ready (${_aiStatus!.model})'
                          : 'Gemini AI not configured on server — manual entry remains available.',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: SkillBridgePalette.muted,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  _card(
                    children: [
                      _sectionRow('Problem', detail.workspace.problemStatement),
                      _sectionRow('Target users', detail.workspace.targetUsers),
                      _sectionRow(
                        'Alternatives',
                        detail.workspace.currentAlternatives,
                      ),
                      _sectionRow(
                        'Proposed approach',
                        detail.workspace.proposedApproach,
                      ),
                      const Divider(color: SkillBridgePalette.border),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => showAttachmentsSheet(
                            context,
                            title: 'Private project files',
                            entityType: AttachmentEntityType.projectWorkspace,
                            entityId: widget.workspaceId,
                            defaultCategory:
                                AttachmentCategory.projectDocumentation,
                          ),
                          icon: const Icon(Icons.attach_file, size: 17),
                          label: const Text('Private files & documentation'),
                          style: TextButton.styleFrom(
                            foregroundColor: SkillBridgePalette.forest,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Improve Your Project (facts vs assumptions)',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: SkillBridgePalette.forest,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: (_busy || _aiAnalysisBusy)
                            ? null
                            : _generateAiAnalysis,
                        icon: _aiAnalysisBusy
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.auto_awesome, size: 16),
                        label: const Text('AI'),
                      ),
                      TextButton.icon(
                        onPressed: _busy ? null : _openAddAnalysis,
                        icon: const Icon(Icons.add, size: 17),
                        label: const Text('Add'),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Facts come from what you wrote. Assumptions are things to double-check. AI notes are optional suggestions — never commands.',
                      style: TextStyle(
                        fontSize: 11.5,
                        height: 1.35,
                        color: SkillBridgePalette.muted,
                      ),
                    ),
                  ),
                  if (detail.analyses.isEmpty)
                    const Text(
                      'No analyses recorded yet.',
                      style: TextStyle(color: SkillBridgePalette.muted),
                    )
                  else
                    for (final a in detail.analyses) ...[
                      if (_aiStatus != null) ...[
                        Text(
                          _aiStatus!.configured
                              ? 'Gemini AI ready (${_aiStatus!.model})'
                              : 'Gemini AI not configured on server — manual entry remains available.',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: SkillBridgePalette.muted,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                      _card(
                        children: [
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              SkillBridgePill(
                                label: a.analysisType.name,
                                background: SkillBridgePalette.softSage,
                                foreground: SkillBridgePalette.forest,
                              ),
                              SkillBridgePill(
                                label:
                                    a.evidenceReferences.any(
                                      (r) => r.startsWith('provider:gemini:'),
                                    )
                                    ? 'Gemini AI'
                                    : 'Manual / rule-based',
                                background:
                                    a.evidenceReferences.any(
                                      (r) => r.startsWith('provider:gemini:'),
                                    )
                                    ? const Color(0xFFDDE8E1)
                                    : const Color(0xFFECEAE2),
                                foreground:
                                    a.evidenceReferences.any(
                                      (r) => r.startsWith('provider:gemini:'),
                                    )
                                    ? SkillBridgePalette.forest
                                    : SkillBridgePalette.muted,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          _sectionRow('Findings (facts)', a.findings),
                          _sectionRow('Assumptions', a.assumptions),
                          _sectionRow(
                            'Limitations / unknowns',
                            a.limitations,
                          ),
                          if (a.evidenceReferences.isNotEmpty)
                            _sectionRow(
                              'Evidence references',
                              a.evidenceReferences.join('\n'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Project plans',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: SkillBridgePalette.forest,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: (_busy || _aiPlanBusy)
                            ? null
                            : _generateAiPlan,
                        icon: _aiPlanBusy
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.auto_awesome, size: 16),
                        label: const Text('AI Plan'),
                      ),
                      TextButton.icon(
                        onPressed: _busy ? null : _openCreatePlan,
                        icon: const Icon(Icons.add, size: 17),
                        label: const Text('New plan'),
                      ),
                    ],
                  ),
                  if (detail.plans.isEmpty)
                    const Text(
                      'No plans created yet.',
                      style: TextStyle(color: SkillBridgePalette.muted),
                    )
                  else
                    for (final p in detail.plans) ...[
                      if (_aiStatus != null) ...[
                        Text(
                          _aiStatus!.configured
                              ? 'Gemini AI ready (${_aiStatus!.model})'
                              : 'Gemini AI not configured on server — manual entry remains available.',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: SkillBridgePalette.muted,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                      _card(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  p.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15,
                                    color: SkillBridgePalette.ink,
                                  ),
                                ),
                              ),
                              SkillBridgePill(
                                label:
                                    p.architectureDescription.contains(
                                      'Generated by gemini:',
                                    )
                                    ? 'Gemini AI'
                                    : 'Manual',
                                background:
                                    p.architectureDescription.contains(
                                      'Generated by gemini:',
                                    )
                                    ? const Color(0xFFDDE8E1)
                                    : const Color(0xFFECEAE2),
                                foreground:
                                    p.architectureDescription.contains(
                                      'Generated by gemini:',
                                    )
                                    ? SkillBridgePalette.forest
                                    : SkillBridgePalette.muted,
                              ),
                              const SizedBox(width: 6),
                              SkillBridgePill(
                                label: p.status.name,
                                background: SkillBridgePalette.amberBg,
                                foreground: SkillBridgePalette.amberFg,
                              ),
                              IconButton(
                                tooltip: 'Edit plan',
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 32,
                                  minHeight: 32,
                                ),
                                onPressed: _busy
                                    ? null
                                    : () => _openCreatePlan(existing: p),
                                icon: const Icon(
                                  Icons.edit_outlined,
                                  size: 18,
                                  color: SkillBridgePalette.forest,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          _sectionRow(
                            'Architecture',
                            p.architectureDescription,
                          ),
                          _sectionRow('MVP scope', p.mvpScope),
                          if (p.suggestedTechnologyStack.isNotEmpty)
                            _sectionRow(
                              'Suggested stack',
                              p.suggestedTechnologyStack.join(', '),
                            ),
                          if (p.risks.isNotEmpty)
                            _sectionRow('Risks', p.risks.join('\n')),
                          if (p.validationQuestions.isNotEmpty)
                            _sectionRow(
                              'Validation questions (unknowns)',
                              p.validationQuestions.join('\n'),
                            ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: ProjectPlanStatus.values
                                .map(
                                  (s) => ChoiceChip(
                                    label: Text(
                                      s.name,
                                      style: const TextStyle(fontSize: 11),
                                    ),
                                    selected: p.status == s,
                                    selectedColor: SkillBridgePalette.softSage,
                                    onSelected: (_) {
                                      if (p.status != s) {
                                        _updatePlanStatus(p, s);
                                      }
                                    },
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton.icon(
                            onPressed: _busy
                                ? null
                                : () => _createRoadmapDraft(p),
                            icon: const Icon(Icons.route_outlined, size: 17),
                            label: const Text('Create draft roadmap from plan'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: SkillBridgePalette.forest,
                              side: const BorderSide(
                                color: SkillBridgePalette.border,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                ],
              ),
            ),
    );
  }

  Widget _card({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SkillBridgePalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _sectionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: SkillBridgePalette.olive,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: SkillBridgePalette.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnalysisFormSheet extends StatefulWidget {
  final ProjectRepository repository;
  final int workspaceId;

  const _AnalysisFormSheet({
    required this.repository,
    required this.workspaceId,
  });

  @override
  State<_AnalysisFormSheet> createState() => _AnalysisFormSheetState();
}

class _AnalysisFormSheetState extends State<_AnalysisFormSheet> {
  ProjectAnalysisType _type = ProjectAnalysisType.problemFraming;
  final _findings = TextEditingController();
  final _assumptions = TextEditingController();
  final _limitations = TextEditingController();
  final _refs = TextEditingController();
  bool _saving = false;
  ApiError? _error;

  @override
  void dispose() {
    _findings.dispose();
    _assumptions.dispose();
    _limitations.dispose();
    _refs.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_findings.text.trim().isEmpty ||
        _assumptions.text.trim().isEmpty ||
        _limitations.text.trim().isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'Findings, assumptions, and limitations are all required.',
        );
      });
      return;
    }
    final refs = _refs.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.repository.addAnalysis(
        workspaceId: widget.workspaceId,
        analysisType: _type,
        findings: _findings.text,
        assumptions: _assumptions.text,
        limitations: _limitations.text,
        evidenceReferences: refs,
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
              'Add structured analysis',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 12),
            if (_error != null) ...[
              SkillBridgeBanner(message: _error!.message, isError: true),
              const SizedBox(height: 10),
            ],
            DropdownButtonFormField<ProjectAnalysisType>(
              initialValue: _type,
              decoration: _input('Analysis type'),
              items: ProjectAnalysisType.values
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.name)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _type = v);
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _findings,
              maxLines: 2,
              decoration: _input('Findings (grounded facts)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _assumptions,
              maxLines: 2,
              decoration: _input('Assumptions (explicitly labeled)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _limitations,
              maxLines: 2,
              decoration: _input('Limitations / unknowns'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _refs,
              decoration: _input('Evidence references (comma-separated)'),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Save analysis'),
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

class _PlanFormSheet extends StatefulWidget {
  final ProjectRepository repository;
  final int workspaceId;
  final ProjectPlan? existing;

  const _PlanFormSheet({
    required this.repository,
    required this.workspaceId,
    this.existing,
  });

  @override
  State<_PlanFormSheet> createState() => _PlanFormSheetState();
}

class _PlanFormSheetState extends State<_PlanFormSheet> {
  final _title = TextEditingController();
  final _arch = TextEditingController();
  final _mvp = TextEditingController();
  final _stack = TextEditingController();
  final _risks = TextEditingController();
  final _questions = TextEditingController();
  bool _saving = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    if (existing != null) {
      _title.text = existing.title;
      _arch.text = existing.architectureDescription;
      _mvp.text = existing.mvpScope;
      _stack.text = existing.suggestedTechnologyStack.join(', ');
      _risks.text = existing.risks.join(', ');
      _questions.text = existing.validationQuestions.join(', ');
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _arch.dispose();
    _mvp.dispose();
    _stack.dispose();
    _risks.dispose();
    _questions.dispose();
    super.dispose();
  }

  List<String> _split(String raw) =>
      raw.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();

  Future<void> _submit() async {
    if (_title.text.trim().isEmpty ||
        _arch.text.trim().isEmpty ||
        _mvp.text.trim().isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message:
              'Title, architecture description, and MVP scope are required.',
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
        await widget.repository.createPlan(
          workspaceId: widget.workspaceId,
          title: _title.text,
          architectureDescription: _arch.text,
          mvpScope: _mvp.text,
          suggestedTechnologyStack: _split(_stack.text),
          risks: _split(_risks.text),
          validationQuestions: _split(_questions.text),
        );
      } else {
        await widget.repository.updatePlan(
          planId: existing.id!,
          title: _title.text,
          architectureDescription: _arch.text,
          mvpScope: _mvp.text,
          suggestedTechnologyStack: _split(_stack.text),
          risks: _split(_risks.text),
          validationQuestions: _split(_questions.text),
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
              widget.existing == null
                  ? 'Create project plan'
                  : 'Edit project plan',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 12),
            if (_error != null) ...[
              SkillBridgeBanner(message: _error!.message, isError: true),
              const SizedBox(height: 10),
            ],
            TextField(controller: _title, decoration: _input('Plan title')),
            const SizedBox(height: 10),
            TextField(
              controller: _arch,
              maxLines: 2,
              decoration: _input('Architecture description'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _mvp,
              maxLines: 2,
              decoration: _input('MVP scope'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _stack,
              decoration: _input('Suggested stack (comma-separated)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _risks,
              decoration: _input('Risks (comma-separated)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _questions,
              decoration: _input('Validation questions (comma-separated)'),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                widget.existing == null ? 'Save plan' : 'Save changes',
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
