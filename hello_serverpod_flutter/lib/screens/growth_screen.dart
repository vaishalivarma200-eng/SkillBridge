import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../repositories/growth_repository.dart';
import '../repositories/skills_repository.dart';
import '../widgets/attachments_sheet.dart';
import '../widgets/skillbridge_ui.dart';

/// Growth Intelligence screen backed by `client.growth`.
///
/// Strictly qualitative (no scores or rankings). Evidence audit trails and
/// server-derived skill history are strictly read-only.
class GrowthScreen extends StatefulWidget {
  const GrowthScreen({super.key});

  @override
  State<GrowthScreen> createState() => _GrowthScreenState();
}

class _GrowthScreenState extends State<GrowthScreen> {
  late final GrowthRepository _repository;
  late final SkillsRepository _skillsRepository;

  GrowthSummary? _summary;
  bool _loading = true;
  bool _busy = false;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _repository = GrowthRepository(client: client);
    _skillsRepository = SkillsRepository(client: client);
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final summary = await _repository.getGrowthSummary();
      if (!mounted) return;
      setState(() {
        _summary = summary;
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

  Future<void> _openMilestoneForm({GrowthMilestone? existing}) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _MilestoneFormSheet(
        repository: _repository,
        existing: existing,
      ),
    );
    if (saved == true && mounted) {
      setState(
        () => _statusMessage = existing == null
            ? 'Milestone created.'
            : 'Milestone updated.',
      );
      await _load();
    }
  }

  Future<void> _updateMilestoneStatus(
    GrowthMilestone milestone,
    GrowthMilestoneStatus status,
  ) async {
    if (milestone.id == null || _busy) return;
    setState(() => _busy = true);
    try {
      await _repository.updateMilestoneStatus(milestone.id!, status);
      if (!mounted) return;
      setState(
        () => _statusMessage = 'Milestone marked ${status.name}.',
      );
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openSubmitEvidence() async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _EvidenceFormSheet(
        repository: _repository,
        skillsRepository: _skillsRepository,
      ),
    );
    if (saved == true && mounted) {
      setState(
        () => _statusMessage =
            'Evidence submitted as self-reported (pending server verification).',
      );
      await _load();
    }
  }

  Future<void> _showAuditTrail(GrowthEvidence evidence) async {
    if (evidence.id == null) return;
    List<GrowthEvidenceAudit> trail = const [];
    ApiError? loadError;
    try {
      trail = await _repository.getEvidenceAuditTrail(evidence.id!);
    } on ApiError catch (e) {
      loadError = e;
    }
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Evidence audit trail (read-only)',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 10),
              if (loadError != null)
                SkillBridgeBanner(message: loadError.message, isError: true)
              else if (trail.isEmpty)
                const Text(
                  'No audit records available.',
                  style: TextStyle(color: SkillBridgePalette.muted),
                )
              else
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: trail.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (_, i) {
                      final entry = trail[i];
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: SkillBridgePalette.border),
                        ),
                        child: Text(
                          '${entry.eventType.name}: '
                          '${entry.previousStatus?.name ?? "new"} → ${entry.newStatus.name}'
                          '${entry.note != null ? "\n${entry.note}" : ""}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: SkillBridgePalette.ink,
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _recordSnapshot() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final skills = await _skillsRepository.getSkills();
      if (!mounted) return;
      if (skills.isEmpty) {
        setState(() {
          _error = const ApiError(
            kind: ApiErrorKind.validation,
            message: 'Add a skill first to record a server-derived snapshot.',
          );
        });
        return;
      }
      final picked = await showDialog<UserSkill>(
        context: context,
        builder: (context) => SimpleDialog(
          backgroundColor: SkillBridgePalette.warmPaper,
          title: const Text(
            'Record skill snapshot',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: SkillBridgePalette.forest,
            ),
          ),
          children: skills
              .map(
                (s) => SimpleDialogOption(
                  onPressed: () => Navigator.of(context).pop(s),
                  child: Text(s.skillName),
                ),
              )
              .toList(),
        ),
      );
      if (picked?.id == null || !mounted) return;
      await _repository.recordSkillHistorySnapshot(picked!.id!);
      if (!mounted) return;
      setState(() => _statusMessage = 'Skill history snapshot recorded.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final summary = _summary;
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: SkillBridgePalette.linen,
        appBar: AppBar(
          backgroundColor: SkillBridgePalette.linen,
          foregroundColor: SkillBridgePalette.forest,
          elevation: 0,
          title: const Text(
            'Your Work & Progress',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
          ),
          actions: [
            IconButton(
              tooltip: 'Refresh',
              onPressed: _loading ? null : _load,
              icon: const Icon(Icons.refresh),
            ),
          ],
          bottom: const TabBar(
            labelColor: SkillBridgePalette.forest,
            indicatorColor: SkillBridgePalette.forest,
            isScrollable: true,
            tabs: [
              Tab(text: 'Summary'),
              Tab(text: 'Milestones'),
              Tab(text: 'Completed Work'),
              Tab(text: 'Skill Progress'),
            ],
          ),
        ),
        body: _loading
            ? const Center(
                child: CircularProgressIndicator(
                  color: SkillBridgePalette.forest,
                ),
              )
            : _error != null && summary == null
            ? SkillBridgeErrorView(message: _error!.message, onRetry: _load)
            : Column(
                children: [
                  if (_statusMessage != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                      child: SkillBridgeBanner(
                        message: _statusMessage!,
                        onDismiss: () => setState(() => _statusMessage = null),
                      ),
                    ),
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                      child: SkillBridgeBanner(
                        message: _error!.message,
                        isError: true,
                        onDismiss: () => setState(() => _error = null),
                      ),
                    ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildOverviewTab(summary!),
                        _buildMilestonesTab(summary),
                        _buildEvidenceTab(summary),
                        _buildHistoryTab(summary),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildOverviewTab(GrowthSummary summary) {
    return RefreshIndicator(
      color: SkillBridgePalette.forest,
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _noteCard(
            'Gap observations',
            summary.gapObservations,
            'No skill or evidence gaps flagged yet.',
          ),
          const SizedBox(height: 12),
          _noteCard(
            'Suggested improvements',
            summary.suggestedImprovements,
            'No improvements suggested yet.',
          ),
          const SizedBox(height: 12),
          _noteCard(
            'Missing information',
            summary.missingInformationNotes,
            'No missing information noted.',
          ),
        ],
      ),
    );
  }

  Widget _buildMilestonesTab(GrowthSummary summary) {
    return RefreshIndicator(
      color: SkillBridgePalette.forest,
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton.icon(
            onPressed: () => _openMilestoneForm(),
            icon: const Icon(Icons.add),
            label: const Text('New milestone'),
            style: ElevatedButton.styleFrom(
              backgroundColor: SkillBridgePalette.forest,
              foregroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          if (summary.milestones.isEmpty)
            const Text(
              'No growth milestones recorded yet.',
              style: TextStyle(color: SkillBridgePalette.muted),
            )
          else
            for (final m in summary.milestones)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: SkillBridgePalette.border),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            m.title,
                            style: SkillBridgeType.heading(
                              size: 19,
                              color: SkillBridgePalette.forest,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Edit',
                          onPressed: () => _openMilestoneForm(existing: m),
                          icon: const Icon(
                            Icons.edit_outlined,
                            size: 18,
                            color: SkillBridgePalette.sage,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      m.description,
                      style: SkillBridgeType.body(
                        size: 13.2,
                        color: SkillBridgePalette.muted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      children: GrowthMilestoneStatus.values
                          .map(
                            (s) => ChoiceChip(
                              label: Text(
                                s.name,
                                style: const TextStyle(fontSize: 11),
                              ),
                              selected: m.status == s,
                              selectedColor: SkillBridgePalette.softSage,
                              onSelected: (_) {
                                if (m.status != s) {
                                  _updateMilestoneStatus(m, s);
                                }
                              },
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }

  Widget _buildEvidenceTab(GrowthSummary summary) {
    return RefreshIndicator(
      color: SkillBridgePalette.forest,
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton.icon(
            onPressed: _openSubmitEvidence,
            icon: const Icon(Icons.upload_file_outlined),
            label: const Text('Record completed work'),
            style: ElevatedButton.styleFrom(
              backgroundColor: SkillBridgePalette.forest,
              foregroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Share something you finished — like a mini-project, exercise, or certificate link. You can attach private notes or proof files on each item below.',
            style: TextStyle(
              fontSize: 11.8,
              height: 1.35,
              color: SkillBridgePalette.muted,
            ),
          ),
          const SizedBox(height: 12),
          if (summary.evidence.isEmpty)
            const Text(
              'No completed work recorded yet. Tap "Record completed work" above to save your first milestone or proof link.',
              style: TextStyle(color: SkillBridgePalette.muted),
            )
          else
            for (final ev in summary.evidence)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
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
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        SkillBridgePill(
                          label: ev.verificationStatus.name,
                          background:
                              ev.verificationStatus ==
                                  SkillVerificationStatus.independentlyEvidenced
                              ? SkillBridgePalette.softSage
                              : SkillBridgePalette.amberBg,
                          foreground:
                              ev.verificationStatus ==
                                  SkillVerificationStatus.independentlyEvidenced
                              ? SkillBridgePalette.forest
                              : SkillBridgePalette.amberFg,
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      ev.title,
                      style: SkillBridgeType.heading(
                        size: 19,
                        color: SkillBridgePalette.forest,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      ev.description,
                      style: SkillBridgeType.body(
                        size: 13.2,
                        color: SkillBridgePalette.muted,
                      ),
                    ),
                    if (ev.verificationStatus !=
                        SkillVerificationStatus.independentlyEvidenced) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Pending trusted server-side verification.',
                        style: SkillBridgeType.body(
                          size: 11.8,
                          color: SkillBridgePalette.sand,
                        ),
                      ),
                    ],
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      children: [
                        TextButton.icon(
                          onPressed: () => _showAuditTrail(ev),
                          icon: const Icon(Icons.history, size: 16),
                          label: const Text('Audit trail'),
                        ),
                        if (ev.id != null)
                          TextButton.icon(
                            onPressed: () => showAttachmentsSheet(
                              context,
                              title: 'Private proof files',
                              entityType: AttachmentEntityType.growthEvidence,
                              entityId: ev.id!,
                              defaultCategory:
                                  AttachmentCategory.growthEvidence,
                            ),
                            icon: const Icon(Icons.attach_file, size: 16),
                            label: const Text('Private files'),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }

  Widget _buildHistoryTab(GrowthSummary summary) {
    return RefreshIndicator(
      color: SkillBridgePalette.forest,
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          OutlinedButton.icon(
            onPressed: _busy ? null : _recordSnapshot,
            icon: const Icon(Icons.camera_alt_outlined, size: 18),
            label: const Text('Record server-derived skill snapshot'),
            style: OutlinedButton.styleFrom(
              foregroundColor: SkillBridgePalette.forest,
              side: const BorderSide(color: SkillBridgePalette.border),
            ),
          ),
          const SizedBox(height: 12),
          if (summary.skillHistory.isEmpty)
            const Text(
              'No skill history entries recorded yet.',
              style: TextStyle(color: SkillBridgePalette.muted),
            )
          else
            for (final entry in summary.skillHistory)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: SkillBridgePalette.border),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.skillNameSnapshot,
                      style: SkillBridgeType.heading(
                        size: 18,
                        color: SkillBridgePalette.forest,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      entry.newProficiencyDescription,
                      style: SkillBridgeType.body(
                        size: 13,
                        color: SkillBridgePalette.muted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'STATUS: ${entry.newVerificationStatus.name.toUpperCase()}',
                      style: SkillBridgeType.eyebrow(
                        size: 9.5,
                        color: SkillBridgePalette.sage,
                      ),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }

  Widget _noteCard(String title, List<String> items, String emptyText) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
      decoration: const BoxDecoration(
        color: SkillBridgePalette.purePaper,
        border: Border(
          left: BorderSide(color: SkillBridgePalette.forest, width: 3),
          top: BorderSide(color: SkillBridgePalette.border),
          right: BorderSide(color: SkillBridgePalette.border),
          bottom: BorderSide(color: SkillBridgePalette.border),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: SkillBridgeType.heading(
              size: 18,
              color: SkillBridgePalette.forest,
            ),
          ),
          const SizedBox(height: 8),
          if (items.isEmpty)
            Text(
              emptyText,
              style: SkillBridgeType.body(
                size: 13,
                color: SkillBridgePalette.muted,
              ),
            )
          else
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• $item',
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: SkillBridgePalette.ink,
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _MilestoneFormSheet extends StatefulWidget {
  final GrowthRepository repository;
  final GrowthMilestone? existing;

  const _MilestoneFormSheet({required this.repository, this.existing});

  @override
  State<_MilestoneFormSheet> createState() => _MilestoneFormSheetState();
}

class _MilestoneFormSheetState extends State<_MilestoneFormSheet> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _reflection = TextEditingController();
  GrowthMilestoneStatus _status = GrowthMilestoneStatus.planned;
  bool _saving = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    final m = widget.existing;
    if (m != null) {
      _title.text = m.title;
      _desc.text = m.description;
      _reflection.text = m.reflectionNote ?? '';
      _status = m.status;
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    _reflection.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_title.text.trim().isEmpty || _desc.text.trim().isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'Title and description are required.',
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
        await widget.repository.createMilestone(
          title: _title.text,
          description: _desc.text,
          status: _status,
          reflectionNote: _reflection.text,
        );
      } else {
        await widget.repository.updateMilestone(
          milestoneId: existing.id!,
          title: _title.text,
          description: _desc.text,
          status: _status,
          reflectionNote: _reflection.text,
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
              widget.existing == null ? 'New milestone' : 'Edit milestone',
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
            TextField(controller: _title, decoration: _input('Title')),
            const SizedBox(height: 10),
            TextField(
              controller: _desc,
              maxLines: 2,
              decoration: _input('Description'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _reflection,
              maxLines: 2,
              decoration: _input('Reflection note (optional)'),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: GrowthMilestoneStatus.values
                  .map(
                    (s) => ChoiceChip(
                      label: Text(s.name),
                      selected: _status == s,
                      selectedColor: SkillBridgePalette.softSage,
                      onSelected: (_) => setState(() => _status = s),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Save milestone'),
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
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
}

class _EvidenceFormSheet extends StatefulWidget {
  final GrowthRepository repository;
  final SkillsRepository skillsRepository;

  const _EvidenceFormSheet({
    required this.repository,
    required this.skillsRepository,
  });

  @override
  State<_EvidenceFormSheet> createState() => _EvidenceFormSheetState();
}

class _EvidenceFormSheetState extends State<_EvidenceFormSheet> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _ref = TextEditingController();
  SkillEvidenceType _type = SkillEvidenceType.projectDocumentation;
  List<UserSkill> _skills = const [];
  int? _skillId;
  bool _saving = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    _loadSkills();
  }

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    _ref.dispose();
    super.dispose();
  }

  Future<void> _loadSkills() async {
    try {
      final items = await widget.skillsRepository.getSkills();
      if (mounted) setState(() => _skills = items);
    } catch (_) {}
  }

  Future<void> _submit() async {
    if (_title.text.trim().isEmpty || _desc.text.trim().isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'Title and description are required.',
        );
      });
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.repository.submitEvidence(
        title: _title.text,
        description: _desc.text,
        evidenceType: _type,
        evidenceReference: _ref.text,
        verificationStatus: SkillVerificationStatus.selfReported,
        relatedSkillId: _skillId,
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
              'Submit growth evidence',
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
            TextField(controller: _title, decoration: _input('Evidence title')),
            const SizedBox(height: 10),
            TextField(
              controller: _desc,
              maxLines: 2,
              decoration: _input('Description'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _ref,
              decoration: _input('Reference / repo URL (optional)'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<SkillEvidenceType>(
              initialValue: _type,
              decoration: _input('Evidence type'),
              items: SkillEvidenceType.values
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.name)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _type = v);
              },
            ),
            if (_skills.isNotEmpty) ...[
              const SizedBox(height: 10),
              DropdownButtonFormField<int?>(
                initialValue: _skillId,
                decoration: _input('Related skill (optional)'),
                items: [
                  const DropdownMenuItem<int?>(
                    value: null,
                    child: Text('None'),
                  ),
                  ..._skills.map(
                    (s) => DropdownMenuItem<int?>(
                      value: s.id,
                      child: Text(s.skillName),
                    ),
                  ),
                ],
                onChanged: (v) => setState(() => _skillId = v),
              ),
            ],
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Submit as self-reported'),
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
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
}
