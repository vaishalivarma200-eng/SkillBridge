import 'package:serverpod_auth_idp_server/core.dart';

/// Exposes Serverpod Auth Core 4.2.0 JWT token refresh (`refreshAccessToken`)
/// so authenticated clients can rotate refresh tokens and renew short-lived
/// access tokens.
class JwtRefreshEndpoint extends RefreshJwtTokensEndpoint {}
