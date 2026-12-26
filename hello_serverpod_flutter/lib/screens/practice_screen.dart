import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/learning_catalog.dart';
import '../core/skill_progress_sync.dart';
import '../navigation/skillbridge_nav.dart';
import '../repositories/growth_repository.dart';
import '../repositories/skills_repository.dart';
import '../widgets/guest_sign_in_sheet.dart';
import '../widgets/skillbridge_ui.dart';

/// Dedicated **Practice** section connected directly to [LearnScreen] topics
/// and existing `client.growth` evidence storage.
///
/// Honest design: never fakes interactive code execution or automatic grading.
/// Learners mark tasks completed by recording their own exercise notes or
/// repository link as `selfReported` [SkillEvidenceType.completedExercise]
/// evidence in PostgreSQL.
class PracticeScreen extends StatefulWidget {
  final bool isGuest;

  const PracticeScreen({super.key, this.isGuest = false});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  late final GrowthRepository _growthRepo;
  late final SkillsRepository _skillsRepo;

  List<GrowthEvidence> _savedExercises = const [];
  List<UserSkill> _skills = const [];
  String _selectedTech = 'All';
  bool _showCompletedOnly = false;
  bool _loading = true;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _growthRepo = GrowthRepository(client: client);
    _skillsRepo = SkillsRepository(client: client);
    _load();
  }

  Future<void> _load() async {
    if (widget.isGuest) {
      setState(() => _loading = false);
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        _growthRepo.getEvidenceList(
          evidenceType: SkillEvidenceType.completedExercise,
        ),
        _skillsRepo.getSkills(),
      ]);
      if (!mounted) return;
      setState(() {
        _savedExercises = results[0] as List<GrowthEvidence>;
        _skills = results[1] as List<UserSkill>;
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

  GrowthEvidence? _savedEvidenceFor(PracticeActivity task) {
    final target = task.title.trim().toLowerCase();
    for (final ev in _savedExercises) {
      if (ev.title.trim().toLowerCase() == target) return ev;
    }
    return null;
  }

  Future<void> _openTaskSheet(PracticeActivity task) async {
    final existing = _savedEvidenceFor(task);
    final completed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _PracticeDetailSheet(
        task: task,
        existingEvidence: existing,
        skills: _skills,
        growthRepository: _growthRepo,
        skillsRepository: _skillsRepo,
        isGuest: widget.isGuest,
      ),
    );
    if (completed == true && mounted) {
      setState(() {
        _statusMessage = 'Saved completion evidence for "${task.title}".';
      });
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final techOptions = <String>{
      'All',
      ...SkillBridgeCatalog.practiceActivities.map((e) => e.relatedTechnology),
    }.toList();

    final filtered = SkillBridgeCatalog.practiceActivities.where((task) {
      if (_selectedTech != 'All' && task.relatedTechnology != _selectedTech) {
        return false;
      }
      if (_showCompletedOnly && _savedEvidenceFor(task) == null) {
        return false;
      }
      return true;
    }).toList();

    final completedCount = SkillBridgeCatalog.practiceActivities
        .where((t) => _savedEvidenceFor(t) != null)
        .length;

    return Scaffold(
      backgroundColor: SkillBridgePalette.linen,
      drawer: const SkillBridgeDrawer(
        currentSection: SkillBridgeSection.practice,
      ),
      appBar: AppBar(
        backgroundColor: SkillBridgePalette.linen,
        foregroundColor: SkillBridgePalette.forest,
        elevation: 0,
        title: const Text(
          'Practice',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19),
        ),
        actions: [
          if (!widget.isGuest)
            IconButton(
              tooltip: 'Refresh',
              onPressed: _loading ? null : _load,
              icon: const Icon(Icons.refresh),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: SkillBridgePalette.softSage,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFD5DFCF)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.isGuest
                        ? 'Hands-on exercises (read-only preview)'
                        : '$completedCount of ${SkillBridgeCatalog.practiceActivities.length} practice activities logged',
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Practice on your own machine or notebook, then save notes or a link as self-reported evidence. SkillBridge does not run or auto-grade code here.',
                    style: TextStyle(
                      fontSize: 11.8,
                      height: 1.38,
                      color: SkillBridgePalette.muted,
                    ),
                  ),
                ],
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
          SizedBox(
            height: 44,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              scrollDirection: Axis.horizontal,
              children: [
                for (final tech in techOptions)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(tech),
                      selected: _selectedTech == tech,
                      selectedColor: SkillBridgePalette.softSage,
                      onSelected: (_) => setState(() => _selectedTech = tech),
                    ),
                  ),
                if (!widget.isGuest)
                  FilterChip(
                    label: const Text('Completed'),
                    selected: _showCompletedOnly,
                    selectedColor: const Color(0xFFDDE8E1),
                    onSelected: (v) => setState(() => _showCompletedOnly = v),
                  ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : filtered.isEmpty
                ? SkillBridgeEmptyState(
                    icon: Icons.psychology_outlined,
                    title: 'No matching practice items',
                    description:
                        'Try selecting All technologies or uncheck Completed to explore more hands-on exercises.',
                    actionLabel: 'Show all',
                    onAction: () => setState(() {
                      _selectedTech = 'All';
                      _showCompletedOnly = false;
                    }),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final task = filtered[index];
                      final saved = _savedEvidenceFor(task);
                      return Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => _openTaskSheet(task),
                          child: Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: saved != null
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
                                      label: task.relatedTechnology,
                                      background: SkillBridgePalette.softSage,
                                      foreground: SkillBridgePalette.forest,
                                    ),
                                    SkillBridgePill(
                                      label:
                                          '${task.kind} · ${task.difficulty}',
                                      background: SkillBridgePalette.warmPaper,
                                      foreground: SkillBridgePalette.muted,
                                    ),
                                    if (saved != null)
                                      const SkillBridgePill(
                                        label: 'Evidence saved',
                                        background: Color(0xFFDDE8E1),
                                        foreground: SkillBridgePalette.forest,
                                        icon: Icons.check_circle_outline,
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  task.title,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w800,
                                    color: SkillBridgePalette.ink,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  task.whatYouPractice,
                                  style: const TextStyle(
                                    fontSize: 12.8,
                                    height: 1.4,
                                    color: SkillBridgePalette.muted,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Linked topic: ${task.linkedTopicTitle}',
                                  style: const TextStyle(
                                    fontSize: 11.4,
                                    fontWeight: FontWeight.w600,
                                    color: SkillBridgePalette.sage,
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
        ],
      ),
    );
  }
}

class _PracticeDetailSheet extends StatefulWidget {
  final PracticeActivity task;
  final GrowthEvidence? existingEvidence;
  final List<UserSkill> skills;
  final GrowthRepository growthRepository;
  final SkillsRepository skillsRepository;
  final bool isGuest;

  const _PracticeDetailSheet({
    required this.task,
    required this.existingEvidence,
    required this.skills,
    required this.growthRepository,
    required this.skillsRepository,
    required this.isGuest,
  });

  @override
  State<_PracticeDetailSheet> createState() => _PracticeDetailSheetState();
}

class _PracticeDetailSheetState extends State<_PracticeDetailSheet> {
  final _noteController = TextEditingController();
  final _refController = TextEditingController();
  bool _saving = false;
  ApiError? _error;

  @override
  void dispose() {
    _noteController.dispose();
    _refController.dispose();
    super.dispose();
  }

  Future<void> _submitCompletion() async {
    if (widget.isGuest) {
      Navigator.of(context).pop(false);
      await showGuestSignInSheet(
        context,
        featureName: 'saving practice progress',
      );
      return;
    }
    final note = _noteController.text.trim();
    if (note.isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message:
              'Write a short note on what you tried or built before saving completion.',
        );
      });
      return;
    }

    int? matchingSkillId;
    for (final s in widget.skills) {
      if (s.skillName.trim().toLowerCase() ==
          widget.task.relatedTechnology.trim().toLowerCase()) {
        matchingSkillId = s.id;
        break;
      }
    }

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final ref = _refController.text.trim().isEmpty
          ? null
          : _refController.text.trim();
      final syncResult = await SkillProgressSync.upsertSelfReportedSkill(
        skillName: widget.task.relatedTechnology,
        fallbackCategory: SkillBridgeCatalog.categoryForTechnology(
          widget.task.relatedTechnology,
        ),
        progressNote: 'Completed practice "${widget.task.title}": $note',
        evidenceType: SkillEvidenceType.completedExercise,
        evidenceReference: ref,
        listSkills: widget.skillsRepository.getSkills,
        createSkill:
            ({
              required String skillName,
              required String technologyCategory,
              required String proficiencyDescription,
              required SkillVerificationStatus verificationStatus,
              required SkillEvidenceType evidenceType,
              String? evidenceReference,
              String? evidenceDescription,
            }) => widget.skillsRepository.addSkill(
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
            }) => widget.skillsRepository.updateSkill(
              id: id,
              proficiencyDescription: proficiencyDescription,
              verificationStatus: verificationStatus,
              evidenceType: evidenceType,
              evidenceReference: evidenceReference,
              evidenceDescription: evidenceDescription,
            ),
      );
      final linkedSkillId = syncResult.skill?.id ?? matchingSkillId;

      final ref = _refController.text.trim().isEmpty
          ? null
          : _refController.text.trim();
      final syncResult = await SkillProgressSync.upsertSelfReportedSkill(
        skillName: widget.task.relatedTechnology,
        fallbackCategory: SkillBridgeCatalog.categoryForTechnology(
          widget.task.relatedTechnology,
        ),
        progressNote:
            'Completed practice "${widget.task.title}": $note',
        evidenceType: SkillEvidenceType.completedExercise,
        evidenceReference: ref,
        listSkills: widget.skillsRepository.getSkills,
        createSkill: ({
          required String skillName,
          required String technologyCategory,
          required String proficiencyDescription,
          required SkillVerificationStatus verificationStatus,
          required SkillEvidenceType evidenceType,
          String? evidenceReference,
          String? evidenceDescription,
        }) => widget.skillsRepository.addSkill(
          skillName: skillName,
          technologyCategory: technologyCategory,
          proficiencyDescription: proficiencyDescription,
          verificationStatus: verificationStatus,
          evidenceType: evidenceType,
          evidenceReference: evidenceReference,
          evidenceDescription: evidenceDescription,
        ),
        updateSkill: ({
          required int id,
          String? proficiencyDescription,
          SkillVerificationStatus? verificationStatus,
          SkillEvidenceType? evidenceType,
          String? evidenceReference,
          String? evidenceDescription,
        }) => widget.skillsRepository.updateSkill(
          id: id,
          proficiencyDescription: proficiencyDescription,
          verificationStatus: verificationStatus,
          evidenceType: evidenceType,
          evidenceReference: evidenceReference,
          evidenceDescription: evidenceDescription,
        ),
      );
      final linkedSkillId = syncResult.skill?.id ?? matchingSkillId;

      await widget.growthRepository.submitEvidence(
        title: widget.task.title,
        description: note,
        evidenceType: SkillEvidenceType.completedExercise,
        evidenceReference: ref,
        verificationStatus: SkillVerificationStatus.selfReported,
        relatedSkillId: linkedSkillId,
      );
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
    final t = widget.task;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.9,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 12, 20, bottomInset + 22),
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
              Text(
                t.title,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  SkillBridgePill(
                    label: t.relatedTechnology,
                    background: SkillBridgePalette.softSage,
                    foreground: SkillBridgePalette.forest,
                  ),
                  SkillBridgePill(
                    label: '${t.kind} · ${t.difficulty}',
                    background: Colors.white,
                    foreground: SkillBridgePalette.muted,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _heading('What you will practice'),
              Text(
                t.whatYouPractice,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  color: SkillBridgePalette.ink,
                ),
              ),
              const SizedBox(height: 10),
              _heading('Prerequisites'),
              for (final p in t.prerequisites) _line('• $p'),
              const SizedBox(height: 10),
              _heading('Instructions'),
              for (int i = 0; i < t.instructions.length; i++)
                _line('${i + 1}. ${t.instructions[i]}'),
              const SizedBox(height: 10),
              _heading('Expected outcome'),
              Text(
                t.expectedOutcome,
                style: const TextStyle(
                  fontSize: 12.6,
                  height: 1.4,
                  color: SkillBridgePalette.ink,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Connected Learn topic: ${t.linkedTopicTitle}',
                style: const TextStyle(
                  fontSize: 11.8,
                  fontWeight: FontWeight.w700,
                  color: SkillBridgePalette.sage,
                ),
              ),
              const SizedBox(height: 16),
              if (widget.existingEvidence != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: SkillBridgePalette.softSage,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Saved self-reported evidence:\n${widget.existingEvidence!.description}',
                    style: const TextStyle(
                      fontSize: 12.4,
                      height: 1.4,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                )
              else ...[
                if (_error != null) ...[
                  SkillBridgeBanner(message: _error!.message, isError: true),
                  const SizedBox(height: 10),
                ],
                _heading('Mark completed (saved as self-reported evidence)'),
                const SizedBox(height: 4),
                TextField(
                  controller: _noteController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'What did you build or learn? *',
                    hintText:
                        'Summarize your solution or note any challenges you hit.',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _refController,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: 'Link to repo / doc / gist (optional)',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _saving ? null : _submitCompletion,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SkillBridgePalette.forest,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    icon: _saving
                        ? const SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.check_circle_outline, size: 18),
                    label: Text(
                      widget.isGuest
                          ? 'Sign in to save progress'
                          : 'Mark completed & save evidence',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _heading(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 12.6,
        fontWeight: FontWeight.w800,
        color: SkillBridgePalette.forest,
      ),
    ),
  );

  Widget _line(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 12.5,
        height: 1.4,
        color: SkillBridgePalette.muted,
      ),
    ),
  );
}
