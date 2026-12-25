import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Outcome returned by a [NotificationDeliveryProvider].
///
/// Delivery is **at-least-once best-effort** — never guaranteed exactly-once.
class DeliveryOutcome {
  final bool succeeded;
  final bool retryable;
  final String? errorSummary;

  const DeliveryOutcome.success()
    : succeeded = true,
      retryable = false,
      errorSummary = null;

  const DeliveryOutcome.failure({
    required this.errorSummary,
    this.retryable = true,
  }) : succeeded = false;
}

/// Architectural boundary separating notification generation/persistence from
/// channel delivery.
///
/// Phase 8 implements ONLY [InAppDeliveryProvider] (Serverpod realtime streams).
/// No FCM, email, SMS, or external push providers are included.
abstract interface class NotificationDeliveryProvider {
  NotificationChannel get channel;

  Future<DeliveryOutcome> deliver(Session session, NotificationItem item);
}
