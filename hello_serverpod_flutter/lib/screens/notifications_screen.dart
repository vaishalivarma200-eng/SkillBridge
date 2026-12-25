import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/notification_stream_manager.dart';
import '../repositories/notification_repository.dart';
import '../widgets/skillbridge_ui.dart';

/// Notifications inbox, digests, schedule settings, and read-only delivery
/// attempt diagnostics backed by `client.notification`.
///
/// Uses Serverpod's authenticated in-app delivery stream only (no FCM/SMS/email).
class NotificationsScreen extends StatefulWidget {
  final NotificationStreamManager? streamManager;

  const NotificationsScreen({super.key, this.streamManager});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final NotificationRepository _repository;

  List<NotificationItem> _notifications = const [];
  List<NotificationDigest> _digests = const [];
  NotificationScheduleSettings? _settings;

  bool _quietHoursEnabled = false;
  int _quietStart = 22;
  int _quietEnd = 7;
  int _offsetMinutes = 0;
  DigestCadence _cadence = DigestCadence.daily;
  int _digestHour = 8;

  bool _loading = true;
  bool _saving = false;
  bool _refreshingNotifications = false;
  bool _generatingDigest = false;
  DateTime? _lastRefreshedAt;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _repository = NotificationRepository(client: client);
    widget.streamManager?.addListener(_onRealtimeUpdate);
    _load();
  }

  @override
  void dispose() {
    widget.streamManager?.removeListener(_onRealtimeUpdate);
    super.dispose();
  }

  void _onRealtimeUpdate() {
    final latest = widget.streamManager?.latestItem;
    if (latest == null || !mounted) return;
    final exists = _notifications.any((n) => n.id == latest.id);
    if (!exists) {
      setState(() {
        _notifications = [latest, ..._notifications];
      });
    }
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        _repository.getNotifications(),
        _repository.getDigests(),
        _repository.getScheduleSettings(),
      ]);
      if (!mounted) return;
      final items = results[0] as List<NotificationItem>;
      final digests = results[1] as List<NotificationDigest>;
      final settings = results[2] as NotificationScheduleSettings;
      final unread = items.where((i) => !i.isRead).length;
      widget.streamManager?.setUnreadCount(unread);

      setState(() {
        _notifications = items;
        _digests = digests;
        _settings = settings;
        _quietHoursEnabled = settings.quietHoursEnabled;
        _quietStart = settings.quietHoursStartHour;
        _quietEnd = settings.quietHoursEndHour;
        _offsetMinutes = settings.timezoneOffsetMinutes;
        _cadence = settings.digestCadence;
        _digestHour = settings.dailyDigestHourLocal;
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

  Future<void> _refreshNotifications() async {
    if (_refreshingNotifications || _saving || _loading) return;
    setState(() {
      _refreshingNotifications = true;
      _error = null;
      _statusMessage = null;
    });
    try {
      final items = await _repository.refreshMyNotifications();
      if (!mounted) return;
      final unread = items.where((i) => !i.isRead).length;
      widget.streamManager?.setUnreadCount(unread);
      setState(() {
        _notifications = items;
        _lastRefreshedAt = DateTime.now();
        _statusMessage = items.isEmpty
            ? 'Checked for updates — all caught up.'
            : 'Notifications refreshed ($unread unread).';
      });
    } on ApiError catch (e) {
      if (!mounted) return;
      if (e.isUnauthorized) {
        await authState.signOutDevice();
        return;
      }
      setState(() => _error = e);
    } finally {
      if (mounted) {
        setState(() => _refreshingNotifications = false);
      }
    }
  }

  Future<void> _generateDigest() async {
    if (_generatingDigest || _saving || _loading) return;
    setState(() {
      _generatingDigest = true;
      _error = null;
      _statusMessage = null;
    });
    try {
      final digest = await _repository.generateMyDigestNow();
      if (!mounted) return;
      if (digest == null) {
        setState(() {
          _statusMessage =
              'No new summary is due right now (already generated for this window, turned off in Schedule, or no unread normal updates).';
        });
        return;
      }
      final updatedDigests = await _repository.getDigests();
      if (!mounted) return;
      setState(() {
        _digests = updatedDigests;
        _lastRefreshedAt = DateTime.now();
        _statusMessage = 'Summary generated: ${digest.title}';
      });
    } on ApiError catch (e) {
      if (!mounted) return;
      if (e.isUnauthorized) {
        await authState.signOutDevice();
        return;
      }
      setState(() => _error = e);
    } finally {
      if (mounted) {
        setState(() => _generatingDigest = false);
      }
    }
  }

  String _formatClockTime(DateTime time) {
    final local = time.toLocal();
    final h = local.hour.toString().padLeft(2, '0');
    final m = local.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> _markRead(NotificationItem item) async {
    if (item.id == null || item.isRead || _saving) return;
    setState(() => _saving = true);
    try {
      await _repository.markAsRead(item.id!);
      if (!mounted) return;
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _markAllRead() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final count = await _repository.markAllAsRead();
      if (!mounted) return;
      setState(() => _statusMessage = 'Marked $count notification(s) as read.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _saveSettings() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _error = null;
      _statusMessage = null;
    });
    try {
      await _repository.updateScheduleSettings(
        timezoneOffsetMinutes: _offsetMinutes,
        quietHoursEnabled: _quietHoursEnabled,
        quietHoursStartHour: _quietStart,
        quietHoursEndHour: _quietEnd,
        digestCadence: _cadence,
        dailyDigestHourLocal: _digestHour,
      );
      if (!mounted) return;
      setState(() => _statusMessage = 'Notification schedule saved.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _showDeliveryAttempts(NotificationItem item) async {
    if (item.id == null) return;
    List<NotificationDeliveryAttempt> attempts = const [];
    ApiError? loadError;
    try {
      attempts = await _repository.getDeliveryAttempts(item.id!);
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
                'Delivery attempts (read-only)',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 10),
              if (loadError != null)
                SkillBridgeBanner(message: loadError.message, isError: true)
              else if (attempts.isEmpty)
                const Text(
                  'No delivery attempts recorded yet.',
                  style: TextStyle(color: SkillBridgePalette.muted),
                )
              else
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: attempts.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (_, i) {
                      final a = attempts[i];
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: SkillBridgePalette.border),
                        ),
                        child: Text(
                          'Attempt #${a.attemptNumber} · ${a.channel.name} · ${a.status.name}'
                          '${a.errorSummary != null ? "\n${a.errorSummary}" : ""}',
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

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n.isRead).length;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: SkillBridgePalette.linen,
        appBar: AppBar(
          backgroundColor: SkillBridgePalette.linen,
          foregroundColor: SkillBridgePalette.forest,
          elevation: 0,
          title: const Text(
            'Updates & Alerts',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
          ),
          actions: [
            if (unreadCount > 0)
              IconButton(
                tooltip: 'Mark all as read',
                onPressed: _saving ? null : _markAllRead,
                icon: const Icon(Icons.done_all),
              ),
            IconButton(
              tooltip: 'Refresh',
              onPressed: _loading ? null : _load,
              icon: const Icon(Icons.refresh),
            ),
          ],
          bottom: const TabBar(
            labelColor: SkillBridgePalette.forest,
            indicatorColor: SkillBridgePalette.forest,
            tabs: [
              Tab(text: 'Inbox'),
              Tab(text: 'Digests'),
              Tab(text: 'Schedule'),
            ],
          ),
        ),
        body: _loading
            ? const Center(
                child: CircularProgressIndicator(
                  color: SkillBridgePalette.forest,
                ),
              )
            : _error != null && _settings == null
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
                        _buildInboxTab(),
                        _buildDigestsTab(),
                        _buildScheduleTab(),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildInboxTab() {
    final busy = _refreshingNotifications || _saving || _loading;
    return RefreshIndicator(
      color: SkillBridgePalette.forest,
      onRefresh: _refreshNotifications,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          _buildActionHeader(
            subtitle: _lastRefreshedAt != null
                ? 'Last refreshed at ${_formatClockTime(_lastRefreshedAt!)}'
                : 'Check for new reminders & alerts',
            buttonLabel: 'Refresh Notifications',
            icon: Icons.sync,
            loading: _refreshingNotifications,
            onPressed: busy ? null : _refreshNotifications,
          ),
          const SizedBox(height: 12),
          if (_notifications.isEmpty)
            const SkillBridgeEmptyState(
              icon: Icons.notifications_none_outlined,
              title: 'All caught up',
              description:
                  'Tap Refresh Notifications to check your goals, deadlines, and suggestions for new reminders.',
            )
          else
            for (var index = 0; index < _notifications.length; index++) ...[
              if (index > 0) const SizedBox(height: 10),
              _buildNotificationCard(_notifications[index]),
            ],
        ],
      ),
    );
  }

  Widget _buildNotificationCard(NotificationItem item) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: item.isRead ? SkillBridgePalette.warmPaper : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: item.isRead
              ? SkillBridgePalette.border
              : SkillBridgePalette.sage,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (!item.isRead)
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: const BoxDecoration(
                    color: SkillBridgePalette.forest,
                    shape: BoxShape.circle,
                  ),
                ),
              Expanded(
                child: Text(
                  item.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: SkillBridgePalette.ink,
                  ),
                ),
              ),
              SkillBridgePill(
                label: item.priority.name,
                background: item.priority == NotificationPriority.immediate
                    ? SkillBridgePalette.amberBg
                    : SkillBridgePalette.softSage,
                foreground: item.priority == NotificationPriority.immediate
                    ? SkillBridgePalette.amberFg
                    : SkillBridgePalette.forest,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            item.body,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: SkillBridgePalette.muted,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              SkillBridgePill(
                label: item.category.name,
                background: SkillBridgePalette.warmPaper,
                foreground: SkillBridgePalette.olive,
              ),
              TextButton.icon(
                onPressed: () => _showDeliveryAttempts(item),
                icon: const Icon(Icons.info_outline, size: 15),
                label: const Text('Diagnostics'),
              ),
              if (!item.isRead)
                TextButton.icon(
                  onPressed: _saving ? null : () => _markRead(item),
                  icon: const Icon(Icons.check, size: 15),
                  label: const Text('Mark read'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDigestsTab() {
    final busy = _generatingDigest || _saving || _loading;
    return RefreshIndicator(
      color: SkillBridgePalette.forest,
      onRefresh: _load,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          _buildActionHeader(
            subtitle: _lastRefreshedAt != null
                ? 'Last updated at ${_formatClockTime(_lastRefreshedAt!)}'
                : 'Create a wrap-up from your unread updates',
            buttonLabel: 'Generate Digest',
            icon: Icons.summarize_outlined,
            loading: _generatingDigest,
            onPressed: busy ? null : _generateDigest,
          ),
          const SizedBox(height: 12),
          if (_digests.isEmpty)
            const SkillBridgeEmptyState(
              icon: Icons.summarize_outlined,
              title: 'No summaries yet',
              description:
                  'Tap Generate Digest to build a wrap-up for your current window based on your Schedule preferences.',
            )
          else
            for (var index = 0; index < _digests.length; index++) ...[
              if (index > 0) const SizedBox(height: 10),
              _buildDigestCard(_digests[index]),
            ],
        ],
      ),
    );
  }

  Widget _buildDigestCard(NotificationDigest d) {
    return Container(
      padding: const EdgeInsets.all(15),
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
              Expanded(
                child: Text(
                  d.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: SkillBridgePalette.ink,
                  ),
                ),
              ),
              SkillBridgePill(
                label: d.cadence.name,
                background: SkillBridgePalette.softSage,
                foreground: SkillBridgePalette.forest,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            d.summary,
            style: const TextStyle(
              fontSize: 13,
              height: 1.45,
              color: SkillBridgePalette.muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionHeader({
    required String subtitle,
    required String buttonLabel,
    required IconData icon,
    required bool loading,
    required VoidCallback? onPressed,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: SkillBridgePalette.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: SkillBridgePalette.muted,
              ),
            ),
          ),
          const SizedBox(width: 10),
          FilledButton.icon(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: SkillBridgePalette.forest,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            icon: loading
                ? const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Icon(icon, size: 15),
            label: Text(buttonLabel),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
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
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Quiet hours'),
                subtitle: const Text(
                  'Defer non-urgent delivery during rest hours',
                ),
                value: _quietHoursEnabled,
                activeThumbColor: SkillBridgePalette.forest,
                onChanged: (v) => setState(() => _quietHoursEnabled = v),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: _quietStart,
                      decoration: _input('Quiet start hour'),
                      items: List.generate(
                        24,
                        (h) => DropdownMenuItem(value: h, child: Text('$h:00')),
                      ),
                      onChanged: (v) {
                        if (v != null) setState(() => _quietStart = v);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: _quietEnd,
                      decoration: _input('Quiet end hour'),
                      items: List.generate(
                        24,
                        (h) => DropdownMenuItem(value: h, child: Text('$h:00')),
                      ),
                      onChanged: (v) {
                        if (v != null) setState(() => _quietEnd = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Digest cadence',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: SkillBridgePalette.forest,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: DigestCadence.values
                    .map(
                      (c) => ChoiceChip(
                        label: Text(c.name),
                        selected: _cadence == c,
                        selectedColor: SkillBridgePalette.softSage,
                        onSelected: (_) => setState(() => _cadence = c),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _digestHour,
                decoration: _input('Digest delivery hour (local)'),
                items: List.generate(
                  24,
                  (h) => DropdownMenuItem(value: h, child: Text('$h:00')),
                ),
                onChanged: (v) {
                  if (v != null) setState(() => _digestHour = v);
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _offsetMinutes,
                decoration: _input('Fixed timezone offset (no auto DST)'),
                items: const [
                  DropdownMenuItem(value: 0, child: Text('UTC (0:00)')),
                  DropdownMenuItem(value: 330, child: Text('IST (+05:30)')),
                  DropdownMenuItem(value: 60, child: Text('UTC+01:00')),
                  DropdownMenuItem(value: -300, child: Text('UTC-05:00')),
                  DropdownMenuItem(value: -480, child: Text('UTC-08:00')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _offsetMinutes = v);
                },
              ),
              const SizedBox(height: 10),
              const Text(
                'Note: Fixed UTC offsets do not adjust automatically for daylight saving time.',
                style: TextStyle(
                  fontSize: 11.5,
                  color: SkillBridgePalette.muted,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saving ? null : _saveSettings,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SkillBridgePalette.forest,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Save schedule settings'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  InputDecoration _input(String label) => InputDecoration(
    labelText: label,
    filled: true,
    fillColor: SkillBridgePalette.warmPaper,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
}
