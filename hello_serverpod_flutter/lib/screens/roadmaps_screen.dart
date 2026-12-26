import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../navigation/skillbridge_nav.dart';
import '../repositories/ai_repository.dart';
import '../repositories/goals_repository.dart';
import '../repositories/roadmap_repository.dart';
import '../widgets/skillbridge_ui.dart';
import 'roadmap_detail_screen.dart';

/// Learning Roadmaps list screen connected to `client.roadmap`.
///
/// Uses the backend's rule-based planner for suggested drafts and never
/// invents courses, URLs, or completion progress.
class RoadmapsScreen extends StatefulWidget {
  const RoadmapsScreen({super.key});

  @override
  State<RoadmapsScreen> createState() => _RoadmapsScreenState();
}

class _RoadmapsScreenState extends State<RoadmapsScreen> {
  late final RoadmapRepository _repository;
  late final AiRepository _aiRepository;
  late final GoalsRepository _goalsRepository;

  List<LearningRoadmap> _roadmaps = const [];
  AiStatus? _aiStatus;
  RoadmapStatus? _statusFilter;
  bool _loading = true;
  bool _busy = false;
  bool _aiBusy = false;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _repository = RoadmapRepository(client: client);
    _aiRepository = AiRepository(client: client);
    _goalsRepository = GoalsRepository(client: client);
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
      final items = await _repository.getRoadmaps(status: _statusFilter);
      if (!mounted) return;
      setState(() {
        _roadmaps = items;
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

  Future<void> _openCreateRoadmap() async {
    final created = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _CreateRoadmapSheet(
        repository: _repository,
        goalsRepository: _goalsRepository,
      ),
    );
    if (created == true && mounted) {
      setState(() => _statusMessage = 'Roadmap created.');
      await _load();
    }
  }

  Future<void> _generateDraftFromGoal({bool useGemini = false}) async {
    if (_busy || _aiBusy) return;
    setState(() {
      if (useGemini) {
        _aiBusy = true;
      } else {
        _busy = true;
      }
      _error = null;
      _statusMessage = null;
    });
    try {
      final goals = await _goalsRepository.getAllGoals();
      if (!mounted) return;
      if (goals.isEmpty) {
        setState(() {
          _error = const ApiError(
            kind: ApiErrorKind.validation,
            message:
                'Create a learning goal first to generate a draft roadmap.',
          );
        });
        return;
      }
      final selectedGoal = await showDialog<LearningGoal>(
        context: context,
        builder: (context) => SimpleDialog(
          backgroundColor: SkillBridgePalette.warmPaper,
          title: Text(
            useGemini
                ? 'Gemini AI draft from goal'
                : 'Generate draft from goal',
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              color: SkillBridgePalette.forest,
            ),
          ),
          children: goals
              .map(
                (goal) => SimpleDialogOption(
                  onPressed: () => Navigator.of(context).pop(goal),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: SkillBridgePalette.ink,
                        ),
                      ),
                      Text(
                        goal.category,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: SkillBridgePalette.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      );
      if (selectedGoal?.id == null || !mounted) return;
      if (useGemini) {
        setState(() => _statusMessage = 'Generating draft with Gemini AI…');
      }
      final detail = useGemini
          ? await _repository.createAiDraftRoadmap(
              relatedLearningGoalId: selectedGoal!.id!,
            )
          : await _repository.createSuggestedDraftRoadmap(
              relatedLearningGoalId: selectedGoal!.id!,
            );
      if (!mounted) return;
      setState(
        () => _statusMessage = useGemini
            ? 'Gemini AI draft roadmap generated.'
            : 'Rule-based draft roadmap generated.',
      );
      await _load();
      if (mounted && detail.roadmap.id != null) {
        await _openDetail(detail.roadmap.id!);
      }
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = null;
          _error = e;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _aiBusy = false;
        });
      }
    }
  }

  Future<void> _openDetail(int roadmapId) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RoadmapDetailScreen(roadmapId: roadmapId),
      ),
    );
    if (mounted) await _load();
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
          'Your Learning Plan',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
        actions: [
          IconButton(
            tooltip: 'Suggest a plan with AI',
            onPressed: (_busy || _aiBusy)
                ? null
                : () => _generateDraftFromGoal(useGemini: true),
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
            tooltip: 'Suggest a simple step-by-step plan',
            onPressed: (_busy || _aiBusy) ? null : _generateDraftFromGoal,
            icon: const Icon(Icons.auto_fix_high_outlined),
          ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _busy ? null : _openCreateRoadmap,
        backgroundColor: SkillBridgePalette.forest,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'New plan',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          const MyLearningSectionSwitch(
            currentSection: SkillBridgeSection.learningRoadmaps,
          ),
          if (_aiStatus != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _aiStatus!.configured
                      ? 'Break any goal into small, clear steps you can finish at your own pace. AI drafts (${_aiStatus!.model}) are optional starting points you can edit anytime.'
                      : 'Break any goal into small, clear steps you can finish at your own pace. You control every step.',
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
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
              child: SkillBridgeBanner(
                message: _statusMessage!,
                onDismiss: () => setState(() => _statusMessage = null),
              ),
            ),
          if (_error != null && !_loading)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
              child: SkillBridgeBanner(
                message: _error!.message,
                isError: true,
                onDismiss: () => setState(() => _error = null),
              ),
            ),
          _buildFilterChips(),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : _error != null && _roadmaps.isEmpty
                ? SkillBridgeErrorView(
                    message: _error!.message,
                    onRetry: _load,
                  )
                : _roadmaps.isEmpty
                ? SkillBridgeEmptyState(
                    icon: Icons.school_outlined,
                    title: 'No learning paths yet',
                    description:
                        'Learning paths break a big goal into simple, ordered steps you can check off at your own pace. Create one or let SkillBridge suggest a draft.',
                    actionLabel: 'Create learning path',
                    onAction: _openCreateRoadmap,
                  )
                : RefreshIndicator(
                    color: SkillBridgePalette.forest,
                    onRefresh: _load,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                      children: [
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 820),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final roadmap in _roadmaps)
                                  Builder(
                                    builder: (_) {
                                      final badge = _roadmapStatusBadge(
                                        roadmap.status,
                                      );
                                      final isAi = roadmap.description.contains(
                                        'gemini:',
                                      );
                                      return InkWell(
                                        onTap: roadmap.id == null
                                            ? null
                                            : () => _openDetail(roadmap.id!),
                                        child: Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 18,
                                          ),
                                          decoration: const BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                color:
                                                    SkillBridgePalette.border,
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Wrap(
                                                      spacing: 8,
                                                      runSpacing: 4,
                                                      crossAxisAlignment:
                                                          WrapCrossAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          (isAi
                                                                  ? 'AI DRAFT'
                                                                  : 'GUIDED PLAN')
                                                              .toUpperCase(),
                                                          style: SkillBridgeType.eyebrow(
                                                            size: 9.8,
                                                            color: isAi
                                                                ? SkillBridgePalette
                                                                      .ochre
                                                                : SkillBridgePalette
                                                                      .sage,
                                                          ),
                                                        ),
                                                        SkillBridgePill(
                                                          label: badge.$1,
                                                          background: badge.$2,
                                                          foreground: badge.$3,
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(height: 6),
                                                    Text(
                                                      roadmap.title,
                                                      style:
                                                          SkillBridgeType.heading(
                                                            size: 21,
                                                            color:
                                                                SkillBridgePalette
                                                                    .forest,
                                                          ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      roadmap.description,
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: SkillBridgeType.body(
                                                        size: 13.4,
                                                        color:
                                                            SkillBridgePalette
                                                                .muted,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              const Padding(
                                                padding: EdgeInsets.only(
                                                  top: 18,
                                                ),
                                                child: Icon(
                                                  Icons.arrow_forward,
                                                  size: 17,
                                                  color:
                                                      SkillBridgePalette.forest,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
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
    final filters = <RoadmapStatus?>[null, ...RoadmapStatus.values];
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
            label: Text(
              value == null ? 'All' : _roadmapStatusBadge(value).$1,
            ),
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

class _CreateRoadmapSheet extends StatefulWidget {
  final RoadmapRepository repository;
  final GoalsRepository goalsRepository;

  const _CreateRoadmapSheet({
    required this.repository,
    required this.goalsRepository,
  });

  @override
  State<_CreateRoadmapSheet> createState() => _CreateRoadmapSheetState();
}

class _CreateRoadmapSheetState extends State<_CreateRoadmapSheet> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  List<LearningGoal> _goals = const [];
  int? _selectedGoalId;
  bool _saving = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    _loadGoals();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _loadGoals() async {
    try {
      final goals = await widget.goalsRepository.getAllGoals();
      if (mounted) setState(() => _goals = goals);
    } catch (_) {}
  }

  Future<void> _submit() async {
    final title = _titleController.text.trim();
    final desc = _descController.text.trim();
    if (title.isEmpty || desc.isEmpty) {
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
      await widget.repository.createRoadmap(
        title: title,
        description: desc,
        relatedLearningGoalId: _selectedGoalId,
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
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'New learning roadmap',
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
            TextField(
              controller: _titleController,
              decoration: _input('Roadmap title'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: _input('Description'),
            ),
            if (_goals.isNotEmpty) ...[
              const SizedBox(height: 10),
              DropdownButtonFormField<int?>(
                initialValue: _selectedGoalId,
                decoration: _input('Link to learning goal (optional)'),
                items: [
                  const DropdownMenuItem<int?>(
                    value: null,
                    child: Text('None'),
                  ),
                  ..._goals.map(
                    (g) => DropdownMenuItem<int?>(
                      value: g.id,
                      child: Text(g.title),
                    ),
                  ),
                ],
                onChanged: (v) => setState(() => _selectedGoalId = v),
              ),
            ],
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
                  : const Text(
                      'Create draft roadmap',
                      style: TextStyle(fontWeight: FontWeight.w700),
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

(String, Color, Color) _roadmapStatusBadge(RoadmapStatus status) =>
    switch (status) {
      RoadmapStatus.draft => (
        'Draft',
        SkillBridgePalette.amberBg,
        SkillBridgePalette.amberFg,
      ),
      RoadmapStatus.active => (
        'Active',
        SkillBridgePalette.softSage,
        SkillBridgePalette.forest,
      ),
      RoadmapStatus.paused => (
        'Paused',
        const Color(0xFFECEAE2),
        SkillBridgePalette.sand,
      ),
      RoadmapStatus.completed => (
        'Completed',
        const Color(0xFFDDE8E1),
        SkillBridgePalette.forest,
      ),
      RoadmapStatus.archived => (
        'Archived',
        const Color(0xFFECEAE2),
        SkillBridgePalette.muted,
      ),
    };
