import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'diagnostics_service.dart';

/// Developer-only diagnostics endpoint exposing safe operational health data.
///
/// Security boundary:
/// - Always requires authentication (`requireLogin => true`).
/// - In non-development modes, restricts access to explicitly configured
///   `diagnosticsAdminUserIds` in `passwords.yaml` (never exposes internal logs,
///   tokens, passwords, or Gemini API keys).
class DiagnosticsEndpoint extends Endpoint {
  static const DiagnosticsService _service = DiagnosticsService();

  @override
  bool get requireLogin => true;

  Future<SystemDiagnosticsSnapshot> getSystemHealth(Session session) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final runMode = session.serverpod.runMode;
    if (runMode != ServerpodRunMode.development &&
        runMode != ServerpodRunMode.test) {
      final rawAdmins =
          session.serverpod.getPassword('diagnosticsAdminUserIds') ?? '';
      final allowed = rawAdmins
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toSet();
      if (!allowed.contains(authUserId)) {
        throw SkillBridgeException(
          code: 'forbidden',
          message: 'System diagnostics are restricted to authorized operators.',
          retryable: false,
        );
      }
    }
    return _service.capture(session);
  }
}
