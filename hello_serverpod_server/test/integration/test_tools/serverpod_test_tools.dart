/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: no_leading_underscores_for_local_identifiers

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:io' as _idi;
import 'dart:typed_data' as _idt;
import 'package:hello_serverpod_server/src/generated/ai/ai_status.dart'
    as _iw7vllqg;
import 'package:hello_serverpod_server/src/generated/attachments/attachment_category.dart'
    as _ia5m9tj0;
import 'package:hello_serverpod_server/src/generated/attachments/attachment_download_payload.dart'
    as _i17xmz75;
import 'package:hello_serverpod_server/src/generated/attachments/attachment_entity_type.dart'
    as _ijw4ty9k;
import 'package:hello_serverpod_server/src/generated/attachments/attachment_record.dart'
    as _il7gtb28;
import 'package:hello_serverpod_server/src/generated/attachments/attachment_upload_ticket.dart'
    as _imnt7iee;
import 'package:hello_serverpod_server/src/generated/dashboard/dashboard_insight.dart'
    as _iycnejwp;
import 'package:hello_serverpod_server/src/generated/dashboard/dashboard_snapshot.dart'
    as _ifp9c7kt;
import 'package:hello_serverpod_server/src/generated/diagnostics/system_diagnostics_snapshot.dart'
    as _i1cbhtnu;
import 'package:hello_serverpod_server/src/generated/future_calls.dart'
    as _i14fmroj;
import 'package:hello_serverpod_server/src/generated/growth_intelligence/growth_evidence.dart'
    as _i1lbbkbe;
import 'package:hello_serverpod_server/src/generated/growth_intelligence/growth_evidence_audit.dart'
    as _ima9zfdp;
import 'package:hello_serverpod_server/src/generated/growth_intelligence/growth_milestone.dart'
    as _ijqmta47;
import 'package:hello_serverpod_server/src/generated/growth_intelligence/growth_milestone_status.dart'
    as _i8b46ahy;
import 'package:hello_serverpod_server/src/generated/growth_intelligence/growth_summary.dart'
    as _isiikf1v;
import 'package:hello_serverpod_server/src/generated/growth_intelligence/skill_history_entry.dart'
    as _ie77k3c6;
import 'package:hello_serverpod_server/src/generated/guidance/guidance_recommendation.dart'
    as _iaqw6f9v;
import 'package:hello_serverpod_server/src/generated/guidance/recommendation_priority.dart'
    as _i8i5fi1z;
import 'package:hello_serverpod_server/src/generated/guidance/recommendation_status.dart'
    as _i0eas3y7;
import 'package:hello_serverpod_server/src/generated/guidance/recommendation_type.dart'
    as _iyljz4z9;
import 'package:hello_serverpod_server/src/generated/ideas/idea.dart'
    as _iuxbenx8;
import 'package:hello_serverpod_server/src/generated/learning_goals/goal_status.dart'
    as _icb58tlp;
import 'package:hello_serverpod_server/src/generated/learning_goals/learning_goal.dart'
    as _it0hpbag;
import 'package:hello_serverpod_server/src/generated/notifications/device_push_token.dart'
    as _ix07l2g5;
import 'package:hello_serverpod_server/src/generated/notifications/digest_cadence.dart'
    as _ix2vbvvv;
import 'package:hello_serverpod_server/src/generated/notifications/notification_category.dart'
    as _ibyz7r7r;
import 'package:hello_serverpod_server/src/generated/notifications/notification_delivery_attempt.dart'
    as _itddcj3k;
import 'package:hello_serverpod_server/src/generated/notifications/notification_digest.dart'
    as _iucptbw4;
import 'package:hello_serverpod_server/src/generated/notifications/notification_item.dart'
    as _i96g6nwx;
import 'package:hello_serverpod_server/src/generated/notifications/notification_priority.dart'
    as _ihm37auc;
import 'package:hello_serverpod_server/src/generated/notifications/notification_schedule_settings.dart'
    as _icz3f00b;
import 'package:hello_serverpod_server/src/generated/opportunity_intelligence/opportunity_assessment.dart'
    as _ibmrm7og;
import 'package:hello_serverpod_server/src/generated/opportunity_intelligence/opportunity_item.dart'
    as _iqkoober;
import 'package:hello_serverpod_server/src/generated/opportunity_intelligence/opportunity_kind.dart'
    as _ijrvg5zc;
import 'package:hello_serverpod_server/src/generated/opportunity_intelligence/opportunity_status.dart'
    as _i8ng6cos;
import 'package:hello_serverpod_server/src/generated/opportunity_intelligence/opportunity_sync_summary.dart'
    as _ikt7lic1;
import 'package:hello_serverpod_server/src/generated/profile/experience_level.dart'
    as _iuop1b7g;
import 'package:hello_serverpod_server/src/generated/profile/guidance_style_preference.dart'
    as _iipjkomw;
import 'package:hello_serverpod_server/src/generated/profile/learner_profile.dart'
    as _iear60ar;
import 'package:hello_serverpod_server/src/generated/profile/profile_context.dart'
    as _iohnm358;
import 'package:hello_serverpod_server/src/generated/profile/skill_evidence_type.dart'
    as _i1nvrxmk;
import 'package:hello_serverpod_server/src/generated/profile/skill_verification_status.dart'
    as _ism4b3i4;
import 'package:hello_serverpod_server/src/generated/profile/update_cadence_preference.dart'
    as _igiimqn7;
import 'package:hello_serverpod_server/src/generated/profile/user_preferences.dart'
    as _iikkd8ik;
import 'package:hello_serverpod_server/src/generated/profile/user_skill.dart'
    as _i6c6kvib;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_analysis.dart'
    as _i60y5dor;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_analysis_type.dart'
    as _id3kba7n;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_plan.dart'
    as _iluauo1b;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_plan_status.dart'
    as _iao1p9wa;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_stage.dart'
    as _irulmyh9;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_workspace.dart'
    as _i9scn290;
import 'package:hello_serverpod_server/src/generated/project_intelligence/project_workspace_detail.dart'
    as _ihgp63x7;
import 'package:hello_serverpod_server/src/generated/roadmap/learning_resource.dart'
    as _i2a293m2;
import 'package:hello_serverpod_server/src/generated/roadmap/learning_roadmap.dart'
    as _ipvl0db2;
import 'package:hello_serverpod_server/src/generated/roadmap/learning_roadmap_step.dart'
    as _iyn70p0f;
import 'package:hello_serverpod_server/src/generated/roadmap/resource_type.dart'
    as _im661jld;
import 'package:hello_serverpod_server/src/generated/roadmap/roadmap_detail.dart'
    as _iswv1k2g;
import 'package:hello_serverpod_server/src/generated/roadmap/roadmap_status.dart'
    as _isxyf2cb;
import 'package:hello_serverpod_server/src/generated/roadmap/roadmap_step_status.dart'
    as _irr9e7ip;
import 'package:hello_serverpod_server/src/generated/technology_intelligence/evidence_status.dart'
    as _ivvosniv;
import 'package:hello_serverpod_server/src/generated/technology_intelligence/feed_sync_summary.dart'
    as _itcldm0d;
import 'package:hello_serverpod_server/src/generated/technology_intelligence/technology_domain.dart'
    as _izw8rhz3;
import 'package:hello_serverpod_server/src/generated/technology_intelligence/technology_update.dart'
    as _infql3sk;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_test/serverpod_test.dart' as _ist;
import 'package:hello_serverpod_server/src/generated/protocol.dart';
import 'package:hello_serverpod_server/src/generated/endpoints.dart';
export 'package:serverpod_test/serverpod_test_public_exports.dart';

/// Creates a new test group that takes a callback that can be used to write tests.
/// The callback has two parameters: `sessionBuilder` and `endpoints`.
/// `sessionBuilder` is used to build a `Session` object that represents the server state during an endpoint call and is used to set up scenarios.
/// `endpoints` contains all your Serverpod endpoints and lets you call them:
/// ```dart
/// withServerpod('Given Example endpoint', (sessionBuilder, endpoints) {
///   test('when calling `hello` then should return greeting', () async {
///     final greeting = await endpoints.example.hello(sessionBuilder, 'Michael');
///     expect(greeting, 'Hello Michael');
///   });
/// });
/// ```
///
/// **Configuration options**
///
/// [applyMigrations] Whether pending migrations should be applied when starting Serverpod. Defaults to `true`
///
/// [enableSessionLogging] Whether session logging should be enabled. Defaults to `false`
///
/// [ephemeralDatabase] Whether this group gets its own empty database, created when the group starts and dropped when it finishes. Defaults to `true`.
/// Set this to `false` to use the database configured for [runMode], including a previously seeded database. [configOverride] can still replace that database. The configured database is not created or dropped, so groups that share it cannot run in parallel. [rollbackDatabase] still controls whether writes inside the group are rolled back.
///
/// [rollbackDatabase] Options for when to rollback the database during the test lifecycle.
/// By default `withServerpod` does all database operations inside a transaction that is rolled back after each `test` case.
/// Just like the following enum describes, the behavior of the automatic rollbacks can be configured:
/// ```dart
/// /// Options for when to rollback the database during the test lifecycle.
/// enum RollbackDatabase {
///   /// After each test. This is the default.
///   afterEach,
///
///   /// After all tests.
///   afterAll,
///
///   /// Disable rolling back the database.
///   disabled,
/// }
/// ```
///
/// [runMode] The run mode that Serverpod should be running in. Defaults to `test`.
///
/// [serverpodLoggingMode] The logging mode used when creating Serverpod. Defaults to `ServerpodLoggingMode.normal`
///
/// [serverpodStartTimeout] The timeout to use when starting Serverpod, which connects to the database among other things. Defaults to `Duration(seconds: 120)`.
///
/// [testServerOutputMode] Options for controlling test server output during test execution. Defaults to `TestServerOutputMode.normal`.
/// ```dart
/// /// Options for controlling test server output during test execution.
/// enum TestServerOutputMode {
///   /// Default mode - only stderr is printed (stdout suppressed).
///   /// This hides normal startup/shutdown logs while preserving error messages.
///   normal,
///
///   /// All logging - both stdout and stderr are printed.
///   /// Useful for debugging when you need to see all server output.
///   verbose,
///
///   /// No logging - both stdout and stderr are suppressed.
///   /// Completely silent mode, useful when you don't want any server output.
///   silent,
/// }
/// ```
///
/// [configOverride] A function to override the server configuration. This function is called with
/// the default server configuration after it is loaded from the config/ directory
/// and before it is used to start the server. Use this to override particular
/// settings in the server configuration.
///
/// [databaseInterceptor] Optional interceptor that replaces the default database for each session.
/// See [Serverpod.databaseInterceptor] for more information.
///
/// [testGroupTagsOverride] By default Serverpod test tools tags the `withServerpod` test group with `"integration"`.
/// This is to provide a simple way to only run unit or integration tests.
/// This property allows this tag to be overridden to something else. Defaults to `['integration']`.
///
/// [experimentalFeatures] Optionally specify experimental features. See [Serverpod] for more information.
///
/// [serverDirectory] The server package directory `config/<runMode>.yaml`, `config/passwords.yaml`,
/// and `migrations/<module>/...` are resolved against. Defaults to
/// [Directory.current] at the time the test boots. Pass this when the test
/// isolate's cwd is not the server package root (e.g. running tests from a
/// workspace parent directory) so config and migrations are still loaded
/// from the right place.
@_ist.isTestGroup
void withServerpod(
  String testGroupName,
  _ist.TestClosure<TestEndpoints> testClosure, {
  bool? applyMigrations,
  _is.ServerpodConfig Function(_is.ServerpodConfig)? configOverride,
  _is.DatabaseInterceptor? databaseInterceptor,
  bool? enableSessionLogging,
  bool? ephemeralDatabase,
  _is.ExperimentalFeatures? experimentalFeatures,
  _ist.RollbackDatabase? rollbackDatabase,
  String? runMode,
  _is.RuntimeParametersListBuilder? runtimeParametersBuilder,
  _idi.Directory? serverDirectory,
  _is.ServerpodLoggingMode? serverpodLoggingMode,
  Duration? serverpodStartTimeout,
  List<String>? testGroupTagsOverride,
  _ist.TestServerOutputMode? testServerOutputMode,
}) {
  _ist.buildWithServerpod<_InternalTestEndpoints>(
    testGroupName,
    _ist.TestServerpod(
      testEndpoints: _InternalTestEndpoints(),
      endpoints: Endpoints(),
      serializationManager: Protocol(),
      runMode: runMode,
      applyMigrations: applyMigrations,
      ephemeralDatabase: ephemeralDatabase,
      isDatabaseEnabled: true,
      serverpodLoggingMode: serverpodLoggingMode,
      testServerOutputMode: testServerOutputMode,
      serverDirectory: serverDirectory,
      experimentalFeatures: experimentalFeatures,
      configOverride: configOverride,
      runtimeParametersBuilder: runtimeParametersBuilder,
      databaseInterceptor: databaseInterceptor,
    ),
    maybeRollbackDatabase: rollbackDatabase,
    maybeEnableSessionLogging: enableSessionLogging,
    maybeTestGroupTagsOverride: testGroupTagsOverride,
    maybeServerpodStartTimeout: serverpodStartTimeout,
    maybeTestServerOutputMode: testServerOutputMode,
  )(testClosure);
}

class TestEndpoints {
  late final futureCalls = _FutureCalls();

  late final _AiEndpoint ai;

  late final _AttachmentEndpoint attachment;

  late final _EmailIdpEndpoint emailIdp;

  late final _GoogleIdpEndpoint googleIdp;

  late final _JwtRefreshEndpoint jwtRefresh;

  late final _DashboardEndpoint dashboard;

  late final _DiagnosticsEndpoint diagnostics;

  late final _GrowthEndpoint growth;

  late final _GuidanceEndpoint guidance;

  late final _IdeaEndpoint idea;

  late final _LearningGoalEndpoint learningGoal;

  late final _NotificationEndpoint notification;

  late final _OpportunityEndpoint opportunity;

  late final _ProfileEndpoint profile;

  late final _SkillEndpoint skill;

  late final _ProjectIntelligenceEndpoint projectIntelligence;

  late final _RoadmapEndpoint roadmap;

  late final _PublicExploreEndpoint publicExplore;

  late final _TechnologyUpdateEndpoint technologyUpdate;
}

class _InternalTestEndpoints extends TestEndpoints
    implements _ist.InternalTestEndpoints {
  @override
  void initialize(
    _is.SerializationManager serializationManager,
    _is.EndpointDispatch endpoints,
  ) {
    ai = _AiEndpoint(
      endpoints,
      serializationManager,
    );
    attachment = _AttachmentEndpoint(
      endpoints,
      serializationManager,
    );
    emailIdp = _EmailIdpEndpoint(
      endpoints,
      serializationManager,
    );
    googleIdp = _GoogleIdpEndpoint(
      endpoints,
      serializationManager,
    );
    jwtRefresh = _JwtRefreshEndpoint(
      endpoints,
      serializationManager,
    );
    dashboard = _DashboardEndpoint(
      endpoints,
      serializationManager,
    );
    diagnostics = _DiagnosticsEndpoint(
      endpoints,
      serializationManager,
    );
    growth = _GrowthEndpoint(
      endpoints,
      serializationManager,
    );
    guidance = _GuidanceEndpoint(
      endpoints,
      serializationManager,
    );
    idea = _IdeaEndpoint(
      endpoints,
      serializationManager,
    );
    learningGoal = _LearningGoalEndpoint(
      endpoints,
      serializationManager,
    );
    notification = _NotificationEndpoint(
      endpoints,
      serializationManager,
    );
    opportunity = _OpportunityEndpoint(
      endpoints,
      serializationManager,
    );
    profile = _ProfileEndpoint(
      endpoints,
      serializationManager,
    );
    skill = _SkillEndpoint(
      endpoints,
      serializationManager,
    );
    projectIntelligence = _ProjectIntelligenceEndpoint(
      endpoints,
      serializationManager,
    );
    roadmap = _RoadmapEndpoint(
      endpoints,
      serializationManager,
    );
    publicExplore = _PublicExploreEndpoint(
      endpoints,
      serializationManager,
    );
    technologyUpdate = _TechnologyUpdateEndpoint(
      endpoints,
      serializationManager,
    );
  }
}

class _FutureCalls {
  late final notificationAutomationCalls =
      _NotificationAutomationCallsFutureCall();

  late final opportunitySyncCalls = _OpportunitySyncCallsFutureCall();

  late final feedSyncCalls = _FeedSyncCallsFutureCall();
}

class _AiEndpoint {
  _AiEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iw7vllqg.AiStatus> getStatus(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'ai',
            method: 'getStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'ai',
          methodName: 'getStatus',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iw7vllqg.AiStatus>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _AttachmentEndpoint {
  _AttachmentEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_imnt7iee.AttachmentUploadTicket> requestDirectUpload(
    _ist.TestSessionBuilder sessionBuilder, {
    required _ia5m9tj0.AttachmentCategory category,
    required _ijw4ty9k.AttachmentEntityType entityType,
    required int entityId,
    required String fileName,
    String? mimeType,
    required int declaredSizeBytes,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'attachment',
            method: 'requestDirectUpload',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'attachment',
          methodName: 'requestDirectUpload',
          parameters: _ist.testObjectToJson({
            'category': category,
            'entityType': entityType,
            'entityId': entityId,
            'fileName': fileName,
            'mimeType': mimeType,
            'declaredSizeBytes': declaredSizeBytes,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_imnt7iee.AttachmentUploadTicket>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_il7gtb28.AttachmentRecord> confirmDirectUpload(
    _ist.TestSessionBuilder sessionBuilder, {
    required String storagePath,
    required _ia5m9tj0.AttachmentCategory category,
    required _ijw4ty9k.AttachmentEntityType entityType,
    required int entityId,
    required String originalFileName,
    String? mimeType,
    String? description,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'attachment',
            method: 'confirmDirectUpload',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'attachment',
          methodName: 'confirmDirectUpload',
          parameters: _ist.testObjectToJson({
            'storagePath': storagePath,
            'category': category,
            'entityType': entityType,
            'entityId': entityId,
            'originalFileName': originalFileName,
            'mimeType': mimeType,
            'description': description,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_il7gtb28.AttachmentRecord>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_il7gtb28.AttachmentRecord> uploadInlineAttachment(
    _ist.TestSessionBuilder sessionBuilder, {
    required _ia5m9tj0.AttachmentCategory category,
    required _ijw4ty9k.AttachmentEntityType entityType,
    required int entityId,
    required String fileName,
    String? mimeType,
    required _idt.ByteData bytes,
    String? description,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'attachment',
            method: 'uploadInlineAttachment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'attachment',
          methodName: 'uploadInlineAttachment',
          parameters: _ist.testObjectToJson({
            'category': category,
            'entityType': entityType,
            'entityId': entityId,
            'fileName': fileName,
            'mimeType': mimeType,
            'bytes': bytes,
            'description': description,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_il7gtb28.AttachmentRecord>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_il7gtb28.AttachmentRecord>> getAttachments(
    _ist.TestSessionBuilder sessionBuilder, {
    _ijw4ty9k.AttachmentEntityType? entityType,
    int? entityId,
    _ia5m9tj0.AttachmentCategory? category,
    int? limit,
    int? offset,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'attachment',
            method: 'getAttachments',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'attachment',
          methodName: 'getAttachments',
          parameters: _ist.testObjectToJson({
            'entityType': entityType,
            'entityId': entityId,
            'category': category,
            'limit': limit,
            'offset': offset,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_il7gtb28.AttachmentRecord>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i17xmz75.AttachmentDownloadPayload> downloadAttachment(
    _ist.TestSessionBuilder sessionBuilder,
    int attachmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'attachment',
            method: 'downloadAttachment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'attachment',
          methodName: 'downloadAttachment',
          parameters: _ist.testObjectToJson({'attachmentId': attachmentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i17xmz75.AttachmentDownloadPayload>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_il7gtb28.AttachmentRecord> deleteAttachment(
    _ist.TestSessionBuilder sessionBuilder,
    int attachmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'attachment',
            method: 'deleteAttachment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'attachment',
          methodName: 'deleteAttachment',
          parameters: _ist.testObjectToJson({'attachmentId': attachmentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_il7gtb28.AttachmentRecord>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _EmailIdpEndpoint {
  _EmailIdpEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iacs.AuthSuccess> login(
    _ist.TestSessionBuilder sessionBuilder, {
    required String email,
    required String password,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'login',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'login',
          parameters: _ist.testObjectToJson({
            'email': email,
            'password': password,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_is.UuidValue> startRegistration(
    _ist.TestSessionBuilder sessionBuilder, {
    required String email,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'startRegistration',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'startRegistration',
          parameters: _ist.testObjectToJson({'email': email}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_is.UuidValue>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<String> verifyRegistrationCode(
    _ist.TestSessionBuilder sessionBuilder, {
    required _is.UuidValue accountRequestId,
    required String verificationCode,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'verifyRegistrationCode',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'verifyRegistrationCode',
          parameters: _ist.testObjectToJson({
            'accountRequestId': accountRequestId,
            'verificationCode': verificationCode,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<String>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iacs.AuthSuccess> finishRegistration(
    _ist.TestSessionBuilder sessionBuilder, {
    required String registrationToken,
    required String password,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'finishRegistration',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'finishRegistration',
          parameters: _ist.testObjectToJson({
            'registrationToken': registrationToken,
            'password': password,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_is.UuidValue> startPasswordReset(
    _ist.TestSessionBuilder sessionBuilder, {
    required String email,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'startPasswordReset',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'startPasswordReset',
          parameters: _ist.testObjectToJson({'email': email}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_is.UuidValue>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<String> verifyPasswordResetCode(
    _ist.TestSessionBuilder sessionBuilder, {
    required _is.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'verifyPasswordResetCode',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'verifyPasswordResetCode',
          parameters: _ist.testObjectToJson({
            'passwordResetRequestId': passwordResetRequestId,
            'verificationCode': verificationCode,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<String>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> finishPasswordReset(
    _ist.TestSessionBuilder sessionBuilder, {
    required String finishPasswordResetToken,
    required String newPassword,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'finishPasswordReset',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'finishPasswordReset',
          parameters: _ist.testObjectToJson({
            'finishPasswordResetToken': finishPasswordResetToken,
            'newPassword': newPassword,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<bool> hasAccount(_ist.TestSessionBuilder sessionBuilder) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'hasAccount',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'hasAccount',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<bool>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _GoogleIdpEndpoint {
  _GoogleIdpEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<bool> isConfigured(_ist.TestSessionBuilder sessionBuilder) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'googleIdp',
            method: 'isConfigured',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'googleIdp',
          methodName: 'isConfigured',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<bool>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<String?> getPublicClientId(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'googleIdp',
            method: 'getPublicClientId',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'googleIdp',
          methodName: 'getPublicClientId',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<String?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iacs.AuthSuccess> login(
    _ist.TestSessionBuilder sessionBuilder, {
    required String idToken,
    required String? accessToken,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'googleIdp',
            method: 'login',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'googleIdp',
          methodName: 'login',
          parameters: _ist.testObjectToJson({
            'idToken': idToken,
            'accessToken': accessToken,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iacs.AuthSuccess> loginWithCode(
    _ist.TestSessionBuilder sessionBuilder, {
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'googleIdp',
            method: 'loginWithCode',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'googleIdp',
          methodName: 'loginWithCode',
          parameters: _ist.testObjectToJson({
            'code': code,
            'codeVerifier': codeVerifier,
            'redirectUri': redirectUri,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<bool> hasAccount(_ist.TestSessionBuilder sessionBuilder) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'googleIdp',
            method: 'hasAccount',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'googleIdp',
          methodName: 'hasAccount',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<bool>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _JwtRefreshEndpoint {
  _JwtRefreshEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iacs.AuthSuccess> refreshAccessToken(
    _ist.TestSessionBuilder sessionBuilder, {
    String? refreshToken,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'jwtRefresh',
            method: 'refreshAccessToken',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'jwtRefresh',
          methodName: 'refreshAccessToken',
          parameters: _ist.testObjectToJson({'refreshToken': refreshToken}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _DashboardEndpoint {
  _DashboardEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ifp9c7kt.DashboardSnapshot> getDashboardSnapshot(
    _ist.TestSessionBuilder sessionBuilder, {
    bool? forceRefresh,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'dashboard',
            method: 'getDashboardSnapshot',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'dashboard',
          methodName: 'getDashboardSnapshot',
          parameters: _ist.testObjectToJson({'forceRefresh': forceRefresh}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ifp9c7kt.DashboardSnapshot>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iycnejwp.DashboardInsight> refreshDashboardInsights(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'dashboard',
            method: 'refreshDashboardInsights',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'dashboard',
          methodName: 'refreshDashboardInsights',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iycnejwp.DashboardInsight>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iycnejwp.DashboardInsight>> getInsightHistory(
    _ist.TestSessionBuilder sessionBuilder, {
    int? limit,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'dashboard',
            method: 'getInsightHistory',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'dashboard',
          methodName: 'getInsightHistory',
          parameters: _ist.testObjectToJson({'limit': limit}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iycnejwp.DashboardInsight>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _DiagnosticsEndpoint {
  _DiagnosticsEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_i1cbhtnu.SystemDiagnosticsSnapshot> getSystemHealth(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'diagnostics',
            method: 'getSystemHealth',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'diagnostics',
          methodName: 'getSystemHealth',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i1cbhtnu.SystemDiagnosticsSnapshot>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _GrowthEndpoint {
  _GrowthEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ijqmta47.GrowthMilestone> createMilestone(
    _ist.TestSessionBuilder sessionBuilder, {
    required String title,
    required String description,
    DateTime? targetDate,
    _i8b46ahy.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'createMilestone',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'createMilestone',
          parameters: _ist.testObjectToJson({
            'title': title,
            'description': description,
            'targetDate': targetDate,
            'status': status,
            'relatedLearningGoalId': relatedLearningGoalId,
            'relatedRoadmapStepId': relatedRoadmapStepId,
            'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
            'reflectionNote': reflectionNote,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ijqmta47.GrowthMilestone>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ijqmta47.GrowthMilestone>> getMilestones(
    _ist.TestSessionBuilder sessionBuilder, {
    _i8b46ahy.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'getMilestones',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'getMilestones',
          parameters: _ist.testObjectToJson({
            'status': status,
            'relatedLearningGoalId': relatedLearningGoalId,
            'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_ijqmta47.GrowthMilestone>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ijqmta47.GrowthMilestone> updateMilestone(
    _ist.TestSessionBuilder sessionBuilder, {
    required int milestoneId,
    String? title,
    String? description,
    DateTime? targetDate,
    bool? clearTargetDate,
    _i8b46ahy.GrowthMilestoneStatus? status,
    String? reflectionNote,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'updateMilestone',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'updateMilestone',
          parameters: _ist.testObjectToJson({
            'milestoneId': milestoneId,
            'title': title,
            'description': description,
            'targetDate': targetDate,
            'clearTargetDate': clearTargetDate,
            'status': status,
            'reflectionNote': reflectionNote,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ijqmta47.GrowthMilestone>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ijqmta47.GrowthMilestone> updateMilestoneStatus(
    _ist.TestSessionBuilder sessionBuilder,
    int milestoneId,
    _i8b46ahy.GrowthMilestoneStatus status,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'updateMilestoneStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'updateMilestoneStatus',
          parameters: _ist.testObjectToJson({
            'milestoneId': milestoneId,
            'status': status,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ijqmta47.GrowthMilestone>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i1lbbkbe.GrowthEvidence> submitEvidence(
    _ist.TestSessionBuilder sessionBuilder, {
    required String title,
    required String description,
    required _i1nvrxmk.SkillEvidenceType evidenceType,
    String? evidenceReference,
    _ism4b3i4.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'submitEvidence',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'submitEvidence',
          parameters: _ist.testObjectToJson({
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
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i1lbbkbe.GrowthEvidence>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i1lbbkbe.GrowthEvidence>> getEvidenceList(
    _ist.TestSessionBuilder sessionBuilder, {
    _i1nvrxmk.SkillEvidenceType? evidenceType,
    _ism4b3i4.SkillVerificationStatus? verificationStatus,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'getEvidenceList',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'getEvidenceList',
          parameters: _ist.testObjectToJson({
            'evidenceType': evidenceType,
            'verificationStatus': verificationStatus,
            'relatedSkillId': relatedSkillId,
            'relatedLearningGoalId': relatedLearningGoalId,
            'relatedRoadmapStepId': relatedRoadmapStepId,
            'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
            'relatedMilestoneId': relatedMilestoneId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i1lbbkbe.GrowthEvidence>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i1lbbkbe.GrowthEvidence> updateEvidence(
    _ist.TestSessionBuilder sessionBuilder, {
    required int evidenceId,
    String? title,
    String? description,
    _i1nvrxmk.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    bool? clearEvidenceReference,
    _ism4b3i4.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    String? auditNote,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'updateEvidence',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'updateEvidence',
          parameters: _ist.testObjectToJson({
            'evidenceId': evidenceId,
            'title': title,
            'description': description,
            'evidenceType': evidenceType,
            'evidenceReference': evidenceReference,
            'clearEvidenceReference': clearEvidenceReference,
            'verificationStatus': verificationStatus,
            'userFeedbackNote': userFeedbackNote,
            'auditNote': auditNote,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i1lbbkbe.GrowthEvidence>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ima9zfdp.GrowthEvidenceAudit>> getEvidenceAuditTrail(
    _ist.TestSessionBuilder sessionBuilder,
    int evidenceId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'getEvidenceAuditTrail',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'getEvidenceAuditTrail',
          parameters: _ist.testObjectToJson({'evidenceId': evidenceId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_ima9zfdp.GrowthEvidenceAudit>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ie77k3c6.SkillHistoryEntry> recordSkillHistorySnapshot(
    _ist.TestSessionBuilder sessionBuilder,
    int skillId, {
    String? changeNote,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'recordSkillHistorySnapshot',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'recordSkillHistorySnapshot',
          parameters: _ist.testObjectToJson({
            'skillId': skillId,
            'changeNote': changeNote,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ie77k3c6.SkillHistoryEntry>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ie77k3c6.SkillHistoryEntry>> getSkillHistory(
    _ist.TestSessionBuilder sessionBuilder, {
    int? skillId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'getSkillHistory',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'getSkillHistory',
          parameters: _ist.testObjectToJson({'skillId': skillId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_ie77k3c6.SkillHistoryEntry>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_isiikf1v.GrowthSummary> getGrowthSummary(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'growth',
            method: 'getGrowthSummary',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'growth',
          methodName: 'getGrowthSummary',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_isiikf1v.GrowthSummary>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _GuidanceEndpoint {
  _GuidanceEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<List<_iaqw6f9v.GuidanceRecommendation>> getRecommendations(
    _ist.TestSessionBuilder sessionBuilder, {
    _i0eas3y7.RecommendationStatus? status,
    _iyljz4z9.RecommendationType? recommendationType,
    _i8i5fi1z.RecommendationPriority? priority,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'guidance',
            method: 'getRecommendations',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'guidance',
          methodName: 'getRecommendations',
          parameters: _ist.testObjectToJson({
            'status': status,
            'recommendationType': recommendationType,
            'priority': priority,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iaqw6f9v.GuidanceRecommendation>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iaqw6f9v.GuidanceRecommendation> getRecommendationById(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'guidance',
            method: 'getRecommendationById',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'guidance',
          methodName: 'getRecommendationById',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iaqw6f9v.GuidanceRecommendation>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iaqw6f9v.GuidanceRecommendation>> generateRecommendations(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'guidance',
            method: 'generateRecommendations',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'guidance',
          methodName: 'generateRecommendations',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iaqw6f9v.GuidanceRecommendation>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iaqw6f9v.GuidanceRecommendation>> generateAiRecommendations(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'guidance',
            method: 'generateAiRecommendations',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'guidance',
          methodName: 'generateAiRecommendations',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iaqw6f9v.GuidanceRecommendation>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iaqw6f9v.GuidanceRecommendation>> refreshRecommendations(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'guidance',
            method: 'refreshRecommendations',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'guidance',
          methodName: 'refreshRecommendations',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iaqw6f9v.GuidanceRecommendation>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iaqw6f9v.GuidanceRecommendation> updateRecommendationStatus(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
    _i0eas3y7.RecommendationStatus status,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'guidance',
            method: 'updateRecommendationStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'guidance',
          methodName: 'updateRecommendationStatus',
          parameters: _ist.testObjectToJson({
            'id': id,
            'status': status,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iaqw6f9v.GuidanceRecommendation>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iaqw6f9v.GuidanceRecommendation> dismissRecommendation(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'guidance',
            method: 'dismissRecommendation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'guidance',
          methodName: 'dismissRecommendation',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iaqw6f9v.GuidanceRecommendation>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _IdeaEndpoint {
  _IdeaEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iuxbenx8.Idea> create(
    _ist.TestSessionBuilder sessionBuilder,
    String title,
    String category,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'idea',
            method: 'create',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'idea',
          methodName: 'create',
          parameters: _ist.testObjectToJson({
            'title': title,
            'category': category,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iuxbenx8.Idea>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iuxbenx8.Idea>> list(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'idea',
            method: 'list',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'idea',
          methodName: 'list',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iuxbenx8.Idea>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iuxbenx8.Idea> random(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'idea',
            method: 'random',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'idea',
          methodName: 'random',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iuxbenx8.Idea>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _LearningGoalEndpoint {
  _LearningGoalEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_it0hpbag.LearningGoal> createGoal(
    _ist.TestSessionBuilder sessionBuilder, {
    required String title,
    required String description,
    required String category,
    DateTime? targetDate,
    _icb58tlp.GoalStatus? status,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'learningGoal',
            method: 'createGoal',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'learningGoal',
          methodName: 'createGoal',
          parameters: _ist.testObjectToJson({
            'title': title,
            'description': description,
            'category': category,
            'targetDate': targetDate,
            'status': status,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_it0hpbag.LearningGoal>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_it0hpbag.LearningGoal>> getAllGoals(
    _ist.TestSessionBuilder sessionBuilder, {
    _icb58tlp.GoalStatus? status,
    String? category,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'learningGoal',
            method: 'getAllGoals',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'learningGoal',
          methodName: 'getAllGoals',
          parameters: _ist.testObjectToJson({
            'status': status,
            'category': category,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_it0hpbag.LearningGoal>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_it0hpbag.LearningGoal> getGoalById(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'learningGoal',
            method: 'getGoalById',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'learningGoal',
          methodName: 'getGoalById',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_it0hpbag.LearningGoal>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_it0hpbag.LearningGoal> updateGoal(
    _ist.TestSessionBuilder sessionBuilder, {
    required int id,
    String? title,
    String? description,
    String? category,
    DateTime? targetDate,
    _icb58tlp.GoalStatus? status,
    bool? clearTargetDate,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'learningGoal',
            method: 'updateGoal',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'learningGoal',
          methodName: 'updateGoal',
          parameters: _ist.testObjectToJson({
            'id': id,
            'title': title,
            'description': description,
            'category': category,
            'targetDate': targetDate,
            'status': status,
            'clearTargetDate': clearTargetDate,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_it0hpbag.LearningGoal>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_it0hpbag.LearningGoal> updateGoalStatus(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
    _icb58tlp.GoalStatus status,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'learningGoal',
            method: 'updateGoalStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'learningGoal',
          methodName: 'updateGoalStatus',
          parameters: _ist.testObjectToJson({
            'id': id,
            'status': status,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_it0hpbag.LearningGoal>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_it0hpbag.LearningGoal> deleteGoal(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'learningGoal',
            method: 'deleteGoal',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'learningGoal',
          methodName: 'deleteGoal',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_it0hpbag.LearningGoal>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _NotificationEndpoint {
  _NotificationEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<List<_i96g6nwx.NotificationItem>> getNotifications(
    _ist.TestSessionBuilder sessionBuilder, {
    bool? isRead,
    _ibyz7r7r.NotificationCategory? category,
    _ihm37auc.NotificationPriority? priority,
    int? limit,
    int? offset,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'getNotifications',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'getNotifications',
          parameters: _ist.testObjectToJson({
            'isRead': isRead,
            'category': category,
            'priority': priority,
            'limit': limit,
            'offset': offset,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i96g6nwx.NotificationItem>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i96g6nwx.NotificationItem> getNotificationById(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'getNotificationById',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'getNotificationById',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i96g6nwx.NotificationItem>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i96g6nwx.NotificationItem> markAsRead(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'markAsRead',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'markAsRead',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i96g6nwx.NotificationItem>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<int> markAllAsRead(_ist.TestSessionBuilder sessionBuilder) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'markAllAsRead',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'markAllAsRead',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<int>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iucptbw4.NotificationDigest>> getDigests(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'getDigests',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'getDigests',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iucptbw4.NotificationDigest>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_icz3f00b.NotificationScheduleSettings> getScheduleSettings(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'getScheduleSettings',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'getScheduleSettings',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_icz3f00b.NotificationScheduleSettings>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_icz3f00b.NotificationScheduleSettings> updateScheduleSettings(
    _ist.TestSessionBuilder sessionBuilder, {
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _ix2vbvvv.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'updateScheduleSettings',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'updateScheduleSettings',
          parameters: _ist.testObjectToJson({
            'timezoneOffsetMinutes': timezoneOffsetMinutes,
            'timezoneName': timezoneName,
            'quietHoursEnabled': quietHoursEnabled,
            'quietHoursStartHour': quietHoursStartHour,
            'quietHoursEndHour': quietHoursEndHour,
            'digestCadence': digestCadence,
            'dailyDigestHourLocal': dailyDigestHourLocal,
            'weeklyDigestWeekday': weeklyDigestWeekday,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_icz3f00b.NotificationScheduleSettings>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_itddcj3k.NotificationDeliveryAttempt>> getDeliveryAttempts(
    _ist.TestSessionBuilder sessionBuilder,
    int notificationId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'getDeliveryAttempts',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'getDeliveryAttempts',
          parameters: _ist.testObjectToJson({'notificationId': notificationId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_itddcj3k.NotificationDeliveryAttempt>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Stream<_i96g6nwx.NotificationItem> subscribeNotifications(
    _ist.TestSessionBuilder sessionBuilder,
  ) {
    var _localTestStreamManager =
        _ist.TestStreamManager<_i96g6nwx.NotificationItem>();
    _ist.callStreamFunctionAndHandleExceptions(
      () async {
        var _localUniqueSession =
            (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
              endpoint: 'notification',
              method: 'subscribeNotifications',
            );
        var _localCallContext = await _endpointDispatch
            .getMethodStreamCallContext(
              createSessionCallback: (_) => _localUniqueSession,
              endpointPath: 'notification',
              methodName: 'subscribeNotifications',
              arguments: {},
              requestedInputStreams: [],
              serializationManager: _serializationManager,
            );
        await _localTestStreamManager.callStreamMethod(
          _localCallContext,
          _localUniqueSession,
          {},
        );
      },
      _localTestStreamManager.outputStreamController,
    );
    return _localTestStreamManager.outputStreamController.stream;
  }

  _ida.Future<List<_i96g6nwx.NotificationItem>> refreshMyNotifications(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'refreshMyNotifications',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'refreshMyNotifications',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i96g6nwx.NotificationItem>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iucptbw4.NotificationDigest?> generateMyDigestNow(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'generateMyDigestNow',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'generateMyDigestNow',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iucptbw4.NotificationDigest?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix07l2g5.DevicePushToken> registerDeviceToken(
    _ist.TestSessionBuilder sessionBuilder, {
    required String token,
    required String platform,
    String? appVersion,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'registerDeviceToken',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'registerDeviceToken',
          parameters: _ist.testObjectToJson({
            'token': token,
            'platform': platform,
            'appVersion': appVersion,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ix07l2g5.DevicePushToken>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<bool> removeDeviceToken(
    _ist.TestSessionBuilder sessionBuilder, {
    required String token,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'notification',
            method: 'removeDeviceToken',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'notification',
          methodName: 'removeDeviceToken',
          parameters: _ist.testObjectToJson({'token': token}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<bool>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _OpportunityEndpoint {
  _OpportunityEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iqkoober.OpportunityItem> createOpportunity(
    _ist.TestSessionBuilder sessionBuilder, {
    required String title,
    required String organization,
    required String description,
    required _ijrvg5zc.OpportunityKind opportunityKind,
    required _izw8rhz3.TechnologyDomain technologyDomain,
    required String sourceName,
    required String sourceUrl,
    DateTime? applicationDeadline,
    DateTime? eventStartDate,
    DateTime? eventEndDate,
    List<String>? eligibilityCriteria,
    List<String>? requiredSkills,
    String? locationMode,
    _i8ng6cos.OpportunityStatus? status,
    String? applicationNotes,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'createOpportunity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'createOpportunity',
          parameters: _ist.testObjectToJson({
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
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iqkoober.OpportunityItem>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iqkoober.OpportunityItem>> getOpportunities(
    _ist.TestSessionBuilder sessionBuilder, {
    _ijrvg5zc.OpportunityKind? opportunityKind,
    _izw8rhz3.TechnologyDomain? technologyDomain,
    _i8ng6cos.OpportunityStatus? status,
    bool? upcomingOnly,
    int? limit,
    int? offset,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'getOpportunities',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'getOpportunities',
          parameters: _ist.testObjectToJson({
            'opportunityKind': opportunityKind,
            'technologyDomain': technologyDomain,
            'status': status,
            'upcomingOnly': upcomingOnly,
            'limit': limit,
            'offset': offset,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iqkoober.OpportunityItem>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iqkoober.OpportunityItem> getOpportunityById(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'getOpportunityById',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'getOpportunityById',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iqkoober.OpportunityItem>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iqkoober.OpportunityItem> updateOpportunity(
    _ist.TestSessionBuilder sessionBuilder, {
    required int id,
    String? title,
    String? organization,
    String? description,
    _ijrvg5zc.OpportunityKind? opportunityKind,
    _izw8rhz3.TechnologyDomain? technologyDomain,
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
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'updateOpportunity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'updateOpportunity',
          parameters: _ist.testObjectToJson({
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
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iqkoober.OpportunityItem>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iqkoober.OpportunityItem> updateOpportunityStatus(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
    _i8ng6cos.OpportunityStatus status,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'updateOpportunityStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'updateOpportunityStatus',
          parameters: _ist.testObjectToJson({
            'id': id,
            'status': status,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iqkoober.OpportunityItem>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iqkoober.OpportunityItem> deleteOpportunity(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'deleteOpportunity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'deleteOpportunity',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iqkoober.OpportunityItem>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ibmrm7og.OpportunityAssessment> assessOpportunityAlignment(
    _ist.TestSessionBuilder sessionBuilder,
    int opportunityId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'assessOpportunityAlignment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'assessOpportunityAlignment',
          parameters: _ist.testObjectToJson({'opportunityId': opportunityId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ibmrm7og.OpportunityAssessment>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ikt7lic1.OpportunitySyncSummary> syncPublicOpportunities(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'syncPublicOpportunities',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'syncPublicOpportunities',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ikt7lic1.OpportunitySyncSummary>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ikt7lic1.OpportunitySyncSummary> getOpportunitySyncStatus(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'getOpportunitySyncStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'getOpportunitySyncStatus',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ikt7lic1.OpportunitySyncSummary>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iqkoober.OpportunityItem> explainOpportunityWithAi(
    _ist.TestSessionBuilder sessionBuilder,
    int opportunityId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'opportunity',
            method: 'explainOpportunityWithAi',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'opportunity',
          methodName: 'explainOpportunityWithAi',
          parameters: _ist.testObjectToJson({'opportunityId': opportunityId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iqkoober.OpportunityItem>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _ProfileEndpoint {
  _ProfileEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iear60ar.LearnerProfile> createOrGetProfile(
    _ist.TestSessionBuilder sessionBuilder, {
    required String displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    _iuop1b7g.ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'profile',
            method: 'createOrGetProfile',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'profile',
          methodName: 'createOrGetProfile',
          parameters: _ist.testObjectToJson({
            'displayName': displayName,
            'areasOfInterest': areasOfInterest,
            'learningPreferences': learningPreferences,
            'experienceLevel': experienceLevel,
            'preferredTechDomains': preferredTechDomains,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iear60ar.LearnerProfile>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iear60ar.LearnerProfile> getProfile(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'profile',
            method: 'getProfile',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'profile',
          methodName: 'getProfile',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iear60ar.LearnerProfile>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iear60ar.LearnerProfile> updateProfile(
    _ist.TestSessionBuilder sessionBuilder, {
    String? displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    _iuop1b7g.ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'profile',
            method: 'updateProfile',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'profile',
          methodName: 'updateProfile',
          parameters: _ist.testObjectToJson({
            'displayName': displayName,
            'areasOfInterest': areasOfInterest,
            'learningPreferences': learningPreferences,
            'experienceLevel': experienceLevel,
            'preferredTechDomains': preferredTechDomains,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iear60ar.LearnerProfile>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iikkd8ik.UserPreferences> getPreferences(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'profile',
            method: 'getPreferences',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'profile',
          methodName: 'getPreferences',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iikkd8ik.UserPreferences>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iikkd8ik.UserPreferences> updatePreferences(
    _ist.TestSessionBuilder sessionBuilder, {
    List<String>? technologyInterests,
    List<String>? goalFocusPreferences,
    bool? notificationsEnabled,
    bool? importantUpdatesEnabled,
    bool? ordinaryUpdatesEnabled,
    _igiimqn7.UpdateCadencePreference? updateCadence,
    _iipjkomw.GuidanceStylePreference? guidanceStyle,
    bool? proactiveSuggestionsEnabled,
    bool? challengeAssumptionsEnabled,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'profile',
            method: 'updatePreferences',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'profile',
          methodName: 'updatePreferences',
          parameters: _ist.testObjectToJson({
            'technologyInterests': technologyInterests,
            'goalFocusPreferences': goalFocusPreferences,
            'notificationsEnabled': notificationsEnabled,
            'importantUpdatesEnabled': importantUpdatesEnabled,
            'ordinaryUpdatesEnabled': ordinaryUpdatesEnabled,
            'updateCadence': updateCadence,
            'guidanceStyle': guidanceStyle,
            'proactiveSuggestionsEnabled': proactiveSuggestionsEnabled,
            'challengeAssumptionsEnabled': challengeAssumptionsEnabled,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iikkd8ik.UserPreferences>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iohnm358.ProfileContext> getProfileContext(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'profile',
            method: 'getProfileContext',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'profile',
          methodName: 'getProfileContext',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iohnm358.ProfileContext>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _SkillEndpoint {
  _SkillEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_i6c6kvib.UserSkill> addSkill(
    _ist.TestSessionBuilder sessionBuilder, {
    required String skillName,
    required String technologyCategory,
    required String proficiencyDescription,
    _ism4b3i4.SkillVerificationStatus? verificationStatus,
    _i1nvrxmk.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'skill',
            method: 'addSkill',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'skill',
          methodName: 'addSkill',
          parameters: _ist.testObjectToJson({
            'skillName': skillName,
            'technologyCategory': technologyCategory,
            'proficiencyDescription': proficiencyDescription,
            'verificationStatus': verificationStatus,
            'evidenceType': evidenceType,
            'evidenceReference': evidenceReference,
            'evidenceDescription': evidenceDescription,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i6c6kvib.UserSkill>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i6c6kvib.UserSkill>> getSkills(
    _ist.TestSessionBuilder sessionBuilder, {
    String? technologyCategory,
    _ism4b3i4.SkillVerificationStatus? verificationStatus,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'skill',
            method: 'getSkills',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'skill',
          methodName: 'getSkills',
          parameters: _ist.testObjectToJson({
            'technologyCategory': technologyCategory,
            'verificationStatus': verificationStatus,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i6c6kvib.UserSkill>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6c6kvib.UserSkill> getSkillById(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'skill',
            method: 'getSkillById',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'skill',
          methodName: 'getSkillById',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i6c6kvib.UserSkill>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6c6kvib.UserSkill> updateSkill(
    _ist.TestSessionBuilder sessionBuilder, {
    required int id,
    String? skillName,
    String? technologyCategory,
    String? proficiencyDescription,
    _ism4b3i4.SkillVerificationStatus? verificationStatus,
    _i1nvrxmk.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
    bool? clearEvidence,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'skill',
            method: 'updateSkill',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'skill',
          methodName: 'updateSkill',
          parameters: _ist.testObjectToJson({
            'id': id,
            'skillName': skillName,
            'technologyCategory': technologyCategory,
            'proficiencyDescription': proficiencyDescription,
            'verificationStatus': verificationStatus,
            'evidenceType': evidenceType,
            'evidenceReference': evidenceReference,
            'evidenceDescription': evidenceDescription,
            'clearEvidence': clearEvidence,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i6c6kvib.UserSkill>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6c6kvib.UserSkill> removeSkill(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'skill',
            method: 'removeSkill',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'skill',
          methodName: 'removeSkill',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i6c6kvib.UserSkill>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _ProjectIntelligenceEndpoint {
  _ProjectIntelligenceEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_i9scn290.ProjectWorkspace> createWorkspace(
    _ist.TestSessionBuilder sessionBuilder, {
    required String title,
    required String problemStatement,
    required String targetUsers,
    required String currentAlternatives,
    required String proposedApproach,
    _irulmyh9.ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'createWorkspace',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'createWorkspace',
          parameters: _ist.testObjectToJson({
            'title': title,
            'problemStatement': problemStatement,
            'targetUsers': targetUsers,
            'currentAlternatives': currentAlternatives,
            'proposedApproach': proposedApproach,
            'projectStage': projectStage,
            'relatedIdeaId': relatedIdeaId,
            'relatedLearningGoalId': relatedLearningGoalId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i9scn290.ProjectWorkspace>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i9scn290.ProjectWorkspace>> getWorkspaces(
    _ist.TestSessionBuilder sessionBuilder, {
    _irulmyh9.ProjectStage? projectStage,
    int? relatedLearningGoalId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'getWorkspaces',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'getWorkspaces',
          parameters: _ist.testObjectToJson({
            'projectStage': projectStage,
            'relatedLearningGoalId': relatedLearningGoalId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i9scn290.ProjectWorkspace>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihgp63x7.ProjectWorkspaceDetail> getWorkspaceById(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'getWorkspaceById',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'getWorkspaceById',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ihgp63x7.ProjectWorkspaceDetail>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i9scn290.ProjectWorkspace> updateWorkspace(
    _ist.TestSessionBuilder sessionBuilder, {
    required int id,
    String? title,
    String? problemStatement,
    String? targetUsers,
    String? currentAlternatives,
    String? proposedApproach,
    _irulmyh9.ProjectStage? projectStage,
    int? relatedIdeaId,
    bool? clearRelatedIdea,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'updateWorkspace',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'updateWorkspace',
          parameters: _ist.testObjectToJson({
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
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i9scn290.ProjectWorkspace>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i9scn290.ProjectWorkspace> deleteWorkspace(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'deleteWorkspace',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'deleteWorkspace',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i9scn290.ProjectWorkspace>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i60y5dor.ProjectAnalysis> addProjectAnalysis(
    _ist.TestSessionBuilder sessionBuilder, {
    required int workspaceId,
    required _id3kba7n.ProjectAnalysisType analysisType,
    required String findings,
    required String assumptions,
    required String limitations,
    List<String>? evidenceReferences,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'addProjectAnalysis',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'addProjectAnalysis',
          parameters: _ist.testObjectToJson({
            'workspaceId': workspaceId,
            'analysisType': analysisType,
            'findings': findings,
            'assumptions': assumptions,
            'limitations': limitations,
            'evidenceReferences': evidenceReferences,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i60y5dor.ProjectAnalysis>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i60y5dor.ProjectAnalysis>> getProjectAnalyses(
    _ist.TestSessionBuilder sessionBuilder, {
    required int workspaceId,
    _id3kba7n.ProjectAnalysisType? analysisType,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'getProjectAnalyses',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'getProjectAnalyses',
          parameters: _ist.testObjectToJson({
            'workspaceId': workspaceId,
            'analysisType': analysisType,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i60y5dor.ProjectAnalysis>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iluauo1b.ProjectPlan> createProjectPlan(
    _ist.TestSessionBuilder sessionBuilder, {
    required int workspaceId,
    required String title,
    required String architectureDescription,
    List<String>? suggestedTechnologyStack,
    required String mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
    _iao1p9wa.ProjectPlanStatus? status,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'createProjectPlan',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'createProjectPlan',
          parameters: _ist.testObjectToJson({
            'workspaceId': workspaceId,
            'title': title,
            'architectureDescription': architectureDescription,
            'suggestedTechnologyStack': suggestedTechnologyStack,
            'mvpScope': mvpScope,
            'dependencies': dependencies,
            'risks': risks,
            'validationQuestions': validationQuestions,
            'status': status,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iluauo1b.ProjectPlan>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iluauo1b.ProjectPlan> updateProjectPlan(
    _ist.TestSessionBuilder sessionBuilder, {
    required int planId,
    String? title,
    String? architectureDescription,
    List<String>? suggestedTechnologyStack,
    String? mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'updateProjectPlan',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'updateProjectPlan',
          parameters: _ist.testObjectToJson({
            'planId': planId,
            'title': title,
            'architectureDescription': architectureDescription,
            'suggestedTechnologyStack': suggestedTechnologyStack,
            'mvpScope': mvpScope,
            'dependencies': dependencies,
            'risks': risks,
            'validationQuestions': validationQuestions,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iluauo1b.ProjectPlan>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iluauo1b.ProjectPlan> updateProjectPlanStatus(
    _ist.TestSessionBuilder sessionBuilder,
    int planId,
    _iao1p9wa.ProjectPlanStatus status,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'updateProjectPlanStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'updateProjectPlanStatus',
          parameters: _ist.testObjectToJson({
            'planId': planId,
            'status': status,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iluauo1b.ProjectPlan>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i9scn290.ProjectWorkspace> linkProjectToLearningGoal(
    _ist.TestSessionBuilder sessionBuilder,
    int workspaceId,
    int learningGoalId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'linkProjectToLearningGoal',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'linkProjectToLearningGoal',
          parameters: _ist.testObjectToJson({
            'workspaceId': workspaceId,
            'learningGoalId': learningGoalId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i9scn290.ProjectWorkspace>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i60y5dor.ProjectAnalysis> generateAiProjectAnalysis(
    _ist.TestSessionBuilder sessionBuilder, {
    required int workspaceId,
    _id3kba7n.ProjectAnalysisType? analysisType,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'generateAiProjectAnalysis',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'generateAiProjectAnalysis',
          parameters: _ist.testObjectToJson({
            'workspaceId': workspaceId,
            'analysisType': analysisType,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i60y5dor.ProjectAnalysis>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iluauo1b.ProjectPlan> generateAiProjectPlan(
    _ist.TestSessionBuilder sessionBuilder, {
    required int workspaceId,
    String? title,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'generateAiProjectPlan',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'generateAiProjectPlan',
          parameters: _ist.testObjectToJson({
            'workspaceId': workspaceId,
            'title': title,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iluauo1b.ProjectPlan>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iswv1k2g.RoadmapDetail> createRoadmapDraftFromProjectPlan(
    _ist.TestSessionBuilder sessionBuilder, {
    required int projectPlanId,
    String? roadmapTitle,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'projectIntelligence',
            method: 'createRoadmapDraftFromProjectPlan',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'projectIntelligence',
          methodName: 'createRoadmapDraftFromProjectPlan',
          parameters: _ist.testObjectToJson({
            'projectPlanId': projectPlanId,
            'roadmapTitle': roadmapTitle,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iswv1k2g.RoadmapDetail>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _RoadmapEndpoint {
  _RoadmapEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ipvl0db2.LearningRoadmap> createRoadmap(
    _ist.TestSessionBuilder sessionBuilder, {
    required String title,
    required String description,
    int? relatedLearningGoalId,
    _isxyf2cb.RoadmapStatus? status,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'createRoadmap',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'createRoadmap',
          parameters: _ist.testObjectToJson({
            'title': title,
            'description': description,
            'relatedLearningGoalId': relatedLearningGoalId,
            'status': status,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ipvl0db2.LearningRoadmap>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iswv1k2g.RoadmapDetail> createSuggestedDraftRoadmap(
    _ist.TestSessionBuilder sessionBuilder, {
    required int relatedLearningGoalId,
    String? title,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'createSuggestedDraftRoadmap',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'createSuggestedDraftRoadmap',
          parameters: _ist.testObjectToJson({
            'relatedLearningGoalId': relatedLearningGoalId,
            'title': title,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iswv1k2g.RoadmapDetail>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iswv1k2g.RoadmapDetail> createAiDraftRoadmap(
    _ist.TestSessionBuilder sessionBuilder, {
    required int relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
    String? title,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'createAiDraftRoadmap',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'createAiDraftRoadmap',
          parameters: _ist.testObjectToJson({
            'relatedLearningGoalId': relatedLearningGoalId,
            'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
            'title': title,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iswv1k2g.RoadmapDetail>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ipvl0db2.LearningRoadmap>> getRoadmaps(
    _ist.TestSessionBuilder sessionBuilder, {
    _isxyf2cb.RoadmapStatus? status,
    int? relatedLearningGoalId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'getRoadmaps',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'getRoadmaps',
          parameters: _ist.testObjectToJson({
            'status': status,
            'relatedLearningGoalId': relatedLearningGoalId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_ipvl0db2.LearningRoadmap>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iswv1k2g.RoadmapDetail> getRoadmapById(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'getRoadmapById',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'getRoadmapById',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iswv1k2g.RoadmapDetail>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ipvl0db2.LearningRoadmap> updateRoadmap(
    _ist.TestSessionBuilder sessionBuilder, {
    required int id,
    String? title,
    String? description,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'updateRoadmap',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'updateRoadmap',
          parameters: _ist.testObjectToJson({
            'id': id,
            'title': title,
            'description': description,
            'relatedLearningGoalId': relatedLearningGoalId,
            'clearRelatedLearningGoal': clearRelatedLearningGoal,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ipvl0db2.LearningRoadmap>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ipvl0db2.LearningRoadmap> updateRoadmapStatus(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
    _isxyf2cb.RoadmapStatus status,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'updateRoadmapStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'updateRoadmapStatus',
          parameters: _ist.testObjectToJson({
            'id': id,
            'status': status,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ipvl0db2.LearningRoadmap>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ipvl0db2.LearningRoadmap> deleteRoadmap(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'deleteRoadmap',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'deleteRoadmap',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ipvl0db2.LearningRoadmap>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iyn70p0f.LearningRoadmapStep> addRoadmapStep(
    _ist.TestSessionBuilder sessionBuilder, {
    required int roadmapId,
    required String title,
    required String description,
    required String learningObjective,
    String? rationale,
    String? relatedSkillName,
    String? estimatedDuration,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'addRoadmapStep',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'addRoadmapStep',
          parameters: _ist.testObjectToJson({
            'roadmapId': roadmapId,
            'title': title,
            'description': description,
            'learningObjective': learningObjective,
            'rationale': rationale,
            'relatedSkillName': relatedSkillName,
            'estimatedDuration': estimatedDuration,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iyn70p0f.LearningRoadmapStep>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iyn70p0f.LearningRoadmapStep> updateRoadmapStep(
    _ist.TestSessionBuilder sessionBuilder, {
    required int stepId,
    String? title,
    String? description,
    String? learningObjective,
    String? rationale,
    _irr9e7ip.RoadmapStepStatus? status,
    String? relatedSkillName,
    String? estimatedDuration,
    String? completionEvidence,
    String? historyNote,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'updateRoadmapStep',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'updateRoadmapStep',
          parameters: _ist.testObjectToJson({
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
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iyn70p0f.LearningRoadmapStep>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iyn70p0f.LearningRoadmapStep>> reorderRoadmapSteps(
    _ist.TestSessionBuilder sessionBuilder, {
    required int roadmapId,
    required List<int> orderedStepIds,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'reorderRoadmapSteps',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'reorderRoadmapSteps',
          parameters: _ist.testObjectToJson({
            'roadmapId': roadmapId,
            'orderedStepIds': orderedStepIds,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iyn70p0f.LearningRoadmapStep>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iyn70p0f.LearningRoadmapStep> completeRoadmapStep(
    _ist.TestSessionBuilder sessionBuilder, {
    required int stepId,
    required String completionEvidence,
    String? note,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'completeRoadmapStep',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'completeRoadmapStep',
          parameters: _ist.testObjectToJson({
            'stepId': stepId,
            'completionEvidence': completionEvidence,
            'note': note,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iyn70p0f.LearningRoadmapStep>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i2a293m2.LearningResource>> getRoadmapResources(
    _ist.TestSessionBuilder sessionBuilder, {
    required int roadmapId,
    int? stepId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'getRoadmapResources',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'getRoadmapResources',
          parameters: _ist.testObjectToJson({
            'roadmapId': roadmapId,
            'stepId': stepId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i2a293m2.LearningResource>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i2a293m2.LearningResource> attachResourceToStep(
    _ist.TestSessionBuilder sessionBuilder, {
    required int stepId,
    int? resourceId,
    String? title,
    String? description,
    String? resourceUrl,
    _im661jld.ResourceType? resourceType,
    _izw8rhz3.TechnologyDomain? technologyDomain,
    String? sourceName,
    _ivvosniv.EvidenceStatus? verificationStatus,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'roadmap',
            method: 'attachResourceToStep',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'roadmap',
          methodName: 'attachResourceToStep',
          parameters: _ist.testObjectToJson({
            'stepId': stepId,
            'resourceId': resourceId,
            'title': title,
            'description': description,
            'resourceUrl': resourceUrl,
            'resourceType': resourceType,
            'technologyDomain': technologyDomain,
            'sourceName': sourceName,
            'verificationStatus': verificationStatus,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i2a293m2.LearningResource>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _PublicExploreEndpoint {
  _PublicExploreEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<List<_infql3sk.TechnologyUpdate>> getPublicTechUpdates(
    _ist.TestSessionBuilder sessionBuilder, {
    _izw8rhz3.TechnologyDomain? technologyDomain,
    String? searchQuery,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'publicExplore',
            method: 'getPublicTechUpdates',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'publicExplore',
          methodName: 'getPublicTechUpdates',
          parameters: _ist.testObjectToJson({
            'technologyDomain': technologyDomain,
            'searchQuery': searchQuery,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_infql3sk.TechnologyUpdate>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iqkoober.OpportunityItem>> getPublicOpportunities(
    _ist.TestSessionBuilder sessionBuilder, {
    _ijrvg5zc.OpportunityKind? opportunityKind,
    _izw8rhz3.TechnologyDomain? technologyDomain,
    bool? upcomingOnly,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'publicExplore',
            method: 'getPublicOpportunities',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'publicExplore',
          methodName: 'getPublicOpportunities',
          parameters: _ist.testObjectToJson({
            'opportunityKind': opportunityKind,
            'technologyDomain': technologyDomain,
            'upcomingOnly': upcomingOnly,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iqkoober.OpportunityItem>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _TechnologyUpdateEndpoint {
  _TechnologyUpdateEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_infql3sk.TechnologyUpdate> createTechnologyUpdate(
    _ist.TestSessionBuilder sessionBuilder, {
    required String title,
    required String summary,
    required String content,
    required String sourceName,
    required String sourceUrl,
    DateTime? publishedAt,
    DateTime? discoveredAt,
    required _izw8rhz3.TechnologyDomain technologyDomain,
    List<String>? tags,
    String? relevanceDescription,
    _ivvosniv.EvidenceStatus? evidenceStatus,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'technologyUpdate',
            method: 'createTechnologyUpdate',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'technologyUpdate',
          methodName: 'createTechnologyUpdate',
          parameters: _ist.testObjectToJson({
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
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_infql3sk.TechnologyUpdate>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_infql3sk.TechnologyUpdate>> getTechnologyUpdates(
    _ist.TestSessionBuilder sessionBuilder, {
    _izw8rhz3.TechnologyDomain? technologyDomain,
    _ivvosniv.EvidenceStatus? evidenceStatus,
    String? searchQuery,
    int? limit,
    int? offset,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'technologyUpdate',
            method: 'getTechnologyUpdates',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'technologyUpdate',
          methodName: 'getTechnologyUpdates',
          parameters: _ist.testObjectToJson({
            'technologyDomain': technologyDomain,
            'evidenceStatus': evidenceStatus,
            'searchQuery': searchQuery,
            'limit': limit,
            'offset': offset,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_infql3sk.TechnologyUpdate>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_infql3sk.TechnologyUpdate> getTechnologyUpdateById(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'technologyUpdate',
            method: 'getTechnologyUpdateById',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'technologyUpdate',
          methodName: 'getTechnologyUpdateById',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_infql3sk.TechnologyUpdate>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_infql3sk.TechnologyUpdate> updateTechnologyUpdate(
    _ist.TestSessionBuilder sessionBuilder, {
    required int id,
    String? title,
    String? summary,
    String? content,
    String? sourceName,
    String? sourceUrl,
    DateTime? publishedAt,
    bool? clearPublishedAt,
    _izw8rhz3.TechnologyDomain? technologyDomain,
    List<String>? tags,
    String? relevanceDescription,
    bool? clearRelevanceDescription,
    _ivvosniv.EvidenceStatus? evidenceStatus,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'technologyUpdate',
            method: 'updateTechnologyUpdate',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'technologyUpdate',
          methodName: 'updateTechnologyUpdate',
          parameters: _ist.testObjectToJson({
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
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_infql3sk.TechnologyUpdate>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_infql3sk.TechnologyUpdate> deleteTechnologyUpdate(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'technologyUpdate',
            method: 'deleteTechnologyUpdate',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'technologyUpdate',
          methodName: 'deleteTechnologyUpdate',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_infql3sk.TechnologyUpdate>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_itcldm0d.FeedSyncSummary> syncPublicFeeds(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'technologyUpdate',
            method: 'syncPublicFeeds',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'technologyUpdate',
          methodName: 'syncPublicFeeds',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_itcldm0d.FeedSyncSummary>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_itcldm0d.FeedSyncSummary> getFeedSyncStatus(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'technologyUpdate',
            method: 'getFeedSyncStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'technologyUpdate',
          methodName: 'getFeedSyncStatus',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_itcldm0d.FeedSyncSummary>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_infql3sk.TechnologyUpdate> summarizeTechnologyUpdateWithAi(
    _ist.TestSessionBuilder sessionBuilder,
    int id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'technologyUpdate',
            method: 'summarizeTechnologyUpdateWithAi',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'technologyUpdate',
          methodName: 'summarizeTechnologyUpdateWithAi',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_infql3sk.TechnologyUpdate>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _NotificationAutomationCallsFutureCall {
  Future<void> processNotifications(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    var _localUniqueSession =
        (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild();
    try {
      await _i14fmroj.NotificationAutomationCallsProcessNotificationsFutureCall()
          .invoke(
            _localUniqueSession,
            null,
          );
    } finally {
      await _localUniqueSession.close();
    }
  }

  Future<void> processDigests(_ist.TestSessionBuilder sessionBuilder) async {
    var _localUniqueSession =
        (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild();
    try {
      await _i14fmroj.NotificationAutomationCallsProcessDigestsFutureCall()
          .invoke(
            _localUniqueSession,
            null,
          );
    } finally {
      await _localUniqueSession.close();
    }
  }
}

class _OpportunitySyncCallsFutureCall {
  Future<void> syncPublicOpportunities(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    var _localUniqueSession =
        (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild();
    try {
      await _i14fmroj.OpportunitySyncCallsSyncPublicOpportunitiesFutureCall()
          .invoke(
            _localUniqueSession,
            null,
          );
    } finally {
      await _localUniqueSession.close();
    }
  }
}

class _FeedSyncCallsFutureCall {
  Future<void> syncPublicFeeds(_ist.TestSessionBuilder sessionBuilder) async {
    var _localUniqueSession =
        (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild();
    try {
      await _i14fmroj.FeedSyncCallsSyncPublicFeedsFutureCall().invoke(
        _localUniqueSession,
        null,
      );
    } finally {
      await _localUniqueSession.close();
    }
  }
}
