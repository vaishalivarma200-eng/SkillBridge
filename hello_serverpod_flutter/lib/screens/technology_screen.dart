import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/article_text.dart';
import '../core/safe_url.dart';
import '../navigation/skillbridge_nav.dart';
import '../repositories/technology_repository.dart';
import '../widgets/guest_sign_in_sheet.dart';
import '../widgets/skillbridge_ui.dart';

/// Technology Intelligence feed connected directly to `client.technologyUpdate`
/// for signed-in users, or strictly read-only `client.publicExplore` in Guest Mode.
class TechnologyScreen extends StatefulWidget {
  final bool isGuest;

  const TechnologyScreen({super.key, this.isGuest = false});

  @override
  State<TechnologyScreen> createState() => _TechnologyScreenState();
}

class _TechnologyScreenState extends State<TechnologyScreen> {
  late final TechnologyRepository _repository;
  final _searchController = TextEditingController();

  List<TechnologyUpdate> _updates = const [];
  FeedSyncSummary? _syncStatus;
  TechnologyDomain? _domainFilter;
  bool _loading = true;
  bool _busy = false;
  bool _syncing = false;
  ApiError? _error;
  String? _successMessage;

  @override
  void initState() {
    super.initState();
    _repository = TechnologyRepository(client: client);
    _loadUpdates();
    if (!widget.isGuest) {
      _loadSyncStatus();
    }
  }

  Future<void> _loadSyncStatus() async {
    if (widget.isGuest) return;
    try {
      final status = await _repository.getFeedSyncStatus();
      if (mounted) setState(() => _syncStatus = status);
    } catch (_) {}
  }

  Future<void> _syncLiveFeeds() async {
    if (widget.isGuest) {
      await showGuestSignInSheet(
        context,
        featureName: 'personal feed syncing',
        reason:
            'Guests automatically view current public tech updates. Sign in to save updates privately and get AI summaries.',
      );
      return;
    }
    if (_syncing || _busy) return;
    setState(() {
      _syncing = true;
      _error = null;
      _successMessage = 'Checking official tech sources for new trends…';
    });
    try {
      final summary = await _repository.syncPublicFeeds();
      if (!mounted) return;
      setState(() {
        _syncStatus = summary;
        final failNote = summary.sourcesFailed > 0
            ? ' (${summary.sourcesFailed} source(s) unavailable right now)'
            : '';
        _successMessage = summary.totalInserted > 0
            ? 'Found ${summary.totalInserted} new trend(s) from ${summary.sourcesSucceeded} source(s)$failNote.'
            : 'You are up to date — no new trends since the last check$failNote.';
      });
      await _loadUpdates();
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _successMessage = null;
          _error = e;
        });
      }
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadUpdates() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final items = widget.isGuest
          ? await client.publicExplore.getPublicTechUpdates(
              technologyDomain: _domainFilter,
              searchQuery: _searchController.text.trim().isEmpty
                  ? null
                  : _searchController.text.trim(),
            )
          : await _repository.getUpdates(
              domain: _domainFilter,
              searchQuery: _searchController.text,
            );
      if (!mounted) return;
      setState(() {
        _updates = items;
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

  Future<void> _openForm({TechnologyUpdate? existing}) async {
    if (widget.isGuest) {
      await showGuestSignInSheet(
        context,
        featureName: 'saving tech updates',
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
      builder: (_) => _TechnologyUpdateFormSheet(
        repository: _repository,
        existing: existing,
      ),
    );
    if (saved == true && mounted) {
      setState(() {
        _successMessage = existing == null
            ? 'Technology update added.'
            : 'Technology update updated.';
      });
      await _loadUpdates();
    }
  }

  Future<void> _openDetails(TechnologyUpdate update) async {
    if (widget.isGuest) {
      final intel = buildArticleIntelligence(
        title: update.title,
        summary: update.summary,
        content: update.content,
        sourceName: update.sourceName,
        domainLabel: _domainLabel(update.technologyDomain),
        tags: update.tags,
        relevanceDescription: update.relevanceDescription,
      );
      final articleText = resolveArticleDisplayText(
        summary: update.summary,
        content: update.content,
      );
      final covStyle = _coverageStyle(intel.coverageLevel);

      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: SkillBridgePalette.linen,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (ctx) => SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(ctx).height * 0.88,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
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
                    update.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: SkillBridgePalette.forest,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      SkillBridgePill(
                        label: update.sourceName,
                        background: SkillBridgePalette.softSage,
                        foreground: SkillBridgePalette.forest,
                        icon: Icons.link,
                      ),
                      SkillBridgePill(
                        label: covStyle.$1,
                        background: covStyle.$2,
                        foreground: covStyle.$3,
                        icon: covStyle.$4,
                      ),
                      if (update.publishedAt != null)
                        SkillBridgePill(
                          label:
                              'Published ${_formatDate(update.publishedAt!)}',
                          background: Colors.white,
                          foreground: SkillBridgePalette.muted,
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    articleText.primary,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.5,
                      color: SkillBridgePalette.ink,
                    ),
                  ),
                  if (articleText.secondary != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      articleText.secondary!,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.48,
                        color: SkillBridgePalette.muted,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  _ArticleIntelligencePanel(intel: intel),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => showSafeUrlDialog(
                          ctx,
                          title: update.sourceName,
                          rawUrl: update.sourceUrl,
                        ),
                        icon: const Icon(Icons.open_in_new, size: 17),
                        label: Text('Read on ${update.sourceName}'),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          showGuestSignInSheet(
                            context,
                            featureName: 'AI article analysis & saving updates',
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SkillBridgePalette.forest,
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.auto_awesome, size: 16),
                        label: const Text('Fetch Full & Explain with AI'),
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
      builder: (_) => _TechnologyUpdateDetailSheet(
        update: update,
        repository: _repository,
        onUpdated: () => _loadUpdates(),
      ),
    );
    if (!mounted || action == null) return;
    if (action == 'edit') {
      await _openForm(existing: update);
    } else if (action == 'delete') {
      await _confirmDelete(update);
    }
  }

  Future<void> _confirmDelete(TechnologyUpdate update) async {
    final id = update.id;
    if (id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: SkillBridgePalette.warmPaper,
        title: const Text(
          'Delete technology update?',
          style: TextStyle(
            color: SkillBridgePalette.forest,
            fontWeight: FontWeight.w800,
          ),
        ),
        content: Text(
          'Remove "${update.title}" from your intelligence feed?',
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
      await _repository.deleteUpdate(id);
      if (!mounted) return;
      setState(() => _successMessage = 'Technology update deleted.');
      await _loadUpdates();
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
          'Latest Tech Updates',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
        actions: [
          IconButton(
            tooltip: 'Check for New Trends',
            onPressed: (_syncing || _busy) ? null : _syncLiveFeeds,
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
            tooltip: 'Reload list',
            onPressed: _loading
                ? null
                : () {
                    _loadUpdates();
                    _loadSyncStatus();
                  },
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
                'Add update',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
            child: TextField(
              controller: _searchController,
              onSubmitted: (_) => _loadUpdates(),
              decoration: InputDecoration(
                hintText: 'Search title, summary, or tags',
                prefixIcon: const Icon(
                  Icons.search,
                  color: SkillBridgePalette.sage,
                  size: 20,
                ),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          _loadUpdates();
                        },
                      ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: SkillBridgePalette.border,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: SkillBridgePalette.border,
                  ),
                ),
              ),
            ),
          ),
          if (widget.isGuest)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: SkillBridgePalette.softSage,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.visibility_outlined,
                      size: 15,
                      color: SkillBridgePalette.forest,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Guest preview · Public tech feeds (sign in for AI article analysis & saving).',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                      ),
                      onPressed: () => authState.exitGuestMode(),
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: SkillBridgePalette.forest,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (_syncStatus != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: _buildFreshnessBar(_syncStatus!),
            ),
          if (_successMessage != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: SkillBridgeBanner(
                message: _successMessage!,
                onDismiss: () => setState(() => _successMessage = null),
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
          _buildDomainChips(),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: SkillBridgePalette.forest,
                    ),
                  )
                : _error != null && _updates.isEmpty
                ? SkillBridgeErrorView(
                    message: _error!.message,
                    onRetry: _loadUpdates,
                  )
                : _updates.isEmpty
                ? SkillBridgeEmptyState(
                    icon: Icons.trending_up_rounded,
                    title: _domainFilter == null
                        ? 'No tech trends yet'
                        : 'No ${_domainLabel(_domainFilter!)} trends yet',
                    description:
                        'This space shows real news, research, and updates from official tech sources so you can spot what is worth learning. Tap Check for New Trends to load the latest articles.',
                    actionLabel: 'Check for New Trends',
                    onAction: _syncLiveFeeds,
                  )
                : RefreshIndicator(
                    color: SkillBridgePalette.forest,
                    onRefresh: _loadUpdates,
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 96),
                      itemCount: _updates.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = _updates[index];
                        return _TechnologyUpdateCard(
                          update: item,
                          onTap: () => _openDetails(item),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFreshnessBar(FeedSyncSummary status) {
    final last = status.lastSyncedAt;
    final isStale =
        last != null &&
        DateTime.now().toUtc().difference(last.toUtc()).inHours >= 6;
    final hasSourceCounts =
        status.sourcesSucceeded > 0 || status.sourcesFailed > 0;
    final detailSuffix = hasSourceCounts
        ? ' · ${status.sourcesSucceeded} sources OK'
              '${status.sourcesFailed > 0 ? ', ${status.sourcesFailed} unavailable' : ''}'
        : status.totalFetched > 0
        ? ' · ${status.totalFetched} articles checked'
        : '';
    final message = last == null
        ? 'Not checked yet — tap Check for New Trends to fetch real articles.'
        : isStale
        ? 'Last checked ${_formatDateTime(last)} (may be outdated)$detailSuffix'
        : 'Last checked ${_formatDateTime(last)}$detailSuffix';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: (last == null || isStale)
            ? SkillBridgePalette.amberBg
            : SkillBridgePalette.softSage,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            (last == null || isStale)
                ? Icons.schedule
                : Icons.check_circle_outline,
            size: 15,
            color: (last == null || isStale)
                ? SkillBridgePalette.amberFg
                : SkillBridgePalette.forest,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: (last == null || isStale)
                    ? SkillBridgePalette.amberFg
                    : SkillBridgePalette.forest,
              ),
            ),
          ),
          TextButton(
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 6),
            ),
            onPressed: (_syncing || _busy) ? null : _syncLiveFeeds,
            child: const Text(
              'Check now',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: SkillBridgePalette.forest,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDomainChips() {
    final domains = <TechnologyDomain?>[null, ...TechnologyDomain.values];
    return SizedBox(
      height: 46,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        scrollDirection: Axis.horizontal,
        itemCount: domains.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final value = domains[index];
          final selected = _domainFilter == value;
          return ChoiceChip(
            label: Text(value == null ? 'All domains' : _domainLabel(value)),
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
              setState(() => _domainFilter = value);
              _loadUpdates();
            },
          );
        },
      ),
    );
  }
}

class _TechnologyUpdateCard extends StatelessWidget {
  final TechnologyUpdate update;
  final VoidCallback onTap;

  const _TechnologyUpdateCard({required this.update, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final evidence = _evidenceStyle(update.evidenceStatus);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: SkillBridgePalette.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      update.title,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: SkillBridgePalette.ink,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SkillBridgePill(
                    label: evidence.$1,
                    background: evidence.$2,
                    foreground: evidence.$3,
                    icon: evidence.$4,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                update.summary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  color: SkillBridgePalette.muted,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  SkillBridgePill(
                    label: _domainLabel(update.technologyDomain),
                    background: SkillBridgePalette.warmPaper,
                    foreground: SkillBridgePalette.olive,
                  ),
                  SkillBridgePill(
                    label: update.sourceName,
                    background: SkillBridgePalette.warmPaper,
                    foreground: SkillBridgePalette.sand,
                    icon: Icons.link,
                  ),
                  SkillBridgePill(
                    label: update.publishedAt != null
                        ? 'Published ${_formatDate(update.publishedAt!)}'
                        : 'Found ${_formatDate(update.discoveredAt)}',
                    background: SkillBridgePalette.warmPaper,
                    foreground: SkillBridgePalette.muted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TechnologyUpdateDetailSheet extends StatefulWidget {
  final TechnologyUpdate update;
  final TechnologyRepository repository;
  final Future<void> Function() onUpdated;

  const _TechnologyUpdateDetailSheet({
    required this.update,
    required this.repository,
    required this.onUpdated,
  });

  @override
  State<_TechnologyUpdateDetailSheet> createState() =>
      _TechnologyUpdateDetailSheetState();
}

class _TechnologyUpdateDetailSheetState
    extends State<_TechnologyUpdateDetailSheet> {
  late TechnologyUpdate _update;
  bool _summarizing = false;
  ApiError? _aiError;

  @override
  void initState() {
    super.initState();
    _update = widget.update;
  }

  Future<void> _summarize() async {
    final id = _update.id;
    if (id == null || _summarizing) return;
    setState(() {
      _summarizing = true;
      _aiError = null;
    });
    try {
      final updated = await widget.repository.summarizeWithAi(id);
      if (!mounted) return;
      setState(() => _update = updated);
      await widget.onUpdated();
    } on ApiError catch (e) {
      if (mounted) setState(() => _aiError = e);
    } finally {
      if (mounted) setState(() => _summarizing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final update = _update;
    final evidence = _evidenceStyle(update.evidenceStatus);
    final intel = buildArticleIntelligence(
      title: update.title,
      summary: update.summary,
      content: update.content,
      sourceName: update.sourceName,
      domainLabel: _domainLabel(update.technologyDomain),
      tags: update.tags,
      relevanceDescription: update.relevanceDescription,
    );
    final covStyle = _coverageStyle(intel.coverageLevel);
    return SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        maxChildSize: 0.92,
        minChildSize: 0.45,
        builder: (context, controller) => SingleChildScrollView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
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
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      update.title,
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
                    icon: const Icon(
                      Icons.edit_outlined,
                      color: SkillBridgePalette.sage,
                    ),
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
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  SkillBridgePill(
                    label: evidence.$1,
                    background: evidence.$2,
                    foreground: evidence.$3,
                    icon: evidence.$4,
                  ),
                  SkillBridgePill(
                    label: covStyle.$1,
                    background: covStyle.$2,
                    foreground: covStyle.$3,
                    icon: covStyle.$4,
                  ),
                  SkillBridgePill(
                    label: _domainLabel(update.technologyDomain),
                    background: Colors.white,
                    foreground: SkillBridgePalette.olive,
                  ),
                  if (update.publishedAt != null)
                    SkillBridgePill(
                      label: 'Published ${_formatDate(update.publishedAt!)}',
                      background: Colors.white,
                      foreground: SkillBridgePalette.muted,
                    ),
                ],
              ),
              const SizedBox(height: 14),
              const Text(
                'What happened?',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 12.5,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 4),
              ...(() {
                final articleText = resolveArticleDisplayText(
                  summary: update.summary,
                  content: update.content,
                );
                return <Widget>[
                  Text(
                    articleText.primary,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13.5,
                      color: SkillBridgePalette.ink,
                      height: 1.48,
                    ),
                  ),
                  if (articleText.secondary != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      articleText.secondary!,
                      style: const TextStyle(
                        fontSize: 13.2,
                        height: 1.5,
                        color: SkillBridgePalette.muted,
                      ),
                    ),
                  ],
                ];
              })(),
              const SizedBox(height: 14),
              _ArticleIntelligencePanel(intel: intel),
              if (_aiError != null) ...[
                const SizedBox(height: 12),
                SkillBridgeBanner(message: _aiError!.message, isError: true),
              ],
              if (update.tags.isNotEmpty) ...[
                const SizedBox(height: 14),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: update.tags
                      .map(
                        (tag) => SkillBridgePill(
                          label: '#$tag',
                          background: Colors.white,
                          foreground: SkillBridgePalette.olive,
                        ),
                      )
                      .toList(),
                ),
              ],
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  ElevatedButton.icon(
                    onPressed: _summarizing ? null : _summarize,
                    icon: _summarizing
                        ? const SizedBox(
                            width: 15,
                            height: 15,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.auto_awesome, size: 17),
                    label: Text(
                      _summarizing
                          ? 'Fetching & Explaining…'
                          : (intel.isAiGenerated
                                ? 'Refresh AI Analysis'
                                : (intel.coverageLevel ==
                                          ArticleCoverageLevel.fullExtract
                                      ? 'Explain Simply with AI'
                                      : 'Fetch Full Article & Explain')),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SkillBridgePalette.forest,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => showSafeUrlDialog(
                      context,
                      title: update.sourceName,
                      rawUrl: update.sourceUrl,
                    ),
                    icon: const Icon(Icons.open_in_new, size: 17),
                    label: Text('Read on ${update.sourceName}'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: SkillBridgePalette.forest,
                      side: const BorderSide(color: SkillBridgePalette.border),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      navigateToSkillBridgeSection(
                        context,
                        SkillBridgeSection.learningRoadmaps,
                      );
                    },
                    icon: const Icon(Icons.school_outlined, size: 17),
                    label: const Text('Try learning this next'),
                    style: TextButton.styleFrom(
                      foregroundColor: SkillBridgePalette.sage,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ArticleIntelligencePanel extends StatelessWidget {
  final ArticleIntelligenceBreakdown intel;

  const _ArticleIntelligencePanel({required this.intel});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: SkillBridgePalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (intel.aiSummary != null) ...[
            SkillBridgePill(
              label: 'AI Analysis from Retrieved Text',
              background: SkillBridgePalette.softSage,
              foreground: SkillBridgePalette.forest,
              icon: Icons.auto_awesome,
            ),
            const SizedBox(height: 8),
            Text(
              intel.aiSummary!,
              style: const TextStyle(
                fontSize: 13,
                height: 1.48,
                color: SkillBridgePalette.ink,
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (intel.whyItMatters != null) ...[
            const Text(
              'Why does it matter?',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 12,
                color: SkillBridgePalette.forest,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              intel.whyItMatters!,
              style: const TextStyle(
                fontSize: 12.6,
                height: 1.45,
                color: SkillBridgePalette.ink,
              ),
            ),
            const SizedBox(height: 10),
          ],
          const Text(
            'Who should care?',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 12,
              color: SkillBridgePalette.forest,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            intel.whoShouldCare,
            style: const TextStyle(
              fontSize: 12.4,
              height: 1.42,
              color: SkillBridgePalette.muted,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'What can I learn from it?',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 12,
              color: SkillBridgePalette.forest,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            intel.whatToLearn,
            style: const TextStyle(
              fontSize: 12.4,
              height: 1.42,
              color: SkillBridgePalette.muted,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: SkillBridgePalette.warmPaper,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              intel.coverageNote,
              style: const TextStyle(
                fontSize: 11.4,
                height: 1.38,
                color: SkillBridgePalette.muted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TechnologyUpdateFormSheet extends StatefulWidget {
  final TechnologyRepository repository;
  final TechnologyUpdate? existing;

  const _TechnologyUpdateFormSheet({required this.repository, this.existing});

  @override
  State<_TechnologyUpdateFormSheet> createState() =>
      _TechnologyUpdateFormSheetState();
}

class _TechnologyUpdateFormSheetState
    extends State<_TechnologyUpdateFormSheet> {
  final _titleController = TextEditingController();
  final _summaryController = TextEditingController();
  final _contentController = TextEditingController();
  final _sourceNameController = TextEditingController();
  final _sourceUrlController = TextEditingController();
  final _tagsController = TextEditingController();
  final _relevanceController = TextEditingController();

  TechnologyDomain _domain = TechnologyDomain.artificialIntelligence;
  EvidenceStatus _evidenceStatus = EvidenceStatus.sourceProvided;
  DateTime? _publishedAt;
  bool _clearPublishedAt = false;
  bool _saving = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    if (item != null) {
      _titleController.text = item.title;
      _summaryController.text = item.summary;
      _contentController.text = item.content;
      _sourceNameController.text = item.sourceName;
      _sourceUrlController.text = item.sourceUrl;
      _tagsController.text = item.tags.join(', ');
      _relevanceController.text = item.relevanceDescription ?? '';
      _domain = item.technologyDomain;
      _publishedAt = item.publishedAt;
      _evidenceStatus = item.evidenceStatus == EvidenceStatus.verified
          ? EvidenceStatus.sourceProvided
          : item.evidenceStatus;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _summaryController.dispose();
    _contentController.dispose();
    _sourceNameController.dispose();
    _sourceUrlController.dispose();
    _tagsController.dispose();
    _relevanceController.dispose();
    super.dispose();
  }

  Future<void> _pickPublishedDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _publishedAt ?? now,
      firstDate: DateTime(now.year - 10),
      lastDate: now.add(const Duration(days: 1)),
    );
    if (picked != null && mounted) {
      setState(() {
        _publishedAt = picked.toUtc();
        _clearPublishedAt = false;
      });
    }
  }

  Future<void> _submit() async {
    final title = _titleController.text.trim();
    final summary = _summaryController.text.trim();
    final content = _contentController.text.trim();
    final sourceName = _sourceNameController.text.trim();
    final sourceUrl = _sourceUrlController.text.trim();

    if (title.isEmpty ||
        summary.isEmpty ||
        content.isEmpty ||
        sourceName.isEmpty ||
        sourceUrl.isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          message:
              'Title, summary, content, source name, and source URL are required.',
        );
      });
      return;
    }
    if (parseSafeWebUrl(sourceUrl) == null) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          field: 'sourceUrl',
          message: 'Please provide a valid http:// or https:// source URL.',
        );
      });
      return;
    }

    final tags = _tagsController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final existing = widget.existing;
      if (existing == null) {
        await widget.repository.createUpdate(
          title: title,
          summary: summary,
          content: content,
          sourceName: sourceName,
          sourceUrl: sourceUrl,
          publishedAt: _publishedAt,
          technologyDomain: _domain,
          tags: tags,
          relevanceDescription: _relevanceController.text,
          evidenceStatus: _evidenceStatus,
        );
      } else {
        await widget.repository.updateUpdate(
          id: existing.id!,
          title: title,
          summary: summary,
          content: content,
          sourceName: sourceName,
          sourceUrl: sourceUrl,
          publishedAt: _clearPublishedAt ? null : _publishedAt,
          clearPublishedAt: _clearPublishedAt,
          technologyDomain: _domain,
          tags: tags,
          relevanceDescription: _relevanceController.text,
          evidenceStatus: _evidenceStatus,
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
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.9,
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 12, 20, bottomInset + 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: SkillBridgePalette.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text(
                  widget.existing == null
                      ? 'Add technology update'
                      : 'Edit technology update',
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
                TextField(
                  controller: _titleController,
                  decoration: _input('Title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _summaryController,
                  maxLines: 2,
                  decoration: _input('Summary'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _contentController,
                  maxLines: 3,
                  decoration: _input('Detailed notes / content'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _sourceNameController,
                  decoration: _input('Source name (e.g. Official docs, arXiv)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _sourceUrlController,
                  keyboardType: TextInputType.url,
                  decoration: _input('Source URL (https://...)'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<TechnologyDomain>(
                  initialValue: _domain,
                  decoration: _input('Technology domain'),
                  items: TechnologyDomain.values
                      .map(
                        (d) => DropdownMenuItem(
                          value: d,
                          child: Text(_domainLabel(d)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _domain = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _tagsController,
                  decoration: _input('Tags (comma-separated, optional)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _relevanceController,
                  maxLines: 2,
                  decoration: _input('Relevance description (optional)'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _pickPublishedDate,
                        icon: const Icon(
                          Icons.calendar_today_outlined,
                          size: 16,
                        ),
                        label: Text(
                          _publishedAt == null
                              ? 'Published date (optional)'
                              : 'Published: ${_formatDate(_publishedAt!)}',
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: SkillBridgePalette.forest,
                          side: const BorderSide(
                            color: SkillBridgePalette.border,
                          ),
                        ),
                      ),
                    ),
                    if (_publishedAt != null)
                      IconButton(
                        tooltip: 'Clear published date',
                        onPressed: () {
                          setState(() {
                            _publishedAt = null;
                            _clearPublishedAt = true;
                          });
                        },
                        icon: const Icon(
                          Icons.clear,
                          color: SkillBridgePalette.sand,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Evidence status (verified is server-assigned only)',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: SkillBridgePalette.forest,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children:
                      const [
                            EvidenceStatus.sourceProvided,
                            EvidenceStatus.unverified,
                          ]
                          .map(
                            (s) => ChoiceChip(
                              label: Text(_evidenceStyle(s).$1),
                              selected: _evidenceStatus == s,
                              selectedColor: SkillBridgePalette.softSage,
                              onSelected: (_) =>
                                  setState(() => _evidenceStatus = s),
                            ),
                          )
                          .toList(),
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
                          widget.existing == null
                              ? 'Save update'
                              : 'Save changes',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                ),
              ],
            ),
          ),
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

String _domainLabel(TechnologyDomain domain) => switch (domain) {
  TechnologyDomain.artificialIntelligence => 'AI',
  TechnologyDomain.softwareDevelopment => 'Software Development',
  TechnologyDomain.cybersecurity => 'Cybersecurity',
  TechnologyDomain.cloudComputing => 'Cloud Computing',
  TechnologyDomain.dataScience => 'Data Science',
  TechnologyDomain.robotics => 'Robotics',
  TechnologyDomain.emergingTechnology => 'Emerging Technology',
  TechnologyDomain.other => 'Other',
};

(String, Color, Color, IconData) _coverageStyle(ArticleCoverageLevel level) =>
    switch (level) {
      ArticleCoverageLevel.fullExtract => (
        'Full article extract',
        SkillBridgePalette.softSage,
        SkillBridgePalette.forest,
        Icons.article_outlined,
      ),
      ArticleCoverageLevel.shortExcerpt => (
        'RSS excerpt only',
        SkillBridgePalette.amberBg,
        SkillBridgePalette.amberFg,
        Icons.short_text_rounded,
      ),
      ArticleCoverageLevel.headlineOnly => (
        'Headline & link only',
        SkillBridgePalette.amberBg,
        SkillBridgePalette.amberFg,
        Icons.title_rounded,
      ),
    };

(String, Color, Color, IconData) _evidenceStyle(EvidenceStatus status) =>
    switch (status) {
      EvidenceStatus.unverified => (
        'Unverified',
        SkillBridgePalette.amberBg,
        SkillBridgePalette.amberFg,
        Icons.help_outline,
      ),
      EvidenceStatus.sourceProvided => (
        'Source provided',
        SkillBridgePalette.softSage,
        SkillBridgePalette.sage,
        Icons.link,
      ),
      EvidenceStatus.verified => (
        'Verified',
        const Color(0xFFDDE8E1),
        SkillBridgePalette.forest,
        Icons.verified_outlined,
      ),
    };

String _formatDate(DateTime date) {
  final local = date.toLocal();
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '${local.year}-$m-$d';
}

String _formatDateTime(DateTime date) {
  final local = date.toLocal();
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  return '${_formatDate(date)} $hh:$mm';
}
