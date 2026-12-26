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
import 'dart:typed_data' as _idt;
import 'package:hello_serverpod_server/src/generated/attachments/attachment_category.dart'
    as _ia5m9tj0;
import 'package:hello_serverpod_server/src/generated/attachments/attachment_entity_type.dart'
    as _ijw4ty9k;
import 'package:hello_serverpod_server/src/generated/future_calls.dart'
    as _i14fmroj;
import 'package:hello_serverpod_server/src/generated/growth_intelligence/growth_milestone_status.dart'
    as _i8b46ahy;
import 'package:hello_serverpod_server/src/generated/guidance/recommendation_priority.dart'
    as _i8i5fi1z;
import 'package:hello_serverpod_server/src/generated/guidance/recommendation_status.dart'
    as _i0eas3y7;
import 'package:hello_serverpod_server/src/generated/guidance/recommendation_type.dart'
    as _iyljz4z9;
import 'package:hello_serverpod_server/src/generated/learning_goals/goal_status.dart'
    as _icb58tlp;
import 'package:hello_serverpod_server/src/generated/notifications/digest_cadence.dart'
    as _ix2vbvvv;
import 'package:hello_serverpod_server/src/generated/notifications/notification_category.dart'
    as _ibyz7r7r;
import 'package:hello_serverpod_server/src/generated/notifications/notification_priority.dart'
    as _ihm37auc;
import 'package:hello_serverpod_server/src/generated/opportunity_intelligence/opportunity_kind.dart'
    as _ijrvg5zc;
import 'package:hello_serverpod_server/src/generated/opportunity_intelligence/opportunity_status.dart'
    as _i8ng6cos;
import 'package:hello_serverpod_server/src/generated/profile/experience_level.dart'
    as _iuop1b7g;
import 'package:hello_serverpod_server/src/generated/profile/guidance_style_preference.dart'
    as _iipjkomw;
import 'package:hello_serverpod_server/src/generated/profile/skill_evidence_type.dart'
    as _i1nvrxmk;
import 'package:hello_serverpod_server/src/generated/profile/skill_verification_status.dart'
    as _ism4b3i4;
import 'package:hello_serverpod_server/src/generated/profile/update_cadence_preference.dart'
    as _igiimqn7;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_analysis_type.dart'
    as _id3kba7n;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_plan_status.dart'
    as _iao1p9wa;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_stage.dart'
    as _irulmyh9;
import 'package:hello_serverpod_server/src/generated/roadmap/resource_type.dart'
    as _im661jld;
import 'package:hello_serverpod_server/src/generated/roadmap/roadmap_status.dart'
    as _isxyf2cb;
import 'package:hello_serverpod_server/src/generated/roadmap/roadmap_step_status.dart'
    as _irr9e7ip;
import 'package:hello_serverpod_server/src/generated/technology_intelligence/evidence_status.dart'
    as _ivvosniv;
import 'package:hello_serverpod_server/src/generated/technology_intelligence/technology_domain.dart'
    as _izw8rhz3;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../ai/ai_endpoint.dart' as _i4qeki52;
import '../attachments/attachment_endpoint.dart' as _iq7hrylv;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/google_idp_endpoint.dart' as _i71axiz0;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../dashboard/dashboard_endpoint.dart' as _izwoh05q;
import '../diagnostics/diagnostics_endpoint.dart' as _i80y0535;
import '../growth_intelligence/growth_endpoint.dart' as _ini1yb7l;
import '../guidance/guidance_endpoint.dart' as _ii837vig;
import '../ideas/idea_endpoint.dart' as _i4cjlrah;
import '../learning_goals/learning_goal_endpoint.dart' as _igvc8vdx;
import '../notifications/notification_endpoint.dart' as _ibyw8x7k;
import '../opportunity_intelligence/opportunity_endpoint.dart' as _i3pxk25c;
import '../profile/profile_endpoint.dart' as _i6ky944g;
import '../profile/skill_endpoint.dart' as _i2t3cvsx;
import '../project_intelligence/project_intelligence_endpoint.dart'
    as _in97i0u7;
import '../roadmap/roadmap_endpoint.dart' as _iidudrc8;
import '../shared/public_explore_endpoint.dart' as _it13t41w;
import '../technology_intelligence/technology_update_endpoint.dart'
    as _i97t87ul;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'ai': _i4qeki52.AiEndpoint()
        ..initialize(
          server,
          'ai',
          null,
        ),
      'attachment': _iq7hrylv.AttachmentEndpoint()
        ..initialize(
          server,
          'attachment',
          null,
        ),
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'googleIdp': _i71axiz0.GoogleIdpEndpoint()
        ..initialize(
          server,
          'googleIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'dashboard': _izwoh05q.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'diagnostics': _i80y0535.DiagnosticsEndpoint()
        ..initialize(
          server,
          'diagnostics',
          null,
        ),
      'growth': _ini1yb7l.GrowthEndpoint()
        ..initialize(
          server,
          'growth',
          null,
        ),
      'guidance': _ii837vig.GuidanceEndpoint()
        ..initialize(
          server,
          'guidance',
          null,
        ),
      'idea': _i4cjlrah.IdeaEndpoint()
        ..initialize(
          server,
          'idea',
          null,
        ),
      'learningGoal': _igvc8vdx.LearningGoalEndpoint()
        ..initialize(
          server,
          'learningGoal',
          null,
        ),
      'notification': _ibyw8x7k.NotificationEndpoint()
        ..initialize(
          server,
          'notification',
          null,
        ),
      'opportunity': _i3pxk25c.OpportunityEndpoint()
        ..initialize(
          server,
          'opportunity',
          null,
        ),
      'profile': _i6ky944g.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'skill': _i2t3cvsx.SkillEndpoint()
        ..initialize(
          server,
          'skill',
          null,
        ),
      'projectIntelligence': _in97i0u7.ProjectIntelligenceEndpoint()
        ..initialize(
          server,
          'projectIntelligence',
          null,
        ),
      'roadmap': _iidudrc8.RoadmapEndpoint()
        ..initialize(
          server,
          'roadmap',
          null,
        ),
      'publicExplore': _it13t41w.PublicExploreEndpoint()
        ..initialize(
          server,
          'publicExplore',
          null,
        ),
      'technologyUpdate': _i97t87ul.TechnologyUpdateEndpoint()
        ..initialize(
          server,
          'technologyUpdate',
          null,
        ),
    };
    connectors['ai'] = _is.EndpointConnector(
      name: 'ai',
      endpoint: endpoints['ai']!,
      methodConnectors: {
        'getStatus': _is.MethodConnector(
          name: 'getStatus',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ai'] as _i4qeki52.AiEndpoint).getStatus(session),
        ),
      },
    );
    connectors['attachment'] = _is.EndpointConnector(
      name: 'attachment',
      endpoint: endpoints['attachment']!,
      methodConnectors: {
        'requestDirectUpload': _is.MethodConnector(
          name: 'requestDirectUpload',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ia5m9tj0.AttachmentCategory>(),
              nullable: false,
            ),
            'entityType': _is.ParameterDescription(
              name: 'entityType',
              type: _is.getType<_ijw4ty9k.AttachmentEntityType>(),
              nullable: false,
            ),
            'entityId': _is.ParameterDescription(
              name: 'entityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'declaredSizeBytes': _is.ParameterDescription(
              name: 'declaredSizeBytes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['attachment'] as _iq7hrylv.AttachmentEndpoint)
                      .requestDirectUpload(
                        session,
                        category: params['category'],
                        entityType: params['entityType'],
                        entityId: params['entityId'],
                        fileName: params['fileName'],
                        mimeType: params['mimeType'],
                        declaredSizeBytes: params['declaredSizeBytes'],
                      ),
        ),
        'confirmDirectUpload': _is.MethodConnector(
          name: 'confirmDirectUpload',
          params: {
            'storagePath': _is.ParameterDescription(
              name: 'storagePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ia5m9tj0.AttachmentCategory>(),
              nullable: false,
            ),
            'entityType': _is.ParameterDescription(
              name: 'entityType',
              type: _is.getType<_ijw4ty9k.AttachmentEntityType>(),
              nullable: false,
            ),
            'entityId': _is.ParameterDescription(
              name: 'entityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'originalFileName': _is.ParameterDescription(
              name: 'originalFileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['attachment'] as _iq7hrylv.AttachmentEndpoint)
                      .confirmDirectUpload(
                        session,
                        storagePath: params['storagePath'],
                        category: params['category'],
                        entityType: params['entityType'],
                        entityId: params['entityId'],
                        originalFileName: params['originalFileName'],
                        mimeType: params['mimeType'],
                        description: params['description'],
                      ),
        ),
        'uploadInlineAttachment': _is.MethodConnector(
          name: 'uploadInlineAttachment',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ia5m9tj0.AttachmentCategory>(),
              nullable: false,
            ),
            'entityType': _is.ParameterDescription(
              name: 'entityType',
              type: _is.getType<_ijw4ty9k.AttachmentEntityType>(),
              nullable: false,
            ),
            'entityId': _is.ParameterDescription(
              name: 'entityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['attachment'] as _iq7hrylv.AttachmentEndpoint)
                      .uploadInlineAttachment(
                        session,
                        category: params['category'],
                        entityType: params['entityType'],
                        entityId: params['entityId'],
                        fileName: params['fileName'],
                        mimeType: params['mimeType'],
                        bytes: params['bytes'],
                        description: params['description'],
                      ),
        ),
        'getAttachments': _is.MethodConnector(
          name: 'getAttachments',
          params: {
            'entityType': _is.ParameterDescription(
              name: 'entityType',
              type: _is.getType<_ijw4ty9k.AttachmentEntityType?>(),
              nullable: true,
            ),
            'entityId': _is.ParameterDescription(
              name: 'entityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ia5m9tj0.AttachmentCategory?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['attachment'] as _iq7hrylv.AttachmentEndpoint)
                      .getAttachments(
                        session,
                        entityType: params['entityType'],
                        entityId: params['entityId'],
                        category: params['category'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'downloadAttachment': _is.MethodConnector(
          name: 'downloadAttachment',
          params: {
            'attachmentId': _is.ParameterDescription(
              name: 'attachmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['attachment'] as _iq7hrylv.AttachmentEndpoint)
                      .downloadAttachment(
                        session,
                        params['attachmentId'],
                      ),
        ),
        'deleteAttachment': _is.MethodConnector(
          name: 'deleteAttachment',
          params: {
            'attachmentId': _is.ParameterDescription(
              name: 'attachmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['attachment'] as _iq7hrylv.AttachmentEndpoint)
                      .deleteAttachment(
                        session,
                        params['attachmentId'],
                      ),
        ),
      },
    );
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['googleIdp'] = _is.EndpointConnector(
      name: 'googleIdp',
      endpoint: endpoints['googleIdp']!,
      methodConnectors: {
        'isConfigured': _is.MethodConnector(
          name: 'isConfigured',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['googleIdp'] as _i71axiz0.GoogleIdpEndpoint)
                  .isConfigured(session),
        ),
        'getPublicClientId': _is.MethodConnector(
          name: 'getPublicClientId',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['googleIdp'] as _i71axiz0.GoogleIdpEndpoint)
                  .getPublicClientId(session),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'idToken': _is.ParameterDescription(
              name: 'idToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'accessToken': _is.ParameterDescription(
              name: 'accessToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['googleIdp'] as _i71axiz0.GoogleIdpEndpoint).login(
                    session,
                    idToken: params['idToken'],
                    accessToken: params['accessToken'],
                  ),
        ),
        'loginWithCode': _is.MethodConnector(
          name: 'loginWithCode',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'codeVerifier': _is.ParameterDescription(
              name: 'codeVerifier',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'redirectUri': _is.ParameterDescription(
              name: 'redirectUri',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['googleIdp'] as _i71axiz0.GoogleIdpEndpoint)
                  .loginWithCode(
                    session,
                    code: params['code'],
                    codeVerifier: params['codeVerifier'],
                    redirectUri: params['redirectUri'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['googleIdp'] as _i71axiz0.GoogleIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['dashboard'] = _is.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'getDashboardSnapshot': _is.MethodConnector(
          name: 'getDashboardSnapshot',
          params: {
            'forceRefresh': _is.ParameterDescription(
              name: 'forceRefresh',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _izwoh05q.DashboardEndpoint)
                  .getDashboardSnapshot(
                    session,
                    forceRefresh: params['forceRefresh'],
                  ),
        ),
        'refreshDashboardInsights': _is.MethodConnector(
          name: 'refreshDashboardInsights',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _izwoh05q.DashboardEndpoint)
                  .refreshDashboardInsights(session),
        ),
        'getInsightHistory': _is.MethodConnector(
          name: 'getInsightHistory',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _izwoh05q.DashboardEndpoint)
                  .getInsightHistory(
                    session,
                    limit: params['limit'],
                  ),
        ),
      },
    );
    connectors['diagnostics'] = _is.EndpointConnector(
      name: 'diagnostics',
      endpoint: endpoints['diagnostics']!,
      methodConnectors: {
        'getSystemHealth': _is.MethodConnector(
          name: 'getSystemHealth',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['diagnostics'] as _i80y0535.DiagnosticsEndpoint)
                      .getSystemHealth(session),
        ),
      },
    );
    connectors['growth'] = _is.EndpointConnector(
      name: 'growth',
      endpoint: endpoints['growth']!,
      methodConnectors: {
        'createMilestone': _is.MethodConnector(
          name: 'createMilestone',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetDate': _is.ParameterDescription(
              name: 'targetDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i8b46ahy.GrowthMilestoneStatus?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedRoadmapStepId': _is.ParameterDescription(
              name: 'relatedRoadmapStepId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedProjectWorkspaceId': _is.ParameterDescription(
              name: 'relatedProjectWorkspaceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'reflectionNote': _is.ParameterDescription(
              name: 'reflectionNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .createMilestone(
                    session,
                    title: params['title'],
                    description: params['description'],
                    targetDate: params['targetDate'],
                    status: params['status'],
                    relatedLearningGoalId: params['relatedLearningGoalId'],
                    relatedRoadmapStepId: params['relatedRoadmapStepId'],
                    relatedProjectWorkspaceId:
                        params['relatedProjectWorkspaceId'],
                    reflectionNote: params['reflectionNote'],
                  ),
        ),
        'getMilestones': _is.MethodConnector(
          name: 'getMilestones',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i8b46ahy.GrowthMilestoneStatus?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedProjectWorkspaceId': _is.ParameterDescription(
              name: 'relatedProjectWorkspaceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .getMilestones(
                    session,
                    status: params['status'],
                    relatedLearningGoalId: params['relatedLearningGoalId'],
                    relatedProjectWorkspaceId:
                        params['relatedProjectWorkspaceId'],
                  ),
        ),
        'updateMilestone': _is.MethodConnector(
          name: 'updateMilestone',
          params: {
            'milestoneId': _is.ParameterDescription(
              name: 'milestoneId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'targetDate': _is.ParameterDescription(
              name: 'targetDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'clearTargetDate': _is.ParameterDescription(
              name: 'clearTargetDate',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i8b46ahy.GrowthMilestoneStatus?>(),
              nullable: true,
            ),
            'reflectionNote': _is.ParameterDescription(
              name: 'reflectionNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .updateMilestone(
                    session,
                    milestoneId: params['milestoneId'],
                    title: params['title'],
                    description: params['description'],
                    targetDate: params['targetDate'],
                    clearTargetDate: params['clearTargetDate'],
                    status: params['status'],
                    reflectionNote: params['reflectionNote'],
                  ),
        ),
        'updateMilestoneStatus': _is.MethodConnector(
          name: 'updateMilestoneStatus',
          params: {
            'milestoneId': _is.ParameterDescription(
              name: 'milestoneId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i8b46ahy.GrowthMilestoneStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .updateMilestoneStatus(
                    session,
                    params['milestoneId'],
                    params['status'],
                  ),
        ),
        'submitEvidence': _is.MethodConnector(
          name: 'submitEvidence',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'evidenceType': _is.ParameterDescription(
              name: 'evidenceType',
              type: _is.getType<_i1nvrxmk.SkillEvidenceType>(),
              nullable: false,
            ),
            'evidenceReference': _is.ParameterDescription(
              name: 'evidenceReference',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'verificationStatus': _is.ParameterDescription(
              name: 'verificationStatus',
              type: _is.getType<_ism4b3i4.SkillVerificationStatus?>(),
              nullable: true,
            ),
            'userFeedbackNote': _is.ParameterDescription(
              name: 'userFeedbackNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'relatedSkillId': _is.ParameterDescription(
              name: 'relatedSkillId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedRoadmapStepId': _is.ParameterDescription(
              name: 'relatedRoadmapStepId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedProjectWorkspaceId': _is.ParameterDescription(
              name: 'relatedProjectWorkspaceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedMilestoneId': _is.ParameterDescription(
              name: 'relatedMilestoneId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .submitEvidence(
                    session,
                    title: params['title'],
                    description: params['description'],
                    evidenceType: params['evidenceType'],
                    evidenceReference: params['evidenceReference'],
                    verificationStatus: params['verificationStatus'],
                    userFeedbackNote: params['userFeedbackNote'],
                    relatedSkillId: params['relatedSkillId'],
                    relatedLearningGoalId: params['relatedLearningGoalId'],
                    relatedRoadmapStepId: params['relatedRoadmapStepId'],
                    relatedProjectWorkspaceId:
                        params['relatedProjectWorkspaceId'],
                    relatedMilestoneId: params['relatedMilestoneId'],
                  ),
        ),
        'getEvidenceList': _is.MethodConnector(
          name: 'getEvidenceList',
          params: {
            'evidenceType': _is.ParameterDescription(
              name: 'evidenceType',
              type: _is.getType<_i1nvrxmk.SkillEvidenceType?>(),
              nullable: true,
            ),
            'verificationStatus': _is.ParameterDescription(
              name: 'verificationStatus',
              type: _is.getType<_ism4b3i4.SkillVerificationStatus?>(),
              nullable: true,
            ),
            'relatedSkillId': _is.ParameterDescription(
              name: 'relatedSkillId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedRoadmapStepId': _is.ParameterDescription(
              name: 'relatedRoadmapStepId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedProjectWorkspaceId': _is.ParameterDescription(
              name: 'relatedProjectWorkspaceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedMilestoneId': _is.ParameterDescription(
              name: 'relatedMilestoneId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .getEvidenceList(
                    session,
                    evidenceType: params['evidenceType'],
                    verificationStatus: params['verificationStatus'],
                    relatedSkillId: params['relatedSkillId'],
                    relatedLearningGoalId: params['relatedLearningGoalId'],
                    relatedRoadmapStepId: params['relatedRoadmapStepId'],
                    relatedProjectWorkspaceId:
                        params['relatedProjectWorkspaceId'],
                    relatedMilestoneId: params['relatedMilestoneId'],
                  ),
        ),
        'updateEvidence': _is.MethodConnector(
          name: 'updateEvidence',
          params: {
            'evidenceId': _is.ParameterDescription(
              name: 'evidenceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'evidenceType': _is.ParameterDescription(
              name: 'evidenceType',
              type: _is.getType<_i1nvrxmk.SkillEvidenceType?>(),
              nullable: true,
            ),
            'evidenceReference': _is.ParameterDescription(
              name: 'evidenceReference',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'clearEvidenceReference': _is.ParameterDescription(
              name: 'clearEvidenceReference',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'verificationStatus': _is.ParameterDescription(
              name: 'verificationStatus',
              type: _is.getType<_ism4b3i4.SkillVerificationStatus?>(),
              nullable: true,
            ),
            'userFeedbackNote': _is.ParameterDescription(
              name: 'userFeedbackNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'auditNote': _is.ParameterDescription(
              name: 'auditNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .updateEvidence(
                    session,
                    evidenceId: params['evidenceId'],
                    title: params['title'],
                    description: params['description'],
                    evidenceType: params['evidenceType'],
                    evidenceReference: params['evidenceReference'],
                    clearEvidenceReference: params['clearEvidenceReference'],
                    verificationStatus: params['verificationStatus'],
                    userFeedbackNote: params['userFeedbackNote'],
                    auditNote: params['auditNote'],
                  ),
        ),
        'getEvidenceAuditTrail': _is.MethodConnector(
          name: 'getEvidenceAuditTrail',
          params: {
            'evidenceId': _is.ParameterDescription(
              name: 'evidenceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .getEvidenceAuditTrail(
                    session,
                    params['evidenceId'],
                  ),
        ),
        'recordSkillHistorySnapshot': _is.MethodConnector(
          name: 'recordSkillHistorySnapshot',
          params: {
            'skillId': _is.ParameterDescription(
              name: 'skillId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'changeNote': _is.ParameterDescription(
              name: 'changeNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .recordSkillHistorySnapshot(
                    session,
                    params['skillId'],
                    changeNote: params['changeNote'],
                  ),
        ),
        'getSkillHistory': _is.MethodConnector(
          name: 'getSkillHistory',
          params: {
            'skillId': _is.ParameterDescription(
              name: 'skillId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .getSkillHistory(
                    session,
                    skillId: params['skillId'],
                  ),
        ),
        'getGrowthSummary': _is.MethodConnector(
          name: 'getGrowthSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['growth'] as _ini1yb7l.GrowthEndpoint)
                  .getGrowthSummary(session),
        ),
      },
    );
    connectors['guidance'] = _is.EndpointConnector(
      name: 'guidance',
      endpoint: endpoints['guidance']!,
      methodConnectors: {
        'getRecommendations': _is.MethodConnector(
          name: 'getRecommendations',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i0eas3y7.RecommendationStatus?>(),
              nullable: true,
            ),
            'recommendationType': _is.ParameterDescription(
              name: 'recommendationType',
              type: _is.getType<_iyljz4z9.RecommendationType?>(),
              nullable: true,
            ),
            'priority': _is.ParameterDescription(
              name: 'priority',
              type: _is.getType<_i8i5fi1z.RecommendationPriority?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guidance'] as _ii837vig.GuidanceEndpoint)
                  .getRecommendations(
                    session,
                    status: params['status'],
                    recommendationType: params['recommendationType'],
                    priority: params['priority'],
                  ),
        ),
        'getRecommendationById': _is.MethodConnector(
          name: 'getRecommendationById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guidance'] as _ii837vig.GuidanceEndpoint)
                  .getRecommendationById(
                    session,
                    params['id'],
                  ),
        ),
        'generateRecommendations': _is.MethodConnector(
          name: 'generateRecommendations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guidance'] as _ii837vig.GuidanceEndpoint)
                  .generateRecommendations(session),
        ),
        'generateAiRecommendations': _is.MethodConnector(
          name: 'generateAiRecommendations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guidance'] as _ii837vig.GuidanceEndpoint)
                  .generateAiRecommendations(session),
        ),
        'refreshRecommendations': _is.MethodConnector(
          name: 'refreshRecommendations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guidance'] as _ii837vig.GuidanceEndpoint)
                  .refreshRecommendations(session),
        ),
        'updateRecommendationStatus': _is.MethodConnector(
          name: 'updateRecommendationStatus',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i0eas3y7.RecommendationStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guidance'] as _ii837vig.GuidanceEndpoint)
                  .updateRecommendationStatus(
                    session,
                    params['id'],
                    params['status'],
                  ),
        ),
        'dismissRecommendation': _is.MethodConnector(
          name: 'dismissRecommendation',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guidance'] as _ii837vig.GuidanceEndpoint)
                  .dismissRecommendation(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['idea'] = _is.EndpointConnector(
      name: 'idea',
      endpoint: endpoints['idea']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['idea'] as _i4cjlrah.IdeaEndpoint).create(
                session,
                params['title'],
                params['category'],
              ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['idea'] as _i4cjlrah.IdeaEndpoint).list(session),
        ),
        'random': _is.MethodConnector(
          name: 'random',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['idea'] as _i4cjlrah.IdeaEndpoint).random(session),
        ),
      },
    );
    connectors['learningGoal'] = _is.EndpointConnector(
      name: 'learningGoal',
      endpoint: endpoints['learningGoal']!,
      methodConnectors: {
        'createGoal': _is.MethodConnector(
          name: 'createGoal',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetDate': _is.ParameterDescription(
              name: 'targetDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_icb58tlp.GoalStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['learningGoal'] as _igvc8vdx.LearningGoalEndpoint)
                      .createGoal(
                        session,
                        title: params['title'],
                        description: params['description'],
                        category: params['category'],
                        targetDate: params['targetDate'],
                        status: params['status'],
                      ),
        ),
        'getAllGoals': _is.MethodConnector(
          name: 'getAllGoals',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_icb58tlp.GoalStatus?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['learningGoal'] as _igvc8vdx.LearningGoalEndpoint)
                      .getAllGoals(
                        session,
                        status: params['status'],
                        category: params['category'],
                      ),
        ),
        'getGoalById': _is.MethodConnector(
          name: 'getGoalById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['learningGoal'] as _igvc8vdx.LearningGoalEndpoint)
                      .getGoalById(
                        session,
                        params['id'],
                      ),
        ),
        'updateGoal': _is.MethodConnector(
          name: 'updateGoal',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'targetDate': _is.ParameterDescription(
              name: 'targetDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_icb58tlp.GoalStatus?>(),
              nullable: true,
            ),
            'clearTargetDate': _is.ParameterDescription(
              name: 'clearTargetDate',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['learningGoal'] as _igvc8vdx.LearningGoalEndpoint)
                      .updateGoal(
                        session,
                        id: params['id'],
                        title: params['title'],
                        description: params['description'],
                        category: params['category'],
                        targetDate: params['targetDate'],
                        status: params['status'],
                        clearTargetDate: params['clearTargetDate'],
                      ),
        ),
        'updateGoalStatus': _is.MethodConnector(
          name: 'updateGoalStatus',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_icb58tlp.GoalStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['learningGoal'] as _igvc8vdx.LearningGoalEndpoint)
                      .updateGoalStatus(
                        session,
                        params['id'],
                        params['status'],
                      ),
        ),
        'deleteGoal': _is.MethodConnector(
          name: 'deleteGoal',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['learningGoal'] as _igvc8vdx.LearningGoalEndpoint)
                      .deleteGoal(
                        session,
                        params['id'],
                      ),
        ),
      },
    );
    connectors['notification'] = _is.EndpointConnector(
      name: 'notification',
      endpoint: endpoints['notification']!,
      methodConnectors: {
        'getNotifications': _is.MethodConnector(
          name: 'getNotifications',
          params: {
            'isRead': _is.ParameterDescription(
              name: 'isRead',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ibyz7r7r.NotificationCategory?>(),
              nullable: true,
            ),
            'priority': _is.ParameterDescription(
              name: 'priority',
              type: _is.getType<_ihm37auc.NotificationPriority?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .getNotifications(
                        session,
                        isRead: params['isRead'],
                        category: params['category'],
                        priority: params['priority'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getNotificationById': _is.MethodConnector(
          name: 'getNotificationById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .getNotificationById(
                        session,
                        params['id'],
                      ),
        ),
        'markAsRead': _is.MethodConnector(
          name: 'markAsRead',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .markAsRead(
                        session,
                        params['id'],
                      ),
        ),
        'markAllAsRead': _is.MethodConnector(
          name: 'markAllAsRead',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .markAllAsRead(session),
        ),
        'getDigests': _is.MethodConnector(
          name: 'getDigests',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .getDigests(session),
        ),
        'getScheduleSettings': _is.MethodConnector(
          name: 'getScheduleSettings',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .getScheduleSettings(session),
        ),
        'updateScheduleSettings': _is.MethodConnector(
          name: 'updateScheduleSettings',
          params: {
            'timezoneOffsetMinutes': _is.ParameterDescription(
              name: 'timezoneOffsetMinutes',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'timezoneName': _is.ParameterDescription(
              name: 'timezoneName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'quietHoursEnabled': _is.ParameterDescription(
              name: 'quietHoursEnabled',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'quietHoursStartHour': _is.ParameterDescription(
              name: 'quietHoursStartHour',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'quietHoursEndHour': _is.ParameterDescription(
              name: 'quietHoursEndHour',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'digestCadence': _is.ParameterDescription(
              name: 'digestCadence',
              type: _is.getType<_ix2vbvvv.DigestCadence?>(),
              nullable: true,
            ),
            'dailyDigestHourLocal': _is.ParameterDescription(
              name: 'dailyDigestHourLocal',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'weeklyDigestWeekday': _is.ParameterDescription(
              name: 'weeklyDigestWeekday',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .updateScheduleSettings(
                        session,
                        timezoneOffsetMinutes: params['timezoneOffsetMinutes'],
                        timezoneName: params['timezoneName'],
                        quietHoursEnabled: params['quietHoursEnabled'],
                        quietHoursStartHour: params['quietHoursStartHour'],
                        quietHoursEndHour: params['quietHoursEndHour'],
                        digestCadence: params['digestCadence'],
                        dailyDigestHourLocal: params['dailyDigestHourLocal'],
                        weeklyDigestWeekday: params['weeklyDigestWeekday'],
                      ),
        ),
        'getDeliveryAttempts': _is.MethodConnector(
          name: 'getDeliveryAttempts',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .getDeliveryAttempts(
                        session,
                        params['notificationId'],
                      ),
        ),
        'refreshMyNotifications': _is.MethodConnector(
          name: 'refreshMyNotifications',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .refreshMyNotifications(session),
        ),
        'generateMyDigestNow': _is.MethodConnector(
          name: 'generateMyDigestNow',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .generateMyDigestNow(session),
        ),
        'registerDeviceToken': _is.MethodConnector(
          name: 'registerDeviceToken',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'platform': _is.ParameterDescription(
              name: 'platform',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'appVersion': _is.ParameterDescription(
              name: 'appVersion',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .registerDeviceToken(
                        session,
                        token: params['token'],
                        platform: params['platform'],
                        appVersion: params['appVersion'],
                      ),
        ),
        'removeDeviceToken': _is.MethodConnector(
          name: 'removeDeviceToken',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                      .removeDeviceToken(
                        session,
                        token: params['token'],
                      ),
        ),
        'subscribeNotifications': _is.MethodStreamConnector(
          name: 'subscribeNotifications',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['notification'] as _ibyw8x7k.NotificationEndpoint)
                  .subscribeNotifications(session),
        ),
      },
    );
    connectors['opportunity'] = _is.EndpointConnector(
      name: 'opportunity',
      endpoint: endpoints['opportunity']!,
      methodConnectors: {
        'createOpportunity': _is.MethodConnector(
          name: 'createOpportunity',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'organization': _is.ParameterDescription(
              name: 'organization',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'opportunityKind': _is.ParameterDescription(
              name: 'opportunityKind',
              type: _is.getType<_ijrvg5zc.OpportunityKind>(),
              nullable: false,
            ),
            'technologyDomain': _is.ParameterDescription(
              name: 'technologyDomain',
              type: _is.getType<_izw8rhz3.TechnologyDomain>(),
              nullable: false,
            ),
            'sourceName': _is.ParameterDescription(
              name: 'sourceName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sourceUrl': _is.ParameterDescription(
              name: 'sourceUrl',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'applicationDeadline': _is.ParameterDescription(
              name: 'applicationDeadline',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'eventStartDate': _is.ParameterDescription(
              name: 'eventStartDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'eventEndDate': _is.ParameterDescription(
              name: 'eventEndDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'eligibilityCriteria': _is.ParameterDescription(
              name: 'eligibilityCriteria',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'requiredSkills': _is.ParameterDescription(
              name: 'requiredSkills',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'locationMode': _is.ParameterDescription(
              name: 'locationMode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i8ng6cos.OpportunityStatus?>(),
              nullable: true,
            ),
            'applicationNotes': _is.ParameterDescription(
              name: 'applicationNotes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedProjectWorkspaceId': _is.ParameterDescription(
              name: 'relatedProjectWorkspaceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .createOpportunity(
                        session,
                        title: params['title'],
                        organization: params['organization'],
                        description: params['description'],
                        opportunityKind: params['opportunityKind'],
                        technologyDomain: params['technologyDomain'],
                        sourceName: params['sourceName'],
                        sourceUrl: params['sourceUrl'],
                        applicationDeadline: params['applicationDeadline'],
                        eventStartDate: params['eventStartDate'],
                        eventEndDate: params['eventEndDate'],
                        eligibilityCriteria: params['eligibilityCriteria'],
                        requiredSkills: params['requiredSkills'],
                        locationMode: params['locationMode'],
                        status: params['status'],
                        applicationNotes: params['applicationNotes'],
                        relatedLearningGoalId: params['relatedLearningGoalId'],
                        relatedProjectWorkspaceId:
                            params['relatedProjectWorkspaceId'],
                      ),
        ),
        'getOpportunities': _is.MethodConnector(
          name: 'getOpportunities',
          params: {
            'opportunityKind': _is.ParameterDescription(
              name: 'opportunityKind',
              type: _is.getType<_ijrvg5zc.OpportunityKind?>(),
              nullable: true,
            ),
            'technologyDomain': _is.ParameterDescription(
              name: 'technologyDomain',
              type: _is.getType<_izw8rhz3.TechnologyDomain?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i8ng6cos.OpportunityStatus?>(),
              nullable: true,
            ),
            'upcomingOnly': _is.ParameterDescription(
              name: 'upcomingOnly',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .getOpportunities(
                        session,
                        opportunityKind: params['opportunityKind'],
                        technologyDomain: params['technologyDomain'],
                        status: params['status'],
                        upcomingOnly: params['upcomingOnly'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getOpportunityById': _is.MethodConnector(
          name: 'getOpportunityById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .getOpportunityById(
                        session,
                        params['id'],
                      ),
        ),
        'updateOpportunity': _is.MethodConnector(
          name: 'updateOpportunity',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'organization': _is.ParameterDescription(
              name: 'organization',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'opportunityKind': _is.ParameterDescription(
              name: 'opportunityKind',
              type: _is.getType<_ijrvg5zc.OpportunityKind?>(),
              nullable: true,
            ),
            'technologyDomain': _is.ParameterDescription(
              name: 'technologyDomain',
              type: _is.getType<_izw8rhz3.TechnologyDomain?>(),
              nullable: true,
            ),
            'sourceName': _is.ParameterDescription(
              name: 'sourceName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sourceUrl': _is.ParameterDescription(
              name: 'sourceUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'applicationDeadline': _is.ParameterDescription(
              name: 'applicationDeadline',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'clearApplicationDeadline': _is.ParameterDescription(
              name: 'clearApplicationDeadline',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'eventStartDate': _is.ParameterDescription(
              name: 'eventStartDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'eventEndDate': _is.ParameterDescription(
              name: 'eventEndDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'eligibilityCriteria': _is.ParameterDescription(
              name: 'eligibilityCriteria',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'requiredSkills': _is.ParameterDescription(
              name: 'requiredSkills',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'locationMode': _is.ParameterDescription(
              name: 'locationMode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'applicationNotes': _is.ParameterDescription(
              name: 'applicationNotes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'clearRelatedLearningGoal': _is.ParameterDescription(
              name: 'clearRelatedLearningGoal',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'relatedProjectWorkspaceId': _is.ParameterDescription(
              name: 'relatedProjectWorkspaceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'clearRelatedProjectWorkspace': _is.ParameterDescription(
              name: 'clearRelatedProjectWorkspace',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .updateOpportunity(
                        session,
                        id: params['id'],
                        title: params['title'],
                        organization: params['organization'],
                        description: params['description'],
                        opportunityKind: params['opportunityKind'],
                        technologyDomain: params['technologyDomain'],
                        sourceName: params['sourceName'],
                        sourceUrl: params['sourceUrl'],
                        applicationDeadline: params['applicationDeadline'],
                        clearApplicationDeadline:
                            params['clearApplicationDeadline'],
                        eventStartDate: params['eventStartDate'],
                        eventEndDate: params['eventEndDate'],
                        eligibilityCriteria: params['eligibilityCriteria'],
                        requiredSkills: params['requiredSkills'],
                        locationMode: params['locationMode'],
                        applicationNotes: params['applicationNotes'],
                        relatedLearningGoalId: params['relatedLearningGoalId'],
                        clearRelatedLearningGoal:
                            params['clearRelatedLearningGoal'],
                        relatedProjectWorkspaceId:
                            params['relatedProjectWorkspaceId'],
                        clearRelatedProjectWorkspace:
                            params['clearRelatedProjectWorkspace'],
                      ),
        ),
        'updateOpportunityStatus': _is.MethodConnector(
          name: 'updateOpportunityStatus',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i8ng6cos.OpportunityStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .updateOpportunityStatus(
                        session,
                        params['id'],
                        params['status'],
                      ),
        ),
        'deleteOpportunity': _is.MethodConnector(
          name: 'deleteOpportunity',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .deleteOpportunity(
                        session,
                        params['id'],
                      ),
        ),
        'assessOpportunityAlignment': _is.MethodConnector(
          name: 'assessOpportunityAlignment',
          params: {
            'opportunityId': _is.ParameterDescription(
              name: 'opportunityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .assessOpportunityAlignment(
                        session,
                        params['opportunityId'],
                      ),
        ),
        'syncPublicOpportunities': _is.MethodConnector(
          name: 'syncPublicOpportunities',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .syncPublicOpportunities(session),
        ),
        'getOpportunitySyncStatus': _is.MethodConnector(
          name: 'getOpportunitySyncStatus',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .getOpportunitySyncStatus(session),
        ),
        'explainOpportunityWithAi': _is.MethodConnector(
          name: 'explainOpportunityWithAi',
          params: {
            'opportunityId': _is.ParameterDescription(
              name: 'opportunityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i3pxk25c.OpportunityEndpoint)
                      .explainOpportunityWithAi(
                        session,
                        params['opportunityId'],
                      ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'createOrGetProfile': _is.MethodConnector(
          name: 'createOrGetProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'areasOfInterest': _is.ParameterDescription(
              name: 'areasOfInterest',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'learningPreferences': _is.ParameterDescription(
              name: 'learningPreferences',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'experienceLevel': _is.ParameterDescription(
              name: 'experienceLevel',
              type: _is.getType<_iuop1b7g.ExperienceLevel?>(),
              nullable: true,
            ),
            'preferredTechDomains': _is.ParameterDescription(
              name: 'preferredTechDomains',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i6ky944g.ProfileEndpoint)
                  .createOrGetProfile(
                    session,
                    displayName: params['displayName'],
                    areasOfInterest: params['areasOfInterest'],
                    learningPreferences: params['learningPreferences'],
                    experienceLevel: params['experienceLevel'],
                    preferredTechDomains: params['preferredTechDomains'],
                  ),
        ),
        'getProfile': _is.MethodConnector(
          name: 'getProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i6ky944g.ProfileEndpoint)
                  .getProfile(session),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'areasOfInterest': _is.ParameterDescription(
              name: 'areasOfInterest',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'learningPreferences': _is.ParameterDescription(
              name: 'learningPreferences',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'experienceLevel': _is.ParameterDescription(
              name: 'experienceLevel',
              type: _is.getType<_iuop1b7g.ExperienceLevel?>(),
              nullable: true,
            ),
            'preferredTechDomains': _is.ParameterDescription(
              name: 'preferredTechDomains',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i6ky944g.ProfileEndpoint)
                  .updateProfile(
                    session,
                    displayName: params['displayName'],
                    areasOfInterest: params['areasOfInterest'],
                    learningPreferences: params['learningPreferences'],
                    experienceLevel: params['experienceLevel'],
                    preferredTechDomains: params['preferredTechDomains'],
                  ),
        ),
        'getPreferences': _is.MethodConnector(
          name: 'getPreferences',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i6ky944g.ProfileEndpoint)
                  .getPreferences(session),
        ),
        'updatePreferences': _is.MethodConnector(
          name: 'updatePreferences',
          params: {
            'technologyInterests': _is.ParameterDescription(
              name: 'technologyInterests',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'goalFocusPreferences': _is.ParameterDescription(
              name: 'goalFocusPreferences',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'notificationsEnabled': _is.ParameterDescription(
              name: 'notificationsEnabled',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'importantUpdatesEnabled': _is.ParameterDescription(
              name: 'importantUpdatesEnabled',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'ordinaryUpdatesEnabled': _is.ParameterDescription(
              name: 'ordinaryUpdatesEnabled',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'updateCadence': _is.ParameterDescription(
              name: 'updateCadence',
              type: _is.getType<_igiimqn7.UpdateCadencePreference?>(),
              nullable: true,
            ),
            'guidanceStyle': _is.ParameterDescription(
              name: 'guidanceStyle',
              type: _is.getType<_iipjkomw.GuidanceStylePreference?>(),
              nullable: true,
            ),
            'proactiveSuggestionsEnabled': _is.ParameterDescription(
              name: 'proactiveSuggestionsEnabled',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'challengeAssumptionsEnabled': _is.ParameterDescription(
              name: 'challengeAssumptionsEnabled',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i6ky944g.ProfileEndpoint)
                  .updatePreferences(
                    session,
                    technologyInterests: params['technologyInterests'],
                    goalFocusPreferences: params['goalFocusPreferences'],
                    notificationsEnabled: params['notificationsEnabled'],
                    importantUpdatesEnabled: params['importantUpdatesEnabled'],
                    ordinaryUpdatesEnabled: params['ordinaryUpdatesEnabled'],
                    updateCadence: params['updateCadence'],
                    guidanceStyle: params['guidanceStyle'],
                    proactiveSuggestionsEnabled:
                        params['proactiveSuggestionsEnabled'],
                    challengeAssumptionsEnabled:
                        params['challengeAssumptionsEnabled'],
                  ),
        ),
        'getProfileContext': _is.MethodConnector(
          name: 'getProfileContext',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i6ky944g.ProfileEndpoint)
                  .getProfileContext(session),
        ),
      },
    );
    connectors['skill'] = _is.EndpointConnector(
      name: 'skill',
      endpoint: endpoints['skill']!,
      methodConnectors: {
        'addSkill': _is.MethodConnector(
          name: 'addSkill',
          params: {
            'skillName': _is.ParameterDescription(
              name: 'skillName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'technologyCategory': _is.ParameterDescription(
              name: 'technologyCategory',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'proficiencyDescription': _is.ParameterDescription(
              name: 'proficiencyDescription',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'verificationStatus': _is.ParameterDescription(
              name: 'verificationStatus',
              type: _is.getType<_ism4b3i4.SkillVerificationStatus?>(),
              nullable: true,
            ),
            'evidenceType': _is.ParameterDescription(
              name: 'evidenceType',
              type: _is.getType<_i1nvrxmk.SkillEvidenceType?>(),
              nullable: true,
            ),
            'evidenceReference': _is.ParameterDescription(
              name: 'evidenceReference',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'evidenceDescription': _is.ParameterDescription(
              name: 'evidenceDescription',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['skill'] as _i2t3cvsx.SkillEndpoint).addSkill(
                    session,
                    skillName: params['skillName'],
                    technologyCategory: params['technologyCategory'],
                    proficiencyDescription: params['proficiencyDescription'],
                    verificationStatus: params['verificationStatus'],
                    evidenceType: params['evidenceType'],
                    evidenceReference: params['evidenceReference'],
                    evidenceDescription: params['evidenceDescription'],
                  ),
        ),
        'getSkills': _is.MethodConnector(
          name: 'getSkills',
          params: {
            'technologyCategory': _is.ParameterDescription(
              name: 'technologyCategory',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'verificationStatus': _is.ParameterDescription(
              name: 'verificationStatus',
              type: _is.getType<_ism4b3i4.SkillVerificationStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['skill'] as _i2t3cvsx.SkillEndpoint).getSkills(
                    session,
                    technologyCategory: params['technologyCategory'],
                    verificationStatus: params['verificationStatus'],
                  ),
        ),
        'getSkillById': _is.MethodConnector(
          name: 'getSkillById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['skill'] as _i2t3cvsx.SkillEndpoint).getSkillById(
                    session,
                    params['id'],
                  ),
        ),
        'updateSkill': _is.MethodConnector(
          name: 'updateSkill',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'skillName': _is.ParameterDescription(
              name: 'skillName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'technologyCategory': _is.ParameterDescription(
              name: 'technologyCategory',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'proficiencyDescription': _is.ParameterDescription(
              name: 'proficiencyDescription',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'verificationStatus': _is.ParameterDescription(
              name: 'verificationStatus',
              type: _is.getType<_ism4b3i4.SkillVerificationStatus?>(),
              nullable: true,
            ),
            'evidenceType': _is.ParameterDescription(
              name: 'evidenceType',
              type: _is.getType<_i1nvrxmk.SkillEvidenceType?>(),
              nullable: true,
            ),
            'evidenceReference': _is.ParameterDescription(
              name: 'evidenceReference',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'evidenceDescription': _is.ParameterDescription(
              name: 'evidenceDescription',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'clearEvidence': _is.ParameterDescription(
              name: 'clearEvidence',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['skill'] as _i2t3cvsx.SkillEndpoint).updateSkill(
                    session,
                    id: params['id'],
                    skillName: params['skillName'],
                    technologyCategory: params['technologyCategory'],
                    proficiencyDescription: params['proficiencyDescription'],
                    verificationStatus: params['verificationStatus'],
                    evidenceType: params['evidenceType'],
                    evidenceReference: params['evidenceReference'],
                    evidenceDescription: params['evidenceDescription'],
                    clearEvidence: params['clearEvidence'],
                  ),
        ),
        'removeSkill': _is.MethodConnector(
          name: 'removeSkill',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['skill'] as _i2t3cvsx.SkillEndpoint).removeSkill(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['projectIntelligence'] = _is.EndpointConnector(
      name: 'projectIntelligence',
      endpoint: endpoints['projectIntelligence']!,
      methodConnectors: {
        'createWorkspace': _is.MethodConnector(
          name: 'createWorkspace',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'problemStatement': _is.ParameterDescription(
              name: 'problemStatement',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetUsers': _is.ParameterDescription(
              name: 'targetUsers',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'currentAlternatives': _is.ParameterDescription(
              name: 'currentAlternatives',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'proposedApproach': _is.ParameterDescription(
              name: 'proposedApproach',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'projectStage': _is.ParameterDescription(
              name: 'projectStage',
              type: _is.getType<_irulmyh9.ProjectStage?>(),
              nullable: true,
            ),
            'relatedIdeaId': _is.ParameterDescription(
              name: 'relatedIdeaId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .createWorkspace(
                        session,
                        title: params['title'],
                        problemStatement: params['problemStatement'],
                        targetUsers: params['targetUsers'],
                        currentAlternatives: params['currentAlternatives'],
                        proposedApproach: params['proposedApproach'],
                        projectStage: params['projectStage'],
                        relatedIdeaId: params['relatedIdeaId'],
                        relatedLearningGoalId: params['relatedLearningGoalId'],
                      ),
        ),
        'getWorkspaces': _is.MethodConnector(
          name: 'getWorkspaces',
          params: {
            'projectStage': _is.ParameterDescription(
              name: 'projectStage',
              type: _is.getType<_irulmyh9.ProjectStage?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .getWorkspaces(
                        session,
                        projectStage: params['projectStage'],
                        relatedLearningGoalId: params['relatedLearningGoalId'],
                      ),
        ),
        'getWorkspaceById': _is.MethodConnector(
          name: 'getWorkspaceById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .getWorkspaceById(
                        session,
                        params['id'],
                      ),
        ),
        'updateWorkspace': _is.MethodConnector(
          name: 'updateWorkspace',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'problemStatement': _is.ParameterDescription(
              name: 'problemStatement',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'targetUsers': _is.ParameterDescription(
              name: 'targetUsers',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'currentAlternatives': _is.ParameterDescription(
              name: 'currentAlternatives',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'proposedApproach': _is.ParameterDescription(
              name: 'proposedApproach',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'projectStage': _is.ParameterDescription(
              name: 'projectStage',
              type: _is.getType<_irulmyh9.ProjectStage?>(),
              nullable: true,
            ),
            'relatedIdeaId': _is.ParameterDescription(
              name: 'relatedIdeaId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'clearRelatedIdea': _is.ParameterDescription(
              name: 'clearRelatedIdea',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'clearRelatedLearningGoal': _is.ParameterDescription(
              name: 'clearRelatedLearningGoal',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .updateWorkspace(
                        session,
                        id: params['id'],
                        title: params['title'],
                        problemStatement: params['problemStatement'],
                        targetUsers: params['targetUsers'],
                        currentAlternatives: params['currentAlternatives'],
                        proposedApproach: params['proposedApproach'],
                        projectStage: params['projectStage'],
                        relatedIdeaId: params['relatedIdeaId'],
                        clearRelatedIdea: params['clearRelatedIdea'],
                        relatedLearningGoalId: params['relatedLearningGoalId'],
                        clearRelatedLearningGoal:
                            params['clearRelatedLearningGoal'],
                      ),
        ),
        'deleteWorkspace': _is.MethodConnector(
          name: 'deleteWorkspace',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .deleteWorkspace(
                        session,
                        params['id'],
                      ),
        ),
        'addProjectAnalysis': _is.MethodConnector(
          name: 'addProjectAnalysis',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'analysisType': _is.ParameterDescription(
              name: 'analysisType',
              type: _is.getType<_id3kba7n.ProjectAnalysisType>(),
              nullable: false,
            ),
            'findings': _is.ParameterDescription(
              name: 'findings',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'assumptions': _is.ParameterDescription(
              name: 'assumptions',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'limitations': _is.ParameterDescription(
              name: 'limitations',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'evidenceReferences': _is.ParameterDescription(
              name: 'evidenceReferences',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .addProjectAnalysis(
                        session,
                        workspaceId: params['workspaceId'],
                        analysisType: params['analysisType'],
                        findings: params['findings'],
                        assumptions: params['assumptions'],
                        limitations: params['limitations'],
                        evidenceReferences: params['evidenceReferences'],
                      ),
        ),
        'getProjectAnalyses': _is.MethodConnector(
          name: 'getProjectAnalyses',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'analysisType': _is.ParameterDescription(
              name: 'analysisType',
              type: _is.getType<_id3kba7n.ProjectAnalysisType?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .getProjectAnalyses(
                        session,
                        workspaceId: params['workspaceId'],
                        analysisType: params['analysisType'],
                      ),
        ),
        'createProjectPlan': _is.MethodConnector(
          name: 'createProjectPlan',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'architectureDescription': _is.ParameterDescription(
              name: 'architectureDescription',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'suggestedTechnologyStack': _is.ParameterDescription(
              name: 'suggestedTechnologyStack',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'mvpScope': _is.ParameterDescription(
              name: 'mvpScope',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dependencies': _is.ParameterDescription(
              name: 'dependencies',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'risks': _is.ParameterDescription(
              name: 'risks',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'validationQuestions': _is.ParameterDescription(
              name: 'validationQuestions',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_iao1p9wa.ProjectPlanStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .createProjectPlan(
                        session,
                        workspaceId: params['workspaceId'],
                        title: params['title'],
                        architectureDescription:
                            params['architectureDescription'],
                        suggestedTechnologyStack:
                            params['suggestedTechnologyStack'],
                        mvpScope: params['mvpScope'],
                        dependencies: params['dependencies'],
                        risks: params['risks'],
                        validationQuestions: params['validationQuestions'],
                        status: params['status'],
                      ),
        ),
        'updateProjectPlan': _is.MethodConnector(
          name: 'updateProjectPlan',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'architectureDescription': _is.ParameterDescription(
              name: 'architectureDescription',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'suggestedTechnologyStack': _is.ParameterDescription(
              name: 'suggestedTechnologyStack',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'mvpScope': _is.ParameterDescription(
              name: 'mvpScope',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'dependencies': _is.ParameterDescription(
              name: 'dependencies',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'risks': _is.ParameterDescription(
              name: 'risks',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'validationQuestions': _is.ParameterDescription(
              name: 'validationQuestions',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .updateProjectPlan(
                        session,
                        planId: params['planId'],
                        title: params['title'],
                        architectureDescription:
                            params['architectureDescription'],
                        suggestedTechnologyStack:
                            params['suggestedTechnologyStack'],
                        mvpScope: params['mvpScope'],
                        dependencies: params['dependencies'],
                        risks: params['risks'],
                        validationQuestions: params['validationQuestions'],
                      ),
        ),
        'updateProjectPlanStatus': _is.MethodConnector(
          name: 'updateProjectPlanStatus',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_iao1p9wa.ProjectPlanStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .updateProjectPlanStatus(
                        session,
                        params['planId'],
                        params['status'],
                      ),
        ),
        'linkProjectToLearningGoal': _is.MethodConnector(
          name: 'linkProjectToLearningGoal',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'learningGoalId': _is.ParameterDescription(
              name: 'learningGoalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .linkProjectToLearningGoal(
                        session,
                        params['workspaceId'],
                        params['learningGoalId'],
                      ),
        ),
        'generateAiProjectAnalysis': _is.MethodConnector(
          name: 'generateAiProjectAnalysis',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'analysisType': _is.ParameterDescription(
              name: 'analysisType',
              type: _is.getType<_id3kba7n.ProjectAnalysisType?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .generateAiProjectAnalysis(
                        session,
                        workspaceId: params['workspaceId'],
                        analysisType: params['analysisType'],
                      ),
        ),
        'generateAiProjectPlan': _is.MethodConnector(
          name: 'generateAiProjectPlan',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .generateAiProjectPlan(
                        session,
                        workspaceId: params['workspaceId'],
                        title: params['title'],
                      ),
        ),
        'createRoadmapDraftFromProjectPlan': _is.MethodConnector(
          name: 'createRoadmapDraftFromProjectPlan',
          params: {
            'projectPlanId': _is.ParameterDescription(
              name: 'projectPlanId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'roadmapTitle': _is.ParameterDescription(
              name: 'roadmapTitle',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['projectIntelligence']
                          as _in97i0u7.ProjectIntelligenceEndpoint)
                      .createRoadmapDraftFromProjectPlan(
                        session,
                        projectPlanId: params['projectPlanId'],
                        roadmapTitle: params['roadmapTitle'],
                      ),
        ),
      },
    );
    connectors['roadmap'] = _is.EndpointConnector(
      name: 'roadmap',
      endpoint: endpoints['roadmap']!,
      methodConnectors: {
        'createRoadmap': _is.MethodConnector(
          name: 'createRoadmap',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_isxyf2cb.RoadmapStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .createRoadmap(
                    session,
                    title: params['title'],
                    description: params['description'],
                    relatedLearningGoalId: params['relatedLearningGoalId'],
                    status: params['status'],
                  ),
        ),
        'createSuggestedDraftRoadmap': _is.MethodConnector(
          name: 'createSuggestedDraftRoadmap',
          params: {
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .createSuggestedDraftRoadmap(
                    session,
                    relatedLearningGoalId: params['relatedLearningGoalId'],
                    title: params['title'],
                  ),
        ),
        'createAiDraftRoadmap': _is.MethodConnector(
          name: 'createAiDraftRoadmap',
          params: {
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'relatedProjectWorkspaceId': _is.ParameterDescription(
              name: 'relatedProjectWorkspaceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .createAiDraftRoadmap(
                    session,
                    relatedLearningGoalId: params['relatedLearningGoalId'],
                    relatedProjectWorkspaceId:
                        params['relatedProjectWorkspaceId'],
                    title: params['title'],
                  ),
        ),
        'getRoadmaps': _is.MethodConnector(
          name: 'getRoadmaps',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_isxyf2cb.RoadmapStatus?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .getRoadmaps(
                    session,
                    status: params['status'],
                    relatedLearningGoalId: params['relatedLearningGoalId'],
                  ),
        ),
        'getRoadmapById': _is.MethodConnector(
          name: 'getRoadmapById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .getRoadmapById(
                    session,
                    params['id'],
                  ),
        ),
        'updateRoadmap': _is.MethodConnector(
          name: 'updateRoadmap',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'relatedLearningGoalId': _is.ParameterDescription(
              name: 'relatedLearningGoalId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'clearRelatedLearningGoal': _is.ParameterDescription(
              name: 'clearRelatedLearningGoal',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .updateRoadmap(
                    session,
                    id: params['id'],
                    title: params['title'],
                    description: params['description'],
                    relatedLearningGoalId: params['relatedLearningGoalId'],
                    clearRelatedLearningGoal:
                        params['clearRelatedLearningGoal'],
                  ),
        ),
        'updateRoadmapStatus': _is.MethodConnector(
          name: 'updateRoadmapStatus',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_isxyf2cb.RoadmapStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .updateRoadmapStatus(
                    session,
                    params['id'],
                    params['status'],
                  ),
        ),
        'deleteRoadmap': _is.MethodConnector(
          name: 'deleteRoadmap',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .deleteRoadmap(
                    session,
                    params['id'],
                  ),
        ),
        'addRoadmapStep': _is.MethodConnector(
          name: 'addRoadmapStep',
          params: {
            'roadmapId': _is.ParameterDescription(
              name: 'roadmapId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'learningObjective': _is.ParameterDescription(
              name: 'learningObjective',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rationale': _is.ParameterDescription(
              name: 'rationale',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'relatedSkillName': _is.ParameterDescription(
              name: 'relatedSkillName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'estimatedDuration': _is.ParameterDescription(
              name: 'estimatedDuration',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .addRoadmapStep(
                    session,
                    roadmapId: params['roadmapId'],
                    title: params['title'],
                    description: params['description'],
                    learningObjective: params['learningObjective'],
                    rationale: params['rationale'],
                    relatedSkillName: params['relatedSkillName'],
                    estimatedDuration: params['estimatedDuration'],
                  ),
        ),
        'updateRoadmapStep': _is.MethodConnector(
          name: 'updateRoadmapStep',
          params: {
            'stepId': _is.ParameterDescription(
              name: 'stepId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'learningObjective': _is.ParameterDescription(
              name: 'learningObjective',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'rationale': _is.ParameterDescription(
              name: 'rationale',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_irr9e7ip.RoadmapStepStatus?>(),
              nullable: true,
            ),
            'relatedSkillName': _is.ParameterDescription(
              name: 'relatedSkillName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'estimatedDuration': _is.ParameterDescription(
              name: 'estimatedDuration',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'completionEvidence': _is.ParameterDescription(
              name: 'completionEvidence',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'historyNote': _is.ParameterDescription(
              name: 'historyNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .updateRoadmapStep(
                    session,
                    stepId: params['stepId'],
                    title: params['title'],
                    description: params['description'],
                    learningObjective: params['learningObjective'],
                    rationale: params['rationale'],
                    status: params['status'],
                    relatedSkillName: params['relatedSkillName'],
                    estimatedDuration: params['estimatedDuration'],
                    completionEvidence: params['completionEvidence'],
                    historyNote: params['historyNote'],
                  ),
        ),
        'reorderRoadmapSteps': _is.MethodConnector(
          name: 'reorderRoadmapSteps',
          params: {
            'roadmapId': _is.ParameterDescription(
              name: 'roadmapId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'orderedStepIds': _is.ParameterDescription(
              name: 'orderedStepIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .reorderRoadmapSteps(
                    session,
                    roadmapId: params['roadmapId'],
                    orderedStepIds: params['orderedStepIds'],
                  ),
        ),
        'completeRoadmapStep': _is.MethodConnector(
          name: 'completeRoadmapStep',
          params: {
            'stepId': _is.ParameterDescription(
              name: 'stepId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'completionEvidence': _is.ParameterDescription(
              name: 'completionEvidence',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .completeRoadmapStep(
                    session,
                    stepId: params['stepId'],
                    completionEvidence: params['completionEvidence'],
                    note: params['note'],
                  ),
        ),
        'getRoadmapResources': _is.MethodConnector(
          name: 'getRoadmapResources',
          params: {
            'roadmapId': _is.ParameterDescription(
              name: 'roadmapId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'stepId': _is.ParameterDescription(
              name: 'stepId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .getRoadmapResources(
                    session,
                    roadmapId: params['roadmapId'],
                    stepId: params['stepId'],
                  ),
        ),
        'attachResourceToStep': _is.MethodConnector(
          name: 'attachResourceToStep',
          params: {
            'stepId': _is.ParameterDescription(
              name: 'stepId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'resourceId': _is.ParameterDescription(
              name: 'resourceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'resourceUrl': _is.ParameterDescription(
              name: 'resourceUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'resourceType': _is.ParameterDescription(
              name: 'resourceType',
              type: _is.getType<_im661jld.ResourceType?>(),
              nullable: true,
            ),
            'technologyDomain': _is.ParameterDescription(
              name: 'technologyDomain',
              type: _is.getType<_izw8rhz3.TechnologyDomain?>(),
              nullable: true,
            ),
            'sourceName': _is.ParameterDescription(
              name: 'sourceName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'verificationStatus': _is.ParameterDescription(
              name: 'verificationStatus',
              type: _is.getType<_ivvosniv.EvidenceStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roadmap'] as _iidudrc8.RoadmapEndpoint)
                  .attachResourceToStep(
                    session,
                    stepId: params['stepId'],
                    resourceId: params['resourceId'],
                    title: params['title'],
                    description: params['description'],
                    resourceUrl: params['resourceUrl'],
                    resourceType: params['resourceType'],
                    technologyDomain: params['technologyDomain'],
                    sourceName: params['sourceName'],
                    verificationStatus: params['verificationStatus'],
                  ),
        ),
      },
    );
    connectors['publicExplore'] = _is.EndpointConnector(
      name: 'publicExplore',
      endpoint: endpoints['publicExplore']!,
      methodConnectors: {
        'getPublicTechUpdates': _is.MethodConnector(
          name: 'getPublicTechUpdates',
          params: {
            'technologyDomain': _is.ParameterDescription(
              name: 'technologyDomain',
              type: _is.getType<_izw8rhz3.TechnologyDomain?>(),
              nullable: true,
            ),
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['publicExplore']
                          as _it13t41w.PublicExploreEndpoint)
                      .getPublicTechUpdates(
                        session,
                        technologyDomain: params['technologyDomain'],
                        searchQuery: params['searchQuery'],
                      ),
        ),
        'getPublicOpportunities': _is.MethodConnector(
          name: 'getPublicOpportunities',
          params: {
            'opportunityKind': _is.ParameterDescription(
              name: 'opportunityKind',
              type: _is.getType<_ijrvg5zc.OpportunityKind?>(),
              nullable: true,
            ),
            'technologyDomain': _is.ParameterDescription(
              name: 'technologyDomain',
              type: _is.getType<_izw8rhz3.TechnologyDomain?>(),
              nullable: true,
            ),
            'upcomingOnly': _is.ParameterDescription(
              name: 'upcomingOnly',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['publicExplore']
                          as _it13t41w.PublicExploreEndpoint)
                      .getPublicOpportunities(
                        session,
                        opportunityKind: params['opportunityKind'],
                        technologyDomain: params['technologyDomain'],
                        upcomingOnly: params['upcomingOnly'],
                      ),
        ),
      },
    );
    connectors['technologyUpdate'] = _is.EndpointConnector(
      name: 'technologyUpdate',
      endpoint: endpoints['technologyUpdate']!,
      methodConnectors: {
        'createTechnologyUpdate': _is.MethodConnector(
          name: 'createTechnologyUpdate',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'content': _is.ParameterDescription(
              name: 'content',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sourceName': _is.ParameterDescription(
              name: 'sourceName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sourceUrl': _is.ParameterDescription(
              name: 'sourceUrl',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'publishedAt': _is.ParameterDescription(
              name: 'publishedAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'discoveredAt': _is.ParameterDescription(
              name: 'discoveredAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'technologyDomain': _is.ParameterDescription(
              name: 'technologyDomain',
              type: _is.getType<_izw8rhz3.TechnologyDomain>(),
              nullable: false,
            ),
            'tags': _is.ParameterDescription(
              name: 'tags',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'relevanceDescription': _is.ParameterDescription(
              name: 'relevanceDescription',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'evidenceStatus': _is.ParameterDescription(
              name: 'evidenceStatus',
              type: _is.getType<_ivvosniv.EvidenceStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['technologyUpdate']
                          as _i97t87ul.TechnologyUpdateEndpoint)
                      .createTechnologyUpdate(
                        session,
                        title: params['title'],
                        summary: params['summary'],
                        content: params['content'],
                        sourceName: params['sourceName'],
                        sourceUrl: params['sourceUrl'],
                        publishedAt: params['publishedAt'],
                        discoveredAt: params['discoveredAt'],
                        technologyDomain: params['technologyDomain'],
                        tags: params['tags'],
                        relevanceDescription: params['relevanceDescription'],
                        evidenceStatus: params['evidenceStatus'],
                      ),
        ),
        'getTechnologyUpdates': _is.MethodConnector(
          name: 'getTechnologyUpdates',
          params: {
            'technologyDomain': _is.ParameterDescription(
              name: 'technologyDomain',
              type: _is.getType<_izw8rhz3.TechnologyDomain?>(),
              nullable: true,
            ),
            'evidenceStatus': _is.ParameterDescription(
              name: 'evidenceStatus',
              type: _is.getType<_ivvosniv.EvidenceStatus?>(),
              nullable: true,
            ),
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['technologyUpdate']
                          as _i97t87ul.TechnologyUpdateEndpoint)
                      .getTechnologyUpdates(
                        session,
                        technologyDomain: params['technologyDomain'],
                        evidenceStatus: params['evidenceStatus'],
                        searchQuery: params['searchQuery'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getTechnologyUpdateById': _is.MethodConnector(
          name: 'getTechnologyUpdateById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['technologyUpdate']
                          as _i97t87ul.TechnologyUpdateEndpoint)
                      .getTechnologyUpdateById(
                        session,
                        params['id'],
                      ),
        ),
        'updateTechnologyUpdate': _is.MethodConnector(
          name: 'updateTechnologyUpdate',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'content': _is.ParameterDescription(
              name: 'content',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sourceName': _is.ParameterDescription(
              name: 'sourceName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sourceUrl': _is.ParameterDescription(
              name: 'sourceUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'publishedAt': _is.ParameterDescription(
              name: 'publishedAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'clearPublishedAt': _is.ParameterDescription(
              name: 'clearPublishedAt',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'technologyDomain': _is.ParameterDescription(
              name: 'technologyDomain',
              type: _is.getType<_izw8rhz3.TechnologyDomain?>(),
              nullable: true,
            ),
            'tags': _is.ParameterDescription(
              name: 'tags',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'relevanceDescription': _is.ParameterDescription(
              name: 'relevanceDescription',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'clearRelevanceDescription': _is.ParameterDescription(
              name: 'clearRelevanceDescription',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'evidenceStatus': _is.ParameterDescription(
              name: 'evidenceStatus',
              type: _is.getType<_ivvosniv.EvidenceStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['technologyUpdate']
                          as _i97t87ul.TechnologyUpdateEndpoint)
                      .updateTechnologyUpdate(
                        session,
                        id: params['id'],
                        title: params['title'],
                        summary: params['summary'],
                        content: params['content'],
                        sourceName: params['sourceName'],
                        sourceUrl: params['sourceUrl'],
                        publishedAt: params['publishedAt'],
                        clearPublishedAt: params['clearPublishedAt'],
                        technologyDomain: params['technologyDomain'],
                        tags: params['tags'],
                        relevanceDescription: params['relevanceDescription'],
                        clearRelevanceDescription:
                            params['clearRelevanceDescription'],
                        evidenceStatus: params['evidenceStatus'],
                      ),
        ),
        'deleteTechnologyUpdate': _is.MethodConnector(
          name: 'deleteTechnologyUpdate',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['technologyUpdate']
                          as _i97t87ul.TechnologyUpdateEndpoint)
                      .deleteTechnologyUpdate(
                        session,
                        params['id'],
                      ),
        ),
        'syncPublicFeeds': _is.MethodConnector(
          name: 'syncPublicFeeds',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['technologyUpdate']
                          as _i97t87ul.TechnologyUpdateEndpoint)
                      .syncPublicFeeds(session),
        ),
        'getFeedSyncStatus': _is.MethodConnector(
          name: 'getFeedSyncStatus',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['technologyUpdate']
                          as _i97t87ul.TechnologyUpdateEndpoint)
                      .getFeedSyncStatus(session),
        ),
        'summarizeTechnologyUpdateWithAi': _is.MethodConnector(
          name: 'summarizeTechnologyUpdateWithAi',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['technologyUpdate']
                          as _i97t87ul.TechnologyUpdateEndpoint)
                      .summarizeTechnologyUpdateWithAi(
                        session,
                        params['id'],
                      ),
        ),
      },
    );
  }

  @override
  _is.FutureCallDispatch? get futureCalls {
    return _i14fmroj.FutureCalls();
  }
}
