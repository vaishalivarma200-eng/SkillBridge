import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../repositories/notification_repository.dart';

/// Lifecycle-safe manager for the authenticated Serverpod in-app notification
/// stream (`subscribeNotifications`) and live unread counter.
///
/// Automatically cancels active subscriptions when stopped or disposed.
class NotificationStreamManager extends ChangeNotifier {
  final NotificationRepository _repository;

  StreamSubscription<NotificationItem>? _subscription;
  int _unreadCount = 0;
  bool _connected = false;
  bool _disposed = false;
  NotificationItem? _latestItem;

  NotificationStreamManager({required this._repository});

  int get unreadCount => _unreadCount;
  bool get isConnected => _connected;
  NotificationItem? get latestItem => _latestItem;

  Future<void> refreshUnreadCount() async {
    try {
      final unread = await _repository.getNotifications(isRead: false);
      if (_disposed) return;
      _unreadCount = unread.length;
      notifyListeners();
    } catch (_) {
      // Leave current count intact when offline.
    }
  }

  void setUnreadCount(int count) {
    if (_disposed) return;
    _unreadCount = count < 0 ? 0 : count;
    notifyListeners();
  }

  Future<void> start() async {
    if (_subscription != null || _disposed) return;
    await refreshUnreadCount();
    if (_disposed) return;
    try {
      _subscription = _repository.subscribeNotifications().listen(
        (item) {
          if (_disposed) return;
          _latestItem = item;
          _connected = true;
          if (!item.isRead) {
            _unreadCount += 1;
          }
          notifyListeners();
        },
        onError: (_) {
          if (_disposed) return;
          _connected = false;
          _subscription = null;
          notifyListeners();
        },
        onDone: () {
          if (_disposed) return;
          _connected = false;
          _subscription = null;
          notifyListeners();
        },
        cancelOnError: true,
      );
      _connected = true;
      notifyListeners();
    } catch (_) {
      _connected = false;
      _subscription = null;
    }
  }

  Future<void> stop() async {
    final sub = _subscription;
    _subscription = null;
    _connected = false;
    await sub?.cancel();
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    final sub = _subscription;
    _subscription = null;
    sub?.cancel();
    super.dispose();
  }
}
