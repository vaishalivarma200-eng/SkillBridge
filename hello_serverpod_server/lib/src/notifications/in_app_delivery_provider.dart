import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_delivery_provider.dart';

/// Serverpod in-app realtime stream channel delivery provider.
///
/// Channel names are derived strictly server-side from the item's verified
/// `authUserId`. Clients can never subscribe to another user's channel.
///
/// **Delivery Semantics:** At-least-once best-effort. The persisted
/// [NotificationItem] row is the source of truth even if no client is currently
/// connected to the stream.
class InAppDeliveryProvider implements NotificationDeliveryProvider {
  const InAppDeliveryProvider();

  /// Returns the private Serverpod messaging channel for [authUserId].
  static String channelForUser(String authUserId) => 'user-notif-$authUserId';

  @override
  NotificationChannel get channel => NotificationChannel.inApp;

  @override
  Future<DeliveryOutcome> deliver(
    Session session,
    NotificationItem item,
  ) async {
    try {
      await session.messages.postMessage(
        channelForUser(item.authUserId),
        item,
        scope: MessageScope.auto,
      );
      return const DeliveryOutcome.success();
    } catch (e, st) {
      session.log(
        'In-app realtime broadcast failed for notification #${item.id}',
        level: LogLevel.warning,
        exception: e,
        stackTrace: st,
      );
      return DeliveryOutcome.failure(
        errorSummary: 'Realtime broadcast error: ${e.runtimeType}',
        retryable: true,
      );
    }
  }
}
