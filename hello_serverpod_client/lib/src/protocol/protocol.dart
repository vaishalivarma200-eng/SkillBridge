/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:hello_serverpod_client/src/protocol/attachments/attachment_record.dart'
    as _ipomni6x;
import 'package:hello_serverpod_client/src/protocol/dashboard/dashboard_insight.dart'
    as _i7i3nwmm;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/growth_evidence.dart'
    as _ihk2vy6i;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/growth_evidence_audit.dart'
    as _itto0r65;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/growth_milestone.dart'
    as _iza8jyan;
import 'package:hello_serverpod_client/src/protocol/growth_intelligence/skill_history_entry.dart'
    as _ixrq5hk7;
import 'package:hello_serverpod_client/src/protocol/guidance/guidance_recommendation.dart'
    as _i15o3b8n;
import 'package:hello_serverpod_client/src/protocol/ideas/idea.dart'
    as _iygbz4re;
import 'package:hello_serverpod_client/src/protocol/learning_goals/learning_goal.dart'
    as _idafi1lq;
import 'package:hello_serverpod_client/src/protocol/notifications/notification_delivery_attempt.dart'
    as _i66ije7m;
import 'package:hello_serverpod_client/src/protocol/notifications/notification_digest.dart'
    as _ik0qpdpy;
import 'package:hello_serverpod_client/src/protocol/notifications/notification_item.dart'
    as _imlatuvy;
import 'package:hello_serverpod_client/src/protocol/opportunity_intelligence/opportunity_item.dart'
    as _i1wg0goe;
import 'package:hello_serverpod_client/src/protocol/profile/user_skill.dart'
    as _inem79oe;
import 'package:hello_serverpod_client/src/protocol/project_intelligence/project_analysis.dart'
    as _i388ne6k;
import 'package:hello_serverpod_client/src/protocol/project_intelligence/project_workspace.dart'
    as _i9ufhwow;
import 'package:hello_serverpod_client/src/protocol/roadmap/learning_resource.dart'
    as _i4zs9yzc;
import 'package:hello_serverpod_client/src/protocol/roadmap/learning_roadmap.dart'
    as _ixqrnzkp;
import 'package:hello_serverpod_client/src/protocol/roadmap/learning_roadmap_step.dart'
    as _inmy9wtw;
import 'package:hello_serverpod_client/src/protocol/technology_intelligence/technology_update.dart'
    as _imwdd6mx;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'ai/ai_status.dart' as _ii99bnhf;
import 'attachments/attachment_category.dart' as _ii7vkzes;
import 'attachments/attachment_download_payload.dart' as _ihh9esig;
import 'attachments/attachment_entity_type.dart' as _ivqdbvdf;
import 'attachments/attachment_record.dart' as _i7ufbvgj;
import 'attachments/attachment_upload_ticket.dart' as _i4bnt2c2;
import 'dashboard/dashboard_context.dart' as _igbfwt08;
import 'dashboard/dashboard_insight.dart' as _ii5aez58;
import 'dashboard/dashboard_snapshot.dart' as _izgzte13;
import 'diagnostics/system_diagnostics_snapshot.dart' as _ic8riai0;
import 'growth_intelligence/growth_evidence.dart' as _igky1m5z;
import 'growth_intelligence/growth_evidence_audit.dart' as _iwpb2qu3;
import 'growth_intelligence/growth_evidence_event_type.dart' as _i7ce9ecq;
import 'growth_intelligence/growth_milestone.dart' as _iwi8jf68;
import 'growth_intelligence/growth_milestone_status.dart' as _ij1gnj2i;
import 'growth_intelligence/growth_summary.dart' as _imuxpi43;
import 'growth_intelligence/skill_history_entry.dart' as _idczjp5b;
import 'guidance/guidance_recommendation.dart' as _ibqxld1h;
import 'guidance/recommendation_priority.dart' as _i1753vl7;
import 'guidance/recommendation_status.dart' as _it62hpda;
import 'guidance/recommendation_type.dart' as _icdzf3bg;
import 'ideas/idea.dart' as _it64ixt2;
import 'learning_goals/goal_status.dart' as _igtpqg2t;
import 'learning_goals/learning_goal.dart' as _ialg1edo;
import 'notifications/background_job_run.dart' as _iy1uxm4e;
import 'notifications/background_job_status.dart' as _i9z1gz0n;
import 'notifications/device_push_token.dart' as _isdxb7td;
import 'notifications/digest_cadence.dart' as _i1cnydlh;
import 'notifications/notification_category.dart' as _isikfqxp;
import 'notifications/notification_channel.dart' as _ipb8zhx7;
import 'notifications/notification_delivery_attempt.dart' as _ielknetw;
import 'notifications/notification_delivery_status.dart' as _imlpz6pb;
import 'notifications/notification_digest.dart' as _irvzu4kn;
import 'notifications/notification_item.dart' as _ixig4vkx;
import 'notifications/notification_priority.dart' as _i965cltv;
import 'notifications/notification_schedule_settings.dart' as _izdh1l60;
import 'opportunity_intelligence/opportunity_assessment.dart' as _izkifac0;
import 'opportunity_intelligence/opportunity_item.dart' as _iqt0o8pi;
import 'opportunity_intelligence/opportunity_kind.dart' as _im0qwuto;
import 'opportunity_intelligence/opportunity_status.dart' as _ilqacj5q;
import 'opportunity_intelligence/opportunity_sync_source_result.dart'
    as _iemf2pk2;
import 'opportunity_intelligence/opportunity_sync_summary.dart' as _i8sgemfl;
import 'profile/experience_level.dart' as _ixntv7tq;
import 'profile/guidance_style_preference.dart' as _igafccga;
import 'profile/learner_profile.dart' as _ielgmxmm;
import 'profile/profile_context.dart' as _ivkojzc8;
import 'profile/skill_evidence_type.dart' as _iwhqwqsw;
import 'profile/skill_verification_status.dart' as _il0bww1c;
import 'profile/update_cadence_preference.dart' as _iq1fxhtb;
import 'profile/user_preferences.dart' as _i28nx1yq;
import 'profile/user_skill.dart' as _ics7hwrc;
import 'project_intelligence/project_analysis.dart' as _iqm0tb6s;
import 'project_intelligence/project_analysis_type.dart' as _iwls20oy;
import 'project_intelligence/project_plan.dart' as _idweay76;
import 'project_intelligence/project_plan_status.dart' as _ib1hfi6z;
import 'project_intelligence/project_stage.dart' as _iv4snj0i;
import 'project_intelligence/project_workspace.dart' as _iqovpksx;
import 'project_intelligence/project_workspace_detail.dart' as _i2roibje;
import 'roadmap/learning_resource.dart' as _ikyddbb9;
import 'roadmap/learning_roadmap.dart' as _ix72f9j0;
import 'roadmap/learning_roadmap_step.dart' as _iq3stx2e;
import 'roadmap/resource_type.dart' as _ighsq1br;
import 'roadmap/roadmap_detail.dart' as _i1jbe398;
import 'roadmap/roadmap_status.dart' as _indvtb6u;
import 'roadmap/roadmap_step_history.dart' as _ityvhkr7;
import 'roadmap/roadmap_step_resource.dart' as _i0p6yjnw;
import 'roadmap/roadmap_step_status.dart' as _i4hjd4cw;
import 'shared/feed_source_health.dart' as _irg1wwm9;
import 'shared/skillbridge_exception.dart' as _ikssgo5g;
import 'technology_intelligence/evidence_status.dart' as _ixv9n7zc;
import 'technology_intelligence/feed_sync_source_result.dart' as _i9dwmp1f;
import 'technology_intelligence/feed_sync_summary.dart' as _i0lfon37;
import 'technology_intelligence/technology_domain.dart' as _i93gje59;
import 'technology_intelligence/technology_update.dart' as _ifyib9o5;
export 'ai/ai_status.dart';
export 'attachments/attachment_category.dart';
export 'attachments/attachment_download_payload.dart';
export 'attachments/attachment_entity_type.dart';
export 'attachments/attachment_record.dart';
export 'attachments/attachment_upload_ticket.dart';
export 'dashboard/dashboard_context.dart';
export 'dashboard/dashboard_insight.dart';
export 'dashboard/dashboard_snapshot.dart';
export 'diagnostics/system_diagnostics_snapshot.dart';
export 'growth_intelligence/growth_evidence.dart';
export 'growth_intelligence/growth_evidence_audit.dart';
export 'growth_intelligence/growth_evidence_event_type.dart';
export 'growth_intelligence/growth_milestone.dart';
export 'growth_intelligence/growth_milestone_status.dart';
export 'growth_intelligence/growth_summary.dart';
export 'growth_intelligence/skill_history_entry.dart';
export 'guidance/guidance_recommendation.dart';
export 'guidance/recommendation_priority.dart';
export 'guidance/recommendation_status.dart';
export 'guidance/recommendation_type.dart';
export 'ideas/idea.dart';
export 'learning_goals/goal_status.dart';
export 'learning_goals/learning_goal.dart';
export 'notifications/background_job_run.dart';
export 'notifications/background_job_status.dart';
export 'notifications/device_push_token.dart';
export 'notifications/digest_cadence.dart';
export 'notifications/notification_category.dart';
export 'notifications/notification_channel.dart';
export 'notifications/notification_delivery_attempt.dart';
export 'notifications/notification_delivery_status.dart';
export 'notifications/notification_digest.dart';
export 'notifications/notification_item.dart';
export 'notifications/notification_priority.dart';
export 'notifications/notification_schedule_settings.dart';
export 'opportunity_intelligence/opportunity_assessment.dart';
export 'opportunity_intelligence/opportunity_item.dart';
export 'opportunity_intelligence/opportunity_kind.dart';
export 'opportunity_intelligence/opportunity_status.dart';
export 'opportunity_intelligence/opportunity_sync_source_result.dart';
export 'opportunity_intelligence/opportunity_sync_summary.dart';
export 'profile/experience_level.dart';
export 'profile/guidance_style_preference.dart';
export 'profile/learner_profile.dart';
export 'profile/profile_context.dart';
export 'profile/skill_evidence_type.dart';
export 'profile/skill_verification_status.dart';
export 'profile/update_cadence_preference.dart';
export 'profile/user_preferences.dart';
export 'profile/user_skill.dart';
export 'project_intelligence/project_analysis.dart';
export 'project_intelligence/project_analysis_type.dart';
export 'project_intelligence/project_plan.dart';
export 'project_intelligence/project_plan_status.dart';
export 'project_intelligence/project_stage.dart';
export 'project_intelligence/project_workspace.dart';
export 'project_intelligence/project_workspace_detail.dart';
export 'roadmap/learning_resource.dart';
export 'roadmap/learning_roadmap.dart';
export 'roadmap/learning_roadmap_step.dart';
export 'roadmap/resource_type.dart';
export 'roadmap/roadmap_detail.dart';
export 'roadmap/roadmap_status.dart';
export 'roadmap/roadmap_step_history.dart';
export 'roadmap/roadmap_step_resource.dart';
export 'roadmap/roadmap_step_status.dart';
export 'shared/feed_source_health.dart';
export 'shared/skillbridge_exception.dart';
export 'technology_intelligence/evidence_status.dart';
export 'technology_intelligence/feed_sync_source_result.dart';
export 'technology_intelligence/feed_sync_summary.dart';
export 'technology_intelligence/technology_domain.dart';
export 'technology_intelligence/technology_update.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ii99bnhf.AiStatus>,
          _isc.getType<_ii7vkzes.AttachmentCategory>,
          _isc.getType<_ihh9esig.AttachmentDownloadPayload>,
          _isc.getType<_ivqdbvdf.AttachmentEntityType>,
          _isc.getType<_i7ufbvgj.AttachmentRecord>,
          _isc.getType<_i4bnt2c2.AttachmentUploadTicket>,
          _isc.getType<_igbfwt08.DashboardContext>,
          _isc.getType<_ii5aez58.DashboardInsight>,
          _isc.getType<_izgzte13.DashboardSnapshot>,
          _isc.getType<_ic8riai0.SystemDiagnosticsSnapshot>,
          _isc.getType<_igky1m5z.GrowthEvidence>,
          _isc.getType<_iwpb2qu3.GrowthEvidenceAudit>,
          _isc.getType<_i7ce9ecq.GrowthEvidenceEventType>,
          _isc.getType<_iwi8jf68.GrowthMilestone>,
          _isc.getType<_ij1gnj2i.GrowthMilestoneStatus>,
          _isc.getType<_imuxpi43.GrowthSummary>,
          _isc.getType<_idczjp5b.SkillHistoryEntry>,
          _isc.getType<_ibqxld1h.GuidanceRecommendation>,
          _isc.getType<_i1753vl7.RecommendationPriority>,
          _isc.getType<_it62hpda.RecommendationStatus>,
          _isc.getType<_icdzf3bg.RecommendationType>,
          _isc.getType<_it64ixt2.Idea>,
          _isc.getType<_igtpqg2t.GoalStatus>,
          _isc.getType<_ialg1edo.LearningGoal>,
          _isc.getType<_iy1uxm4e.BackgroundJobRun>,
          _isc.getType<_i9z1gz0n.BackgroundJobStatus>,
          _isc.getType<_isdxb7td.DevicePushToken>,
          _isc.getType<_i1cnydlh.DigestCadence>,
          _isc.getType<_isikfqxp.NotificationCategory>,
          _isc.getType<_ipb8zhx7.NotificationChannel>,
          _isc.getType<_ielknetw.NotificationDeliveryAttempt>,
          _isc.getType<_imlpz6pb.NotificationDeliveryStatus>,
          _isc.getType<_irvzu4kn.NotificationDigest>,
          _isc.getType<_ixig4vkx.NotificationItem>,
          _isc.getType<_i965cltv.NotificationPriority>,
          _isc.getType<_izdh1l60.NotificationScheduleSettings>,
          _isc.getType<_izkifac0.OpportunityAssessment>,
          _isc.getType<_iqt0o8pi.OpportunityItem>,
          _isc.getType<_im0qwuto.OpportunityKind>,
          _isc.getType<_ilqacj5q.OpportunityStatus>,
          _isc.getType<_iemf2pk2.OpportunitySyncSourceResult>,
          _isc.getType<_i8sgemfl.OpportunitySyncSummary>,
          _isc.getType<_ixntv7tq.ExperienceLevel>,
          _isc.getType<_igafccga.GuidanceStylePreference>,
          _isc.getType<_ielgmxmm.LearnerProfile>,
          _isc.getType<_ivkojzc8.ProfileContext>,
          _isc.getType<_iwhqwqsw.SkillEvidenceType>,
          _isc.getType<_il0bww1c.SkillVerificationStatus>,
          _isc.getType<_iq1fxhtb.UpdateCadencePreference>,
          _isc.getType<_i28nx1yq.UserPreferences>,
          _isc.getType<_ics7hwrc.UserSkill>,
          _isc.getType<_iqm0tb6s.ProjectAnalysis>,
          _isc.getType<_iwls20oy.ProjectAnalysisType>,
          _isc.getType<_idweay76.ProjectPlan>,
          _isc.getType<_ib1hfi6z.ProjectPlanStatus>,
          _isc.getType<_iv4snj0i.ProjectStage>,
          _isc.getType<_iqovpksx.ProjectWorkspace>,
          _isc.getType<_i2roibje.ProjectWorkspaceDetail>,
          _isc.getType<_ikyddbb9.LearningResource>,
          _isc.getType<_ix72f9j0.LearningRoadmap>,
          _isc.getType<_iq3stx2e.LearningRoadmapStep>,
          _isc.getType<_ighsq1br.ResourceType>,
          _isc.getType<_i1jbe398.RoadmapDetail>,
          _isc.getType<_indvtb6u.RoadmapStatus>,
          _isc.getType<_ityvhkr7.RoadmapStepHistory>,
          _isc.getType<_i0p6yjnw.RoadmapStepResource>,
          _isc.getType<_i4hjd4cw.RoadmapStepStatus>,
          _isc.getType<_irg1wwm9.FeedSourceHealth>,
          _isc.getType<_ikssgo5g.SkillBridgeException>,
          _isc.getType<_ixv9n7zc.EvidenceStatus>,
          _isc.getType<_i9dwmp1f.FeedSyncSourceResult>,
          _isc.getType<_i0lfon37.FeedSyncSummary>,
          _isc.getType<_i93gje59.TechnologyDomain>,
          _isc.getType<_ifyib9o5.TechnologyUpdate>,
          _isc.getType<_ii99bnhf.AiStatus?>,
          _isc.getType<_ii7vkzes.AttachmentCategory?>,
          _isc.getType<_ihh9esig.AttachmentDownloadPayload?>,
          _isc.getType<_ivqdbvdf.AttachmentEntityType?>,
          _isc.getType<_i7ufbvgj.AttachmentRecord?>,
          _isc.getType<_i4bnt2c2.AttachmentUploadTicket?>,
          _isc.getType<_igbfwt08.DashboardContext?>,
          _isc.getType<_ii5aez58.DashboardInsight?>,
          _isc.getType<_izgzte13.DashboardSnapshot?>,
          _isc.getType<_ic8riai0.SystemDiagnosticsSnapshot?>,
          _isc.getType<_igky1m5z.GrowthEvidence?>,
          _isc.getType<_iwpb2qu3.GrowthEvidenceAudit?>,
          _isc.getType<_i7ce9ecq.GrowthEvidenceEventType?>,
          _isc.getType<_iwi8jf68.GrowthMilestone?>,
          _isc.getType<_ij1gnj2i.GrowthMilestoneStatus?>,
          _isc.getType<_imuxpi43.GrowthSummary?>,
          _isc.getType<_idczjp5b.SkillHistoryEntry?>,
          _isc.getType<_ibqxld1h.GuidanceRecommendation?>,
          _isc.getType<_i1753vl7.RecommendationPriority?>,
          _isc.getType<_it62hpda.RecommendationStatus?>,
          _isc.getType<_icdzf3bg.RecommendationType?>,
          _isc.getType<_it64ixt2.Idea?>,
          _isc.getType<_igtpqg2t.GoalStatus?>,
          _isc.getType<_ialg1edo.LearningGoal?>,
          _isc.getType<_iy1uxm4e.BackgroundJobRun?>,
          _isc.getType<_i9z1gz0n.BackgroundJobStatus?>,
          _isc.getType<_isdxb7td.DevicePushToken?>,
          _isc.getType<_i1cnydlh.DigestCadence?>,
          _isc.getType<_isikfqxp.NotificationCategory?>,
          _isc.getType<_ipb8zhx7.NotificationChannel?>,
          _isc.getType<_ielknetw.NotificationDeliveryAttempt?>,
          _isc.getType<_imlpz6pb.NotificationDeliveryStatus?>,
          _isc.getType<_irvzu4kn.NotificationDigest?>,
          _isc.getType<_ixig4vkx.NotificationItem?>,
          _isc.getType<_i965cltv.NotificationPriority?>,
          _isc.getType<_izdh1l60.NotificationScheduleSettings?>,
          _isc.getType<_izkifac0.OpportunityAssessment?>,
          _isc.getType<_iqt0o8pi.OpportunityItem?>,
          _isc.getType<_im0qwuto.OpportunityKind?>,
          _isc.getType<_ilqacj5q.OpportunityStatus?>,
          _isc.getType<_iemf2pk2.OpportunitySyncSourceResult?>,
          _isc.getType<_i8sgemfl.OpportunitySyncSummary?>,
          _isc.getType<_ixntv7tq.ExperienceLevel?>,
          _isc.getType<_igafccga.GuidanceStylePreference?>,
          _isc.getType<_ielgmxmm.LearnerProfile?>,
          _isc.getType<_ivkojzc8.ProfileContext?>,
          _isc.getType<_iwhqwqsw.SkillEvidenceType?>,
          _isc.getType<_il0bww1c.SkillVerificationStatus?>,
          _isc.getType<_iq1fxhtb.UpdateCadencePreference?>,
          _isc.getType<_i28nx1yq.UserPreferences?>,
          _isc.getType<_ics7hwrc.UserSkill?>,
          _isc.getType<_iqm0tb6s.ProjectAnalysis?>,
          _isc.getType<_iwls20oy.ProjectAnalysisType?>,
          _isc.getType<_idweay76.ProjectPlan?>,
          _isc.getType<_ib1hfi6z.ProjectPlanStatus?>,
          _isc.getType<_iv4snj0i.ProjectStage?>,
          _isc.getType<_iqovpksx.ProjectWorkspace?>,
          _isc.getType<_i2roibje.ProjectWorkspaceDetail?>,
          _isc.getType<_ikyddbb9.LearningResource?>,
          _isc.getType<_ix72f9j0.LearningRoadmap?>,
          _isc.getType<_iq3stx2e.LearningRoadmapStep?>,
          _isc.getType<_ighsq1br.ResourceType?>,
          _isc.getType<_i1jbe398.RoadmapDetail?>,
          _isc.getType<_indvtb6u.RoadmapStatus?>,
          _isc.getType<_ityvhkr7.RoadmapStepHistory?>,
          _isc.getType<_i0p6yjnw.RoadmapStepResource?>,
          _isc.getType<_i4hjd4cw.RoadmapStepStatus?>,
          _isc.getType<_irg1wwm9.FeedSourceHealth?>,
          _isc.getType<_ikssgo5g.SkillBridgeException?>,
          _isc.getType<_ixv9n7zc.EvidenceStatus?>,
          _isc.getType<_i9dwmp1f.FeedSyncSourceResult?>,
          _isc.getType<_i0lfon37.FeedSyncSummary?>,
          _isc.getType<_i93gje59.TechnologyDomain?>,
          _isc.getType<_ifyib9o5.TechnologyUpdate?>,
          _isc.getType<List<_ialg1edo.LearningGoal>>,
          _isc.getType<List<_ics7hwrc.UserSkill>>,
          _isc.getType<List<_ifyib9o5.TechnologyUpdate>>,
          _isc.getType<List<_iqt0o8pi.OpportunityItem>>,
          _isc.getType<List<_ix72f9j0.LearningRoadmap>>,
          _isc.getType<List<_iqovpksx.ProjectWorkspace>>,
          _isc.getType<List<_iwi8jf68.GrowthMilestone>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_iy1uxm4e.BackgroundJobRun>>,
          _isc.getType<List<_irg1wwm9.FeedSourceHealth>>,
          _isc.getType<List<_igky1m5z.GrowthEvidence>>,
          _isc.getType<List<_idczjp5b.SkillHistoryEntry>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_iemf2pk2.OpportunitySyncSourceResult>>,
          _isc.getType<List<_iqm0tb6s.ProjectAnalysis>>,
          _isc.getType<List<_idweay76.ProjectPlan>>,
          _isc.getType<List<_iq3stx2e.LearningRoadmapStep>>,
          _isc.getType<List<_ityvhkr7.RoadmapStepHistory>>,
          _isc.getType<List<_i9dwmp1f.FeedSyncSourceResult>>,
          _isc.getType<List<_ipomni6x.AttachmentRecord>>,
          _isc.getType<List<_i7i3nwmm.DashboardInsight>>,
          _isc.getType<List<_iza8jyan.GrowthMilestone>>,
          _isc.getType<List<_ihk2vy6i.GrowthEvidence>>,
          _isc.getType<List<_itto0r65.GrowthEvidenceAudit>>,
          _isc.getType<List<_ixrq5hk7.SkillHistoryEntry>>,
          _isc.getType<List<_i15o3b8n.GuidanceRecommendation>>,
          _isc.getType<List<_iygbz4re.Idea>>,
          _isc.getType<List<_idafi1lq.LearningGoal>>,
          _isc.getType<List<_imlatuvy.NotificationItem>>,
          _isc.getType<List<_ik0qpdpy.NotificationDigest>>,
          _isc.getType<List<_i66ije7m.NotificationDeliveryAttempt>>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_i1wg0goe.OpportunityItem>>,
          _isc.getType<List<_inem79oe.UserSkill>>,
          _isc.getType<List<_i9ufhwow.ProjectWorkspace>>,
          _isc.getType<List<_i388ne6k.ProjectAnalysis>>,
          _isc.getType<List<_ixqrnzkp.LearningRoadmap>>,
          _isc.getType<List<_inmy9wtw.LearningRoadmapStep>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_i4zs9yzc.LearningResource>>,
          _isc.getType<List<_imwdd6mx.TechnologyUpdate>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AiStatus',
          'AttachmentCategory',
          'AttachmentDownloadPayload',
          'AttachmentEntityType',
          'AttachmentRecord',
          'AttachmentUploadTicket',
          'DashboardContext',
          'DashboardInsight',
          'DashboardSnapshot',
          'SystemDiagnosticsSnapshot',
          'GrowthEvidence',
          'GrowthEvidenceAudit',
          'GrowthEvidenceEventType',
          'GrowthMilestone',
          'GrowthMilestoneStatus',
          'GrowthSummary',
          'SkillHistoryEntry',
          'GuidanceRecommendation',
          'RecommendationPriority',
          'RecommendationStatus',
          'RecommendationType',
          'Idea',
          'GoalStatus',
          'LearningGoal',
          'BackgroundJobRun',
          'BackgroundJobStatus',
          'DevicePushToken',
          'DigestCadence',
          'NotificationCategory',
          'NotificationChannel',
          'NotificationDeliveryAttempt',
          'NotificationDeliveryStatus',
          'NotificationDigest',
          'NotificationItem',
          'NotificationPriority',
          'NotificationScheduleSettings',
          'OpportunityAssessment',
          'OpportunityItem',
          'OpportunityKind',
          'OpportunityStatus',
          'OpportunitySyncSourceResult',
          'OpportunitySyncSummary',
          'ExperienceLevel',
          'GuidanceStylePreference',
          'LearnerProfile',
          'ProfileContext',
          'SkillEvidenceType',
          'SkillVerificationStatus',
          'UpdateCadencePreference',
          'UserPreferences',
          'UserSkill',
          'ProjectAnalysis',
          'ProjectAnalysisType',
          'ProjectPlan',
          'ProjectPlanStatus',
          'ProjectStage',
          'ProjectWorkspace',
          'ProjectWorkspaceDetail',
          'LearningResource',
          'LearningRoadmap',
          'LearningRoadmapStep',
          'ResourceType',
          'RoadmapDetail',
          'RoadmapStatus',
          'RoadmapStepHistory',
          'RoadmapStepResource',
          'RoadmapStepStatus',
          'FeedSourceHealth',
          'SkillBridgeException',
          'EvidenceStatus',
          'FeedSyncSourceResult',
          'FeedSyncSummary',
          'TechnologyDomain',
          'TechnologyUpdate',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ii99bnhf.AiStatus) {
      return _ii99bnhf.AiStatus.fromJson(data) as T;
    }
    if (t == _ii7vkzes.AttachmentCategory) {
      return _ii7vkzes.AttachmentCategory.fromJson(data) as T;
    }
    if (t == _ihh9esig.AttachmentDownloadPayload) {
      return _ihh9esig.AttachmentDownloadPayload.fromJson(data) as T;
    }
    if (t == _ivqdbvdf.AttachmentEntityType) {
      return _ivqdbvdf.AttachmentEntityType.fromJson(data) as T;
    }
    if (t == _i7ufbvgj.AttachmentRecord) {
      return _i7ufbvgj.AttachmentRecord.fromJson(data) as T;
    }
    if (t == _i4bnt2c2.AttachmentUploadTicket) {
      return _i4bnt2c2.AttachmentUploadTicket.fromJson(data) as T;
    }
    if (t == _igbfwt08.DashboardContext) {
      return _igbfwt08.DashboardContext.fromJson(data) as T;
    }
    if (t == _ii5aez58.DashboardInsight) {
      return _ii5aez58.DashboardInsight.fromJson(data) as T;
    }
    if (t == _izgzte13.DashboardSnapshot) {
      return _izgzte13.DashboardSnapshot.fromJson(data) as T;
    }
    if (t == _ic8riai0.SystemDiagnosticsSnapshot) {
      return _ic8riai0.SystemDiagnosticsSnapshot.fromJson(data) as T;
    }
    if (t == _igky1m5z.GrowthEvidence) {
      return _igky1m5z.GrowthEvidence.fromJson(data) as T;
    }
    if (t == _iwpb2qu3.GrowthEvidenceAudit) {
      return _iwpb2qu3.GrowthEvidenceAudit.fromJson(data) as T;
    }
    if (t == _i7ce9ecq.GrowthEvidenceEventType) {
      return _i7ce9ecq.GrowthEvidenceEventType.fromJson(data) as T;
    }
    if (t == _iwi8jf68.GrowthMilestone) {
      return _iwi8jf68.GrowthMilestone.fromJson(data) as T;
    }
    if (t == _ij1gnj2i.GrowthMilestoneStatus) {
      return _ij1gnj2i.GrowthMilestoneStatus.fromJson(data) as T;
    }
    if (t == _imuxpi43.GrowthSummary) {
      return _imuxpi43.GrowthSummary.fromJson(data) as T;
    }
    if (t == _idczjp5b.SkillHistoryEntry) {
      return _idczjp5b.SkillHistoryEntry.fromJson(data) as T;
    }
    if (t == _ibqxld1h.GuidanceRecommendation) {
      return _ibqxld1h.GuidanceRecommendation.fromJson(data) as T;
    }
    if (t == _i1753vl7.RecommendationPriority) {
      return _i1753vl7.RecommendationPriority.fromJson(data) as T;
    }
    if (t == _it62hpda.RecommendationStatus) {
      return _it62hpda.RecommendationStatus.fromJson(data) as T;
    }
    if (t == _icdzf3bg.RecommendationType) {
      return _icdzf3bg.RecommendationType.fromJson(data) as T;
    }
    if (t == _it64ixt2.Idea) {
      return _it64ixt2.Idea.fromJson(data) as T;
    }
    if (t == _igtpqg2t.GoalStatus) {
      return _igtpqg2t.GoalStatus.fromJson(data) as T;
    }
    if (t == _ialg1edo.LearningGoal) {
      return _ialg1edo.LearningGoal.fromJson(data) as T;
    }
    if (t == _iy1uxm4e.BackgroundJobRun) {
      return _iy1uxm4e.BackgroundJobRun.fromJson(data) as T;
    }
    if (t == _i9z1gz0n.BackgroundJobStatus) {
      return _i9z1gz0n.BackgroundJobStatus.fromJson(data) as T;
    }
    if (t == _isdxb7td.DevicePushToken) {
      return _isdxb7td.DevicePushToken.fromJson(data) as T;
    }
    if (t == _i1cnydlh.DigestCadence) {
      return _i1cnydlh.DigestCadence.fromJson(data) as T;
    }
    if (t == _isikfqxp.NotificationCategory) {
      return _isikfqxp.NotificationCategory.fromJson(data) as T;
    }
    if (t == _ipb8zhx7.NotificationChannel) {
      return _ipb8zhx7.NotificationChannel.fromJson(data) as T;
    }
    if (t == _ielknetw.NotificationDeliveryAttempt) {
      return _ielknetw.NotificationDeliveryAttempt.fromJson(data) as T;
    }
    if (t == _imlpz6pb.NotificationDeliveryStatus) {
      return _imlpz6pb.NotificationDeliveryStatus.fromJson(data) as T;
    }
    if (t == _irvzu4kn.NotificationDigest) {
      return _irvzu4kn.NotificationDigest.fromJson(data) as T;
    }
    if (t == _ixig4vkx.NotificationItem) {
      return _ixig4vkx.NotificationItem.fromJson(data) as T;
    }
    if (t == _i965cltv.NotificationPriority) {
      return _i965cltv.NotificationPriority.fromJson(data) as T;
    }
    if (t == _izdh1l60.NotificationScheduleSettings) {
      return _izdh1l60.NotificationScheduleSettings.fromJson(data) as T;
    }
    if (t == _izkifac0.OpportunityAssessment) {
      return _izkifac0.OpportunityAssessment.fromJson(data) as T;
    }
    if (t == _iqt0o8pi.OpportunityItem) {
      return _iqt0o8pi.OpportunityItem.fromJson(data) as T;
    }
    if (t == _im0qwuto.OpportunityKind) {
      return _im0qwuto.OpportunityKind.fromJson(data) as T;
    }
    if (t == _ilqacj5q.OpportunityStatus) {
      return _ilqacj5q.OpportunityStatus.fromJson(data) as T;
    }
    if (t == _iemf2pk2.OpportunitySyncSourceResult) {
      return _iemf2pk2.OpportunitySyncSourceResult.fromJson(data) as T;
    }
    if (t == _i8sgemfl.OpportunitySyncSummary) {
      return _i8sgemfl.OpportunitySyncSummary.fromJson(data) as T;
    }
    if (t == _ixntv7tq.ExperienceLevel) {
      return _ixntv7tq.ExperienceLevel.fromJson(data) as T;
    }
    if (t == _igafccga.GuidanceStylePreference) {
      return _igafccga.GuidanceStylePreference.fromJson(data) as T;
    }
    if (t == _ielgmxmm.LearnerProfile) {
      return _ielgmxmm.LearnerProfile.fromJson(data) as T;
    }
    if (t == _ivkojzc8.ProfileContext) {
      return _ivkojzc8.ProfileContext.fromJson(data) as T;
    }
    if (t == _iwhqwqsw.SkillEvidenceType) {
      return _iwhqwqsw.SkillEvidenceType.fromJson(data) as T;
    }
    if (t == _il0bww1c.SkillVerificationStatus) {
      return _il0bww1c.SkillVerificationStatus.fromJson(data) as T;
    }
    if (t == _iq1fxhtb.UpdateCadencePreference) {
      return _iq1fxhtb.UpdateCadencePreference.fromJson(data) as T;
    }
    if (t == _i28nx1yq.UserPreferences) {
      return _i28nx1yq.UserPreferences.fromJson(data) as T;
    }
    if (t == _ics7hwrc.UserSkill) {
      return _ics7hwrc.UserSkill.fromJson(data) as T;
    }
    if (t == _iqm0tb6s.ProjectAnalysis) {
      return _iqm0tb6s.ProjectAnalysis.fromJson(data) as T;
    }
    if (t == _iwls20oy.ProjectAnalysisType) {
      return _iwls20oy.ProjectAnalysisType.fromJson(data) as T;
    }
    if (t == _idweay76.ProjectPlan) {
      return _idweay76.ProjectPlan.fromJson(data) as T;
    }
    if (t == _ib1hfi6z.ProjectPlanStatus) {
      return _ib1hfi6z.ProjectPlanStatus.fromJson(data) as T;
    }
    if (t == _iv4snj0i.ProjectStage) {
      return _iv4snj0i.ProjectStage.fromJson(data) as T;
    }
    if (t == _iqovpksx.ProjectWorkspace) {
      return _iqovpksx.ProjectWorkspace.fromJson(data) as T;
    }
    if (t == _i2roibje.ProjectWorkspaceDetail) {
      return _i2roibje.ProjectWorkspaceDetail.fromJson(data) as T;
    }
    if (t == _ikyddbb9.LearningResource) {
      return _ikyddbb9.LearningResource.fromJson(data) as T;
    }
    if (t == _ix72f9j0.LearningRoadmap) {
      return _ix72f9j0.LearningRoadmap.fromJson(data) as T;
    }
    if (t == _iq3stx2e.LearningRoadmapStep) {
      return _iq3stx2e.LearningRoadmapStep.fromJson(data) as T;
    }
    if (t == _ighsq1br.ResourceType) {
      return _ighsq1br.ResourceType.fromJson(data) as T;
    }
    if (t == _i1jbe398.RoadmapDetail) {
      return _i1jbe398.RoadmapDetail.fromJson(data) as T;
    }
    if (t == _indvtb6u.RoadmapStatus) {
      return _indvtb6u.RoadmapStatus.fromJson(data) as T;
    }
    if (t == _ityvhkr7.RoadmapStepHistory) {
      return _ityvhkr7.RoadmapStepHistory.fromJson(data) as T;
    }
    if (t == _i0p6yjnw.RoadmapStepResource) {
      return _i0p6yjnw.RoadmapStepResource.fromJson(data) as T;
    }
    if (t == _i4hjd4cw.RoadmapStepStatus) {
      return _i4hjd4cw.RoadmapStepStatus.fromJson(data) as T;
    }
    if (t == _irg1wwm9.FeedSourceHealth) {
      return _irg1wwm9.FeedSourceHealth.fromJson(data) as T;
    }
    if (t == _ikssgo5g.SkillBridgeException) {
      return _ikssgo5g.SkillBridgeException.fromJson(data) as T;
    }
    if (t == _ixv9n7zc.EvidenceStatus) {
      return _ixv9n7zc.EvidenceStatus.fromJson(data) as T;
    }
    if (t == _i9dwmp1f.FeedSyncSourceResult) {
      return _i9dwmp1f.FeedSyncSourceResult.fromJson(data) as T;
    }
    if (t == _i0lfon37.FeedSyncSummary) {
      return _i0lfon37.FeedSyncSummary.fromJson(data) as T;
    }
    if (t == _i93gje59.TechnologyDomain) {
      return _i93gje59.TechnologyDomain.fromJson(data) as T;
    }
    if (t == _ifyib9o5.TechnologyUpdate) {
      return _ifyib9o5.TechnologyUpdate.fromJson(data) as T;
    }
    if (t == _isc.getType<_ii99bnhf.AiStatus?>()) {
      return (data != null ? _ii99bnhf.AiStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii7vkzes.AttachmentCategory?>()) {
      return (data != null ? _ii7vkzes.AttachmentCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihh9esig.AttachmentDownloadPayload?>()) {
      return (data != null
              ? _ihh9esig.AttachmentDownloadPayload.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivqdbvdf.AttachmentEntityType?>()) {
      return (data != null
              ? _ivqdbvdf.AttachmentEntityType.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7ufbvgj.AttachmentRecord?>()) {
      return (data != null ? _i7ufbvgj.AttachmentRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4bnt2c2.AttachmentUploadTicket?>()) {
      return (data != null
              ? _i4bnt2c2.AttachmentUploadTicket.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_igbfwt08.DashboardContext?>()) {
      return (data != null ? _igbfwt08.DashboardContext.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ii5aez58.DashboardInsight?>()) {
      return (data != null ? _ii5aez58.DashboardInsight.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izgzte13.DashboardSnapshot?>()) {
      return (data != null ? _izgzte13.DashboardSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ic8riai0.SystemDiagnosticsSnapshot?>()) {
      return (data != null
              ? _ic8riai0.SystemDiagnosticsSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_igky1m5z.GrowthEvidence?>()) {
      return (data != null ? _igky1m5z.GrowthEvidence.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwpb2qu3.GrowthEvidenceAudit?>()) {
      return (data != null
              ? _iwpb2qu3.GrowthEvidenceAudit.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7ce9ecq.GrowthEvidenceEventType?>()) {
      return (data != null
              ? _i7ce9ecq.GrowthEvidenceEventType.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwi8jf68.GrowthMilestone?>()) {
      return (data != null ? _iwi8jf68.GrowthMilestone.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ij1gnj2i.GrowthMilestoneStatus?>()) {
      return (data != null
              ? _ij1gnj2i.GrowthMilestoneStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imuxpi43.GrowthSummary?>()) {
      return (data != null ? _imuxpi43.GrowthSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idczjp5b.SkillHistoryEntry?>()) {
      return (data != null ? _idczjp5b.SkillHistoryEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibqxld1h.GuidanceRecommendation?>()) {
      return (data != null
              ? _ibqxld1h.GuidanceRecommendation.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i1753vl7.RecommendationPriority?>()) {
      return (data != null
              ? _i1753vl7.RecommendationPriority.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_it62hpda.RecommendationStatus?>()) {
      return (data != null
              ? _it62hpda.RecommendationStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_icdzf3bg.RecommendationType?>()) {
      return (data != null ? _icdzf3bg.RecommendationType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it64ixt2.Idea?>()) {
      return (data != null ? _it64ixt2.Idea.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igtpqg2t.GoalStatus?>()) {
      return (data != null ? _igtpqg2t.GoalStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ialg1edo.LearningGoal?>()) {
      return (data != null ? _ialg1edo.LearningGoal.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy1uxm4e.BackgroundJobRun?>()) {
      return (data != null ? _iy1uxm4e.BackgroundJobRun.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9z1gz0n.BackgroundJobStatus?>()) {
      return (data != null
              ? _i9z1gz0n.BackgroundJobStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isdxb7td.DevicePushToken?>()) {
      return (data != null ? _isdxb7td.DevicePushToken.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1cnydlh.DigestCadence?>()) {
      return (data != null ? _i1cnydlh.DigestCadence.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isikfqxp.NotificationCategory?>()) {
      return (data != null
              ? _isikfqxp.NotificationCategory.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipb8zhx7.NotificationChannel?>()) {
      return (data != null
              ? _ipb8zhx7.NotificationChannel.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ielknetw.NotificationDeliveryAttempt?>()) {
      return (data != null
              ? _ielknetw.NotificationDeliveryAttempt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imlpz6pb.NotificationDeliveryStatus?>()) {
      return (data != null
              ? _imlpz6pb.NotificationDeliveryStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irvzu4kn.NotificationDigest?>()) {
      return (data != null ? _irvzu4kn.NotificationDigest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixig4vkx.NotificationItem?>()) {
      return (data != null ? _ixig4vkx.NotificationItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i965cltv.NotificationPriority?>()) {
      return (data != null
              ? _i965cltv.NotificationPriority.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izdh1l60.NotificationScheduleSettings?>()) {
      return (data != null
              ? _izdh1l60.NotificationScheduleSettings.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izkifac0.OpportunityAssessment?>()) {
      return (data != null
              ? _izkifac0.OpportunityAssessment.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqt0o8pi.OpportunityItem?>()) {
      return (data != null ? _iqt0o8pi.OpportunityItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_im0qwuto.OpportunityKind?>()) {
      return (data != null ? _im0qwuto.OpportunityKind.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilqacj5q.OpportunityStatus?>()) {
      return (data != null ? _ilqacj5q.OpportunityStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iemf2pk2.OpportunitySyncSourceResult?>()) {
      return (data != null
              ? _iemf2pk2.OpportunitySyncSourceResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8sgemfl.OpportunitySyncSummary?>()) {
      return (data != null
              ? _i8sgemfl.OpportunitySyncSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixntv7tq.ExperienceLevel?>()) {
      return (data != null ? _ixntv7tq.ExperienceLevel.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igafccga.GuidanceStylePreference?>()) {
      return (data != null
              ? _igafccga.GuidanceStylePreference.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ielgmxmm.LearnerProfile?>()) {
      return (data != null ? _ielgmxmm.LearnerProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivkojzc8.ProfileContext?>()) {
      return (data != null ? _ivkojzc8.ProfileContext.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwhqwqsw.SkillEvidenceType?>()) {
      return (data != null ? _iwhqwqsw.SkillEvidenceType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_il0bww1c.SkillVerificationStatus?>()) {
      return (data != null
              ? _il0bww1c.SkillVerificationStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iq1fxhtb.UpdateCadencePreference?>()) {
      return (data != null
              ? _iq1fxhtb.UpdateCadencePreference.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i28nx1yq.UserPreferences?>()) {
      return (data != null ? _i28nx1yq.UserPreferences.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ics7hwrc.UserSkill?>()) {
      return (data != null ? _ics7hwrc.UserSkill.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqm0tb6s.ProjectAnalysis?>()) {
      return (data != null ? _iqm0tb6s.ProjectAnalysis.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwls20oy.ProjectAnalysisType?>()) {
      return (data != null
              ? _iwls20oy.ProjectAnalysisType.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idweay76.ProjectPlan?>()) {
      return (data != null ? _idweay76.ProjectPlan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ib1hfi6z.ProjectPlanStatus?>()) {
      return (data != null ? _ib1hfi6z.ProjectPlanStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iv4snj0i.ProjectStage?>()) {
      return (data != null ? _iv4snj0i.ProjectStage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqovpksx.ProjectWorkspace?>()) {
      return (data != null ? _iqovpksx.ProjectWorkspace.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2roibje.ProjectWorkspaceDetail?>()) {
      return (data != null
              ? _i2roibje.ProjectWorkspaceDetail.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikyddbb9.LearningResource?>()) {
      return (data != null ? _ikyddbb9.LearningResource.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ix72f9j0.LearningRoadmap?>()) {
      return (data != null ? _ix72f9j0.LearningRoadmap.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq3stx2e.LearningRoadmapStep?>()) {
      return (data != null
              ? _iq3stx2e.LearningRoadmapStep.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ighsq1br.ResourceType?>()) {
      return (data != null ? _ighsq1br.ResourceType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1jbe398.RoadmapDetail?>()) {
      return (data != null ? _i1jbe398.RoadmapDetail.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_indvtb6u.RoadmapStatus?>()) {
      return (data != null ? _indvtb6u.RoadmapStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ityvhkr7.RoadmapStepHistory?>()) {
      return (data != null ? _ityvhkr7.RoadmapStepHistory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0p6yjnw.RoadmapStepResource?>()) {
      return (data != null
              ? _i0p6yjnw.RoadmapStepResource.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4hjd4cw.RoadmapStepStatus?>()) {
      return (data != null ? _i4hjd4cw.RoadmapStepStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_irg1wwm9.FeedSourceHealth?>()) {
      return (data != null ? _irg1wwm9.FeedSourceHealth.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikssgo5g.SkillBridgeException?>()) {
      return (data != null
              ? _ikssgo5g.SkillBridgeException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixv9n7zc.EvidenceStatus?>()) {
      return (data != null ? _ixv9n7zc.EvidenceStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9dwmp1f.FeedSyncSourceResult?>()) {
      return (data != null
              ? _i9dwmp1f.FeedSyncSourceResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i0lfon37.FeedSyncSummary?>()) {
      return (data != null ? _i0lfon37.FeedSyncSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i93gje59.TechnologyDomain?>()) {
      return (data != null ? _i93gje59.TechnologyDomain.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifyib9o5.TechnologyUpdate?>()) {
      return (data != null ? _ifyib9o5.TechnologyUpdate.fromJson(data) : null)
          as T;
    }
    if (t == List<_ialg1edo.LearningGoal>) {
      return (data as List)
              .map((e) => deserialize<_ialg1edo.LearningGoal>(e))
              .toList()
          as T;
    }
    if (t == List<_ics7hwrc.UserSkill>) {
      return (data as List)
              .map((e) => deserialize<_ics7hwrc.UserSkill>(e))
              .toList()
          as T;
    }
    if (t == List<_ifyib9o5.TechnologyUpdate>) {
      return (data as List)
              .map((e) => deserialize<_ifyib9o5.TechnologyUpdate>(e))
              .toList()
          as T;
    }
    if (t == List<_iqt0o8pi.OpportunityItem>) {
      return (data as List)
              .map((e) => deserialize<_iqt0o8pi.OpportunityItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ix72f9j0.LearningRoadmap>) {
      return (data as List)
              .map((e) => deserialize<_ix72f9j0.LearningRoadmap>(e))
              .toList()
          as T;
    }
    if (t == List<_iqovpksx.ProjectWorkspace>) {
      return (data as List)
              .map((e) => deserialize<_iqovpksx.ProjectWorkspace>(e))
              .toList()
          as T;
    }
    if (t == List<_iwi8jf68.GrowthMilestone>) {
      return (data as List)
              .map((e) => deserialize<_iwi8jf68.GrowthMilestone>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iy1uxm4e.BackgroundJobRun>) {
      return (data as List)
              .map((e) => deserialize<_iy1uxm4e.BackgroundJobRun>(e))
              .toList()
          as T;
    }
    if (t == List<_irg1wwm9.FeedSourceHealth>) {
      return (data as List)
              .map((e) => deserialize<_irg1wwm9.FeedSourceHealth>(e))
              .toList()
          as T;
    }
    if (t == List<_igky1m5z.GrowthEvidence>) {
      return (data as List)
              .map((e) => deserialize<_igky1m5z.GrowthEvidence>(e))
              .toList()
          as T;
    }
    if (t == List<_idczjp5b.SkillHistoryEntry>) {
      return (data as List)
              .map((e) => deserialize<_idczjp5b.SkillHistoryEntry>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_iemf2pk2.OpportunitySyncSourceResult>) {
      return (data as List)
              .map((e) => deserialize<_iemf2pk2.OpportunitySyncSourceResult>(e))
              .toList()
          as T;
    }
    if (t == List<_iqm0tb6s.ProjectAnalysis>) {
      return (data as List)
              .map((e) => deserialize<_iqm0tb6s.ProjectAnalysis>(e))
              .toList()
          as T;
    }
    if (t == List<_idweay76.ProjectPlan>) {
      return (data as List)
              .map((e) => deserialize<_idweay76.ProjectPlan>(e))
              .toList()
          as T;
    }
    if (t == List<_iq3stx2e.LearningRoadmapStep>) {
      return (data as List)
              .map((e) => deserialize<_iq3stx2e.LearningRoadmapStep>(e))
              .toList()
          as T;
    }
    if (t == List<_ityvhkr7.RoadmapStepHistory>) {
      return (data as List)
              .map((e) => deserialize<_ityvhkr7.RoadmapStepHistory>(e))
              .toList()
          as T;
    }
    if (t == List<_i9dwmp1f.FeedSyncSourceResult>) {
      return (data as List)
              .map((e) => deserialize<_i9dwmp1f.FeedSyncSourceResult>(e))
              .toList()
          as T;
    }
    if (t == List<_ipomni6x.AttachmentRecord>) {
      return (data as List)
              .map((e) => deserialize<_ipomni6x.AttachmentRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_i7i3nwmm.DashboardInsight>) {
      return (data as List)
              .map((e) => deserialize<_i7i3nwmm.DashboardInsight>(e))
              .toList()
          as T;
    }
    if (t == List<_iza8jyan.GrowthMilestone>) {
      return (data as List)
              .map((e) => deserialize<_iza8jyan.GrowthMilestone>(e))
              .toList()
          as T;
    }
    if (t == List<_ihk2vy6i.GrowthEvidence>) {
      return (data as List)
              .map((e) => deserialize<_ihk2vy6i.GrowthEvidence>(e))
              .toList()
          as T;
    }
    if (t == List<_itto0r65.GrowthEvidenceAudit>) {
      return (data as List)
              .map((e) => deserialize<_itto0r65.GrowthEvidenceAudit>(e))
              .toList()
          as T;
    }
    if (t == List<_ixrq5hk7.SkillHistoryEntry>) {
      return (data as List)
              .map((e) => deserialize<_ixrq5hk7.SkillHistoryEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i15o3b8n.GuidanceRecommendation>) {
      return (data as List)
              .map((e) => deserialize<_i15o3b8n.GuidanceRecommendation>(e))
              .toList()
          as T;
    }
    if (t == List<_iygbz4re.Idea>) {
      return (data as List).map((e) => deserialize<_iygbz4re.Idea>(e)).toList()
          as T;
    }
    if (t == List<_idafi1lq.LearningGoal>) {
      return (data as List)
              .map((e) => deserialize<_idafi1lq.LearningGoal>(e))
              .toList()
          as T;
    }
    if (t == List<_imlatuvy.NotificationItem>) {
      return (data as List)
              .map((e) => deserialize<_imlatuvy.NotificationItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ik0qpdpy.NotificationDigest>) {
      return (data as List)
              .map((e) => deserialize<_ik0qpdpy.NotificationDigest>(e))
              .toList()
          as T;
    }
    if (t == List<_i66ije7m.NotificationDeliveryAttempt>) {
      return (data as List)
              .map((e) => deserialize<_i66ije7m.NotificationDeliveryAttempt>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i1wg0goe.OpportunityItem>) {
      return (data as List)
              .map((e) => deserialize<_i1wg0goe.OpportunityItem>(e))
              .toList()
          as T;
    }
    if (t == List<_inem79oe.UserSkill>) {
      return (data as List)
              .map((e) => deserialize<_inem79oe.UserSkill>(e))
              .toList()
          as T;
    }
    if (t == List<_i9ufhwow.ProjectWorkspace>) {
      return (data as List)
              .map((e) => deserialize<_i9ufhwow.ProjectWorkspace>(e))
              .toList()
          as T;
    }
    if (t == List<_i388ne6k.ProjectAnalysis>) {
      return (data as List)
              .map((e) => deserialize<_i388ne6k.ProjectAnalysis>(e))
              .toList()
          as T;
    }
    if (t == List<_ixqrnzkp.LearningRoadmap>) {
      return (data as List)
              .map((e) => deserialize<_ixqrnzkp.LearningRoadmap>(e))
              .toList()
          as T;
    }
    if (t == List<_inmy9wtw.LearningRoadmapStep>) {
      return (data as List)
              .map((e) => deserialize<_inmy9wtw.LearningRoadmapStep>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i4zs9yzc.LearningResource>) {
      return (data as List)
              .map((e) => deserialize<_i4zs9yzc.LearningResource>(e))
              .toList()
          as T;
    }
    if (t == List<_imwdd6mx.TechnologyUpdate>) {
      return (data as List)
              .map((e) => deserialize<_imwdd6mx.TechnologyUpdate>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ii99bnhf.AiStatus => 'AiStatus',
      _ii7vkzes.AttachmentCategory => 'AttachmentCategory',
      _ihh9esig.AttachmentDownloadPayload => 'AttachmentDownloadPayload',
      _ivqdbvdf.AttachmentEntityType => 'AttachmentEntityType',
      _i7ufbvgj.AttachmentRecord => 'AttachmentRecord',
      _i4bnt2c2.AttachmentUploadTicket => 'AttachmentUploadTicket',
      _igbfwt08.DashboardContext => 'DashboardContext',
      _ii5aez58.DashboardInsight => 'DashboardInsight',
      _izgzte13.DashboardSnapshot => 'DashboardSnapshot',
      _ic8riai0.SystemDiagnosticsSnapshot => 'SystemDiagnosticsSnapshot',
      _igky1m5z.GrowthEvidence => 'GrowthEvidence',
      _iwpb2qu3.GrowthEvidenceAudit => 'GrowthEvidenceAudit',
      _i7ce9ecq.GrowthEvidenceEventType => 'GrowthEvidenceEventType',
      _iwi8jf68.GrowthMilestone => 'GrowthMilestone',
      _ij1gnj2i.GrowthMilestoneStatus => 'GrowthMilestoneStatus',
      _imuxpi43.GrowthSummary => 'GrowthSummary',
      _idczjp5b.SkillHistoryEntry => 'SkillHistoryEntry',
      _ibqxld1h.GuidanceRecommendation => 'GuidanceRecommendation',
      _i1753vl7.RecommendationPriority => 'RecommendationPriority',
      _it62hpda.RecommendationStatus => 'RecommendationStatus',
      _icdzf3bg.RecommendationType => 'RecommendationType',
      _it64ixt2.Idea => 'Idea',
      _igtpqg2t.GoalStatus => 'GoalStatus',
      _ialg1edo.LearningGoal => 'LearningGoal',
      _iy1uxm4e.BackgroundJobRun => 'BackgroundJobRun',
      _i9z1gz0n.BackgroundJobStatus => 'BackgroundJobStatus',
      _isdxb7td.DevicePushToken => 'DevicePushToken',
      _i1cnydlh.DigestCadence => 'DigestCadence',
      _isikfqxp.NotificationCategory => 'NotificationCategory',
      _ipb8zhx7.NotificationChannel => 'NotificationChannel',
      _ielknetw.NotificationDeliveryAttempt => 'NotificationDeliveryAttempt',
      _imlpz6pb.NotificationDeliveryStatus => 'NotificationDeliveryStatus',
      _irvzu4kn.NotificationDigest => 'NotificationDigest',
      _ixig4vkx.NotificationItem => 'NotificationItem',
      _i965cltv.NotificationPriority => 'NotificationPriority',
      _izdh1l60.NotificationScheduleSettings => 'NotificationScheduleSettings',
      _izkifac0.OpportunityAssessment => 'OpportunityAssessment',
      _iqt0o8pi.OpportunityItem => 'OpportunityItem',
      _im0qwuto.OpportunityKind => 'OpportunityKind',
      _ilqacj5q.OpportunityStatus => 'OpportunityStatus',
      _iemf2pk2.OpportunitySyncSourceResult => 'OpportunitySyncSourceResult',
      _i8sgemfl.OpportunitySyncSummary => 'OpportunitySyncSummary',
      _ixntv7tq.ExperienceLevel => 'ExperienceLevel',
      _igafccga.GuidanceStylePreference => 'GuidanceStylePreference',
      _ielgmxmm.LearnerProfile => 'LearnerProfile',
      _ivkojzc8.ProfileContext => 'ProfileContext',
      _iwhqwqsw.SkillEvidenceType => 'SkillEvidenceType',
      _il0bww1c.SkillVerificationStatus => 'SkillVerificationStatus',
      _iq1fxhtb.UpdateCadencePreference => 'UpdateCadencePreference',
      _i28nx1yq.UserPreferences => 'UserPreferences',
      _ics7hwrc.UserSkill => 'UserSkill',
      _iqm0tb6s.ProjectAnalysis => 'ProjectAnalysis',
      _iwls20oy.ProjectAnalysisType => 'ProjectAnalysisType',
      _idweay76.ProjectPlan => 'ProjectPlan',
      _ib1hfi6z.ProjectPlanStatus => 'ProjectPlanStatus',
      _iv4snj0i.ProjectStage => 'ProjectStage',
      _iqovpksx.ProjectWorkspace => 'ProjectWorkspace',
      _i2roibje.ProjectWorkspaceDetail => 'ProjectWorkspaceDetail',
      _ikyddbb9.LearningResource => 'LearningResource',
      _ix72f9j0.LearningRoadmap => 'LearningRoadmap',
      _iq3stx2e.LearningRoadmapStep => 'LearningRoadmapStep',
      _ighsq1br.ResourceType => 'ResourceType',
      _i1jbe398.RoadmapDetail => 'RoadmapDetail',
      _indvtb6u.RoadmapStatus => 'RoadmapStatus',
      _ityvhkr7.RoadmapStepHistory => 'RoadmapStepHistory',
      _i0p6yjnw.RoadmapStepResource => 'RoadmapStepResource',
      _i4hjd4cw.RoadmapStepStatus => 'RoadmapStepStatus',
      _irg1wwm9.FeedSourceHealth => 'FeedSourceHealth',
      _ikssgo5g.SkillBridgeException => 'SkillBridgeException',
      _ixv9n7zc.EvidenceStatus => 'EvidenceStatus',
      _i9dwmp1f.FeedSyncSourceResult => 'FeedSyncSourceResult',
      _i0lfon37.FeedSyncSummary => 'FeedSyncSummary',
      _i93gje59.TechnologyDomain => 'TechnologyDomain',
      _ifyib9o5.TechnologyUpdate => 'TechnologyUpdate',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'hello_serverpod.',
        '',
      );
    }

    switch (data) {
      case _ii99bnhf.AiStatus():
        return 'AiStatus';
      case _ii7vkzes.AttachmentCategory():
        return 'AttachmentCategory';
      case _ihh9esig.AttachmentDownloadPayload():
        return 'AttachmentDownloadPayload';
      case _ivqdbvdf.AttachmentEntityType():
        return 'AttachmentEntityType';
      case _i7ufbvgj.AttachmentRecord():
        return 'AttachmentRecord';
      case _i4bnt2c2.AttachmentUploadTicket():
        return 'AttachmentUploadTicket';
      case _igbfwt08.DashboardContext():
        return 'DashboardContext';
      case _ii5aez58.DashboardInsight():
        return 'DashboardInsight';
      case _izgzte13.DashboardSnapshot():
        return 'DashboardSnapshot';
      case _ic8riai0.SystemDiagnosticsSnapshot():
        return 'SystemDiagnosticsSnapshot';
      case _igky1m5z.GrowthEvidence():
        return 'GrowthEvidence';
      case _iwpb2qu3.GrowthEvidenceAudit():
        return 'GrowthEvidenceAudit';
      case _i7ce9ecq.GrowthEvidenceEventType():
        return 'GrowthEvidenceEventType';
      case _iwi8jf68.GrowthMilestone():
        return 'GrowthMilestone';
      case _ij1gnj2i.GrowthMilestoneStatus():
        return 'GrowthMilestoneStatus';
      case _imuxpi43.GrowthSummary():
        return 'GrowthSummary';
      case _idczjp5b.SkillHistoryEntry():
        return 'SkillHistoryEntry';
      case _ibqxld1h.GuidanceRecommendation():
        return 'GuidanceRecommendation';
      case _i1753vl7.RecommendationPriority():
        return 'RecommendationPriority';
      case _it62hpda.RecommendationStatus():
        return 'RecommendationStatus';
      case _icdzf3bg.RecommendationType():
        return 'RecommendationType';
      case _it64ixt2.Idea():
        return 'Idea';
      case _igtpqg2t.GoalStatus():
        return 'GoalStatus';
      case _ialg1edo.LearningGoal():
        return 'LearningGoal';
      case _iy1uxm4e.BackgroundJobRun():
        return 'BackgroundJobRun';
      case _i9z1gz0n.BackgroundJobStatus():
        return 'BackgroundJobStatus';
      case _isdxb7td.DevicePushToken():
        return 'DevicePushToken';
      case _i1cnydlh.DigestCadence():
        return 'DigestCadence';
      case _isikfqxp.NotificationCategory():
        return 'NotificationCategory';
      case _ipb8zhx7.NotificationChannel():
        return 'NotificationChannel';
      case _ielknetw.NotificationDeliveryAttempt():
        return 'NotificationDeliveryAttempt';
      case _imlpz6pb.NotificationDeliveryStatus():
        return 'NotificationDeliveryStatus';
      case _irvzu4kn.NotificationDigest():
        return 'NotificationDigest';
      case _ixig4vkx.NotificationItem():
        return 'NotificationItem';
      case _i965cltv.NotificationPriority():
        return 'NotificationPriority';
      case _izdh1l60.NotificationScheduleSettings():
        return 'NotificationScheduleSettings';
      case _izkifac0.OpportunityAssessment():
        return 'OpportunityAssessment';
      case _iqt0o8pi.OpportunityItem():
        return 'OpportunityItem';
      case _im0qwuto.OpportunityKind():
        return 'OpportunityKind';
      case _ilqacj5q.OpportunityStatus():
        return 'OpportunityStatus';
      case _iemf2pk2.OpportunitySyncSourceResult():
        return 'OpportunitySyncSourceResult';
      case _i8sgemfl.OpportunitySyncSummary():
        return 'OpportunitySyncSummary';
      case _ixntv7tq.ExperienceLevel():
        return 'ExperienceLevel';
      case _igafccga.GuidanceStylePreference():
        return 'GuidanceStylePreference';
      case _ielgmxmm.LearnerProfile():
        return 'LearnerProfile';
      case _ivkojzc8.ProfileContext():
        return 'ProfileContext';
      case _iwhqwqsw.SkillEvidenceType():
        return 'SkillEvidenceType';
      case _il0bww1c.SkillVerificationStatus():
        return 'SkillVerificationStatus';
      case _iq1fxhtb.UpdateCadencePreference():
        return 'UpdateCadencePreference';
      case _i28nx1yq.UserPreferences():
        return 'UserPreferences';
      case _ics7hwrc.UserSkill():
        return 'UserSkill';
      case _iqm0tb6s.ProjectAnalysis():
        return 'ProjectAnalysis';
      case _iwls20oy.ProjectAnalysisType():
        return 'ProjectAnalysisType';
      case _idweay76.ProjectPlan():
        return 'ProjectPlan';
      case _ib1hfi6z.ProjectPlanStatus():
        return 'ProjectPlanStatus';
      case _iv4snj0i.ProjectStage():
        return 'ProjectStage';
      case _iqovpksx.ProjectWorkspace():
        return 'ProjectWorkspace';
      case _i2roibje.ProjectWorkspaceDetail():
        return 'ProjectWorkspaceDetail';
      case _ikyddbb9.LearningResource():
        return 'LearningResource';
      case _ix72f9j0.LearningRoadmap():
        return 'LearningRoadmap';
      case _iq3stx2e.LearningRoadmapStep():
        return 'LearningRoadmapStep';
      case _ighsq1br.ResourceType():
        return 'ResourceType';
      case _i1jbe398.RoadmapDetail():
        return 'RoadmapDetail';
      case _indvtb6u.RoadmapStatus():
        return 'RoadmapStatus';
      case _ityvhkr7.RoadmapStepHistory():
        return 'RoadmapStepHistory';
      case _i0p6yjnw.RoadmapStepResource():
        return 'RoadmapStepResource';
      case _i4hjd4cw.RoadmapStepStatus():
        return 'RoadmapStepStatus';
      case _irg1wwm9.FeedSourceHealth():
        return 'FeedSourceHealth';
      case _ikssgo5g.SkillBridgeException():
        return 'SkillBridgeException';
      case _ixv9n7zc.EvidenceStatus():
        return 'EvidenceStatus';
      case _i9dwmp1f.FeedSyncSourceResult():
        return 'FeedSyncSourceResult';
      case _i0lfon37.FeedSyncSummary():
        return 'FeedSyncSummary';
      case _i93gje59.TechnologyDomain():
        return 'TechnologyDomain';
      case _ifyib9o5.TechnologyUpdate():
        return 'TechnologyUpdate';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AiStatus') {
      return deserialize<_ii99bnhf.AiStatus>(data['data']);
    }
    if (dataClassName == 'AttachmentCategory') {
      return deserialize<_ii7vkzes.AttachmentCategory>(data['data']);
    }
    if (dataClassName == 'AttachmentDownloadPayload') {
      return deserialize<_ihh9esig.AttachmentDownloadPayload>(data['data']);
    }
    if (dataClassName == 'AttachmentEntityType') {
      return deserialize<_ivqdbvdf.AttachmentEntityType>(data['data']);
    }
    if (dataClassName == 'AttachmentRecord') {
      return deserialize<_i7ufbvgj.AttachmentRecord>(data['data']);
    }
    if (dataClassName == 'AttachmentUploadTicket') {
      return deserialize<_i4bnt2c2.AttachmentUploadTicket>(data['data']);
    }
    if (dataClassName == 'DashboardContext') {
      return deserialize<_igbfwt08.DashboardContext>(data['data']);
    }
    if (dataClassName == 'DashboardInsight') {
      return deserialize<_ii5aez58.DashboardInsight>(data['data']);
    }
    if (dataClassName == 'DashboardSnapshot') {
      return deserialize<_izgzte13.DashboardSnapshot>(data['data']);
    }
    if (dataClassName == 'SystemDiagnosticsSnapshot') {
      return deserialize<_ic8riai0.SystemDiagnosticsSnapshot>(data['data']);
    }
    if (dataClassName == 'GrowthEvidence') {
      return deserialize<_igky1m5z.GrowthEvidence>(data['data']);
    }
    if (dataClassName == 'GrowthEvidenceAudit') {
      return deserialize<_iwpb2qu3.GrowthEvidenceAudit>(data['data']);
    }
    if (dataClassName == 'GrowthEvidenceEventType') {
      return deserialize<_i7ce9ecq.GrowthEvidenceEventType>(data['data']);
    }
    if (dataClassName == 'GrowthMilestone') {
      return deserialize<_iwi8jf68.GrowthMilestone>(data['data']);
    }
    if (dataClassName == 'GrowthMilestoneStatus') {
      return deserialize<_ij1gnj2i.GrowthMilestoneStatus>(data['data']);
    }
    if (dataClassName == 'GrowthSummary') {
      return deserialize<_imuxpi43.GrowthSummary>(data['data']);
    }
    if (dataClassName == 'SkillHistoryEntry') {
      return deserialize<_idczjp5b.SkillHistoryEntry>(data['data']);
    }
    if (dataClassName == 'GuidanceRecommendation') {
      return deserialize<_ibqxld1h.GuidanceRecommendation>(data['data']);
    }
    if (dataClassName == 'RecommendationPriority') {
      return deserialize<_i1753vl7.RecommendationPriority>(data['data']);
    }
    if (dataClassName == 'RecommendationStatus') {
      return deserialize<_it62hpda.RecommendationStatus>(data['data']);
    }
    if (dataClassName == 'RecommendationType') {
      return deserialize<_icdzf3bg.RecommendationType>(data['data']);
    }
    if (dataClassName == 'Idea') {
      return deserialize<_it64ixt2.Idea>(data['data']);
    }
    if (dataClassName == 'GoalStatus') {
      return deserialize<_igtpqg2t.GoalStatus>(data['data']);
    }
    if (dataClassName == 'LearningGoal') {
      return deserialize<_ialg1edo.LearningGoal>(data['data']);
    }
    if (dataClassName == 'BackgroundJobRun') {
      return deserialize<_iy1uxm4e.BackgroundJobRun>(data['data']);
    }
    if (dataClassName == 'BackgroundJobStatus') {
      return deserialize<_i9z1gz0n.BackgroundJobStatus>(data['data']);
    }
    if (dataClassName == 'DevicePushToken') {
      return deserialize<_isdxb7td.DevicePushToken>(data['data']);
    }
    if (dataClassName == 'DigestCadence') {
      return deserialize<_i1cnydlh.DigestCadence>(data['data']);
    }
    if (dataClassName == 'NotificationCategory') {
      return deserialize<_isikfqxp.NotificationCategory>(data['data']);
    }
    if (dataClassName == 'NotificationChannel') {
      return deserialize<_ipb8zhx7.NotificationChannel>(data['data']);
    }
    if (dataClassName == 'NotificationDeliveryAttempt') {
      return deserialize<_ielknetw.NotificationDeliveryAttempt>(data['data']);
    }
    if (dataClassName == 'NotificationDeliveryStatus') {
      return deserialize<_imlpz6pb.NotificationDeliveryStatus>(data['data']);
    }
    if (dataClassName == 'NotificationDigest') {
      return deserialize<_irvzu4kn.NotificationDigest>(data['data']);
    }
    if (dataClassName == 'NotificationItem') {
      return deserialize<_ixig4vkx.NotificationItem>(data['data']);
    }
    if (dataClassName == 'NotificationPriority') {
      return deserialize<_i965cltv.NotificationPriority>(data['data']);
    }
    if (dataClassName == 'NotificationScheduleSettings') {
      return deserialize<_izdh1l60.NotificationScheduleSettings>(data['data']);
    }
    if (dataClassName == 'OpportunityAssessment') {
      return deserialize<_izkifac0.OpportunityAssessment>(data['data']);
    }
    if (dataClassName == 'OpportunityItem') {
      return deserialize<_iqt0o8pi.OpportunityItem>(data['data']);
    }
    if (dataClassName == 'OpportunityKind') {
      return deserialize<_im0qwuto.OpportunityKind>(data['data']);
    }
    if (dataClassName == 'OpportunityStatus') {
      return deserialize<_ilqacj5q.OpportunityStatus>(data['data']);
    }
    if (dataClassName == 'OpportunitySyncSourceResult') {
      return deserialize<_iemf2pk2.OpportunitySyncSourceResult>(data['data']);
    }
    if (dataClassName == 'OpportunitySyncSummary') {
      return deserialize<_i8sgemfl.OpportunitySyncSummary>(data['data']);
    }
    if (dataClassName == 'ExperienceLevel') {
      return deserialize<_ixntv7tq.ExperienceLevel>(data['data']);
    }
    if (dataClassName == 'GuidanceStylePreference') {
      return deserialize<_igafccga.GuidanceStylePreference>(data['data']);
    }
    if (dataClassName == 'LearnerProfile') {
      return deserialize<_ielgmxmm.LearnerProfile>(data['data']);
    }
    if (dataClassName == 'ProfileContext') {
      return deserialize<_ivkojzc8.ProfileContext>(data['data']);
    }
    if (dataClassName == 'SkillEvidenceType') {
      return deserialize<_iwhqwqsw.SkillEvidenceType>(data['data']);
    }
    if (dataClassName == 'SkillVerificationStatus') {
      return deserialize<_il0bww1c.SkillVerificationStatus>(data['data']);
    }
    if (dataClassName == 'UpdateCadencePreference') {
      return deserialize<_iq1fxhtb.UpdateCadencePreference>(data['data']);
    }
    if (dataClassName == 'UserPreferences') {
      return deserialize<_i28nx1yq.UserPreferences>(data['data']);
    }
    if (dataClassName == 'UserSkill') {
      return deserialize<_ics7hwrc.UserSkill>(data['data']);
    }
    if (dataClassName == 'ProjectAnalysis') {
      return deserialize<_iqm0tb6s.ProjectAnalysis>(data['data']);
    }
    if (dataClassName == 'ProjectAnalysisType') {
      return deserialize<_iwls20oy.ProjectAnalysisType>(data['data']);
    }
    if (dataClassName == 'ProjectPlan') {
      return deserialize<_idweay76.ProjectPlan>(data['data']);
    }
    if (dataClassName == 'ProjectPlanStatus') {
      return deserialize<_ib1hfi6z.ProjectPlanStatus>(data['data']);
    }
    if (dataClassName == 'ProjectStage') {
      return deserialize<_iv4snj0i.ProjectStage>(data['data']);
    }
    if (dataClassName == 'ProjectWorkspace') {
      return deserialize<_iqovpksx.ProjectWorkspace>(data['data']);
    }
    if (dataClassName == 'ProjectWorkspaceDetail') {
      return deserialize<_i2roibje.ProjectWorkspaceDetail>(data['data']);
    }
    if (dataClassName == 'LearningResource') {
      return deserialize<_ikyddbb9.LearningResource>(data['data']);
    }
    if (dataClassName == 'LearningRoadmap') {
      return deserialize<_ix72f9j0.LearningRoadmap>(data['data']);
    }
    if (dataClassName == 'LearningRoadmapStep') {
      return deserialize<_iq3stx2e.LearningRoadmapStep>(data['data']);
    }
    if (dataClassName == 'ResourceType') {
      return deserialize<_ighsq1br.ResourceType>(data['data']);
    }
    if (dataClassName == 'RoadmapDetail') {
      return deserialize<_i1jbe398.RoadmapDetail>(data['data']);
    }
    if (dataClassName == 'RoadmapStatus') {
      return deserialize<_indvtb6u.RoadmapStatus>(data['data']);
    }
    if (dataClassName == 'RoadmapStepHistory') {
      return deserialize<_ityvhkr7.RoadmapStepHistory>(data['data']);
    }
    if (dataClassName == 'RoadmapStepResource') {
      return deserialize<_i0p6yjnw.RoadmapStepResource>(data['data']);
    }
    if (dataClassName == 'RoadmapStepStatus') {
      return deserialize<_i4hjd4cw.RoadmapStepStatus>(data['data']);
    }
    if (dataClassName == 'FeedSourceHealth') {
      return deserialize<_irg1wwm9.FeedSourceHealth>(data['data']);
    }
    if (dataClassName == 'SkillBridgeException') {
      return deserialize<_ikssgo5g.SkillBridgeException>(data['data']);
    }
    if (dataClassName == 'EvidenceStatus') {
      return deserialize<_ixv9n7zc.EvidenceStatus>(data['data']);
    }
    if (dataClassName == 'FeedSyncSourceResult') {
      return deserialize<_i9dwmp1f.FeedSyncSourceResult>(data['data']);
    }
    if (dataClassName == 'FeedSyncSummary') {
      return deserialize<_i0lfon37.FeedSyncSummary>(data['data']);
    }
    if (dataClassName == 'TechnologyDomain') {
      return deserialize<_i93gje59.TechnologyDomain>(data['data']);
    }
    if (dataClassName == 'TechnologyUpdate') {
      return deserialize<_ifyib9o5.TechnologyUpdate>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('hello_serverpod', this);
    _iacc.Protocol().registerHostProtocol('hello_serverpod', this);
  }

  @override
  String getModuleName() => 'hello_serverpod';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
