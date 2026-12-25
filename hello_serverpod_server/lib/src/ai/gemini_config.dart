import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Server-only configuration for Google Gemini API calls.
///
/// Secrets are read strictly from environment variables or Serverpod's
/// `config/passwords.yaml` on the backend. Never returned to clients and never
/// written to logs.
class GeminiConfig {
  static const String defaultModel = 'gemini-2.5-flash';
  static const String defaultBaseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models';

  static final RegExp _modelPattern = RegExp(r'^[a-zA-Z0-9._-]{3,80}$');

  final String? apiKey;
  final String model;
  final String baseUrl;
  final Duration timeout;
  final int maxRetries;
  final Duration retryDelay;
  final int maxPromptChars;
  final int maxResponseBytes;

  const GeminiConfig({
    required this.apiKey,
    this.model = defaultModel,
    this.baseUrl = defaultBaseUrl,
    this.timeout = const Duration(seconds: 25),
    this.maxRetries = 1,
    this.retryDelay = const Duration(milliseconds: 800),
    this.maxPromptChars = 24000,
    this.maxResponseBytes = 256 * 1024,
  });

  bool get isConfigured {
    final key = apiKey?.trim();
    if (key == null || key.isEmpty) return false;
    if (key.startsWith('REPLACE_WITH_')) return false;
    return _modelPattern.hasMatch(model);
  }

  /// Resolves config from server environment variables first, falling back to
  /// Serverpod `passwords.yaml` keys (`geminiApiKey`, `geminiModel`).
  factory GeminiConfig.fromSession(
    Session session, {
    Map<String, String>? environment,
  }) {
    final env = environment ?? Platform.environment;

    final envKey = _cleanValue(env['GEMINI_API_KEY']);
    final pwKey = _cleanValue(session.serverpod.getPassword('geminiApiKey'));
    final resolvedKey = _isRealKey(envKey)
        ? envKey
        : (_isRealKey(pwKey) ? pwKey : null);

    final envModel = _cleanValue(env['GEMINI_MODEL']);
    final pwModel = _cleanValue(session.serverpod.getPassword('geminiModel'));
    final candidateModel = envModel ?? pwModel ?? defaultModel;
    final safeModel = _modelPattern.hasMatch(candidateModel)
        ? candidateModel
        : defaultModel;

    return GeminiConfig(
      apiKey: resolvedKey,
      model: safeModel,
    );
  }

  /// Validates configuration and throws a client-safe exception if unconfigured.
  String requireApiKey() {
    if (!isConfigured) {
      throw SkillBridgeException(
        code: 'ai_not_configured',
        message:
            'Gemini AI is not configured on the backend. Set GEMINI_API_KEY or geminiApiKey in config/passwords.yaml and restart the server.',
        retryable: false,
      );
    }
    if (!_modelPattern.hasMatch(model)) {
      throw SkillBridgeException(
        code: 'ai_not_configured',
        message: 'Configured Gemini model identifier is invalid.',
        retryable: false,
      );
    }
    return apiKey!.trim();
  }

  /// Safe metadata DTO exposed to authenticated clients. Never includes keys.
  AiStatus toAiStatus() {
    if (isConfigured) {
      return AiStatus(
        configured: true,
        provider: 'gemini',
        model: model,
        message: 'Gemini AI is configured on the server ($model).',
      );
    }
    return AiStatus(
      configured: false,
      provider: 'gemini',
      model: model,
      message:
          'Gemini AI is not configured on the server. Rule-based features remain available.',
    );
  }

  static String? _cleanValue(String? raw) {
    final trimmed = raw?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }

  static bool _isRealKey(String? value) {
    if (value == null || value.isEmpty) return false;
    return !value.startsWith('REPLACE_WITH_');
  }
}
