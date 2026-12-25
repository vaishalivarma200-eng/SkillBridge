import 'package:serverpod_auth_idp_server/providers/email.dart';

/// Exposes Serverpod Auth IDP 4.2.0 email + password authentication endpoints
/// (`login`, `startRegistration`, `verifyRegistrationCode`,
/// `finishRegistration`, `startPasswordReset`, `verifyPasswordResetCode`,
/// `finishPasswordReset`, and `hasAccount`).
///
/// Configured via `EmailIdpConfigFromPasswords` in `lib/server.dart`.
class EmailIdpEndpoint extends EmailIdpBaseEndpoint {}
