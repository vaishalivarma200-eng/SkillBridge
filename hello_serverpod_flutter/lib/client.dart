import 'dart:async';

import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'core/auth_state.dart';
import 'core/server_url.dart';

/// Resolved backend API base URL (respects `--dart-define=SERVER_URL=...`,
/// `assets/config.json`, and Android emulator `10.0.2.2` mapping).
final Future<String> serverUrl = resolveSkillBridgeServerUrl();

/// Global Serverpod client used across the SkillBridge Flutter app.
///
/// Configured with [FlutterConnectivityMonitor] and Serverpod 4.2.0's
/// [FlutterAuthSessionManager] (backed by [SecureClientAuthSuccessStorage]
/// using platform secure storage and automatic JWT refresh via `jwtRefresh`).
late final Client client;

/// Lightweight reactive authentication state wrapping `client.auth`.
late final SkillBridgeAuthState authState;

bool _clientInitialized = false;

/// Initializes [client], attaches [FlutterAuthSessionManager] before any
/// authenticated call, and restores/validates any persisted user session.
///
/// Safe to call once during app startup; subsequent calls are no-ops.
Future<void> initializeClient() async {
  if (_clientInitialized) return;

  final resolvedUrl = await serverUrl;
  final sessionManager = FlutterAuthSessionManager(
    storage: SecureClientAuthSuccessStorage(),
  );

  client =
      Client(
          resolvedUrl,
          // Allow live public feed / Gemini requests to finish without timing
          // out prematurely on slower upstream sources.
          connectionTimeout: const Duration(seconds: 90),
        )
        ..connectivityMonitor = FlutterConnectivityMonitor()
        ..authSessionManager = sessionManager;

  authState = SkillBridgeAuthState(sessionManager: sessionManager);
  _clientInitialized = true;

  await authState.initialize();
}
