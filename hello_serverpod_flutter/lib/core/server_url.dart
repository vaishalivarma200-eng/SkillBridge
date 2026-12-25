import 'package:flutter/foundation.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Resolves the backend API base URL for SkillBridge without breaking
/// multi-environment builds:
///
/// 1. `--dart-define=SERVER_URL=...` always wins (ideal for physical Android
///    devices using a host LAN IP, staging, or production).
/// 2. Otherwise reads `assets/config.json` (`apiUrl`), falling back to
///    `http://$localhost:8080/` via `serverpod_flutter`.
/// 3. In **release builds** (`kReleaseMode`), strictly enforces HTTPS and
///    rejects `localhost`, loopback, emulator (`10.0.2.2`), and `.local` hosts.
/// 4. In debug/profile builds on Android emulators, maps `localhost`/`127.0.0.1`
///    to `10.0.2.2` when no explicit `SERVER_URL` is supplied.
Future<String> resolveSkillBridgeServerUrl() async {
  const envUrl = String.fromEnvironment('SERVER_URL');
  final resolved = envUrl.isNotEmpty
      ? _normalizeUrl(envUrl)
      : _adaptForPlatform(_normalizeUrl(await getServerUrl()));

  if (kReleaseMode) {
    return validateReleaseServerUrl(resolved);
  }
  return resolved;
}

/// Validates that a production/release API URL uses HTTPS and never points to
/// localhost, loopback, emulator, or local-network placeholder hosts.
///
/// Throws a [StateError] with clear build guidance if invalid.
String validateReleaseServerUrl(String url) {
  final normalized = _normalizeUrl(url);
  final uri = Uri.tryParse(normalized);
  if (uri == null || !uri.hasScheme || uri.host.trim().isEmpty) {
    throw StateError(
      'Invalid production SERVER_URL. Build with --dart-define=SERVER_URL=https://<your-api-host>.',
    );
  }
  if (uri.scheme.toLowerCase() != 'https') {
    throw StateError(
      'Release builds require HTTPS for SERVER_URL (got "${uri.scheme}"). '
      'Build with --dart-define=SERVER_URL=https://<your-api-host>.',
    );
  }
  final host = uri.host.toLowerCase();
  const forbiddenHosts = <String>{
    'localhost',
    '127.0.0.1',
    '::1',
    '0.0.0.0',
    '10.0.2.2',
  };
  if (forbiddenHosts.contains(host) ||
      host.endsWith('.local') ||
      host.endsWith('examplepod.com')) {
    throw StateError(
      'Release builds cannot target "$host". '
      'Build with --dart-define=SERVER_URL=https://<your-api-host>.',
    );
  }
  return normalized;
}

String _adaptForPlatform(String url) {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
    return url;
  }

  final uri = Uri.tryParse(url);
  if (uri == null) return url;

  final isLoopback = uri.host == 'localhost' || uri.host == '127.0.0.1';
  if (!isLoopback) return url;

  return _normalizeUrl(uri.replace(host: '10.0.2.2').toString());
}

String _normalizeUrl(String url) {
  final trimmed = url.trim();
  if (trimmed.isEmpty) return 'http://$localhost:8080/';
  return trimmed.endsWith('/') ? trimmed : '$trimmed/';
}
