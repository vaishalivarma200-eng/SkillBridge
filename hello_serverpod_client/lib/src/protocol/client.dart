/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:hello_serverpod_client/src/protocol/ai/ai_status.dart'
    as _izbh67zw;
import 'package:hello_serverpod_client/src/protocol/attachments/attachment_category.dart'
    as _i6ps4s1k;
import 'package:hello_serverpod_client/src/protocol/attachments/attachment_download_payload.dart'
    as _i1vxlawt;
import 'package:hello_serverpod_client/src/protocol/attachments/attachment_entity_type.dart'
    as _ibxk1ptw;
import 'package:hello_serverpod_client/src/protocol/attachments/attachment_record.dart'
    as _ipomni6x;
import 'package:hello_serverpod_client/src/protocol/attachments/attachment_upload_ticket.dart'
    as _ignpgx4q;
import 'package:hello_serverpod_client/src/protocol/dashboard/dashboard_insight.dart'
    as _i7i3nwmm;
import 'package:hello_serverpod_client/src/protocol/dashboard/dashboard_snapshot.dart'
    as _iz3ig9ek;
import 'package:hello_serverpod_client/src/protocol/diagnostics/system_diagnostics_snapshot.dart'
    as _ig9j7o6x;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/growth_evidence.dart'
    as _ihk2vy6i;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/growth_evidence_audit.dart'
    as _itto0r65;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/growth_milestone.dart'
    as _iza8jyan;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/growth_milestone_status.dart'
    as _i4wd7lqi;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/growth_summary.dart'
    as _i5kdi7m1;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/skill_history_entry.dart'
    as _ixrq5hk7;
import 'package:hello_serverpod_client/src/protocol/guidance/guidance_recommendation.dart'
    as _i15o3b8n;
import 'package:hello_serverpod_client/src/protocol/guidance/recommendation_priority.dart'
    as _i1foycjt;
import 'package:hello_serverpod_client/src/protocol/guidance/recommendation_status.dart'
    as _imow1dte;
import 'package:hello_serverpod_client/src/protocol/guidance/recommendation_type.dart'
    as _il913q1b;
import 'package:hello_serverpod_client/src/protocol/ideas/idea.dart'
    as _iygbz4re;
import 'package:hello_serverpod_client/src/protocol/learning_goals/goal_status.dart'
    as _imbbgrj7;
import 'package:hello_serverpod_client/src/protocol/learning_goals/learning_goal.dart'
    as _idafi1lq;
import 'package:hello_serverpod_client/src/protocol/notifications/device_push_token.dart'
    as _id2otng2;
import 'package:hello_serverpod_client/src/protocol/notifications/digest_cadence.dart'
    as _i16wlku5;
import 'package:hello_serverpod_client/src/protocol/notifications/notification_category.dart'
    as _iptqbs1t;
import 'package:hello_serverpod_client/src/protocol/notifications/notification_delivery_attempt.dart'
    as _i66ije7m;
import 'package:hello_serverpod_client/src/protocol/notifications/notification_digest.dart'
    as _ik0qpdpy;
import 'package:hello_serverpod_client/src/protocol/notifications/notification_item.dart'
    as _imlatuvy;
import 'package:hello_serverpod_client/src/protocol/notifications/notification_priority.dart'
    as _i2q3tv6h;
import 'package:hello_serverpod_client/src/protocol/notifications/notification_schedule_settings.dart'
    as _i465q9k5;
import 'package:hello_serverpod_client/src/protocol/opportunity_intelligence/opportunity_assessment.dart'
    as _iapsyfzi;
import 'package:hello_serverpod_client/src/protocol/opportunity_intelligence/opportunity_item.dart'
    as _i1wg0goe;
import 'package:hello_serverpod_client/src/protocol/opportunity_intelligence/opportunity_kind.dart'
    as _ilqv2hmw;
import 'package:hello_serverpod_client/src/protocol/opportunity_intelligence/opportunity_status.dart'
    as _ix8zvyge;
import 'package:hello_serverpod_client/src/protocol/opportunity_intelligence/opportunity_sync_summary.dart'
    as _i8104dfd;
import 'package:hello_serverpod_client/src/protocol/profile/experience_level.dart'
    as _iqs4cdmg;
import 'package:hello_serverpod_client/src/protocol/profile/guidance_style_preference.dart'
    as _ikiuwl99;
import 'package:hello_serverpod_client/src/protocol/profile/learner_profile.dart'
    as _isu1em0c;
import 'package:hello_serverpod_client/src/protocol/profile/profile_context.dart'
    as _iwpm6b2h;
import 'package:hello_serverpod_client/src/protocol/profile/skill_evidence_type.dart'
    as _ii11iv7o;
import 'package:hello_serverpod_client/src/protocol/profile/skill_verification_status.dart'
    as _ixudpc6p;
import 'package:hello_serverpod_client/src/protocol/profile/update_cadence_preference.dart'
    as _i39lrgb4;
import 'package:hello_serverpod_client/src/protocol/profile/user_preferences.dart'
    as _innymmo3;
import 'package:hello_serverpod_client/src/protocol/profile/user_skill.dart'
    as _inem79oe;
import 'package:hello_serverpod_client/src/protocol/project_intelligence/project_analysis.dart'
    as _i388ne6k;
import 'package:hello_serverpod_client/src/protocol/project_intelligence/project_analysis_type.dart'
    as _i0p1tchj;
import 'package:hello_serverpod_client/src/protocol/project_intelligence/project_plan.dart'
    as _iyzv3uyn;
import 'package:hello_serverpod_client/src/protocol/project_intelligence/project_plan_status.dart'
    as _io1kr1kt;
import 'package:hello_serverpod_client/src/protocol/project_intelligence/project_stage.dart'
    as _icsdjtt5;
import 'package:hello_serverpod_client/src/protocol/project_intelligence/project_workspace.dart'
    as _i9ufhwow;
import 'package:hello_serverpod_client/src/protocol/project_intelligence/project_workspace_detail.dart'
    as _ivf61ibh;
import 'package:hello_serverpod_client/src/protocol/roadmap/learning_resource.dart'
    as _i4zs9yzc;
import 'package:hello_serverpod_client/src/protocol/roadmap/learning_roadmap.dart'
    as _ixqrnzkp;
import 'package:hello_serverpod_client/src/protocol/roadmap/learning_roadmap_step.dart'
    as _inmy9wtw;
import 'package:hello_serverpod_client/src/protocol/roadmap/resource_type.dart'
    as _ik53hty3;
import 'package:hello_serverpod_client/src/protocol/roadmap/roadmap_detail.dart'
    as _i96f3oba;
import 'package:hello_serverpod_client/src/protocol/roadmap/roadmap_status.dart'
    as _iiljna9q;
import 'package:hello_serverpod_client/src/protocol/roadmap/roadmap_step_status.dart'
    as _idexxofo;
import 'package:hello_serverpod_client/src/protocol/technology_intelligence/evidence_status.dart'
    as _i7nwkh45;
import 'package:hello_serverpod_client/src/protocol/technology_intelligence/feed_sync_summary.dart'
    as _ihekyts7;
import 'package:hello_serverpod_client/src/protocol/technology_intelligence/technology_domain.dart'
    as _iu6xpx2v;
import 'package:hello_serverpod_client/src/protocol/technology_intelligence/technology_update.dart'
    as _imwdd6mx;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Authenticated endpoint returning safe, non-secret status about server-side
/// Gemini AI availability. Never exposes API keys or internal credentials.
/// {@category Endpoint}
class EndpointAi extends _isc.EndpointRef {
  EndpointAi(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ai';

  _ida.Future<_izbh67zw.AiStatus> getStatus() =>
      caller.callServerEndpoint<_izbh67zw.AiStatus>(
        'ai',
        'getStatus',
        {},
      );
}

/// Authenticated endpoint for private SkillBridge file attachments backed by
/// Serverpod `'private'` [CloudStorage] and PostgreSQL metadata records.
/// {@category Endpoint}
class EndpointAttachment extends _isc.EndpointRef {
  EndpointAttachment(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'attachment';

  /// Requests a short-lived direct upload ticket (up to 10 MB) for private
  /// Serverpod Cloud Storage.
  _ida.Future<_ignpgx4q.AttachmentUploadTicket> requestDirectUpload({
    required _i6ps4s1k.AttachmentCategory category,
    required _ibxk1ptw.AttachmentEntityType entityType,
    required int entityId,
    required String fileName,
    String? mimeType,
    required int declaredSizeBytes,
  }) => caller.callServerEndpoint<_ignpgx4q.AttachmentUploadTicket>(
    'attachment',
    'requestDirectUpload',
    {
      'category': category,
      'entityType': entityType,
      'entityId': entityId,
      'fileName': fileName,
      'mimeType': mimeType,
      'declaredSizeBytes': declaredSizeBytes,
    },
  );

  /// Verifies a direct upload in private storage and saves metadata in Postgres.
  _ida.Future<_ipomni6x.AttachmentRecord> confirmDirectUpload({
    required String storagePath,
    required _i6ps4s1k.AttachmentCategory category,
    required _ibxk1ptw.AttachmentEntityType entityType,
    required int entityId,
    required String originalFileName,
    String? mimeType,
    String? description,
  }) => caller.callServerEndpoint<_ipomni6x.AttachmentRecord>(
    'attachment',
    'confirmDirectUpload',
    {
      'storagePath': storagePath,
      'category': category,
      'entityType': entityType,
      'entityId': entityId,
      'originalFileName': originalFileName,
      'mimeType': mimeType,
      'description': description,
    },
  );

  /// Uploads a small private file (`<= 256 KB`) directly via RPC.
  _ida.Future<_ipomni6x.AttachmentRecord> uploadInlineAttachment({
    required _i6ps4s1k.AttachmentCategory category,
    required _ibxk1ptw.AttachmentEntityType entityType,
    required int entityId,
    required String fileName,
    String? mimeType,
    required _idt.ByteData bytes,
    String? description,
  }) => caller.callServerEndpoint<_ipomni6x.AttachmentRecord>(
    'attachment',
    'uploadInlineAttachment',
    {
      'category': category,
      'entityType': entityType,
      'entityId': entityId,
      'fileName': fileName,
      'mimeType': mimeType,
      'bytes': bytes,
      'description': description,
    },
  );

  /// Lists attachment metadata strictly scoped to the authenticated caller.
  _ida.Future<List<_ipomni6x.AttachmentRecord>> getAttachments({
    _ibxk1ptw.AttachmentEntityType? entityType,
    int? entityId,
    _i6ps4s1k.AttachmentCategory? category,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_ipomni6x.AttachmentRecord>>(
    'attachment',
    'getAttachments',
    {
      'entityType': entityType,
      'entityId': entityId,
      'category': category,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Downloads a private attachment after strict ownership verification.
  _ida.Future<_i1vxlawt.AttachmentDownloadPayload> downloadAttachment(
    int attachmentId,
  ) => caller.callServerEndpoint<_i1vxlawt.AttachmentDownloadPayload>(
    'attachment',
    'downloadAttachment',
    {'attachmentId': attachmentId},
  );

  /// Deletes an owned attachment's metadata and backing private storage object.
  _ida.Future<_ipomni6x.AttachmentRecord> deleteAttachment(int attachmentId) =>
      caller.callServerEndpoint<_ipomni6x.AttachmentRecord>(
        'attachment',
        'deleteAttachment',
        {'attachmentId': attachmentId},
      );
}

/// Exposes Serverpod Auth IDP 4.2.0 email + password authentication endpoints
/// (`login`, `startRegistration`, `verifyRegistrationCode`,
/// `finishRegistration`, `startPasswordReset`, `verifyPasswordResetCode`,
/// `finishPasswordReset`, and `hasAccount`).
///
/// Configured via `EmailIdpConfigFromPasswords` in `lib/server.dart`.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// Exposes Serverpod Auth IDP 4.2.0 Google authentication endpoints alongside
/// [EmailIdpEndpoint], adding strict safety checks:
///
/// 1. Fails cleanly with `google_auth_not_configured` when server-side OAuth
///    credentials are not configured yet (never breaks email/password login).
/// 2. Verifies Google ID tokens cryptographically via Serverpod's official
///    [GoogleIdpUtils.fetchAccountDetails] (JWKS signature, issuer, expiry,
///    and `aud` pinned to the backend Web OAuth `client_id`).
/// 3. Prevents duplicate accounts and unsafe auto-linking: if a new Google
///    sign-in matches an existing [EmailAccount] email, the caller is asked
///    to sign in with email and password instead of silently merging or
///    creating a second `authUserId`.
/// {@category Endpoint}
class EndpointGoogleIdp extends _iaic.EndpointGoogleIdpBase {
  EndpointGoogleIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'googleIdp';

  /// Reports whether backend Google OAuth credentials are configured.
  /// Returns only a boolean — never exposes client IDs or secrets.
  _ida.Future<bool> isConfigured() => caller.callServerEndpoint<bool>(
    'googleIdp',
    'isConfigured',
    {},
  );

  /// Returns the public Google Web OAuth `clientId` configured on the server
  /// so Flutter Web and Android clients can initialize `google_sign_in`
  /// without duplicating build flags.
  ///
  /// Security: exposes ONLY the public OAuth client ID (`*.apps.googleusercontent.com`),
  /// NEVER the `clientSecret`.
  _ida.Future<String?> getPublicClientId() =>
      caller.callServerEndpoint<String?>(
        'googleIdp',
        'getPublicClientId',
        {},
      );

  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String idToken,
    required String? accessToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'login',
    {
      'idToken': idToken,
      'accessToken': accessToken,
    },
  );

  @override
  _ida.Future<_iacc.AuthSuccess> loginWithCode({
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'loginWithCode',
    {
      'code': code,
      'codeVerifier': codeVerifier,
      'redirectUri': redirectUri,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'googleIdp',
    'hasAccount',
    {},
  );
}

/// Exposes Serverpod Auth Core 4.2.0 JWT token refresh (`refreshAccessToken`)
/// so authenticated clients can rotate refresh tokens and renew short-lived
/// access tokens.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Authenticated endpoint powering SkillBridge's consolidated, evidence-aware
/// Dashboard Intelligence and explicit Gemini insight refresh.
/// {@category Endpoint}
class EndpointDashboard extends _isc.EndpointRef {
  EndpointDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboard';

  /// Returns consolidated real PostgreSQL context + latest persisted insight
  /// without calling Gemini AI. Uses a strictly user-isolated 60s cache unless
  /// [forceRefresh] is `true`.
  _ida.Future<_iz3ig9ek.DashboardSnapshot> getDashboardSnapshot({
    bool? forceRefresh,
  }) => caller.callServerEndpoint<_iz3ig9ek.DashboardSnapshot>(
    'dashboard',
    'getDashboardSnapshot',
    {'forceRefresh': forceRefresh},
  );

  /// Explicitly invokes server-side Gemini AI against latest real context,
  /// deduplicates by `contentHash`, and persists new insights in PostgreSQL.
  _ida.Future<_i7i3nwmm.DashboardInsight> refreshDashboardInsights() =>
      caller.callServerEndpoint<_i7i3nwmm.DashboardInsight>(
        'dashboard',
        'refreshDashboardInsights',
        {},
      );

  /// Returns persisted dashboard insight history for the authenticated user.
  _ida.Future<List<_i7i3nwmm.DashboardInsight>> getInsightHistory({
    int? limit,
  }) => caller.callServerEndpoint<List<_i7i3nwmm.DashboardInsight>>(
    'dashboard',
    'getInsightHistory',
    {'limit': limit},
  );
}

/// Developer-only diagnostics endpoint exposing safe operational health data.
///
/// Security boundary:
/// - Always requires authentication (`requireLogin => true`).
/// - In non-development modes, restricts access to explicitly configured
///   `diagnosticsAdminUserIds` in `passwords.yaml` (never exposes internal logs,
///   tokens, passwords, or Gemini API keys).
/// {@category Endpoint}
class EndpointDiagnostics extends _isc.EndpointRef {
  EndpointDiagnostics(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'diagnostics';

  _ida.Future<_ig9j7o6x.SystemDiagnosticsSnapshot> getSystemHealth() =>
      caller.callServerEndpoint<_ig9j7o6x.SystemDiagnosticsSnapshot>(
        'diagnostics',
        'getSystemHealth',
        {},
      );
}

/// Authenticated endpoint for Growth Intelligence: milestones, audited evidence,
/// server-derived skill history, and qualitative growth summaries.
///
/// Intentionally exposes NO update/delete methods for [GrowthEvidenceAudit] or
/// [SkillHistoryEntry], and never accepts client-submitted historical skill values.
/// {@category Endpoint}
class EndpointGrowth extends _isc.EndpointRef {
  EndpointGrowth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'growth';

  _ida.Future<_iza8jyan.GrowthMilestone> createMilestone({
    required String title,
    required String description,
    DateTime? targetDate,
    _i4wd7lqi.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
  }) => caller.callServerEndpoint<_iza8jyan.GrowthMilestone>(
    'growth',
    'createMilestone',
    {
      'title': title,
      'description': description,
      'targetDate': targetDate,
      'status': status,
      'relatedLearningGoalId': relatedLearningGoalId,
      'relatedRoadmapStepId': relatedRoadmapStepId,
      'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      'reflectionNote': reflectionNote,
    },
  );

  _ida.Future<List<_iza8jyan.GrowthMilestone>> getMilestones({
    _i4wd7lqi.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
  }) => caller.callServerEndpoint<List<_iza8jyan.GrowthMilestone>>(
    'growth',
    'getMilestones',
    {
      'status': status,
      'relatedLearningGoalId': relatedLearningGoalId,
      'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
    },
  );

  _ida.Future<_iza8jyan.GrowthMilestone> updateMilestone({
    required int milestoneId,
    String? title,
    String? description,
    DateTime? targetDate,
    bool? clearTargetDate,
    _i4wd7lqi.GrowthMilestoneStatus? status,
    String? reflectionNote,
  }) => caller.callServerEndpoint<_iza8jyan.GrowthMilestone>(
    'growth',
    'updateMilestone',
    {
      'milestoneId': milestoneId,
      'title': title,
      'description': description,
      'targetDate': targetDate,
      'clearTargetDate': clearTargetDate,
      'status': status,
      'reflectionNote': reflectionNote,
    },
  );

  _ida.Future<_iza8jyan.GrowthMilestone> updateMilestoneStatus(
    int milestoneId,
    _i4wd7lqi.GrowthMilestoneStatus status,
  ) => caller.callServerEndpoint<_iza8jyan.GrowthMilestone>(
    'growth',
    'updateMilestoneStatus',
    {
      'milestoneId': milestoneId,
      'status': status,
    },
  );

  _ida.Future<_ihk2vy6i.GrowthEvidence> submitEvidence({
    required String title,
    required String description,
    required _ii11iv7o.SkillEvidenceType evidenceType,
    String? evidenceReference,
    _ixudpc6p.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
  }) => caller.callServerEndpoint<_ihk2vy6i.GrowthEvidence>(
    'growth',
    'submitEvidence',
    {
      'title': title,
      'description': description,
      'evidenceType': evidenceType,
      'evidenceReference': evidenceReference,
      'verificationStatus': verificationStatus,
      'userFeedbackNote': userFeedbackNote,
      'relatedSkillId': relatedSkillId,
      'relatedLearningGoalId': relatedLearningGoalId,
      'relatedRoadmapStepId': relatedRoadmapStepId,
      'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      'relatedMilestoneId': relatedMilestoneId,
    },
  );

  _ida.Future<List<_ihk2vy6i.GrowthEvidence>> getEvidenceList({
    _ii11iv7o.SkillEvidenceType? evidenceType,
    _ixudpc6p.SkillVerificationStatus? verificationStatus,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
  }) => caller.callServerEndpoint<List<_ihk2vy6i.GrowthEvidence>>(
    'growth',
    'getEvidenceList',
    {
      'evidenceType': evidenceType,
      'verificationStatus': verificationStatus,
      'relatedSkillId': relatedSkillId,
      'relatedLearningGoalId': relatedLearningGoalId,
      'relatedRoadmapStepId': relatedRoadmapStepId,
      'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      'relatedMilestoneId': relatedMilestoneId,
    },
  );

  _ida.Future<_ihk2vy6i.GrowthEvidence> updateEvidence({
    required int evidenceId,
    String? title,
    String? description,
    _ii11iv7o.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    bool? clearEvidenceReference,
    _ixudpc6p.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    String? auditNote,
  }) => caller.callServerEndpoint<_ihk2vy6i.GrowthEvidence>(
    'growth',
    'updateEvidence',
    {
      'evidenceId': evidenceId,
      'title': title,
      'description': description,
      'evidenceType': evidenceType,
      'evidenceReference': evidenceReference,
      'clearEvidenceReference': clearEvidenceReference,
      'verificationStatus': verificationStatus,
      'userFeedbackNote': userFeedbackNote,
      'auditNote': auditNote,
    },
  );

  _ida.Future<List<_itto0r65.GrowthEvidenceAudit>> getEvidenceAuditTrail(
    int evidenceId,
  ) => caller.callServerEndpoint<List<_itto0r65.GrowthEvidenceAudit>>(
    'growth',
    'getEvidenceAuditTrail',
    {'evidenceId': evidenceId},
  );

  /// Derives a new append-only history snapshot strictly from the owned
  /// [UserSkill] in the database. Clients cannot supply proficiency or status.
  _ida.Future<_ixrq5hk7.SkillHistoryEntry> recordSkillHistorySnapshot(
    int skillId, {
    String? changeNote,
  }) => caller.callServerEndpoint<_ixrq5hk7.SkillHistoryEntry>(
    'growth',
    'recordSkillHistorySnapshot',
    {
      'skillId': skillId,
      'changeNote': changeNote,
    },
  );

  _ida.Future<List<_ixrq5hk7.SkillHistoryEntry>> getSkillHistory({
    int? skillId,
  }) => caller.callServerEndpoint<List<_ixrq5hk7.SkillHistoryEntry>>(
    'growth',
    'getSkillHistory',
    {'skillId': skillId},
  );

  _ida.Future<_i5kdi7m1.GrowthSummary> getGrowthSummary() =>
      caller.callServerEndpoint<_i5kdi7m1.GrowthSummary>(
        'growth',
        'getGrowthSummary',
        {},
      );
}

/// Authenticated endpoint exposing personalised, explainable SkillBridge
/// recommendations backed by deterministic rules in [GuidanceService].
///
/// Clients can never specify another user's ID and never mutate profiles or
/// learning goals implicitly through this endpoint.
/// {@category Endpoint}
class EndpointGuidance extends _isc.EndpointRef {
  EndpointGuidance(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'guidance';

  /// Returns recommendation history for the authenticated user, with optional
  /// filters for [status], [recommendationType], and [priority].
  _ida.Future<List<_i15o3b8n.GuidanceRecommendation>> getRecommendations({
    _imow1dte.RecommendationStatus? status,
    _il913q1b.RecommendationType? recommendationType,
    _i1foycjt.RecommendationPriority? priority,
  }) => caller.callServerEndpoint<List<_i15o3b8n.GuidanceRecommendation>>(
    'guidance',
    'getRecommendations',
    {
      'status': status,
      'recommendationType': recommendationType,
      'priority': priority,
    },
  );

  /// Fetches a single recommendation owned by the authenticated user.
  _ida.Future<_i15o3b8n.GuidanceRecommendation> getRecommendationById(int id) =>
      caller.callServerEndpoint<_i15o3b8n.GuidanceRecommendation>(
        'guidance',
        'getRecommendationById',
        {'id': id},
      );

  /// Runs the deterministic guidance provider against the caller's actual
  /// records and stores only newly generated non-duplicate recommendations.
  _ida.Future<List<_i15o3b8n.GuidanceRecommendation>>
  generateRecommendations() =>
      caller.callServerEndpoint<List<_i15o3b8n.GuidanceRecommendation>>(
        'guidance',
        'generateRecommendations',
        {},
      );

  /// Generates recommendations using the server-configured Google Gemini AI
  /// model against the caller's actual profile, skills, goals, updates, and
  /// projects. Never silently falls back to rule-based output.
  _ida.Future<List<_i15o3b8n.GuidanceRecommendation>>
  generateAiRecommendations() =>
      caller.callServerEndpoint<List<_i15o3b8n.GuidanceRecommendation>>(
        'guidance',
        'generateAiRecommendations',
        {},
      );

  /// Re-evaluates guidance while preserving full history (never recreating
  /// dismissed or completed rules for unchanged data) and returns all rows.
  _ida.Future<List<_i15o3b8n.GuidanceRecommendation>>
  refreshRecommendations() =>
      caller.callServerEndpoint<List<_i15o3b8n.GuidanceRecommendation>>(
        'guidance',
        'refreshRecommendations',
        {},
      );

  /// Transitions a recommendation's status following valid lifecycle rules:
  /// `suggested` -> `accepted` | `dismissed`,
  /// `accepted` -> `completed` | `dismissed`.
  _ida.Future<_i15o3b8n.GuidanceRecommendation> updateRecommendationStatus(
    int id,
    _imow1dte.RecommendationStatus status,
  ) => caller.callServerEndpoint<_i15o3b8n.GuidanceRecommendation>(
    'guidance',
    'updateRecommendationStatus',
    {
      'id': id,
      'status': status,
    },
  );

  /// Convenience method to dismiss a recommendation via validated transitions.
  _ida.Future<_i15o3b8n.GuidanceRecommendation> dismissRecommendation(int id) =>
      caller.callServerEndpoint<_i15o3b8n.GuidanceRecommendation>(
        'guidance',
        'dismissRecommendation',
        {'id': id},
      );
}

/// A small database-backed API for collecting and discovering project ideas.
/// {@category Endpoint}
class EndpointIdea extends _isc.EndpointRef {
  EndpointIdea(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'idea';

  /// Stores an idea and returns the saved database row.
  _ida.Future<_iygbz4re.Idea> create(
    String title,
    String category,
  ) => caller.callServerEndpoint<_iygbz4re.Idea>(
    'idea',
    'create',
    {
      'title': title,
      'category': category,
    },
  );

  /// Lists the most recently created ideas.
  _ida.Future<List<_iygbz4re.Idea>> list() =>
      caller.callServerEndpoint<List<_iygbz4re.Idea>>(
        'idea',
        'list',
        {},
      );

  /// Returns a saved idea, creating a seed idea on an empty database.
  _ida.Future<_iygbz4re.Idea> random() =>
      caller.callServerEndpoint<_iygbz4re.Idea>(
        'idea',
        'random',
        {},
      );
}

/// Database-backed endpoint for managing SkillBridge Learning Goals.
///
/// Strictly scoped to the authenticated user via [SkillBridgeAuth] so users
/// can only view, update, or delete their own goals.
/// {@category Endpoint}
class EndpointLearningGoal extends _isc.EndpointRef {
  EndpointLearningGoal(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'learningGoal';

  /// Creates and persists a new [LearningGoal] for the authenticated user.
  ///
  /// Throws [SkillBridgeException] if required fields are empty or exceed
  /// safe length limits.
  _ida.Future<_idafi1lq.LearningGoal> createGoal({
    required String title,
    required String description,
    required String category,
    DateTime? targetDate,
    _imbbgrj7.GoalStatus? status,
  }) => caller.callServerEndpoint<_idafi1lq.LearningGoal>(
    'learningGoal',
    'createGoal',
    {
      'title': title,
      'description': description,
      'category': category,
      'targetDate': targetDate,
      'status': status,
    },
  );

  /// Returns all learning goals owned by the authenticated user, optionally
  /// filtered by [status] or [category], ordered from newest to oldest.
  _ida.Future<List<_idafi1lq.LearningGoal>> getAllGoals({
    _imbbgrj7.GoalStatus? status,
    String? category,
  }) => caller.callServerEndpoint<List<_idafi1lq.LearningGoal>>(
    'learningGoal',
    'getAllGoals',
    {
      'status': status,
      'category': category,
    },
  );

  /// Fetches a single [LearningGoal] owned by the authenticated user.
  ///
  /// Throws [SkillBridgeException] when [id] is invalid (`<= 0`) or not found
  /// for the current user.
  _ida.Future<_idafi1lq.LearningGoal> getGoalById(int id) =>
      caller.callServerEndpoint<_idafi1lq.LearningGoal>(
        'learningGoal',
        'getGoalById',
        {'id': id},
      );

  /// Updates an existing [LearningGoal], preserving current values for any
  /// optional field left `null`.
  ///
  /// Pass [clearTargetDate] = `true` to explicitly remove `targetDate`.
  _ida.Future<_idafi1lq.LearningGoal> updateGoal({
    required int id,
    String? title,
    String? description,
    String? category,
    DateTime? targetDate,
    _imbbgrj7.GoalStatus? status,
    bool? clearTargetDate,
  }) => caller.callServerEndpoint<_idafi1lq.LearningGoal>(
    'learningGoal',
    'updateGoal',
    {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'targetDate': targetDate,
      'status': status,
      'clearTargetDate': clearTargetDate,
    },
  );

  /// Updates only the [status] of an existing [LearningGoal].
  _ida.Future<_idafi1lq.LearningGoal> updateGoalStatus(
    int id,
    _imbbgrj7.GoalStatus status,
  ) => caller.callServerEndpoint<_idafi1lq.LearningGoal>(
    'learningGoal',
    'updateGoalStatus',
    {
      'id': id,
      'status': status,
    },
  );

  /// Deletes the [LearningGoal] matching [id] owned by the authenticated user
  /// and returns the deleted row.
  _ida.Future<_idafi1lq.LearningGoal> deleteGoal(int id) =>
      caller.callServerEndpoint<_idafi1lq.LearningGoal>(
        'learningGoal',
        'deleteGoal',
        {'id': id},
      );
}

/// Authenticated endpoint for persisted SkillBridge notifications, schedule
/// settings, read-only delivery audit trails, digests, and in-app realtime
/// streams.
///
/// Intentionally exposes NO edit/delete operations for
/// [NotificationDeliveryAttempt] or [BackgroundJobRun], and includes NO FCM,
/// email, SMS, or external push integration.
/// {@category Endpoint}
class EndpointNotification extends _isc.EndpointRef {
  EndpointNotification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  _ida.Future<List<_imlatuvy.NotificationItem>> getNotifications({
    bool? isRead,
    _iptqbs1t.NotificationCategory? category,
    _i2q3tv6h.NotificationPriority? priority,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_imlatuvy.NotificationItem>>(
    'notification',
    'getNotifications',
    {
      'isRead': isRead,
      'category': category,
      'priority': priority,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_imlatuvy.NotificationItem> getNotificationById(int id) =>
      caller.callServerEndpoint<_imlatuvy.NotificationItem>(
        'notification',
        'getNotificationById',
        {'id': id},
      );

  _ida.Future<_imlatuvy.NotificationItem> markAsRead(int id) =>
      caller.callServerEndpoint<_imlatuvy.NotificationItem>(
        'notification',
        'markAsRead',
        {'id': id},
      );

  _ida.Future<int> markAllAsRead() => caller.callServerEndpoint<int>(
    'notification',
    'markAllAsRead',
    {},
  );

  _ida.Future<List<_ik0qpdpy.NotificationDigest>> getDigests() =>
      caller.callServerEndpoint<List<_ik0qpdpy.NotificationDigest>>(
        'notification',
        'getDigests',
        {},
      );

  _ida.Future<_i465q9k5.NotificationScheduleSettings> getScheduleSettings() =>
      caller.callServerEndpoint<_i465q9k5.NotificationScheduleSettings>(
        'notification',
        'getScheduleSettings',
        {},
      );

  /// Updates the caller's notification timezone offset, quiet hours, and digest
  /// preferences. Fixed offsets do not auto-adjust for DST; optional
  /// `timezoneName` is preserved for future IANA timezone resolution.
  _ida.Future<_i465q9k5.NotificationScheduleSettings> updateScheduleSettings({
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _i16wlku5.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
  }) => caller.callServerEndpoint<_i465q9k5.NotificationScheduleSettings>(
    'notification',
    'updateScheduleSettings',
    {
      'timezoneOffsetMinutes': timezoneOffsetMinutes,
      'timezoneName': timezoneName,
      'quietHoursEnabled': quietHoursEnabled,
      'quietHoursStartHour': quietHoursStartHour,
      'quietHoursEndHour': quietHoursEndHour,
      'digestCadence': digestCadence,
      'dailyDigestHourLocal': dailyDigestHourLocal,
      'weeklyDigestWeekday': weeklyDigestWeekday,
    },
  );

  /// Read-only access to the immutable delivery attempt audit trail for an
  /// owned notification.
  _ida.Future<List<_i66ije7m.NotificationDeliveryAttempt>> getDeliveryAttempts(
    int notificationId,
  ) => caller.callServerEndpoint<List<_i66ije7m.NotificationDeliveryAttempt>>(
    'notification',
    'getDeliveryAttempts',
    {'notificationId': notificationId},
  );

  /// Authenticated realtime in-app notification stream strictly bound to the
  /// caller's verified `authUserId` channel on the server.
  _ida.Stream<_imlatuvy.NotificationItem> subscribeNotifications() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_imlatuvy.NotificationItem>,
        _imlatuvy.NotificationItem
      >(
        'notification',
        'subscribeNotifications',
        {},
        {},
      );

  /// Starter-compatible manual trigger: generates due outbox notifications and
  /// delivers pending items strictly for the authenticated caller.
  ///
  /// Safe to call repeatedly — deterministic `dedupKey` values prevent
  /// duplicate notification records and all `UserPreferences` / quiet hours
  /// continue to be respected.
  _ida.Future<List<_imlatuvy.NotificationItem>> refreshMyNotifications() =>
      caller.callServerEndpoint<List<_imlatuvy.NotificationItem>>(
        'notification',
        'refreshMyNotifications',
        {},
      );

  /// Starter-compatible manual trigger: builds the authenticated caller's
  /// current-window daily/weekly digest if none exists yet and delivers it
  /// in-app. Returns `null` when preferences disable digests, nothing is due,
  /// or this window's digest was already generated.
  _ida.Future<_ik0qpdpy.NotificationDigest?> generateMyDigestNow() =>
      caller.callServerEndpoint<_ik0qpdpy.NotificationDigest?>(
        'notification',
        'generateMyDigestNow',
        {},
      );

  /// Registers or refreshes an Android/iOS FCM device push token strictly
  /// bound to the authenticated caller. Never accepts client-supplied user IDs.
  _ida.Future<_id2otng2.DevicePushToken> registerDeviceToken({
    required String token,
    required String platform,
    String? appVersion,
  }) => caller.callServerEndpoint<_id2otng2.DevicePushToken>(
    'notification',
    'registerDeviceToken',
    {
      'token': token,
      'platform': platform,
      'appVersion': appVersion,
    },
  );

  /// Deactivates a registered push token owned by the caller (e.g. on logout).
  _ida.Future<bool> removeDeviceToken({required String token}) =>
      caller.callServerEndpoint<bool>(
        'notification',
        'removeDeviceToken',
        {'token': token},
      );
}

/// Authenticated endpoint for Opportunity Intelligence.
///
/// `verificationStatus` is strictly server-controlled and intentionally not
/// exposed as a client-writable parameter.
/// {@category Endpoint}
class EndpointOpportunity extends _isc.EndpointRef {
  EndpointOpportunity(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'opportunity';

  _ida.Future<_i1wg0goe.OpportunityItem> createOpportunity({
    required String title,
    required String organization,
    required String description,
    required _ilqv2hmw.OpportunityKind opportunityKind,
    required _iu6xpx2v.TechnologyDomain technologyDomain,
    required String sourceName,
    required String sourceUrl,
    DateTime? applicationDeadline,
    DateTime? eventStartDate,
    DateTime? eventEndDate,
    List<String>? eligibilityCriteria,
    List<String>? requiredSkills,
    String? locationMode,
    _ix8zvyge.OpportunityStatus? status,
    String? applicationNotes,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
  }) => caller.callServerEndpoint<_i1wg0goe.OpportunityItem>(
    'opportunity',
    'createOpportunity',
    {
      'title': title,
      'organization': organization,
      'description': description,
      'opportunityKind': opportunityKind,
      'technologyDomain': technologyDomain,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'applicationDeadline': applicationDeadline,
      'eventStartDate': eventStartDate,
      'eventEndDate': eventEndDate,
      'eligibilityCriteria': eligibilityCriteria,
      'requiredSkills': requiredSkills,
      'locationMode': locationMode,
      'status': status,
      'applicationNotes': applicationNotes,
      'relatedLearningGoalId': relatedLearningGoalId,
      'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
    },
  );

  _ida.Future<List<_i1wg0goe.OpportunityItem>> getOpportunities({
    _ilqv2hmw.OpportunityKind? opportunityKind,
    _iu6xpx2v.TechnologyDomain? technologyDomain,
    _ix8zvyge.OpportunityStatus? status,
    bool? upcomingOnly,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_i1wg0goe.OpportunityItem>>(
    'opportunity',
    'getOpportunities',
    {
      'opportunityKind': opportunityKind,
      'technologyDomain': technologyDomain,
      'status': status,
      'upcomingOnly': upcomingOnly,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_i1wg0goe.OpportunityItem> getOpportunityById(int id) =>
      caller.callServerEndpoint<_i1wg0goe.OpportunityItem>(
        'opportunity',
        'getOpportunityById',
        {'id': id},
      );

  _ida.Future<_i1wg0goe.OpportunityItem> updateOpportunity({
    required int id,
    String? title,
    String? organization,
    String? description,
    _ilqv2hmw.OpportunityKind? opportunityKind,
    _iu6xpx2v.TechnologyDomain? technologyDomain,
    String? sourceName,
    String? sourceUrl,
    DateTime? applicationDeadline,
    bool? clearApplicationDeadline,
    DateTime? eventStartDate,
    DateTime? eventEndDate,
    List<String>? eligibilityCriteria,
    List<String>? requiredSkills,
    String? locationMode,
    String? applicationNotes,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
    int? relatedProjectWorkspaceId,
    bool? clearRelatedProjectWorkspace,
  }) => caller.callServerEndpoint<_i1wg0goe.OpportunityItem>(
    'opportunity',
    'updateOpportunity',
    {
      'id': id,
      'title': title,
      'organization': organization,
      'description': description,
      'opportunityKind': opportunityKind,
      'technologyDomain': technologyDomain,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'applicationDeadline': applicationDeadline,
      'clearApplicationDeadline': clearApplicationDeadline,
      'eventStartDate': eventStartDate,
      'eventEndDate': eventEndDate,
      'eligibilityCriteria': eligibilityCriteria,
      'requiredSkills': requiredSkills,
      'locationMode': locationMode,
      'applicationNotes': applicationNotes,
      'relatedLearningGoalId': relatedLearningGoalId,
      'clearRelatedLearningGoal': clearRelatedLearningGoal,
      'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      'clearRelatedProjectWorkspace': clearRelatedProjectWorkspace,
    },
  );

  _ida.Future<_i1wg0goe.OpportunityItem> updateOpportunityStatus(
    int id,
    _ix8zvyge.OpportunityStatus status,
  ) => caller.callServerEndpoint<_i1wg0goe.OpportunityItem>(
    'opportunity',
    'updateOpportunityStatus',
    {
      'id': id,
      'status': status,
    },
  );

  _ida.Future<_i1wg0goe.OpportunityItem> deleteOpportunity(int id) =>
      caller.callServerEndpoint<_i1wg0goe.OpportunityItem>(
        'opportunity',
        'deleteOpportunity',
        {'id': id},
      );

  _ida.Future<_iapsyfzi.OpportunityAssessment> assessOpportunityAlignment(
    int opportunityId,
  ) => caller.callServerEndpoint<_iapsyfzi.OpportunityAssessment>(
    'opportunity',
    'assessOpportunityAlignment',
    {'opportunityId': opportunityId},
  );

  /// Syncs verified public opportunity APIs (hackathons, conferences, OSS,
  /// early-career remote roles, research) for the authenticated user.
  _ida.Future<_i8104dfd.OpportunitySyncSummary> syncPublicOpportunities() =>
      caller.callServerEndpoint<_i8104dfd.OpportunitySyncSummary>(
        'opportunity',
        'syncPublicOpportunities',
        {},
      );

  /// Returns latest persisted opportunity sync status without network fetches.
  _ida.Future<_i8104dfd.OpportunitySyncSummary> getOpportunitySyncStatus() =>
      caller.callServerEndpoint<_i8104dfd.OpportunitySyncSummary>(
        'opportunity',
        'getOpportunitySyncStatus',
        {},
      );

  /// Uses Gemini AI to explain fit and unknown eligibility checks for a single
  /// stored opportunity. Never modifies source fields or auto-applies.
  _ida.Future<_i1wg0goe.OpportunityItem> explainOpportunityWithAi(
    int opportunityId,
  ) => caller.callServerEndpoint<_i1wg0goe.OpportunityItem>(
    'opportunity',
    'explainOpportunityWithAi',
    {'opportunityId': opportunityId},
  );
}

/// Secure endpoint for SkillBridge learner identity, profile, preferences, and
/// unified profile context (joined with LearningGoals for future personalisation).
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// Creates the authenticated user's profile and default preferences if none
  /// exist yet, or returns the existing profile.
  _ida.Future<_isu1em0c.LearnerProfile> createOrGetProfile({
    required String displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    _iqs4cdmg.ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
  }) => caller.callServerEndpoint<_isu1em0c.LearnerProfile>(
    'profile',
    'createOrGetProfile',
    {
      'displayName': displayName,
      'areasOfInterest': areasOfInterest,
      'learningPreferences': learningPreferences,
      'experienceLevel': experienceLevel,
      'preferredTechDomains': preferredTechDomains,
    },
  );

  /// Returns the authenticated user's profile.
  _ida.Future<_isu1em0c.LearnerProfile> getProfile() =>
      caller.callServerEndpoint<_isu1em0c.LearnerProfile>(
        'profile',
        'getProfile',
        {},
      );

  /// Updates the authenticated user's profile, preserving omitted fields.
  _ida.Future<_isu1em0c.LearnerProfile> updateProfile({
    String? displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    _iqs4cdmg.ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
  }) => caller.callServerEndpoint<_isu1em0c.LearnerProfile>(
    'profile',
    'updateProfile',
    {
      'displayName': displayName,
      'areasOfInterest': areasOfInterest,
      'learningPreferences': learningPreferences,
      'experienceLevel': experienceLevel,
      'preferredTechDomains': preferredTechDomains,
    },
  );

  /// Returns the authenticated user's notification, update, and guidance preferences.
  _ida.Future<_innymmo3.UserPreferences> getPreferences() =>
      caller.callServerEndpoint<_innymmo3.UserPreferences>(
        'profile',
        'getPreferences',
        {},
      );

  /// Updates the authenticated user's preferences, preserving omitted fields.
  _ida.Future<_innymmo3.UserPreferences> updatePreferences({
    List<String>? technologyInterests,
    List<String>? goalFocusPreferences,
    bool? notificationsEnabled,
    bool? importantUpdatesEnabled,
    bool? ordinaryUpdatesEnabled,
    _i39lrgb4.UpdateCadencePreference? updateCadence,
    _ikiuwl99.GuidanceStylePreference? guidanceStyle,
    bool? proactiveSuggestionsEnabled,
    bool? challengeAssumptionsEnabled,
  }) => caller.callServerEndpoint<_innymmo3.UserPreferences>(
    'profile',
    'updatePreferences',
    {
      'technologyInterests': technologyInterests,
      'goalFocusPreferences': goalFocusPreferences,
      'notificationsEnabled': notificationsEnabled,
      'importantUpdatesEnabled': importantUpdatesEnabled,
      'ordinaryUpdatesEnabled': ordinaryUpdatesEnabled,
      'updateCadence': updateCadence,
      'guidanceStyle': guidanceStyle,
      'proactiveSuggestionsEnabled': proactiveSuggestionsEnabled,
      'challengeAssumptionsEnabled': challengeAssumptionsEnabled,
    },
  );

  /// Returns a consolidated auth-scoped read snapshot combining profile,
  /// preferences, skills, and LearningGoals for future Personalisation Engine use.
  ///
  /// Does not generate synthetic recommendations or trends.
  _ida.Future<_iwpm6b2h.ProfileContext> getProfileContext() =>
      caller.callServerEndpoint<_iwpm6b2h.ProfileContext>(
        'profile',
        'getProfileContext',
        {},
      );
}

/// Secure endpoint for managing qualitative [UserSkill] records and their
/// evidence distinction (`selfReported` vs `independentlyEvidenced`).
///
/// Ordinary client requests may set [SkillVerificationStatus.selfReported] or
/// [SkillVerificationStatus.inProgress], but cannot self-assign
/// [SkillVerificationStatus.independentlyEvidenced]. That status is reserved
/// for a future trusted server-side verification workflow.
///
/// No numerical skill scores or rankings are stored or exposed.
/// {@category Endpoint}
class EndpointSkill extends _isc.EndpointRef {
  EndpointSkill(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'skill';

  /// Adds a new skill scoped strictly to the authenticated user's profile.
  ///
  /// Defaults [verificationStatus] to [SkillVerificationStatus.selfReported].
  /// Rejects [SkillVerificationStatus.independentlyEvidenced] from client input.
  _ida.Future<_inem79oe.UserSkill> addSkill({
    required String skillName,
    required String technologyCategory,
    required String proficiencyDescription,
    _ixudpc6p.SkillVerificationStatus? verificationStatus,
    _ii11iv7o.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
  }) => caller.callServerEndpoint<_inem79oe.UserSkill>(
    'skill',
    'addSkill',
    {
      'skillName': skillName,
      'technologyCategory': technologyCategory,
      'proficiencyDescription': proficiencyDescription,
      'verificationStatus': verificationStatus,
      'evidenceType': evidenceType,
      'evidenceReference': evidenceReference,
      'evidenceDescription': evidenceDescription,
    },
  );

  /// Lists all skills belonging to the authenticated user, with optional filters.
  _ida.Future<List<_inem79oe.UserSkill>> getSkills({
    String? technologyCategory,
    _ixudpc6p.SkillVerificationStatus? verificationStatus,
  }) => caller.callServerEndpoint<List<_inem79oe.UserSkill>>(
    'skill',
    'getSkills',
    {
      'technologyCategory': technologyCategory,
      'verificationStatus': verificationStatus,
    },
  );

  /// Fetches a single skill owned by the authenticated user.
  _ida.Future<_inem79oe.UserSkill> getSkillById(int id) =>
      caller.callServerEndpoint<_inem79oe.UserSkill>(
        'skill',
        'getSkillById',
        {'id': id},
      );

  /// Updates an existing skill or its evidence while preserving omitted fields.
  ///
  /// Client requests cannot assign [SkillVerificationStatus.independentlyEvidenced].
  /// If evidence fields are modified or cleared on a skill that was previously
  /// verified by the server, its status is reset to
  /// [SkillVerificationStatus.selfReported] (or the requested allowed status)
  /// until re-verified server-side.
  _ida.Future<_inem79oe.UserSkill> updateSkill({
    required int id,
    String? skillName,
    String? technologyCategory,
    String? proficiencyDescription,
    _ixudpc6p.SkillVerificationStatus? verificationStatus,
    _ii11iv7o.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
    bool? clearEvidence,
  }) => caller.callServerEndpoint<_inem79oe.UserSkill>(
    'skill',
    'updateSkill',
    {
      'id': id,
      'skillName': skillName,
      'technologyCategory': technologyCategory,
      'proficiencyDescription': proficiencyDescription,
      'verificationStatus': verificationStatus,
      'evidenceType': evidenceType,
      'evidenceReference': evidenceReference,
      'evidenceDescription': evidenceDescription,
      'clearEvidence': clearEvidence,
    },
  );

  /// Removes a skill owned by the authenticated user.
  _ida.Future<_inem79oe.UserSkill> removeSkill(int id) =>
      caller.callServerEndpoint<_inem79oe.UserSkill>(
        'skill',
        'removeSkill',
        {'id': id},
      );
}

/// Authenticated endpoint for structured SkillBridge Project Intelligence:
/// workspaces, analyses, plans, goal linking, and transactional draft roadmap
/// generation.
/// {@category Endpoint}
class EndpointProjectIntelligence extends _isc.EndpointRef {
  EndpointProjectIntelligence(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'projectIntelligence';

  _ida.Future<_i9ufhwow.ProjectWorkspace> createWorkspace({
    required String title,
    required String problemStatement,
    required String targetUsers,
    required String currentAlternatives,
    required String proposedApproach,
    _icsdjtt5.ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
  }) => caller.callServerEndpoint<_i9ufhwow.ProjectWorkspace>(
    'projectIntelligence',
    'createWorkspace',
    {
      'title': title,
      'problemStatement': problemStatement,
      'targetUsers': targetUsers,
      'currentAlternatives': currentAlternatives,
      'proposedApproach': proposedApproach,
      'projectStage': projectStage,
      'relatedIdeaId': relatedIdeaId,
      'relatedLearningGoalId': relatedLearningGoalId,
    },
  );

  _ida.Future<List<_i9ufhwow.ProjectWorkspace>> getWorkspaces({
    _icsdjtt5.ProjectStage? projectStage,
    int? relatedLearningGoalId,
  }) => caller.callServerEndpoint<List<_i9ufhwow.ProjectWorkspace>>(
    'projectIntelligence',
    'getWorkspaces',
    {
      'projectStage': projectStage,
      'relatedLearningGoalId': relatedLearningGoalId,
    },
  );

  _ida.Future<_ivf61ibh.ProjectWorkspaceDetail> getWorkspaceById(int id) =>
      caller.callServerEndpoint<_ivf61ibh.ProjectWorkspaceDetail>(
        'projectIntelligence',
        'getWorkspaceById',
        {'id': id},
      );

  _ida.Future<_i9ufhwow.ProjectWorkspace> updateWorkspace({
    required int id,
    String? title,
    String? problemStatement,
    String? targetUsers,
    String? currentAlternatives,
    String? proposedApproach,
    _icsdjtt5.ProjectStage? projectStage,
    int? relatedIdeaId,
    bool? clearRelatedIdea,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
  }) => caller.callServerEndpoint<_i9ufhwow.ProjectWorkspace>(
    'projectIntelligence',
    'updateWorkspace',
    {
      'id': id,
      'title': title,
      'problemStatement': problemStatement,
      'targetUsers': targetUsers,
      'currentAlternatives': currentAlternatives,
      'proposedApproach': proposedApproach,
      'projectStage': projectStage,
      'relatedIdeaId': relatedIdeaId,
      'clearRelatedIdea': clearRelatedIdea,
      'relatedLearningGoalId': relatedLearningGoalId,
      'clearRelatedLearningGoal': clearRelatedLearningGoal,
    },
  );

  _ida.Future<_i9ufhwow.ProjectWorkspace> deleteWorkspace(int id) =>
      caller.callServerEndpoint<_i9ufhwow.ProjectWorkspace>(
        'projectIntelligence',
        'deleteWorkspace',
        {'id': id},
      );

  _ida.Future<_i388ne6k.ProjectAnalysis> addProjectAnalysis({
    required int workspaceId,
    required _i0p1tchj.ProjectAnalysisType analysisType,
    required String findings,
    required String assumptions,
    required String limitations,
    List<String>? evidenceReferences,
  }) => caller.callServerEndpoint<_i388ne6k.ProjectAnalysis>(
    'projectIntelligence',
    'addProjectAnalysis',
    {
      'workspaceId': workspaceId,
      'analysisType': analysisType,
      'findings': findings,
      'assumptions': assumptions,
      'limitations': limitations,
      'evidenceReferences': evidenceReferences,
    },
  );

  _ida.Future<List<_i388ne6k.ProjectAnalysis>> getProjectAnalyses({
    required int workspaceId,
    _i0p1tchj.ProjectAnalysisType? analysisType,
  }) => caller.callServerEndpoint<List<_i388ne6k.ProjectAnalysis>>(
    'projectIntelligence',
    'getProjectAnalyses',
    {
      'workspaceId': workspaceId,
      'analysisType': analysisType,
    },
  );

  _ida.Future<_iyzv3uyn.ProjectPlan> createProjectPlan({
    required int workspaceId,
    required String title,
    required String architectureDescription,
    List<String>? suggestedTechnologyStack,
    required String mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
    _io1kr1kt.ProjectPlanStatus? status,
  }) => caller.callServerEndpoint<_iyzv3uyn.ProjectPlan>(
    'projectIntelligence',
    'createProjectPlan',
    {
      'workspaceId': workspaceId,
      'title': title,
      'architectureDescription': architectureDescription,
      'suggestedTechnologyStack': suggestedTechnologyStack,
      'mvpScope': mvpScope,
      'dependencies': dependencies,
      'risks': risks,
      'validationQuestions': validationQuestions,
      'status': status,
    },
  );

  _ida.Future<_iyzv3uyn.ProjectPlan> updateProjectPlan({
    required int planId,
    String? title,
    String? architectureDescription,
    List<String>? suggestedTechnologyStack,
    String? mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
  }) => caller.callServerEndpoint<_iyzv3uyn.ProjectPlan>(
    'projectIntelligence',
    'updateProjectPlan',
    {
      'planId': planId,
      'title': title,
      'architectureDescription': architectureDescription,
      'suggestedTechnologyStack': suggestedTechnologyStack,
      'mvpScope': mvpScope,
      'dependencies': dependencies,
      'risks': risks,
      'validationQuestions': validationQuestions,
    },
  );

  _ida.Future<_iyzv3uyn.ProjectPlan> updateProjectPlanStatus(
    int planId,
    _io1kr1kt.ProjectPlanStatus status,
  ) => caller.callServerEndpoint<_iyzv3uyn.ProjectPlan>(
    'projectIntelligence',
    'updateProjectPlanStatus',
    {
      'planId': planId,
      'status': status,
    },
  );

  _ida.Future<_i9ufhwow.ProjectWorkspace> linkProjectToLearningGoal(
    int workspaceId,
    int learningGoalId,
  ) => caller.callServerEndpoint<_i9ufhwow.ProjectWorkspace>(
    'projectIntelligence',
    'linkProjectToLearningGoal',
    {
      'workspaceId': workspaceId,
      'learningGoalId': learningGoalId,
    },
  );

  /// Generates and persists a Gemini-powered structured analysis separating
  /// facts, assumptions, suggestions, and unknowns.
  _ida.Future<_i388ne6k.ProjectAnalysis> generateAiProjectAnalysis({
    required int workspaceId,
    _i0p1tchj.ProjectAnalysisType? analysisType,
  }) => caller.callServerEndpoint<_i388ne6k.ProjectAnalysis>(
    'projectIntelligence',
    'generateAiProjectAnalysis',
    {
      'workspaceId': workspaceId,
      'analysisType': analysisType,
    },
  );

  /// Generates and persists a draft [ProjectPlan] using real Gemini AI.
  _ida.Future<_iyzv3uyn.ProjectPlan> generateAiProjectPlan({
    required int workspaceId,
    String? title,
  }) => caller.callServerEndpoint<_iyzv3uyn.ProjectPlan>(
    'projectIntelligence',
    'generateAiProjectPlan',
    {
      'workspaceId': workspaceId,
      'title': title,
    },
  );

  /// Transactionally creates a **draft** roadmap from an owned [ProjectPlan].
  /// Requires explicit user activation and never overwrites active roadmaps.
  _ida.Future<_i96f3oba.RoadmapDetail> createRoadmapDraftFromProjectPlan({
    required int projectPlanId,
    String? roadmapTitle,
  }) => caller.callServerEndpoint<_i96f3oba.RoadmapDetail>(
    'projectIntelligence',
    'createRoadmapDraftFromProjectPlan',
    {
      'projectPlanId': projectPlanId,
      'roadmapTitle': roadmapTitle,
    },
  );
}

/// Authenticated endpoint for managing adaptive SkillBridge learning roadmaps,
/// ordered steps, immutable step history, and attributed learning resources.
///
/// Intentionally exposes no edit or delete methods for [RoadmapStepHistory].
/// {@category Endpoint}
class EndpointRoadmap extends _isc.EndpointRef {
  EndpointRoadmap(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'roadmap';

  _ida.Future<_ixqrnzkp.LearningRoadmap> createRoadmap({
    required String title,
    required String description,
    int? relatedLearningGoalId,
    _iiljna9q.RoadmapStatus? status,
  }) => caller.callServerEndpoint<_ixqrnzkp.LearningRoadmap>(
    'roadmap',
    'createRoadmap',
    {
      'title': title,
      'description': description,
      'relatedLearningGoalId': relatedLearningGoalId,
      'status': status,
    },
  );

  /// Creates a suggested **draft** roadmap from the caller's actual goal,
  /// profile, skills, and guidance context. Never modifies active roadmaps.
  _ida.Future<_i96f3oba.RoadmapDetail> createSuggestedDraftRoadmap({
    required int relatedLearningGoalId,
    String? title,
  }) => caller.callServerEndpoint<_i96f3oba.RoadmapDetail>(
    'roadmap',
    'createSuggestedDraftRoadmap',
    {
      'relatedLearningGoalId': relatedLearningGoalId,
      'title': title,
    },
  );

  /// Creates an AI-generated **draft** roadmap using server-side Google Gemini
  /// AI. Optionally incorporates an owned project workspace. Never overwrites
  /// active roadmaps and never falls back silently to rule-based planning.
  _ida.Future<_i96f3oba.RoadmapDetail> createAiDraftRoadmap({
    required int relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
    String? title,
  }) => caller.callServerEndpoint<_i96f3oba.RoadmapDetail>(
    'roadmap',
    'createAiDraftRoadmap',
    {
      'relatedLearningGoalId': relatedLearningGoalId,
      'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      'title': title,
    },
  );

  _ida.Future<List<_ixqrnzkp.LearningRoadmap>> getRoadmaps({
    _iiljna9q.RoadmapStatus? status,
    int? relatedLearningGoalId,
  }) => caller.callServerEndpoint<List<_ixqrnzkp.LearningRoadmap>>(
    'roadmap',
    'getRoadmaps',
    {
      'status': status,
      'relatedLearningGoalId': relatedLearningGoalId,
    },
  );

  _ida.Future<_i96f3oba.RoadmapDetail> getRoadmapById(int id) =>
      caller.callServerEndpoint<_i96f3oba.RoadmapDetail>(
        'roadmap',
        'getRoadmapById',
        {'id': id},
      );

  _ida.Future<_ixqrnzkp.LearningRoadmap> updateRoadmap({
    required int id,
    String? title,
    String? description,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
  }) => caller.callServerEndpoint<_ixqrnzkp.LearningRoadmap>(
    'roadmap',
    'updateRoadmap',
    {
      'id': id,
      'title': title,
      'description': description,
      'relatedLearningGoalId': relatedLearningGoalId,
      'clearRelatedLearningGoal': clearRelatedLearningGoal,
    },
  );

  _ida.Future<_ixqrnzkp.LearningRoadmap> updateRoadmapStatus(
    int id,
    _iiljna9q.RoadmapStatus status,
  ) => caller.callServerEndpoint<_ixqrnzkp.LearningRoadmap>(
    'roadmap',
    'updateRoadmapStatus',
    {
      'id': id,
      'status': status,
    },
  );

  _ida.Future<_ixqrnzkp.LearningRoadmap> deleteRoadmap(int id) =>
      caller.callServerEndpoint<_ixqrnzkp.LearningRoadmap>(
        'roadmap',
        'deleteRoadmap',
        {'id': id},
      );

  _ida.Future<_inmy9wtw.LearningRoadmapStep> addRoadmapStep({
    required int roadmapId,
    required String title,
    required String description,
    required String learningObjective,
    String? rationale,
    String? relatedSkillName,
    String? estimatedDuration,
  }) => caller.callServerEndpoint<_inmy9wtw.LearningRoadmapStep>(
    'roadmap',
    'addRoadmapStep',
    {
      'roadmapId': roadmapId,
      'title': title,
      'description': description,
      'learningObjective': learningObjective,
      'rationale': rationale,
      'relatedSkillName': relatedSkillName,
      'estimatedDuration': estimatedDuration,
    },
  );

  _ida.Future<_inmy9wtw.LearningRoadmapStep> updateRoadmapStep({
    required int stepId,
    String? title,
    String? description,
    String? learningObjective,
    String? rationale,
    _idexxofo.RoadmapStepStatus? status,
    String? relatedSkillName,
    String? estimatedDuration,
    String? completionEvidence,
    String? historyNote,
  }) => caller.callServerEndpoint<_inmy9wtw.LearningRoadmapStep>(
    'roadmap',
    'updateRoadmapStep',
    {
      'stepId': stepId,
      'title': title,
      'description': description,
      'learningObjective': learningObjective,
      'rationale': rationale,
      'status': status,
      'relatedSkillName': relatedSkillName,
      'estimatedDuration': estimatedDuration,
      'completionEvidence': completionEvidence,
      'historyNote': historyNote,
    },
  );

  _ida.Future<List<_inmy9wtw.LearningRoadmapStep>> reorderRoadmapSteps({
    required int roadmapId,
    required List<int> orderedStepIds,
  }) => caller.callServerEndpoint<List<_inmy9wtw.LearningRoadmapStep>>(
    'roadmap',
    'reorderRoadmapSteps',
    {
      'roadmapId': roadmapId,
      'orderedStepIds': orderedStepIds,
    },
  );

  _ida.Future<_inmy9wtw.LearningRoadmapStep> completeRoadmapStep({
    required int stepId,
    required String completionEvidence,
    String? note,
  }) => caller.callServerEndpoint<_inmy9wtw.LearningRoadmapStep>(
    'roadmap',
    'completeRoadmapStep',
    {
      'stepId': stepId,
      'completionEvidence': completionEvidence,
      'note': note,
    },
  );

  _ida.Future<List<_i4zs9yzc.LearningResource>> getRoadmapResources({
    required int roadmapId,
    int? stepId,
  }) => caller.callServerEndpoint<List<_i4zs9yzc.LearningResource>>(
    'roadmap',
    'getRoadmapResources',
    {
      'roadmapId': roadmapId,
      'stepId': stepId,
    },
  );

  _ida.Future<_i4zs9yzc.LearningResource> attachResourceToStep({
    required int stepId,
    int? resourceId,
    String? title,
    String? description,
    String? resourceUrl,
    _ik53hty3.ResourceType? resourceType,
    _iu6xpx2v.TechnologyDomain? technologyDomain,
    String? sourceName,
    _i7nwkh45.EvidenceStatus? verificationStatus,
  }) => caller.callServerEndpoint<_i4zs9yzc.LearningResource>(
    'roadmap',
    'attachResourceToStep',
    {
      'stepId': stepId,
      'resourceId': resourceId,
      'title': title,
      'description': description,
      'resourceUrl': resourceUrl,
      'resourceType': resourceType,
      'technologyDomain': technologyDomain,
      'sourceName': sourceName,
      'verificationStatus': verificationStatus,
    },
  );
}

/// Strictly read-only, unauthenticated endpoint for **Guest Mode** exploration.
///
/// Security guarantees:
/// - Reads ONLY verified public RSS/Atom feeds and public opportunity APIs.
/// - Never creates fake accounts or persists guest data in PostgreSQL.
/// - Never reads or exposes any user's private records.
/// - Caches public results in memory briefly (5 min) to stay fast and respectful
///   of upstream public APIs.
/// {@category Endpoint}
class EndpointPublicExplore extends _isc.EndpointRef {
  EndpointPublicExplore(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'publicExplore';

  /// Returns recent public technology updates without touching user DB tables.
  _ida.Future<List<_imwdd6mx.TechnologyUpdate>> getPublicTechUpdates({
    _iu6xpx2v.TechnologyDomain? technologyDomain,
    String? searchQuery,
  }) => caller.callServerEndpoint<List<_imwdd6mx.TechnologyUpdate>>(
    'publicExplore',
    'getPublicTechUpdates',
    {
      'technologyDomain': technologyDomain,
      'searchQuery': searchQuery,
    },
  );

  /// Returns current public opportunities without touching user DB tables.
  _ida.Future<List<_i1wg0goe.OpportunityItem>> getPublicOpportunities({
    _ilqv2hmw.OpportunityKind? opportunityKind,
    _iu6xpx2v.TechnologyDomain? technologyDomain,
    bool? upcomingOnly,
  }) => caller.callServerEndpoint<List<_i1wg0goe.OpportunityItem>>(
    'publicExplore',
    'getPublicOpportunities',
    {
      'opportunityKind': opportunityKind,
      'technologyDomain': technologyDomain,
      'upcomingOnly': upcomingOnly,
    },
  );
}

/// Authenticated endpoint for storing, organizing, filtering, and searching
/// [TechnologyUpdate] records.
///
/// Delegates validation, URL normalization, duplicate checking, and storage to
/// [TechnologyUpdateService] so future source adapters and AI analysis modules
/// remain cleanly separated.
/// {@category Endpoint}
class EndpointTechnologyUpdate extends _isc.EndpointRef {
  EndpointTechnologyUpdate(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'technologyUpdate';

  /// Creates and stores a [TechnologyUpdate] scoped to the current user.
  ///
  /// Client requests cannot assign [EvidenceStatus.verified].
  _ida.Future<_imwdd6mx.TechnologyUpdate> createTechnologyUpdate({
    required String title,
    required String summary,
    required String content,
    required String sourceName,
    required String sourceUrl,
    DateTime? publishedAt,
    DateTime? discoveredAt,
    required _iu6xpx2v.TechnologyDomain technologyDomain,
    List<String>? tags,
    String? relevanceDescription,
    _i7nwkh45.EvidenceStatus? evidenceStatus,
  }) => caller.callServerEndpoint<_imwdd6mx.TechnologyUpdate>(
    'technologyUpdate',
    'createTechnologyUpdate',
    {
      'title': title,
      'summary': summary,
      'content': content,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'publishedAt': publishedAt,
      'discoveredAt': discoveredAt,
      'technologyDomain': technologyDomain,
      'tags': tags,
      'relevanceDescription': relevanceDescription,
      'evidenceStatus': evidenceStatus,
    },
  );

  /// Retrieves technology updates owned by the current user, with optional
  /// filters for [technologyDomain], [evidenceStatus], [searchQuery], and
  /// pagination ([limit], [offset]).
  _ida.Future<List<_imwdd6mx.TechnologyUpdate>> getTechnologyUpdates({
    _iu6xpx2v.TechnologyDomain? technologyDomain,
    _i7nwkh45.EvidenceStatus? evidenceStatus,
    String? searchQuery,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_imwdd6mx.TechnologyUpdate>>(
    'technologyUpdate',
    'getTechnologyUpdates',
    {
      'technologyDomain': technologyDomain,
      'evidenceStatus': evidenceStatus,
      'searchQuery': searchQuery,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Fetches a single [TechnologyUpdate] owned by the current user.
  _ida.Future<_imwdd6mx.TechnologyUpdate> getTechnologyUpdateById(int id) =>
      caller.callServerEndpoint<_imwdd6mx.TechnologyUpdate>(
        'technologyUpdate',
        'getTechnologyUpdateById',
        {'id': id},
      );

  /// Updates an existing [TechnologyUpdate] while preserving omitted fields.
  ///
  /// Recalculates `normalizedSourceUrl` and checks for duplicates before saving
  /// whenever [sourceUrl] changes. Client requests cannot assign
  /// [EvidenceStatus.verified].
  _ida.Future<_imwdd6mx.TechnologyUpdate> updateTechnologyUpdate({
    required int id,
    String? title,
    String? summary,
    String? content,
    String? sourceName,
    String? sourceUrl,
    DateTime? publishedAt,
    bool? clearPublishedAt,
    _iu6xpx2v.TechnologyDomain? technologyDomain,
    List<String>? tags,
    String? relevanceDescription,
    bool? clearRelevanceDescription,
    _i7nwkh45.EvidenceStatus? evidenceStatus,
  }) => caller.callServerEndpoint<_imwdd6mx.TechnologyUpdate>(
    'technologyUpdate',
    'updateTechnologyUpdate',
    {
      'id': id,
      'title': title,
      'summary': summary,
      'content': content,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'publishedAt': publishedAt,
      'clearPublishedAt': clearPublishedAt,
      'technologyDomain': technologyDomain,
      'tags': tags,
      'relevanceDescription': relevanceDescription,
      'clearRelevanceDescription': clearRelevanceDescription,
      'evidenceStatus': evidenceStatus,
    },
  );

  /// Deletes a [TechnologyUpdate] owned by the current user.
  _ida.Future<_imwdd6mx.TechnologyUpdate> deleteTechnologyUpdate(int id) =>
      caller.callServerEndpoint<_imwdd6mx.TechnologyUpdate>(
        'technologyUpdate',
        'deleteTechnologyUpdate',
        {'id': id},
      );

  /// Fetches real updates from the verified public RSS/Atom feed catalog and
  /// stores non-duplicate items for the authenticated user as `sourceProvided`.
  _ida.Future<_ihekyts7.FeedSyncSummary> syncPublicFeeds() =>
      caller.callServerEndpoint<_ihekyts7.FeedSyncSummary>(
        'technologyUpdate',
        'syncPublicFeeds',
        {},
      );

  /// Returns latest persisted sync status without triggering external fetches.
  _ida.Future<_ihekyts7.FeedSyncSummary> getFeedSyncStatus() =>
      caller.callServerEndpoint<_ihekyts7.FeedSyncSummary>(
        'technologyUpdate',
        'getFeedSyncStatus',
        {},
      );

  /// Generates a Gemini AI summary strictly from a single stored update owned
  /// by the authenticated user. Preserves source URL, date, and evidence status.
  _ida.Future<_imwdd6mx.TechnologyUpdate> summarizeTechnologyUpdateWithAi(
    int id,
  ) => caller.callServerEndpoint<_imwdd6mx.TechnologyUpdate>(
    'technologyUpdate',
    'summarizeTechnologyUpdateWithAi',
    {'id': id},
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAi ai = EndpointAi(this);

  late final EndpointAttachment attachment = EndpointAttachment(this);

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointGoogleIdp googleIdp = EndpointGoogleIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointDashboard dashboard = EndpointDashboard(this);

  late final EndpointDiagnostics diagnostics = EndpointDiagnostics(this);

  late final EndpointGrowth growth = EndpointGrowth(this);

  late final EndpointGuidance guidance = EndpointGuidance(this);

  late final EndpointIdea idea = EndpointIdea(this);

  late final EndpointLearningGoal learningGoal = EndpointLearningGoal(this);

  late final EndpointNotification notification = EndpointNotification(this);

  late final EndpointOpportunity opportunity = EndpointOpportunity(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointSkill skill = EndpointSkill(this);

  late final EndpointProjectIntelligence projectIntelligence =
      EndpointProjectIntelligence(this);

  late final EndpointRoadmap roadmap = EndpointRoadmap(this);

  late final EndpointPublicExplore publicExplore = EndpointPublicExplore(this);

  late final EndpointTechnologyUpdate technologyUpdate =
      EndpointTechnologyUpdate(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'ai': ai,
    'attachment': attachment,
    'emailIdp': emailIdp,
    'googleIdp': googleIdp,
    'jwtRefresh': jwtRefresh,
    'dashboard': dashboard,
    'diagnostics': diagnostics,
    'growth': growth,
    'guidance': guidance,
    'idea': idea,
    'learningGoal': learningGoal,
    'notification': notification,
    'opportunity': opportunity,
    'profile': profile,
    'skill': skill,
    'projectIntelligence': projectIntelligence,
    'roadmap': roadmap,
    'publicExplore': publicExplore,
    'technologyUpdate': technologyUpdate,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
