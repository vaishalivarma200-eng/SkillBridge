import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository querying safe, non-secret server-side AI configuration
/// status from `client.ai`.
class AiRepository {
  final Client _client;

  AiRepository({required this._client});

  Future<AiStatus> getStatus() async {
    try {
      return await _client.ai.getStatus();
    } catch (e) {
      throw ApiError.from(e);
    }
  }
}
