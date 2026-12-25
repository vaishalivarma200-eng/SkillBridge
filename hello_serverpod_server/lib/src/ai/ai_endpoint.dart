import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'gemini_config.dart';

/// Authenticated endpoint returning safe, non-secret status about server-side
/// Gemini AI availability. Never exposes API keys or internal credentials.
class AiEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<AiStatus> getStatus(Session session) async {
    SkillBridgeAuth.requireAuthUserId(session);
    return GeminiConfig.fromSession(session).toAiStatus();
  }
}
