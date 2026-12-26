import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../navigation/skillbridge_nav.dart';
import '../repositories/goals_repository.dart';
import '../widgets/skillbridge_ui.dart';

/// Complete Learning Goals screen connected directly to `client.learningGoal`.
///
/// Displays qualitative goal progress and lifecycle status without numerical
/// scores, leaderboards, or fabricated statistics.
class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  late final GoalsRepository _repository;

  List<LearningGoal> _goals = const [];
  GoalStatus? _statusFilter;
  bool _loading = true;
  bool _busy = false;
  ApiError? _error;
  String? _successMessage;

  @override
  void initState() {
    super.initState();
    _repository = GoalsRepository(client: client);
    _loadGoals();
  }

  Future<void> _loadGoals() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final items = await _repository.getAllGoals(status: _statusFilter);
      if (!mounted) return;
      setState(() {
        _goals = items;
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

  Future<void> _openGoalForm({LearningGoal? existing}) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _GoalFormSheet(
        repository: _repository,
        existing: existing,
      ),
    );

    if (saved == true && mounted) {
      setState(() {
        _successMessage = existing == null
            ? 'Learning goal created.'
            : 'Learning goal updated.';
      });
      await _loadGoals();
    }
  }

  Future<void> _openGoalDetails(LearningGoal goal) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _GoalDetailSheet(
        goal: goal,
        onStatusSelected: (status) async {
          Navigator.of(context).pop('status:${status.name}');
        },
        onEdit: () => Navigator.of(context).pop('edit'),
        onDelete: () => Navigator.of(context).pop('delete'),
      ),
    );

    if (action == null || !mounted) return;

    if (action == 'edit') {
      await _openGoalForm(existing: goal);
    } else if (action == 'delete') {
      await _confirmDelete(goal);
    } else if (action.startsWith('status:')) {
      final statusName = action.substring('status:'.length);
      final status = GoalStatus.fromJson(statusName);
      await _updateStatus(goal, status);
    }
  }

  Future<void> _updateStatus(LearningGoal goal, GoalStatus status) async {
    final id = goal.id;
    if (id == null || _busy) return;

    setState(() {
      _busy = true;
      _error = null;
      _successMessage = null;
    });

    try {
      await _repository.updateGoalStatus(id, status);
      if (!mounted) return;
      setState(() {
        _successMessage = 'Status updated to ${_statusLabel(status)}.';
      });
      await _loadGoals();
    } on ApiError catch (e) {
      if (!mounted) return;
      setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmDelete(LearningGoal goal) async {
    final id = goal.id;
    if (id == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: SkillBridgePalette.warmPaper,
        title: const Text(
          'Delete learning goal?',
          style: TextStyle(
            color: SkillBridgePalette.forest,
            fontWeight: FontWeight.w800,
          ),
        ),
        content: Text(
          'This will permanently remove "${goal.title}".',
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

    setState(() {
      _busy = true;
      _error = null;
      _successMessage = null;
    });

    try {
      await _repository.deleteGoal(id);
      if (!mounted) return;
      setState(() {
        _successMessage = 'Learning goal deleted.';
      });
      await _loadGoals();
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
          'Your Goals',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loading ? null : _loadGoals,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _busy ? null : () => _openGoalForm(),
        backgroundColor: SkillBridgePalette.forest,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'New goal',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          const MyLearningSectionSwitch(
            currentSection: SkillBridgeSection.goals,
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
            padding: EdgeInsets.fromLTRB(16, 0, 16, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Pick 1–2 things you want to learn or finish — for example, "Build my first mobile app in 3 months".',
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
                : _error != null && _goals.isEmpty
                ? SkillBridgeErrorView(
                    message: _error!.message,
                    onRetry: _loadGoals,
                  )
                : _goals.isEmpty
                ? SkillBridgeEmptyState(
                    icon: Icons.flag_outlined,
                    title: _statusFilter == null
                        ? 'No learning goals yet'
                        : 'No ${_statusLabel(_statusFilter!).toLowerCase()} goals',
                    description:
                        'Goals give your learning a clear direction — like "Learn Python basics" or "Build a portfolio website". Tap "New goal" to add one, and SkillBridge will use it to suggest matching plans and opportunities. Everything stays private to you.',
                    actionLabel: 'Create first goal',
                    onAction: () => _openGoalForm(),
                  )
                : RefreshIndicator(
                    color: SkillBridgePalette.forest,
                    onRefresh: _loadGoals,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 96),
                      children: [
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 840),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final goal in _goals)
                                  _GoalCard(
                                    goal: goal,
                                    onTap: () => _openGoalDetails(goal),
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
    final filters = <GoalStatus?>[null, ...GoalStatus.values];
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
            label: Text(value == null ? 'All' : _statusLabel(value)),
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
              _loadGoals();
            },
          );
        },
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final LearningGoal goal;
  final VoidCallback onTap;

  const _GoalCard({required this.goal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = _statusColors(goal.status);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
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
                Text(
                  goal.category.toUpperCase(),
                  style: SkillBridgeType.eyebrow(
                    size: 9.8,
                    color: SkillBridgePalette.sage,
                  ),
                ),
                SkillBridgePill(
                  label: _statusLabel(goal.status),
                  background: palette.$1,
                  foreground: palette.$2,
                ),
                if (goal.targetDate != null)
                  Text(
                    'Target ${_formatDate(goal.targetDate!)}',
                    style: SkillBridgeType.body(
                      size: 11.4,
                      color: SkillBridgePalette.sand,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal.title,
                        style: SkillBridgeType.heading(
                          size: 20,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        goal.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: SkillBridgeType.body(
                          size: 13.4,
                          color: SkillBridgePalette.muted,
                          height: 1.46,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Icon(
                    Icons.arrow_forward,
                    size: 16,
                    color: SkillBridgePalette.sage,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalDetailSheet extends StatelessWidget {
  final LearningGoal goal;
  final ValueChanged<GoalStatus> onStatusSelected;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _GoalDetailSheet({
    required this.goal,
    required this.onStatusSelected,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    goal.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Edit goal',
                  onPressed: onEdit,
                  icon: const Icon(
                    Icons.edit_outlined,
                    color: SkillBridgePalette.sage,
                  ),
                ),
                IconButton(
                  tooltip: 'Delete goal',
                  onPressed: onDelete,
                  icon: const Icon(
                    Icons.delete_outline,
                    color: SkillBridgePalette.errorFg,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              goal.description,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: SkillBridgePalette.ink,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                SkillBridgePill(
                  label: goal.category,
                  background: Colors.white,
                  foreground: SkillBridgePalette.olive,
                  icon: Icons.label_outline,
                ),
                if (goal.targetDate != null)
                  SkillBridgePill(
                    label: 'Target ${_formatDate(goal.targetDate!)}',
                    background: Colors.white,
                    foreground: SkillBridgePalette.sand,
                    icon: Icons.calendar_today_outlined,
                  ),
                SkillBridgePill(
                  label: 'Created ${_formatDate(goal.createdAt)}',
                  background: Colors.white,
                  foreground: SkillBridgePalette.muted,
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text(
              'Update status',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: GoalStatus.values
                  .map(
                    (status) => ChoiceChip(
                      label: Text(_statusLabel(status)),
                      selected: goal.status == status,
                      selectedColor: SkillBridgePalette.softSage,
                      onSelected: (_) {
                        if (goal.status != status) {
                          onStatusSelected(status);
                        }
                      },
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalFormSheet extends StatefulWidget {
  final GoalsRepository repository;
  final LearningGoal? existing;

  const _GoalFormSheet({required this.repository, this.existing});

  @override
  State<_GoalFormSheet> createState() => _GoalFormSheetState();
}

class _GoalFormSheetState extends State<_GoalFormSheet> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _categoryController = TextEditingController();

  DateTime? _targetDate;
  bool _clearTargetDate = false;
  GoalStatus _status = GoalStatus.active;
  bool _saving = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    final goal = widget.existing;
    if (goal != null) {
      _titleController.text = goal.title;
      _descriptionController.text = goal.description;
      _categoryController.text = goal.category;
      _targetDate = goal.targetDate;
      _status = goal.status;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  Future<void> _pickTargetDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _targetDate ?? now.add(const Duration(days: 30)),
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null && mounted) {
      setState(() {
        _targetDate = picked.toUtc();
        _clearTargetDate = false;
      });
    }
  }

  Future<void> _submit() async {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();
    final category = _categoryController.text.trim();

    if (title.isEmpty || description.isEmpty || category.isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'Title, description, and category are all required.',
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
        await widget.repository.createGoal(
          title: title,
          description: description,
          category: category,
          targetDate: _targetDate,
          status: _status,
        );
      } else {
        await widget.repository.updateGoal(
          id: existing.id!,
          title: title,
          description: description,
          category: category,
          targetDate: _clearTargetDate ? null : _targetDate,
          clearTargetDate: _clearTargetDate,
          status: _status,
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
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, bottomInset + 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.existing == null ? 'New learning goal' : 'Edit goal',
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 14),
              if (_error != null) ...[
                SkillBridgeBanner(message: _error!.message, isError: true),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _titleController,
                decoration: _inputDecoration('Goal title'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: _inputDecoration('Description'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _categoryController,
                decoration: _inputDecoration(
                  'Category (e.g. AI, Cloud, Mobile)',
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _saving ? null : _pickTargetDate,
                      icon: const Icon(Icons.calendar_today_outlined, size: 16),
                      label: Text(
                        _targetDate == null
                            ? 'Set target date (optional)'
                            : 'Target: ${_formatDate(_targetDate!)}',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: SkillBridgePalette.forest,
                        side: const BorderSide(
                          color: SkillBridgePalette.border,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  if (_targetDate != null) ...[
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: 'Clear target date',
                      onPressed: () {
                        setState(() {
                          _targetDate = null;
                          _clearTargetDate = true;
                        });
                      },
                      icon: const Icon(
                        Icons.clear,
                        color: SkillBridgePalette.sand,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: GoalStatus.values
                    .map(
                      (status) => ChoiceChip(
                        label: Text(_statusLabel(status)),
                        selected: _status == status,
                        selectedColor: SkillBridgePalette.softSage,
                        onSelected: (_) => setState(() => _status = status),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 18),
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
                        widget.existing == null
                            ? 'Create goal'
                            : 'Save changes',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
              ),
            ],
          ),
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

String _statusLabel(GoalStatus status) => switch (status) {
  GoalStatus.active => 'Active',
  GoalStatus.paused => 'Paused',
  GoalStatus.completed => 'Completed',
  GoalStatus.archived => 'Archived',
};

(Color, Color) _statusColors(GoalStatus status) => switch (status) {
  GoalStatus.active => (SkillBridgePalette.softSage, SkillBridgePalette.forest),
  GoalStatus.paused => (SkillBridgePalette.amberBg, SkillBridgePalette.amberFg),
  GoalStatus.completed => (const Color(0xFFDDE8E1), SkillBridgePalette.forest),
  GoalStatus.archived => (const Color(0xFFECEAE2), SkillBridgePalette.muted),
};

String _formatDate(DateTime date) {
  final local = date.toLocal();
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '${local.year}-$m-$d';
}
