import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../repositories/goals_repository.dart';
import '../repositories/project_repository.dart';
import '../widgets/skillbridge_ui.dart';
import 'project_detail_screen.dart';

/// Project workspaces list backed by `client.projectIntelligence`.
class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  late final ProjectRepository _repository;
  late final GoalsRepository _goalsRepository;

  List<ProjectWorkspace> _workspaces = const [];
  ProjectStage? _stageFilter;
  bool _loading = true;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _repository = ProjectRepository(client: client);
    _goalsRepository = GoalsRepository(client: client);
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final items = await _repository.getWorkspaces(projectStage: _stageFilter);
      if (!mounted) return;
      setState(() {
        _workspaces = items;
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

  Future<void> _openForm({ProjectWorkspace? existing}) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _WorkspaceFormSheet(
        repository: _repository,
        goalsRepository: _goalsRepository,
        existing: existing,
      ),
    );
    if (saved == true && mounted) {
      setState(() {
        _statusMessage = existing == null
            ? 'Project workspace created.'
            : 'Project workspace updated.';
      });
      await _load();
    }
  }

  Future<void> _openDetail(int id) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProjectDetailScreen(workspaceId: id),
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
          'Your Projects',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        backgroundColor: SkillBridgePalette.forest,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'New project',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 2, 16, 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'How to start: tap "New project", describe your idea in everyday words, and save. You can ask AI for optional feedback that separates facts from assumptions.',
                style: TextStyle(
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
          _buildStageChips(),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : _error != null && _workspaces.isEmpty
                ? SkillBridgeErrorView(
                    message: _error!.message,
                    onRetry: _load,
                  )
                : _workspaces.isEmpty
                ? SkillBridgeEmptyState(
                    icon: Icons.lightbulb_outline,
                    title: 'No projects yet',
                    description:
                        'Use this space to turn an idea into a clear plan — what problem you are solving, what to build first, and what to learn along the way.',
                    actionLabel: 'Start a project',
                    onAction: () => _openForm(),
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
                                for (final ws in _workspaces)
                                  InkWell(
                                    onTap: ws.id == null
                                        ? null
                                        : () => _openDetail(ws.id!),
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                            color: SkillBridgePalette.border,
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
                                                      WrapCrossAlignment.center,
                                                  children: [
                                                    Text(
                                                      'PROJECT WORKSPACE',
                                                      style:
                                                          SkillBridgeType.eyebrow(
                                                            size: 9.8,
                                                            color:
                                                                SkillBridgePalette
                                                                    .sage,
                                                          ),
                                                    ),
                                                    SkillBridgePill(
                                                      label:
                                                          ws.projectStage.name,
                                                      background:
                                                          SkillBridgePalette
                                                              .softSage,
                                                      foreground:
                                                          SkillBridgePalette
                                                              .forest,
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 5),
                                                Text(
                                                  ws.title,
                                                  style:
                                                      SkillBridgeType.heading(
                                                        size: 20,
                                                        color:
                                                            SkillBridgePalette
                                                                .forest,
                                                      ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  ws.problemStatement,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: SkillBridgeType.body(
                                                    size: 13.4,
                                                    color: SkillBridgePalette
                                                        .muted,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: 'Edit workspace',
                                            visualDensity:
                                                VisualDensity.compact,
                                            onPressed: () =>
                                                _openForm(existing: ws),
                                            icon: const Icon(
                                              Icons.edit_outlined,
                                              size: 18,
                                              color: SkillBridgePalette.sage,
                                            ),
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
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStageChips() {
    final stages = <ProjectStage?>[null, ...ProjectStage.values];
    return SizedBox(
      height: 46,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        scrollDirection: Axis.horizontal,
        itemCount: stages.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final value = stages[index];
          final selected = _stageFilter == value;
          return ChoiceChip(
            label: Text(value == null ? 'All stages' : value.name),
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
              setState(() => _stageFilter = value);
              _load();
            },
          );
        },
      ),
    );
  }
}

class _WorkspaceFormSheet extends StatefulWidget {
  final ProjectRepository repository;
  final GoalsRepository goalsRepository;
  final ProjectWorkspace? existing;

  const _WorkspaceFormSheet({
    required this.repository,
    required this.goalsRepository,
    this.existing,
  });

  @override
  State<_WorkspaceFormSheet> createState() => _WorkspaceFormSheetState();
}

class _WorkspaceFormSheetState extends State<_WorkspaceFormSheet> {
  final _title = TextEditingController();
  final _problem = TextEditingController();
  final _users = TextEditingController();
  final _alternatives = TextEditingController();
  final _approach = TextEditingController();

  ProjectStage _stage = ProjectStage.exploration;
  List<LearningGoal> _goals = const [];
  int? _goalId;
  bool _saving = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    final ws = widget.existing;
    if (ws != null) {
      _title.text = ws.title;
      _problem.text = ws.problemStatement;
      _users.text = ws.targetUsers;
      _alternatives.text = ws.currentAlternatives;
      _approach.text = ws.proposedApproach;
      _stage = ws.projectStage;
      _goalId = ws.relatedLearningGoalId;
    }
    _loadGoals();
  }

  @override
  void dispose() {
    _title.dispose();
    _problem.dispose();
    _users.dispose();
    _alternatives.dispose();
    _approach.dispose();
    super.dispose();
  }

  Future<void> _loadGoals() async {
    try {
      final goals = await widget.goalsRepository.getAllGoals();
      if (mounted) setState(() => _goals = goals);
    } catch (_) {}
  }

  Future<void> _submit() async {
    if (_title.text.trim().isEmpty ||
        _problem.text.trim().isEmpty ||
        _users.text.trim().isEmpty ||
        _alternatives.text.trim().isEmpty ||
        _approach.text.trim().isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'All project framing fields are required.',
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
        await widget.repository.createWorkspace(
          title: _title.text,
          problemStatement: _problem.text,
          targetUsers: _users.text,
          currentAlternatives: _alternatives.text,
          proposedApproach: _approach.text,
          projectStage: _stage,
          relatedLearningGoalId: _goalId,
        );
      } else {
        await widget.repository.updateWorkspace(
          id: existing.id!,
          title: _title.text,
          problemStatement: _problem.text,
          targetUsers: _users.text,
          currentAlternatives: _alternatives.text,
          proposedApproach: _approach.text,
          projectStage: _stage,
          relatedLearningGoalId: _goalId,
          clearRelatedLearningGoal: _goalId == null,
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
              widget.existing == null ? 'New workspace' : 'Edit workspace',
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
            TextField(controller: _title, decoration: _input('Project title')),
            const SizedBox(height: 10),
            TextField(
              controller: _problem,
              maxLines: 2,
              decoration: _input('Problem statement'),
            ),
            const SizedBox(height: 10),
            TextField(controller: _users, decoration: _input('Target users')),
            const SizedBox(height: 10),
            TextField(
              controller: _alternatives,
              decoration: _input('Current alternatives'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _approach,
              maxLines: 2,
              decoration: _input('Proposed approach'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<ProjectStage>(
              initialValue: _stage,
              decoration: _input('Stage'),
              items: ProjectStage.values
                  .map((s) => DropdownMenuItem(value: s, child: Text(s.name)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _stage = v);
              },
            ),
            if (_goals.isNotEmpty) ...[
              const SizedBox(height: 10),
              DropdownButtonFormField<int?>(
                initialValue: _goalId,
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
                onChanged: (v) => setState(() => _goalId = v),
              ),
            ],
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                widget.existing == null ? 'Create workspace' : 'Save changes',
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
