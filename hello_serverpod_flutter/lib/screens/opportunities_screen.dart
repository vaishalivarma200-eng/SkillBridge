import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/safe_url.dart';
import '../repositories/opportunity_repository.dart';
import '../widgets/guest_sign_in_sheet.dart';
import '../widgets/skillbridge_ui.dart';

/// Opportunity Intelligence feed backed by `client.opportunity` for signed-in
/// users, or strictly read-only `client.publicExplore` in Guest Mode.
class OpportunitiesScreen extends StatefulWidget {
  final bool isGuest;

  const OpportunitiesScreen({super.key, this.isGuest = false});

  @override
  State<OpportunitiesScreen> createState() => _OpportunitiesScreenState();
}

class _OpportunitiesScreenState extends State<OpportunitiesScreen> {
  late final OpportunityRepository _repository;

  List<OpportunityItem> _items = const [];
  OpportunitySyncSummary? _syncStatus;
  OpportunityKind? _kindFilter;
  OpportunityStatus? _statusFilter;
  TechnologyDomain? _domainFilter;
  bool _upcomingOnly = false;
  bool _loading = true;
  bool _busy = false;
  bool _syncing = false;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _repository = OpportunityRepository(client: client);
    _load();
    if (!widget.isGuest) {
      _loadSyncStatus();
    }
  }

  Future<void> _loadSyncStatus() async {
    if (widget.isGuest) return;
    try {
      final status = await _repository.getSyncStatus();
      if (mounted) setState(() => _syncStatus = status);
    } catch (_) {}
  }

  Future<void> _syncLiveOpportunities() async {
    if (widget.isGuest) {
      await showGuestSignInSheet(
        context,
        featureName: 'personal opportunity syncing',
        reason:
            'Guests automatically browse current public opportunities. Sign in to save opportunities, check personal fit, and track deadlines.',
      );
      return;
    }
    if (_syncing || _busy) return;
    setState(() {
      _syncing = true;
      _error = null;
      _statusMessage = 'Syncing verified public opportunity sources…';
    });
    try {
      final summary = await _repository.syncPublicOpportunities();
      if (!mounted) return;
      setState(() {
        _syncStatus = summary;
        final failNote = summary.sourcesFailed > 0
            ? ' (${summary.sourcesFailed} source(s) unavailable)'
            : '';
        _statusMessage =
            'Synced ${summary.totalInserted} new opportunity(ies), skipped ${summary.totalSkippedDuplicates} duplicate(s)$failNote.';
      });
      await _load();
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = null;
          _error = e;
        });
      }
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final items = widget.isGuest
          ? await client.publicExplore.getPublicOpportunities(
              opportunityKind: _kindFilter,
              technologyDomain: _domainFilter,
              upcomingOnly: _upcomingOnly ? true : null,
            )
          : await _repository.getOpportunities(
              opportunityKind: _kindFilter,
              status: _statusFilter,
              technologyDomain: _domainFilter,
              upcomingOnly: _upcomingOnly ? true : null,
            );
      if (!mounted) return;
      setState(() {
        _items = items;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      final apiError = ApiError.from(e);
      if (!widget.isGuest && apiError.isUnauthorized) {
        await authState.signOutDevice();
        return;
      }
      setState(() {
        _error = apiError;
        _loading = false;
      });
    }
  }

  Future<void> _openForm({OpportunityItem? existing}) async {
    if (widget.isGuest) {
      await showGuestSignInSheet(
        context,
        featureName: 'saving opportunities',
      );
      return;
    }
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _OpportunityFormSheet(
        repository: _repository,
        existing: existing,
      ),
    );
    if (saved == true && mounted) {
      setState(
        () => _statusMessage = existing == null
            ? 'Opportunity saved.'
            : 'Opportunity updated.',
      );
      await _load();
    }
  }

  Future<void> _openDetail(OpportunityItem item) async {
    if (widget.isGuest) {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: SkillBridgePalette.linen,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (ctx) => ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(ctx).height * 0.88,
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.organization,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: SkillBridgePalette.sage,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.description,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.5,
                      color: SkillBridgePalette.ink,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    item.eligibilityCriteria.isEmpty
                        ? 'Eligibility: Not listed — please check the official source page.'
                        : 'Eligibility: ${item.eligibilityCriteria.join(', ')}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: SkillBridgePalette.muted,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => showSafeUrlDialog(
                          ctx,
                          title: item.sourceName,
                          rawUrl: item.sourceUrl,
                        ),
                        icon: const Icon(Icons.open_in_new, size: 17),
                        label: const Text('Open official page'),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          showGuestSignInSheet(
                            context,
                            featureName: 'personal fit checks & saving',
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SkillBridgePalette.forest,
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.auto_awesome, size: 16),
                        label: const Text('Check why this fits me'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      return;
    }
    final action = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SkillBridgePalette.linen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _OpportunityDetailSheet(
        item: item,
        repository: _repository,
        onUpdated: _load,
      ),
    );
    if (!mounted || action == null) return;
    if (action == 'edit') {
      await _openForm(existing: item);
    } else if (action == 'delete') {
      await _confirmDelete(item);
    } else if (action.startsWith('status:') && item.id != null) {
      final status = OpportunityStatus.fromJson(
        action.substring('status:'.length),
      );
      await _updateStatus(item.id!, status);
    }
  }

  Future<void> _updateStatus(int id, OpportunityStatus status) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await _repository.updateStatus(id, status);
      if (!mounted) return;
      setState(() => _statusMessage = 'Status updated to ${status.name}.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmDelete(OpportunityItem item) async {
    final id = item.id;
    if (id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: SkillBridgePalette.warmPaper,
        title: const Text(
          'Delete opportunity?',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: SkillBridgePalette.forest,
          ),
        ),
        content: Text(
          'Remove "${item.title}" from your opportunities list?',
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
      await _repository.deleteOpportunity(id);
      if (!mounted) return;
      setState(() => _statusMessage = 'Opportunity deleted.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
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
          'Opportunities for You',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
        actions: [
          IconButton(
            tooltip: 'Find New Opportunities',
            onPressed: (_syncing || _busy) ? null : _syncLiveOpportunities,
            icon: _syncing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : const Icon(Icons.sync),
          ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: widget.isGuest
          ? null
          : FloatingActionButton.extended(
              onPressed: _busy ? null : () => _openForm(),
              backgroundColor: SkillBridgePalette.forest,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: const Text(
                'Add opportunity',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
      body: Column(
        children: [
          if (widget.isGuest)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: SkillBridgeBanner(
                message:
                    'Guest Mode (read-only preview): Browse public opportunities now. Saving items or checking personal fit requires a free account.',
              ),
            ),
          if (_syncStatus != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _syncStatus!.lastSyncedAt == null
                      ? 'Public hackathons, internships, and events ready to check. Always confirm eligibility and deadlines on the organizer page.'
                      : 'Last checked ${_formatDateTime(_syncStatus!.lastSyncedAt!)} · '
                            '${_syncStatus!.sourcesSucceeded} source(s) checked'
                            '${_syncStatus!.sourcesFailed > 0 ? ', ${_syncStatus!.sourcesFailed} temporarily unavailable' : ''} '
                            '· Always confirm eligibility & deadlines on the official page.',
                  style: const TextStyle(
                    fontSize: 11.5,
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
          _buildFilterBar(),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : _error != null && _items.isEmpty
                ? SkillBridgeErrorView(message: _error!.message, onRetry: _load)
                : _items.isEmpty
                ? SkillBridgeEmptyState(
                    icon: Icons.public,
                    title: 'No opportunities yet',
                    description:
                        'Find real hackathons, conferences, open-source tasks, and early-career roles from trusted public sources — all with original links.',
                    actionLabel: 'Find New Opportunities',
                    onAction: _syncLiveOpportunities,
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
                                for (final item in _items)
                                  Builder(
                                    builder: (_) {
                                      final deadline = _deadlineBadge(
                                        item.applicationDeadline,
                                      );
                                      return InkWell(
                                        onTap: () => _openDetail(item),
                                        child: Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 16,
                                          ),
                                          decoration: const BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                color:
                                                    SkillBridgePalette.border,
                                              ),
                                            ),
                                          ),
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
                                                    '${item.opportunityKind.name.toUpperCase()}  ·  ${item.organization.toUpperCase()}',
                                                    style:
                                                        SkillBridgeType.eyebrow(
                                                          size: 9.8,
                                                          color:
                                                              SkillBridgePalette
                                                                  .sage,
                                                        ),
                                                  ),
                                                  SkillBridgePill(
                                                    label: item.status.name,
                                                    background:
                                                        SkillBridgePalette
                                                            .softSage,
                                                    foreground:
                                                        SkillBridgePalette
                                                            .forest,
                                                  ),
                                                  if (deadline != null)
                                                    SkillBridgePill(
                                                      label: deadline.$1,
                                                      background: deadline.$2,
                                                      foreground: deadline.$3,
                                                      icon:
                                                          Icons.event_outlined,
                                                    ),
                                                ],
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                item.title,
                                                style: SkillBridgeType.heading(
                                                  size: 20,
                                                  color:
                                                      SkillBridgePalette.forest,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Wrap(
                                                spacing: 10,
                                                runSpacing: 4,
                                                children: [
                                                  Text(
                                                    item
                                                        .verificationStatus
                                                        .name,
                                                    style: SkillBridgeType.body(
                                                      size: 12,
                                                      color: SkillBridgePalette
                                                          .amberFg,
                                                    ),
                                                  ),
                                                  if (item.locationMode != null)
                                                    Text(
                                                      '· ${item.locationMode!}',
                                                      style: SkillBridgeType.body(
                                                        size: 12,
                                                        color:
                                                            SkillBridgePalette
                                                                .sand,
                                                      ),
                                                    ),
                                                ],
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

  Widget _buildFilterBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          DropdownButton<OpportunityKind?>(
            value: _kindFilter,
            hint: const Text('All kinds', style: TextStyle(fontSize: 12)),
            items: [
              const DropdownMenuItem<OpportunityKind?>(
                value: null,
                child: Text('All kinds', style: TextStyle(fontSize: 12)),
              ),
              ...OpportunityKind.values.map(
                (k) => DropdownMenuItem(
                  value: k,
                  child: Text(k.name, style: const TextStyle(fontSize: 12)),
                ),
              ),
            ],
            onChanged: (v) {
              setState(() => _kindFilter = v);
              _load();
            },
          ),
          const SizedBox(width: 12),
          DropdownButton<OpportunityStatus?>(
            value: _statusFilter,
            hint: const Text('All statuses', style: TextStyle(fontSize: 12)),
            items: [
              const DropdownMenuItem<OpportunityStatus?>(
                value: null,
                child: Text('All statuses', style: TextStyle(fontSize: 12)),
              ),
              ...OpportunityStatus.values.map(
                (s) => DropdownMenuItem(
                  value: s,
                  child: Text(s.name, style: const TextStyle(fontSize: 12)),
                ),
              ),
            ],
            onChanged: (v) {
              setState(() => _statusFilter = v);
              _load();
            },
          ),
          const SizedBox(width: 12),
          DropdownButton<TechnologyDomain?>(
            value: _domainFilter,
            hint: const Text('All domains', style: TextStyle(fontSize: 12)),
            items: [
              const DropdownMenuItem<TechnologyDomain?>(
                value: null,
                child: Text('All domains', style: TextStyle(fontSize: 12)),
              ),
              ...TechnologyDomain.values.map(
                (d) => DropdownMenuItem(
                  value: d,
                  child: Text(d.name, style: const TextStyle(fontSize: 12)),
                ),
              ),
            ],
            onChanged: (v) {
              setState(() => _domainFilter = v);
              _load();
            },
          ),
          const SizedBox(width: 12),
          FilterChip(
            label: const Text('Upcoming', style: TextStyle(fontSize: 12)),
            selected: _upcomingOnly,
            selectedColor: SkillBridgePalette.softSage,
            backgroundColor: Colors.white,
            side: const BorderSide(color: SkillBridgePalette.border),
            onSelected: (v) {
              setState(() => _upcomingOnly = v);
              _load();
            },
          ),
        ],
      ),
    );
  }
}

class _OpportunityDetailSheet extends StatefulWidget {
  final OpportunityItem item;
  final OpportunityRepository repository;
  final Future<void> Function() onUpdated;

  const _OpportunityDetailSheet({
    required this.item,
    required this.repository,
    required this.onUpdated,
  });

  @override
  State<_OpportunityDetailSheet> createState() =>
      _OpportunityDetailSheetState();
}

class _OpportunityDetailSheetState extends State<_OpportunityDetailSheet> {
  late OpportunityItem _item;
  OpportunityAssessment? _assessment;
  bool _assessing = false;
  bool _explainingAi = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    _item = widget.item;
  }

  Future<void> _explainWithAi() async {
    final id = _item.id;
    if (id == null || _explainingAi) return;
    setState(() {
      _explainingAi = true;
      _error = null;
    });
    try {
      final updated = await widget.repository.explainWithAi(id);
      if (!mounted) return;
      setState(() => _item = updated);
      await widget.onUpdated();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _explainingAi = false);
    }
  }

  Future<void> _assess() async {
    final id = widget.item.id;
    if (id == null) return;
    setState(() {
      _assessing = true;
      _error = null;
    });
    try {
      final result = await widget.repository.assessAlignment(id);
      if (mounted) setState(() => _assessment = result);
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _assessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = _item;
    final assessment = _assessment;
    final isAiNote =
        item.applicationNotes?.startsWith('[Gemini AI explanation') ?? false;
    return SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        maxChildSize: 0.94,
        minChildSize: 0.45,
        builder: (context, controller) => SingleChildScrollView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: SkillBridgePalette.forest,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit',
                    onPressed: () => Navigator.of(context).pop('edit'),
                    icon: const Icon(Icons.edit_outlined),
                  ),
                  IconButton(
                    tooltip: 'Delete',
                    onPressed: () => Navigator.of(context).pop('delete'),
                    icon: const Icon(
                      Icons.delete_outline,
                      color: SkillBridgePalette.errorFg,
                    ),
                  ),
                ],
              ),
              Text(
                '${item.organization} · ${item.opportunityKind.name}',
                style: const TextStyle(
                  color: SkillBridgePalette.sand,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                item.description,
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.45,
                  color: SkillBridgePalette.ink,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Status',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: SkillBridgePalette.forest,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: OpportunityStatus.values
                    .map(
                      (s) => ChoiceChip(
                        label: Text(
                          s.name,
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        selected: item.status == s,
                        selectedColor: SkillBridgePalette.softSage,
                        backgroundColor: Colors.white,
                        side: const BorderSide(
                          color: SkillBridgePalette.border,
                        ),
                        labelStyle: TextStyle(
                          fontSize: 11.5,
                          fontWeight: item.status == s
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: SkillBridgePalette.forest,
                        ),
                        onSelected: (_) {
                          if (item.status != s) {
                            Navigator.of(context).pop('status:${s.name}');
                          }
                        },
                      ),
                    )
                    .toList(),
              ),
              if (item.eligibilityCriteria.isNotEmpty) ...[
                const SizedBox(height: 12),
                const Text(
                  'Eligibility criteria',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: SkillBridgePalette.forest,
                    fontSize: 13,
                  ),
                ),
                for (final c in item.eligibilityCriteria) Text('• $c'),
              ],
              if (item.requiredSkills.isNotEmpty) ...[
                const SizedBox(height: 12),
                const Text(
                  'Required skills',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: SkillBridgePalette.forest,
                    fontSize: 13,
                  ),
                ),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: item.requiredSkills
                      .map(
                        (s) => SkillBridgePill(
                          label: s,
                          background: Colors.white,
                          foreground: SkillBridgePalette.olive,
                        ),
                      )
                      .toList(),
                ),
              ],
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: () => showSafeUrlDialog(
                  context,
                  title: item.sourceName,
                  rawUrl: item.sourceUrl,
                ),
                icon: const Icon(Icons.open_in_new, size: 17),
                label: Text('Source: ${item.sourceName}'),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton.icon(
                    onPressed: _assessing ? null : _assess,
                    icon: const Icon(Icons.compare_arrows, size: 18),
                    label: Text(
                      _assessing ? 'Checking…' : 'Assess alignment',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SkillBridgePalette.forest,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _explainingAi ? null : _explainWithAi,
                    icon: _explainingAi
                        ? const SizedBox(
                            width: 15,
                            height: 15,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.auto_awesome, size: 17),
                    label: Text(
                      _explainingAi ? 'Explaining…' : 'Explain with Gemini AI',
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: SkillBridgePalette.forest,
                      side: const BorderSide(color: SkillBridgePalette.border),
                    ),
                  ),
                ],
              ),
              if (item.applicationNotes != null &&
                  item.applicationNotes!.trim().isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: SkillBridgePalette.warmPaper,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: SkillBridgePalette.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isAiNote ? 'Gemini AI Explanation' : 'Notes',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 12.5,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.applicationNotes!,
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.45,
                          color: SkillBridgePalette.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: 10),
                SkillBridgeBanner(message: _error!.message, isError: true),
              ],
              if (assessment != null) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: SkillBridgePalette.softSage,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        assessment.deadlineNote,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (assessment.alignmentReasons.isNotEmpty)
                        for (final r in assessment.alignmentReasons)
                          Text('✓ $r', style: const TextStyle(fontSize: 12.5)),
                      if (assessment.missingRequiredSkills.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Missing skills: ${assessment.missingRequiredSkills.join(', ')}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: SkillBridgePalette.errorFg,
                          ),
                        ),
                      ],
                      if (assessment.missingEligibilityChecks.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Needs confirmation: ${assessment.missingEligibilityChecks.join(', ')}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: SkillBridgePalette.amberFg,
                          ),
                        ),
                      ],
                      if (assessment.unmetEligibilityNotes.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Unmet: ${assessment.unmetEligibilityNotes.join(', ')}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: SkillBridgePalette.errorFg,
                          ),
                        ),
                      ],
                      const SizedBox(height: 6),
                      Text(
                        assessment.uncertaintyNote,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: SkillBridgePalette.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _OpportunityFormSheet extends StatefulWidget {
  final OpportunityRepository repository;
  final OpportunityItem? existing;

  const _OpportunityFormSheet({required this.repository, this.existing});

  @override
  State<_OpportunityFormSheet> createState() => _OpportunityFormSheetState();
}

class _OpportunityFormSheetState extends State<_OpportunityFormSheet> {
  final _title = TextEditingController();
  final _org = TextEditingController();
  final _desc = TextEditingController();
  final _source = TextEditingController();
  final _url = TextEditingController();
  final _eligibility = TextEditingController();
  final _skills = TextEditingController();

  OpportunityKind _kind = OpportunityKind.hackathon;
  TechnologyDomain _domain = TechnologyDomain.artificialIntelligence;
  DateTime? _deadline;
  bool _clearDeadline = false;
  bool _saving = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    if (item != null) {
      _title.text = item.title;
      _org.text = item.organization;
      _desc.text = item.description;
      _source.text = item.sourceName;
      _url.text = item.sourceUrl;
      _eligibility.text = item.eligibilityCriteria.join(', ');
      _skills.text = item.requiredSkills.join(', ');
      _kind = item.opportunityKind;
      _domain = item.technologyDomain;
      _deadline = item.applicationDeadline;
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _org.dispose();
    _desc.dispose();
    _source.dispose();
    _url.dispose();
    _eligibility.dispose();
    _skills.dispose();
    super.dispose();
  }

  List<String> _split(String raw) =>
      raw.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();

  Future<void> _pickDeadline() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline ?? now.add(const Duration(days: 14)),
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null && mounted) {
      setState(() {
        _deadline = picked.toUtc();
        _clearDeadline = false;
      });
    }
  }

  Future<void> _submit() async {
    if (_title.text.trim().isEmpty ||
        _org.text.trim().isEmpty ||
        _desc.text.trim().isEmpty ||
        _source.text.trim().isEmpty ||
        _url.text.trim().isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message:
              'Title, organization, description, source name, and source URL are required.',
        );
      });
      return;
    }
    if (parseSafeWebUrl(_url.text) == null) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message: 'Please enter a valid http:// or https:// URL.',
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
        await widget.repository.createOpportunity(
          title: _title.text,
          organization: _org.text,
          description: _desc.text,
          opportunityKind: _kind,
          technologyDomain: _domain,
          sourceName: _source.text,
          sourceUrl: _url.text,
          applicationDeadline: _deadline,
          eligibilityCriteria: _split(_eligibility.text),
          requiredSkills: _split(_skills.text),
        );
      } else {
        await widget.repository.updateOpportunity(
          id: existing.id!,
          title: _title.text,
          organization: _org.text,
          description: _desc.text,
          opportunityKind: _kind,
          technologyDomain: _domain,
          sourceName: _source.text,
          sourceUrl: _url.text,
          applicationDeadline: _clearDeadline ? null : _deadline,
          clearApplicationDeadline: _clearDeadline,
          eligibilityCriteria: _split(_eligibility.text),
          requiredSkills: _split(_skills.text),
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
              widget.existing == null ? 'Add opportunity' : 'Edit opportunity',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 10),
            if (_error != null) ...[
              SkillBridgeBanner(message: _error!.message, isError: true),
              const SizedBox(height: 10),
            ],
            TextField(controller: _title, decoration: _input('Title')),
            const SizedBox(height: 8),
            TextField(controller: _org, decoration: _input('Organization')),
            const SizedBox(height: 8),
            TextField(
              controller: _desc,
              maxLines: 2,
              decoration: _input('Description'),
            ),
            const SizedBox(height: 8),
            TextField(controller: _source, decoration: _input('Source name')),
            const SizedBox(height: 8),
            TextField(
              controller: _url,
              keyboardType: TextInputType.url,
              decoration: _input('Source URL (https://...)'),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<OpportunityKind>(
              initialValue: _kind,
              decoration: _input('Kind'),
              items: OpportunityKind.values
                  .map((k) => DropdownMenuItem(value: k, child: Text(k.name)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _kind = v);
              },
            ),
            const SizedBox(height: 8),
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
            const SizedBox(height: 8),
            TextField(
              controller: _eligibility,
              decoration: _input('Eligibility criteria (comma-separated)'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _skills,
              decoration: _input('Required skills (comma-separated)'),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDeadline,
                    icon: const Icon(Icons.event_outlined, size: 16),
                    label: Text(
                      _deadline == null
                          ? 'Application deadline (optional)'
                          : 'Deadline: ${_formatDate(_deadline!)}',
                    ),
                  ),
                ),
                if (_deadline != null)
                  IconButton(
                    tooltip: 'Clear deadline',
                    onPressed: () => setState(() {
                      _deadline = null;
                      _clearDeadline = true;
                    }),
                    icon: const Icon(Icons.clear),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Save opportunity'),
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

(String, Color, Color)? _deadlineBadge(DateTime? deadline) {
  if (deadline == null) return null;
  final days = deadline.toUtc().difference(DateTime.now().toUtc()).inDays;
  if (days < 0) {
    return (
      'Past deadline',
      SkillBridgePalette.errorBg,
      SkillBridgePalette.errorFg,
    );
  }
  if (days <= 7) {
    return (
      'Due in ${days}d',
      SkillBridgePalette.amberBg,
      SkillBridgePalette.amberFg,
    );
  }
  return (
    'Due ${_formatDate(deadline)}',
    SkillBridgePalette.warmPaper,
    SkillBridgePalette.muted,
  );
}

String _formatDate(DateTime date) {
  final utc = date.toUtc();
  final m = utc.month.toString().padLeft(2, '0');
  final d = utc.day.toString().padLeft(2, '0');
  return '${utc.year}-$m-$d';
}

String _formatDateTime(DateTime date) {
  final local = date.toLocal();
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  return '${_formatDate(date)} $hh:$mm';
}
