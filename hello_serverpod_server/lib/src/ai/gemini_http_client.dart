import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../generated/protocol.dart';
import 'gemini_config.dart';

/// Response returned by a [GeminiHttpTransport].
class GeminiHttpResponse {
  final int statusCode;
  final String body;

  const GeminiHttpResponse({
    required this.statusCode,
    required this.body,
  });
}

/// Pluggable HTTP transport abstraction allowing pure-Dart unit tests to test
/// retries, timeouts, error mapping, and JSON parsing without live network calls.
abstract interface class GeminiHttpTransport {
  Future<GeminiHttpResponse> postJson({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
    required int maxResponseBytes,
  });
}

/// Production HTTP transport backed by `dart:io` [HttpClient].
class DartIoGeminiHttpTransport implements GeminiHttpTransport {
  const DartIoGeminiHttpTransport();

  @override
  Future<GeminiHttpResponse> postJson({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
    required int maxResponseBytes,
  }) async {
    final client = HttpClient();
    client.connectionTimeout = timeout;
    try {
      final request = await client.postUrl(uri).timeout(timeout);
      headers.forEach(request.headers.set);
      final payload = utf8.encode(body);
      request.contentLength = payload.length;
      request.add(payload);

      final response = await request.close().timeout(timeout);
      final chunks = <int>[];
      await for (final chunk in response.timeout(timeout)) {
        if (chunks.length + chunk.length > maxResponseBytes) {
          throw SkillBridgeException(
            code: 'ai_invalid_response',
            message: 'Gemini response exceeded allowed size limit.',
            retryable: false,
          );
        }
        chunks.addAll(chunk);
      }

      return GeminiHttpResponse(
        statusCode: response.statusCode,
        body: utf8.decode(chunks, allowMalformed: true),
      );
    } finally {
      client.close(force: true);
    }
  }
}

/// Thin REST client for Google Gemini `generateContent` with structured JSON
/// schema output, bounded retry, strict timeouts, size limits, and safe error
/// mapping (never exposing API keys, prompts, or raw upstream errors).
class GeminiJsonClient {
  final GeminiConfig config;
  final GeminiHttpTransport transport;

  const GeminiJsonClient({
    required this.config,
    this.transport = const DartIoGeminiHttpTransport(),
  });

  /// Executes a structured JSON `generateContent` request and returns the
  /// validated decoded JSON object.
  Future<Map<String, dynamic>> generateJson({
    required String systemInstruction,
    required String userPrompt,
    required Map<String, dynamic> responseSchema,
    double temperature = 0.25,
    int maxOutputTokens = 4096,
  }) async {
    final apiKey = config.requireApiKey();
    final totalPromptLen = systemInstruction.length + userPrompt.length;
    if (totalPromptLen > config.maxPromptChars) {
      throw SkillBridgeException(
        code: 'ai_prompt_too_large',
        message:
            'Context size exceeded the server safety limit for AI generation.',
        retryable: false,
      );
    }

    final uri = Uri.parse(
      '${config.baseUrl}/${Uri.encodeComponent(config.model)}:generateContent',
    );
    final headers = <String, String>{
      'Content-Type': 'application/json; charset=utf-8',
      'x-goog-api-key': apiKey,
    };
    final requestBody = jsonEncode(<String, dynamic>{
      'systemInstruction': <String, dynamic>{
        'parts': <Map<String, String>>[
          {'text': systemInstruction},
        ],
      },
      'contents': <Map<String, dynamic>>[
        <String, dynamic>{
          'role': 'user',
          'parts': <Map<String, String>>[
            {'text': userPrompt},
          ],
        },
      ],
      'generationConfig': <String, dynamic>{
        'responseMimeType': 'application/json',
        'responseSchema': responseSchema,
        'temperature': temperature,
        'maxOutputTokens': maxOutputTokens,
      },
    });

    final maxAttempts = 1 + (config.maxRetries < 0 ? 0 : config.maxRetries);
    for (var attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        final response = await transport.postJson(
          uri: uri,
          headers: headers,
          body: requestBody,
          timeout: config.timeout,
          maxResponseBytes: config.maxResponseBytes,
        );

        final code = response.statusCode;
        if (code >= 200 && code < 300) {
          return _parseStructuredResponse(response.body);
        }

        if (_isRetryableStatus(code) && attempt < maxAttempts) {
          await Future<void>.delayed(config.retryDelay * attempt);
          continue;
        }

        throw _mapHttpStatus(code);
      } on SkillBridgeException {
        rethrow;
      } on TimeoutException {
        if (attempt < maxAttempts) {
          await Future<void>.delayed(config.retryDelay * attempt);
          continue;
        }
        throw SkillBridgeException(
          code: 'ai_timeout',
          message: 'Gemini AI request timed out. Please try again shortly.',
          retryable: true,
        );
      } on SocketException {
        if (attempt < maxAttempts) {
          await Future<void>.delayed(config.retryDelay * attempt);
          continue;
        }
        throw SkillBridgeException(
          code: 'ai_network_error',
          message:
              'Could not reach the Gemini API from the server. Check network connectivity.',
          retryable: true,
        );
      } on HttpException {
        throw SkillBridgeException(
          code: 'ai_network_error',
          message: 'Network error while contacting Gemini API.',
          retryable: true,
        );
      }
    }

    throw SkillBridgeException(
      code: 'ai_provider_error',
      message: 'Gemini AI request could not be completed.',
      retryable: true,
    );
  }

  Map<String, dynamic> _parseStructuredResponse(String rawBody) {
    final Object? decoded;
    try {
      decoded = jsonDecode(rawBody);
    } on FormatException {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini returned an unreadable response envelope.',
        retryable: true,
      );
    }

    if (decoded is! Map<String, dynamic>) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini returned an unexpected response structure.',
        retryable: true,
      );
    }

    final candidates = decoded['candidates'];
    if (candidates is! List || candidates.isEmpty) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini did not return any generated candidates.',
        retryable: false,
      );
    }

    final firstCandidate = candidates.first;
    if (firstCandidate is! Map<String, dynamic>) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini candidate payload was invalid.',
        retryable: true,
      );
    }

    final finishReason = firstCandidate['finishReason'];
    if (finishReason == 'SAFETY' || finishReason == 'RECITATION') {
      throw SkillBridgeException(
        code: 'ai_blocked_response',
        message: 'Gemini declined to generate output for this context.',
        retryable: false,
      );
    }

    final content = firstCandidate['content'];
    if (content is! Map<String, dynamic>) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini response did not contain content.',
        retryable: true,
      );
    }

    final parts = content['parts'];
    if (parts is! List || parts.isEmpty) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini response content had no parts.',
        retryable: true,
      );
    }

    String? text;
    for (final part in parts) {
      if (part is Map<String, dynamic> &&
          part['text'] is String &&
          (part['text'] as String).trim().isNotEmpty) {
        text = (part['text'] as String).trim();
        break;
      }
    }

    if (text == null) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini response did not include JSON text.',
        retryable: true,
      );
    }

    final Object? inner;
    try {
      inner = jsonDecode(text);
    } on FormatException {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini returned invalid JSON content.',
        retryable: true,
      );
    }

    if (inner is! Map<String, dynamic>) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini JSON content was not an object.',
        retryable: true,
      );
    }

    return inner;
  }

  bool _isRetryableStatus(int statusCode) =>
      statusCode == 429 ||
      statusCode == 502 ||
      statusCode == 503 ||
      statusCode == 504;

  SkillBridgeException _mapHttpStatus(int statusCode) {
    if (statusCode == 401 || statusCode == 403) {
      return SkillBridgeException(
        code: 'ai_auth_error',
        message:
            'Gemini API rejected the server credentials. Verify GEMINI_API_KEY configuration.',
        retryable: false,
      );
    }
    if (statusCode == 429) {
      return SkillBridgeException(
        code: 'ai_rate_limited',
        message: 'Gemini AI rate limit reached. Please wait before retrying.',
        retryable: true,
      );
    }
    if (statusCode == 400 || statusCode == 404) {
      return SkillBridgeException(
        code: 'ai_provider_error',
        message:
            'Gemini API rejected the request or configured model identifier.',
        retryable: false,
      );
    }
    return SkillBridgeException(
      code: 'ai_provider_error',
      message: 'Gemini AI service returned an unexpected error.',
      retryable: statusCode >= 500,
    );
  }
}
