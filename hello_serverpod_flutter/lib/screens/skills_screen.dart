import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../navigation/skillbridge_nav.dart';
import '../repositories/skills_repository.dart';
import '../widgets/skillbridge_ui.dart';

/// Complete Skills screen connected directly to `client.skill`.
///
/// Uses qualitative `proficiencyDescription` (no numerical scores) and enforces
/// backend verification rules: clients can only set `selfReported` or
/// `inProgress`, never `independentlyEvidenced`.
class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  late final SkillsRepository _repository;

  List<UserSkill> _skills = const [];
  SkillVerificationStatus? _statusFilter;
  bool _loading = true;
  bool _busy = false;
  ApiError? _error;
  String? _successMessage;

  @override
  void initState() {
    super.initState();
    _repository = SkillsRepository(client: client);
    _loadSkills();
  }

  Future<void> _loadSkills() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final items = await _repository.getSkills(
        verificationStatus: _statusFilter,
      );
      if (!mounted) return;
      setState(() {
        _skills = items;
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

  Future<void> _openSkillForm({UserSkill? existing}) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _SkillFormSheet(
        repository: _repository,
        existing: existing,
      ),
    );

    if (saved == true && mounted) {
      setState(() {
        _successMessage = existing == null
            ? 'Skill added as self-reported.'
            : 'Skill updated.';
      });
      await _loadSkills();
    }
  }

  Future<void> _confirmDelete(UserSkill skill) async {
    final id = skill.id;
    if (id == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: SkillBridgePalette.warmPaper,
        title: const Text(
          'Remove skill?',
          style: TextStyle(
            color: SkillBridgePalette.forest,
            fontWeight: FontWeight.w800,
          ),
        ),
        content: Text(
          'Remove "${skill.skillName}" from your current skills list?',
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
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      _busy = true;
      _error = null;
      _successMessage = null;
    });

    try {
      await _repository.removeSkill(id);
      if (!mounted) return;
      setState(() => _successMessage = 'Skill removed.');
      await _loadSkills();
    } on ApiError catch (e) {
      if (!mounted) return;
      setState(() => _error = e);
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
          'Your Skills',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loading ? null : _loadSkills,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _busy ? null : () => _openSkillForm(),
        backgroundColor: SkillBridgePalette.forest,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Add skill',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          const MyLearningSectionSwitch(
            currentSection: SkillBridgeSection.skills,
          ),
          if (_successMessage != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: SkillBridgeBanner(
                message: _successMessage!,
                onDismiss: () => setState(() => _successMessage = null),
              ),
            ),
          if (_error != null && !_loading)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: SkillBridgeBanner(
                message: _error!.message,
                isError: true,
                onDismiss: () => setState(() => _error = null),
              ),
            ),
          _buildFilterRow(),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 2, 16, 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'List skills you know or want to practice. "Self-reported" means you added it; "Verified" is granted after proof is checked.',
                style: TextStyle(
                  fontSize: 11.8,
                  height: 1.35,
                  color: SkillBridgePalette.muted,
                ),
              ),
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : _error != null && _skills.isEmpty
                ? SkillBridgeErrorView(
                    message: _error!.message,
                    onRetry: _loadSkills,
                  )
                : _skills.isEmpty
                ? SkillBridgeEmptyState(
                    icon: Icons.psychology_outlined,
                    title: _statusFilter == null
                        ? 'No skills recorded yet'
                        : 'No ${_verificationLabel(_statusFilter!).toLowerCase()} skills',
                    description:
                        'This space tracks what you know and what you are building — like "Python basics" or "Public speaking". Add your first skill so SkillBridge can suggest matching plans and opportunities.',
                    actionLabel: 'Add first skill',
                    onAction: () => _openSkillForm(),
                  )
                : RefreshIndicator(
                    color: SkillBridgePalette.forest,
                    onRefresh: _loadSkills,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 96),
                      children: [
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 840),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final skill in _skills)
                                  _SkillCard(
                                    skill: skill,
                                    onEdit: () =>
                                        _openSkillForm(existing: skill),
                                    onDelete: () => _confirmDelete(skill),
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

  Widget _buildFilterRow() {
    final filters = <SkillVerificationStatus?>[
      null,
      ...SkillVerificationStatus.values,
    ];
    return SizedBox(
      height: 48,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final value = filters[index];
          final selected = _statusFilter == value;
          return ChoiceChip(
            label: Text(value == null ? 'All' : _verificationLabel(value)),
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
              _loadSkills();
            },
          );
        },
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  final UserSkill skill;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _SkillCard({
    required this.skill,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final badge = _verificationBadge(skill.verificationStatus);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: SkillBridgePalette.border),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
                          skill.technologyCategory.toUpperCase(),
                          style: SkillBridgeType.eyebrow(
                            size: 9.8,
                            color: SkillBridgePalette.sage,
                          ),
                        ),
                        SkillBridgePill(
                          label: _verificationLabel(skill.verificationStatus),
                          background: badge.$1,
                          foreground: badge.$2,
                          icon: badge.$3,
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      skill.skillName,
                      style: SkillBridgeType.heading(
                        size: 20,
                        color: SkillBridgePalette.forest,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit skill',
                visualDensity: VisualDensity.compact,
                onPressed: onEdit,
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: SkillBridgePalette.sage,
                ),
              ),
              IconButton(
                tooltip: 'Remove skill',
                visualDensity: VisualDensity.compact,
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outline,
                  size: 18,
                  color: SkillBridgePalette.errorFg,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            skill.proficiencyDescription,
            style: SkillBridgeType.body(
              size: 13.4,
              color: SkillBridgePalette.muted,
              height: 1.48,
            ),
          ),
          if (skill.evidenceType != SkillEvidenceType.none ||
              (skill.evidenceReference?.isNotEmpty ?? false)) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
              decoration: const BoxDecoration(
                color: SkillBridgePalette.warmPaper,
                border: Border(
                  left: BorderSide(color: SkillBridgePalette.sage, width: 2.5),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'EVIDENCE · ${_evidenceLabel(skill.evidenceType).toUpperCase()}',
                    style: SkillBridgeType.eyebrow(
                      size: 9.5,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                  if (skill.evidenceReference != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      skill.evidenceReference!,
                      style: SkillBridgeType.body(
                        size: 12.2,
                        color: SkillBridgePalette.sand,
                      ),
                    ),
                  ],
                  if (skill.evidenceDescription != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      skill.evidenceDescription!,
                      style: SkillBridgeType.body(
                        size: 12.4,
                        color: SkillBridgePalette.ink,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SkillFormSheet extends StatefulWidget {
  final SkillsRepository repository;
  final UserSkill? existing;

  const _SkillFormSheet({required this.repository, this.existing});

  @override
  State<_SkillFormSheet> createState() => _SkillFormSheetState();
}

class _SkillFormSheetState extends State<_SkillFormSheet> {
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _proficiencyController = TextEditingController();
  final _evidenceRefController = TextEditingController();
  final _evidenceDescController = TextEditingController();

  // Only client-writable statuses are selectable; independentlyEvidenced is
  // intentionally excluded per backend security policy.
  SkillVerificationStatus _status = SkillVerificationStatus.selfReported;
  SkillEvidenceType _evidenceType = SkillEvidenceType.none;
  bool _clearEvidence = false;
  bool _saving = false;
  ApiError? _error;

  bool get _wasServerVerified =>
      widget.existing?.verificationStatus ==
      SkillVerificationStatus.independentlyEvidenced;

  @override
  void initState() {
    super.initState();
    final skill = widget.existing;
    if (skill != null) {
      _nameController.text = skill.skillName;
      _categoryController.text = skill.technologyCategory;
      _proficiencyController.text = skill.proficiencyDescription;
      _evidenceRefController.text = skill.evidenceReference ?? '';
      _evidenceDescController.text = skill.evidenceDescription ?? '';
      _evidenceType = skill.evidenceType;
      _status =
          skill.verificationStatus ==
              SkillVerificationStatus.independentlyEvidenced
          ? SkillVerificationStatus.selfReported
          : skill.verificationStatus;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _proficiencyController.dispose();
    _evidenceRefController.dispose();
    _evidenceDescController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameController.text.trim();
    final category = _categoryController.text.trim();
    final proficiency = _proficiencyController.text.trim();

    if (name.isEmpty || category.isEmpty || proficiency.isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message:
              'Skill name, category, and qualitative proficiency description are required.',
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
        await widget.repository.addSkill(
          skillName: name,
          technologyCategory: category,
          proficiencyDescription: proficiency,
          verificationStatus: _status,
          evidenceType: _evidenceType,
          evidenceReference: _evidenceRefController.text,
          evidenceDescription: _evidenceDescController.text,
        );
      } else {
        await widget.repository.updateSkill(
          id: existing.id!,
          skillName: name,
          technologyCategory: category,
          proficiencyDescription: proficiency,
          verificationStatus: _status,
          evidenceType: _clearEvidence ? SkillEvidenceType.none : _evidenceType,
          evidenceReference: _clearEvidence
              ? null
              : _evidenceRefController.text,
          evidenceDescription: _clearEvidence
              ? null
              : _evidenceDescController.text,
          clearEvidence: _clearEvidence,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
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
    final clientStatuses = [
      SkillVerificationStatus.selfReported,
      SkillVerificationStatus.inProgress,
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.existing == null ? 'Add skill' : 'Edit skill',
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: SkillBridgePalette.forest,
              ),
            ),
            if (_wasServerVerified) ...[
              const SizedBox(height: 8),
              const SkillBridgeBanner(
                message:
                    'Modifying evidence on a verified skill resets its status to self-reported until re-verified server-side.',
              ),
            ],
            const SizedBox(height: 12),
            if (_error != null) ...[
              SkillBridgeBanner(message: _error!.message, isError: true),
              const SizedBox(height: 12),
            ],
            TextField(
              controller: _nameController,
              decoration: _inputDecoration('Skill name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _categoryController,
              decoration: _inputDecoration('Technology category'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _proficiencyController,
              maxLines: 2,
              decoration: _inputDecoration(
                'Proficiency / experience description (no scores)',
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Self-reported status',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: clientStatuses
                  .map(
                    (item) => ChoiceChip(
                      label: Text(_verificationLabel(item)),
                      selected: _status == item,
                      selectedColor: SkillBridgePalette.softSage,
                      onSelected: (_) => setState(() => _status = item),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
            const Text(
              'Evidence type (optional)',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<SkillEvidenceType>(
              initialValue: _evidenceType,
              decoration: _inputDecoration('Select evidence type'),
              items: SkillEvidenceType.values
                  .map(
                    (t) => DropdownMenuItem(
                      value: t,
                      child: Text(_evidenceLabel(t)),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _evidenceType = value;
                    _clearEvidence = false;
                  });
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _evidenceRefController,
              decoration: _inputDecoration(
                'Evidence reference (URL or repo note, optional)',
              ),
              onChanged: (_) {
                if (_clearEvidence) setState(() => _clearEvidence = false);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _evidenceDescController,
              maxLines: 2,
              decoration: _inputDecoration('Evidence description (optional)'),
              onChanged: (_) {
                if (_clearEvidence) setState(() => _clearEvidence = false);
              },
            ),
            if (widget.existing != null)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _clearEvidence,
                title: const Text(
                  'Clear existing evidence fields',
                  style: TextStyle(fontSize: 13),
                ),
                onChanged: (v) => setState(() => _clearEvidence = v ?? false),
              ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              child: _saving
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      widget.existing == null ? 'Add skill' : 'Save changes',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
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
}

String _verificationLabel(SkillVerificationStatus status) => switch (status) {
  SkillVerificationStatus.selfReported => 'Self-reported',
  SkillVerificationStatus.inProgress => 'In progress',
  SkillVerificationStatus.independentlyEvidenced => 'Independently evidenced',
};

(Color, Color, IconData) _verificationBadge(SkillVerificationStatus status) =>
    switch (status) {
      SkillVerificationStatus.selfReported => (
        const Color(0xFFECEAE2),
        SkillBridgePalette.muted,
        Icons.person_outline,
      ),
      SkillVerificationStatus.inProgress => (
        SkillBridgePalette.amberBg,
        SkillBridgePalette.amberFg,
        Icons.hourglass_top_outlined,
      ),
      SkillVerificationStatus.independentlyEvidenced => (
        const Color(0xFFDDE8E1),
        SkillBridgePalette.forest,
        Icons.verified_outlined,
      ),
    };

String _evidenceLabel(SkillEvidenceType type) => switch (type) {
  SkillEvidenceType.none => 'None',
  SkillEvidenceType.projectDocumentation => 'Project documentation',
  SkillEvidenceType.githubRepository => 'GitHub repository',
  SkillEvidenceType.pullRequest => 'Pull request',
  SkillEvidenceType.completedExercise => 'Completed exercise',
  SkillEvidenceType.certification => 'Certification',
  SkillEvidenceType.demoArtifact => 'Demo artifact',
  SkillEvidenceType.other => 'Other',
};
