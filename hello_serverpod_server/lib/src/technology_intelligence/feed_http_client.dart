import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Response payload returned by a [FeedHttpTransport].
class FeedHttpResponse {
  final int statusCode;
  final String body;
  final String? contentType;

  const FeedHttpResponse({
    required this.statusCode,
    required this.body,
    this.contentType,
  });
}

/// Pluggable HTTP GET abstraction for public RSS/Atom feed fetching so unit
/// tests can verify retries, timeouts, size caps, and error isolation offline.
abstract interface class FeedHttpTransport {
  Future<FeedHttpResponse> getFeed({
    required Uri uri,
    required Duration timeout,
    required int maxResponseBytes,
  });
}

/// Production HTTP GET transport using `dart:io` [HttpClient].
///
/// Enforces explicit timeout, response-size cap, safe User-Agent, and refuses
/// non-http/https redirects.
class DartIoFeedHttpTransport implements FeedHttpTransport {
  const DartIoFeedHttpTransport();

  static const String userAgent = 'SkillBridge/1.0 (+tech-intelligence-reader)';

  @override
  Future<FeedHttpResponse> getFeed({
    required Uri uri,
    required Duration timeout,
    required int maxResponseBytes,
  }) async {
    if (uri.scheme != 'http' && uri.scheme != 'https') {
      throw const HttpException('Unsupported feed URI scheme.');
    }

    final client = HttpClient();
    client.connectionTimeout = timeout;
    client.userAgent = userAgent;
    try {
      final request = await client.getUrl(uri).timeout(timeout);
      request.followRedirects = true;
      request.maxRedirects = 4;
      request.headers.set(
        HttpHeaders.acceptHeader,
        'application/rss+xml, application/atom+xml, application/xml, text/xml;q=0.9, */*;q=0.5',
      );

      final response = await request.close().timeout(timeout);
      final chunks = <int>[];
      await for (final chunk in response.timeout(timeout)) {
        if (chunks.length + chunk.length > maxResponseBytes) {
          throw const HttpException('Feed response exceeded size limit.');
        }
        chunks.addAll(chunk);
      }

      return FeedHttpResponse(
        statusCode: response.statusCode,
        body: utf8.decode(chunks, allowMalformed: true),
        contentType: response.headers.contentType?.mimeType,
      );
    } finally {
      client.close(force: true);
    }
  }
}

/// Bounded-retry, timeout-enforcing fetcher wrapping a [FeedHttpTransport].
class FeedFetcher {
  final FeedHttpTransport transport;
  final Duration timeout;
  final int maxResponseBytes;
  final int maxRetries;
  final Duration retryDelay;

  const FeedFetcher({
    this.transport = const DartIoFeedHttpTransport(),
    this.timeout = const Duration(seconds: 12),
    this.maxResponseBytes = 2 * 1024 * 1024,
    this.maxRetries = 1,
    this.retryDelay = const Duration(milliseconds: 600),
  });

  Future<String> fetchText(Uri uri) async {
    final maxAttempts = 1 + (maxRetries < 0 ? 0 : maxRetries);
    for (var attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        final response = await transport.getFeed(
          uri: uri,
          timeout: timeout,
          maxResponseBytes: maxResponseBytes,
        );
        final code = response.statusCode;
        if (code >= 200 && code < 300) {
          if (response.body.trim().isEmpty) {
            throw const FormatException('Empty feed response.');
          }
          return response.body;
        }
        if (_isRetryable(code) && attempt < maxAttempts) {
          await Future<void>.delayed(retryDelay * attempt);
          continue;
        }
        throw HttpException('HTTP $code');
      } on TimeoutException {
        if (attempt < maxAttempts) {
          await Future<void>.delayed(retryDelay * attempt);
          continue;
        }
        rethrow;
      } on SocketException {
        if (attempt < maxAttempts) {
          await Future<void>.delayed(retryDelay * attempt);
          continue;
        }
        rethrow;
      }
    }
    throw const HttpException('Feed fetch exhausted retries.');
  }

  bool _isRetryable(int code) =>
      code == 429 || code == 502 || code == 503 || code == 504;
}
