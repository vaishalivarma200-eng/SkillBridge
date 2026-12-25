/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: depend_on_referenced_packages

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:clock/clock.dart' as _io0w16m8;
import 'package:serverpod/serverpod.dart' as _is;
import '../notifications/notification_automation_calls.dart' as _ifgmtpku;
import '../opportunity_intelligence/opportunity_sync_calls.dart' as _i45pjx8z;
import '../technology_intelligence/feed_sync_calls.dart' as _i2ll9o72;

/// Invokes a future call.
typedef _InvokeFutureCall =
    Future<void> Function(
      String name,
      _is.SerializableModel? object, {
      _is.FutureCallRetryPolicy? retryPolicy,
    });

extension ServerpodFutureCallsGetter on _is.Serverpod {
  /// Generated future calls.
  FutureCalls get futureCalls => FutureCalls();
}

class FutureCalls extends _is.FutureCallDispatch<_FutureCallRef> {
  FutureCalls._();

  factory FutureCalls() {
    return _instance;
  }

  static final FutureCalls _instance = FutureCalls._();

  _is.FutureCallManager? _futureCallManager;

  String? _serverId;

  String get _effectiveServerId {
    if (_serverId == null) {
      throw StateError('FutureCalls is not initialized.');
    }
    return _serverId!;
  }

  _is.FutureCallManager get _effectiveFutureCallManager {
    if (_futureCallManager == null) {
      throw StateError('FutureCalls is not initialized.');
    }
    return _futureCallManager!;
  }

  @override
  void initialize(
    _is.FutureCallManager futureCallManager,
    String serverId,
  ) {
    var registeredFutureCalls = <String, _is.InvokableFutureCall>{
      'NotificationAutomationCallsProcessNotificationsFutureCall':
          NotificationAutomationCallsProcessNotificationsFutureCall(),
      'NotificationAutomationCallsProcessDigestsFutureCall':
          NotificationAutomationCallsProcessDigestsFutureCall(),
      'OpportunitySyncCallsSyncPublicOpportunitiesFutureCall':
          OpportunitySyncCallsSyncPublicOpportunitiesFutureCall(),
      'FeedSyncCallsSyncPublicFeedsFutureCall':
          FeedSyncCallsSyncPublicFeedsFutureCall(),
    };
    _futureCallManager = futureCallManager;
    _serverId = serverId;
    for (final entry in registeredFutureCalls.entries) {
      _futureCallManager?.registerFutureCall(entry.value, entry.key);
    }
  }

  @override
  _FutureCallRef callAtTime(
    DateTime time, {
    String? identifier,
  }) {
    return _FutureCallRef(
      (name, object, {retryPolicy}) {
        return _effectiveFutureCallManager.scheduleFutureCall(
          name,
          object,
          time,
          _effectiveServerId,
          identifier,
          retryPolicy: retryPolicy,
        );
      },
    );
  }

  @override
  _FutureCallRef callWithDelay(
    Duration delay, {
    String? identifier,
  }) {
    return _FutureCallRef(
      (name, object, {retryPolicy}) {
        return _effectiveFutureCallManager.scheduleFutureCall(
          name,
          object,
          DateTime.now().toUtc().add(delay),
          _effectiveServerId,
          identifier,
          retryPolicy: retryPolicy,
        );
      },
    );
  }

  @override
  _is.RecurringFutureCallDispatch<_FutureCallRef> callRecurring({
    String? identifier,
  }) {
    return _RecurringFutureCallDispatchImpl(
      _effectiveFutureCallManager,
      _effectiveServerId,
      identifier,
    );
  }

  @override
  Future<void> cancel(String identifier) async {
    await _effectiveFutureCallManager.cancelFutureCall(identifier);
  }
}

class _RecurringFutureCallDispatchImpl
    extends _is.RecurringFutureCallDispatch<_FutureCallRef> {
  _RecurringFutureCallDispatchImpl(
    this._futureCallManager,
    this._serverId,
    this._identifier,
  );

  final _is.FutureCallManager _futureCallManager;

  final String _serverId;

  final String? _identifier;

  @override
  _FutureCallRef cron(String cronExpression) {
    return _FutureCallRef(
      (name, object, {retryPolicy}) {
        return _futureCallManager.scheduleFutureCall(
          name,
          object,
          _is.Cron.parse(cronExpression).nextTime(),
          _serverId,
          _identifier,
          scheduling: _is.CronFutureCallScheduling(cron: cronExpression),
          retryPolicy: retryPolicy,
        );
      },
    );
  }

  @override
  _FutureCallRef every(
    Duration interval, {
    DateTime? start,
  }) {
    final now = _io0w16m8.clock.now().toUtc();
    return _FutureCallRef(
      (name, object, {retryPolicy}) {
        return _futureCallManager.scheduleFutureCall(
          name,
          object,
          start ?? now.add(interval),
          _serverId,
          _identifier,
          scheduling: _is.IntervalFutureCallScheduling(
            interval: interval,
            start: start,
          ),
          retryPolicy: retryPolicy,
        );
      },
    );
  }
}

class _FutureCallRefBase {
  _FutureCallRefBase(this._invokeFutureCall);

  final _InvokeFutureCall _invokeFutureCall;

  late final notificationAutomationCalls =
      _NotificationAutomationCallsFutureCallDispatcher(_invokeFutureCall);

  late final opportunitySyncCalls = _OpportunitySyncCallsFutureCallDispatcher(
    _invokeFutureCall,
  );

  late final feedSyncCalls = _FeedSyncCallsFutureCallDispatcher(
    _invokeFutureCall,
  );
}

class _FutureCallRef extends _FutureCallRefBase {
  _FutureCallRef(_InvokeFutureCall invokeFutureCall) : super(invokeFutureCall);

  /// Retries the future call according to [retryPolicy] when it fails.
  _FutureCallRefBase withRetryPolicy(_is.FutureCallRetryPolicy retryPolicy) {
    final policy = retryPolicy;
    return _FutureCallRefBase(
      (name, object, {retryPolicy}) => _invokeFutureCall(
        name,
        object,
        retryPolicy: policy,
      ),
    );
  }
}

class _NotificationAutomationCallsFutureCallDispatcher {
  _NotificationAutomationCallsFutureCallDispatcher(this._invokeFutureCall);

  final _InvokeFutureCall _invokeFutureCall;

  Future<void> processNotifications() {
    return _invokeFutureCall(
      'NotificationAutomationCallsProcessNotificationsFutureCall',
      null,
    );
  }

  Future<void> processDigests() {
    return _invokeFutureCall(
      'NotificationAutomationCallsProcessDigestsFutureCall',
      null,
    );
  }
}

class _OpportunitySyncCallsFutureCallDispatcher {
  _OpportunitySyncCallsFutureCallDispatcher(this._invokeFutureCall);

  final _InvokeFutureCall _invokeFutureCall;

  Future<void> syncPublicOpportunities() {
    return _invokeFutureCall(
      'OpportunitySyncCallsSyncPublicOpportunitiesFutureCall',
      null,
    );
  }
}

class _FeedSyncCallsFutureCallDispatcher {
  _FeedSyncCallsFutureCallDispatcher(this._invokeFutureCall);

  final _InvokeFutureCall _invokeFutureCall;

  Future<void> syncPublicFeeds() {
    return _invokeFutureCall(
      'FeedSyncCallsSyncPublicFeedsFutureCall',
      null,
    );
  }
}

/// Scans learner profiles, generates due outbox notifications respecting
/// preferences, and runs the delivery/retry processor.
class NotificationAutomationCallsProcessNotificationsFutureCall
    extends _is.FutureCall
    implements _is.InvokableFutureCall {
  @override
  _ida.Future<void> invoke(
    _is.Session session,
    _is.SerializableModel? object,
  ) async {
    await _ifgmtpku.NotificationAutomationCalls().processNotifications(session);
  }

  @override
  _ida.FutureOr<bool> shouldRetry(
    _is.Session session,
    _is.FutureCallRetryContext context,
  ) => _ifgmtpku.NotificationAutomationCalls().shouldRetry(
    session,
    context,
  );
}

/// Hourly sweep checking each learner's fixed-offset local hour/weekday for
/// daily and weekly digest generation (idempotent per user-local window).
class NotificationAutomationCallsProcessDigestsFutureCall extends _is.FutureCall
    implements _is.InvokableFutureCall {
  @override
  _ida.Future<void> invoke(
    _is.Session session,
    _is.SerializableModel? object,
  ) async {
    await _ifgmtpku.NotificationAutomationCalls().processDigests(session);
  }

  @override
  _ida.FutureOr<bool> shouldRetry(
    _is.Session session,
    _is.FutureCallRetryContext context,
  ) => _ifgmtpku.NotificationAutomationCalls().shouldRetry(
    session,
    context,
  );
}

class OpportunitySyncCallsSyncPublicOpportunitiesFutureCall
    extends _is.FutureCall
    implements _is.InvokableFutureCall {
  @override
  _ida.Future<void> invoke(
    _is.Session session,
    _is.SerializableModel? object,
  ) async {
    await _i45pjx8z.OpportunitySyncCalls().syncPublicOpportunities(session);
  }

  @override
  _ida.FutureOr<bool> shouldRetry(
    _is.Session session,
    _is.FutureCallRetryContext context,
  ) => _i45pjx8z.OpportunitySyncCalls().shouldRetry(
    session,
    context,
  );
}

class FeedSyncCallsSyncPublicFeedsFutureCall extends _is.FutureCall
    implements _is.InvokableFutureCall {
  @override
  _ida.Future<void> invoke(
    _is.Session session,
    _is.SerializableModel? object,
  ) async {
    await _i2ll9o72.FeedSyncCalls().syncPublicFeeds(session);
  }

  @override
  _ida.FutureOr<bool> shouldRetry(
    _is.Session session,
    _is.FutureCallRetryContext context,
  ) => _i2ll9o72.FeedSyncCalls().shouldRetry(
    session,
    context,
  );
}
