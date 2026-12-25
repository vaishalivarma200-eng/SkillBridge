BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class AttachmentRecord as table attachment_record
--
CREATE TABLE "attachment_record" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "category" text NOT NULL,
    "entityType" text NOT NULL,
    "entityId" bigint NOT NULL,
    "originalFileName" text NOT NULL,
    "sanitizedFileName" text NOT NULL,
    "storageId" text NOT NULL DEFAULT 'private'::text,
    "storagePath" text NOT NULL,
    "mimeType" text NOT NULL,
    "sizeBytes" bigint NOT NULL,
    "contentHash" text NOT NULL,
    "description" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "attachment_record_storage_path_unique_idx" ON "attachment_record" USING btree ("storagePath");
CREATE INDEX "attachment_record_owner_entity_idx" ON "attachment_record" USING btree ("authUserId", "entityType", "entityId");
CREATE INDEX "attachment_record_owner_created_idx" ON "attachment_record" USING btree ("authUserId", "createdAt");

--
-- Class BackgroundJobRun as table background_job_run
--
CREATE TABLE "background_job_run" (
    "id" bigserial PRIMARY KEY,
    "jobName" text NOT NULL,
    "runKey" text NOT NULL,
    "status" text NOT NULL,
    "itemsProcessed" bigint NOT NULL DEFAULT 0,
    "itemsCreated" bigint NOT NULL DEFAULT 0,
    "itemsSkipped" bigint NOT NULL DEFAULT 0,
    "errorSummary" text,
    "durationMs" bigint,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "background_job_run_unique_idx" ON "background_job_run" USING btree ("jobName", "runKey");
CREATE INDEX "background_job_run_started_idx" ON "background_job_run" USING btree ("startedAt");

--
-- Class DashboardInsight as table dashboard_insight
--
CREATE TABLE "dashboard_insight" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "provenance" text NOT NULL,
    "currentDirection" text NOT NULL,
    "recommendedNextAction" text NOT NULL,
    "technologyToExplore" text NOT NULL,
    "relevantOpportunities" text NOT NULL,
    "skillGaps" text NOT NULL,
    "roadmapPriority" text NOT NULL,
    "projectSuggestion" text NOT NULL,
    "upcomingDeadlines" text NOT NULL,
    "factsSummary" text NOT NULL,
    "unknownsSummary" text NOT NULL,
    "contentHash" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "dashboard_insight_auth_user_idx" ON "dashboard_insight" USING btree ("authUserId");
CREATE INDEX "dashboard_insight_created_idx" ON "dashboard_insight" USING btree ("createdAt");
CREATE UNIQUE INDEX "dashboard_insight_user_hash_unique_idx" ON "dashboard_insight" USING btree ("authUserId", "contentHash");

--
-- Class FeedSourceHealth as table feed_source_health
--
CREATE TABLE "feed_source_health" (
    "id" bigserial PRIMARY KEY,
    "feedKind" text NOT NULL,
    "sourceId" text NOT NULL,
    "sourceName" text NOT NULL,
    "domainName" text NOT NULL,
    "lastAttemptAt" timestamp without time zone NOT NULL,
    "lastSuccessAt" timestamp without time zone,
    "lastSucceeded" boolean NOT NULL,
    "consecutiveFailures" bigint NOT NULL DEFAULT 0,
    "lastFetchedCount" bigint NOT NULL DEFAULT 0,
    "lastInsertedCount" bigint NOT NULL DEFAULT 0,
    "lastSkippedCount" bigint NOT NULL DEFAULT 0,
    "lastDurationMs" bigint NOT NULL DEFAULT 0,
    "lastErrorSummary" text
);

-- Indexes
CREATE UNIQUE INDEX "feed_source_health_kind_source_unique_idx" ON "feed_source_health" USING btree ("feedKind", "sourceId");
CREATE INDEX "feed_source_health_kind_idx" ON "feed_source_health" USING btree ("feedKind");

--
-- Class GrowthEvidence as table growth_evidence
--
CREATE TABLE "growth_evidence" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "evidenceType" text NOT NULL,
    "evidenceReference" text,
    "verificationStatus" text NOT NULL DEFAULT 'selfReported'::text,
    "userFeedbackNote" text,
    "relatedSkillId" bigint,
    "relatedLearningGoalId" bigint,
    "relatedRoadmapStepId" bigint,
    "relatedProjectWorkspaceId" bigint,
    "relatedMilestoneId" bigint,
    "submittedAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "growth_evidence_auth_user_idx" ON "growth_evidence" USING btree ("authUserId");
CREATE INDEX "growth_evidence_type_idx" ON "growth_evidence" USING btree ("evidenceType");
CREATE INDEX "growth_evidence_verification_idx" ON "growth_evidence" USING btree ("verificationStatus");
CREATE INDEX "growth_evidence_skill_idx" ON "growth_evidence" USING btree ("relatedSkillId");
CREATE INDEX "growth_evidence_goal_idx" ON "growth_evidence" USING btree ("relatedLearningGoalId");
CREATE INDEX "growth_evidence_step_idx" ON "growth_evidence" USING btree ("relatedRoadmapStepId");
CREATE INDEX "growth_evidence_workspace_idx" ON "growth_evidence" USING btree ("relatedProjectWorkspaceId");
CREATE INDEX "growth_evidence_milestone_idx" ON "growth_evidence" USING btree ("relatedMilestoneId");

--
-- Class GrowthEvidenceAudit as table growth_evidence_audit
--
CREATE TABLE "growth_evidence_audit" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "evidenceId" bigint NOT NULL,
    "eventType" text NOT NULL,
    "previousStatus" text,
    "newStatus" text NOT NULL,
    "note" text,
    "referenceSnapshot" text,
    "recordedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "growth_evidence_audit_auth_user_idx" ON "growth_evidence_audit" USING btree ("authUserId");
CREATE INDEX "growth_evidence_audit_evidence_idx" ON "growth_evidence_audit" USING btree ("evidenceId");
CREATE INDEX "growth_evidence_audit_recorded_idx" ON "growth_evidence_audit" USING btree ("evidenceId", "recordedAt");

--
-- Class GrowthMilestone as table growth_milestone
--
CREATE TABLE "growth_milestone" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "targetDate" timestamp without time zone,
    "achievedAt" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'planned'::text,
    "relatedLearningGoalId" bigint,
    "relatedRoadmapStepId" bigint,
    "relatedProjectWorkspaceId" bigint,
    "reflectionNote" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "growth_milestone_auth_user_idx" ON "growth_milestone" USING btree ("authUserId");
CREATE INDEX "growth_milestone_status_idx" ON "growth_milestone" USING btree ("status");
CREATE INDEX "growth_milestone_goal_idx" ON "growth_milestone" USING btree ("relatedLearningGoalId");
CREATE INDEX "growth_milestone_step_idx" ON "growth_milestone" USING btree ("relatedRoadmapStepId");
CREATE INDEX "growth_milestone_workspace_idx" ON "growth_milestone" USING btree ("relatedProjectWorkspaceId");

--
-- Class GuidanceRecommendation as table guidance_recommendation
--
CREATE TABLE "guidance_recommendation" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "explanation" text NOT NULL,
    "recommendationType" text NOT NULL,
    "relatedTechnologyUpdateId" bigint,
    "relatedLearningGoalId" bigint,
    "suggestedAction" text NOT NULL,
    "priority" text NOT NULL,
    "status" text NOT NULL DEFAULT 'suggested'::text,
    "dedupKey" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "guidance_recommendation_auth_user_idx" ON "guidance_recommendation" USING btree ("authUserId");
CREATE INDEX "guidance_recommendation_status_idx" ON "guidance_recommendation" USING btree ("status");
CREATE INDEX "guidance_recommendation_type_idx" ON "guidance_recommendation" USING btree ("recommendationType");
CREATE INDEX "guidance_recommendation_priority_idx" ON "guidance_recommendation" USING btree ("priority");
CREATE UNIQUE INDEX "guidance_recommendation_user_dedup_unique_idx" ON "guidance_recommendation" USING btree ("authUserId", "dedupKey");

--
-- Class Idea as table idea
--
CREATE TABLE "idea" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "category" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class LearnerProfile as table learner_profile
--
CREATE TABLE "learner_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "displayName" text NOT NULL,
    "areasOfInterest" json NOT NULL,
    "learningPreferences" json NOT NULL,
    "experienceLevel" text NOT NULL DEFAULT 'beginner'::text,
    "preferredTechDomains" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "learner_profile_auth_user_idx" ON "learner_profile" USING btree ("authUserId");

--
-- Class LearningGoal as table learning_goal
--
CREATE TABLE "learning_goal" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "targetDate" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'active'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "learning_goal_auth_user_idx" ON "learning_goal" USING btree ("authUserId");
CREATE INDEX "learning_goal_status_idx" ON "learning_goal" USING btree ("status");
CREATE INDEX "learning_goal_category_idx" ON "learning_goal" USING btree ("category");

--
-- Class LearningResource as table learning_resource
--
CREATE TABLE "learning_resource" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "resourceUrl" text NOT NULL,
    "normalizedResourceUrl" text NOT NULL,
    "resourceType" text NOT NULL,
    "technologyDomain" text NOT NULL,
    "sourceName" text NOT NULL,
    "verificationStatus" text NOT NULL DEFAULT 'sourceProvided'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "learning_resource_auth_user_idx" ON "learning_resource" USING btree ("authUserId");
CREATE INDEX "learning_resource_domain_idx" ON "learning_resource" USING btree ("technologyDomain");
CREATE INDEX "learning_resource_verification_idx" ON "learning_resource" USING btree ("verificationStatus");
CREATE UNIQUE INDEX "learning_resource_user_url_unique_idx" ON "learning_resource" USING btree ("authUserId", "normalizedResourceUrl");

--
-- Class LearningRoadmap as table learning_roadmap
--
CREATE TABLE "learning_roadmap" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "relatedLearningGoalId" bigint,
    "status" text NOT NULL DEFAULT 'draft'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "learning_roadmap_auth_user_idx" ON "learning_roadmap" USING btree ("authUserId");
CREATE INDEX "learning_roadmap_goal_idx" ON "learning_roadmap" USING btree ("relatedLearningGoalId");
CREATE INDEX "learning_roadmap_status_idx" ON "learning_roadmap" USING btree ("status");

--
-- Class LearningRoadmapStep as table learning_roadmap_step
--
CREATE TABLE "learning_roadmap_step" (
    "id" bigserial PRIMARY KEY,
    "roadmapId" bigint NOT NULL,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "learningObjective" text NOT NULL,
    "rationale" text,
    "stepOrder" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "relatedSkillName" text,
    "estimatedDuration" text,
    "completionEvidence" text,
    "completedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "roadmap_step_roadmap_idx" ON "learning_roadmap_step" USING btree ("roadmapId");
CREATE INDEX "roadmap_step_auth_user_idx" ON "learning_roadmap_step" USING btree ("authUserId");
CREATE INDEX "roadmap_step_status_idx" ON "learning_roadmap_step" USING btree ("status");
CREATE INDEX "roadmap_step_order_idx" ON "learning_roadmap_step" USING btree ("roadmapId", "stepOrder");

--
-- Class NotificationDeliveryAttempt as table notification_delivery_attempt
--
CREATE TABLE "notification_delivery_attempt" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "notificationId" bigint NOT NULL,
    "channel" text NOT NULL,
    "attemptNumber" bigint NOT NULL,
    "status" text NOT NULL,
    "errorSummary" text,
    "attemptedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "notification_delivery_attempt_auth_user_idx" ON "notification_delivery_attempt" USING btree ("authUserId");
CREATE INDEX "notification_delivery_attempt_notif_idx" ON "notification_delivery_attempt" USING btree ("notificationId");
CREATE INDEX "notification_delivery_attempt_time_idx" ON "notification_delivery_attempt" USING btree ("notificationId", "attemptedAt");

--
-- Class NotificationDigest as table notification_digest
--
CREATE TABLE "notification_digest" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "cadence" text NOT NULL,
    "windowKey" text NOT NULL,
    "title" text NOT NULL,
    "summary" text NOT NULL,
    "includedNotificationIds" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "notification_digest_auth_user_idx" ON "notification_digest" USING btree ("authUserId");
CREATE UNIQUE INDEX "notification_digest_window_unique_idx" ON "notification_digest" USING btree ("authUserId", "cadence", "windowKey");

--
-- Class NotificationItem as table notification_item
--
CREATE TABLE "notification_item" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "category" text NOT NULL,
    "priority" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "reason" text NOT NULL,
    "deepLinkTarget" text NOT NULL,
    "relatedEntityType" text,
    "relatedEntityId" bigint,
    "isRead" boolean NOT NULL DEFAULT false,
    "readAt" timestamp without time zone,
    "dedupKey" text NOT NULL,
    "deliveryStatus" text NOT NULL DEFAULT 'pending'::text,
    "retryCount" bigint NOT NULL DEFAULT 0,
    "nextRetryAt" timestamp without time zone,
    "lastError" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "notification_item_auth_user_idx" ON "notification_item" USING btree ("authUserId");
CREATE INDEX "notification_item_category_idx" ON "notification_item" USING btree ("category");
CREATE INDEX "notification_item_priority_idx" ON "notification_item" USING btree ("priority");
CREATE INDEX "notification_item_delivery_idx" ON "notification_item" USING btree ("deliveryStatus", "nextRetryAt");
CREATE INDEX "notification_item_read_idx" ON "notification_item" USING btree ("authUserId", "isRead");
CREATE UNIQUE INDEX "notification_item_user_dedup_unique_idx" ON "notification_item" USING btree ("authUserId", "dedupKey");
CREATE INDEX "notification_item_user_created_idx" ON "notification_item" USING btree ("authUserId", "createdAt");

--
-- Class NotificationScheduleSettings as table notification_schedule_settings
--
CREATE TABLE "notification_schedule_settings" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "timezoneOffsetMinutes" bigint NOT NULL DEFAULT 0,
    "timezoneName" text,
    "quietHoursEnabled" boolean NOT NULL DEFAULT false,
    "quietHoursStartHour" bigint NOT NULL DEFAULT 22,
    "quietHoursEndHour" bigint NOT NULL DEFAULT 7,
    "digestCadence" text NOT NULL DEFAULT 'daily'::text,
    "dailyDigestHourLocal" bigint NOT NULL DEFAULT 8,
    "weeklyDigestWeekday" bigint NOT NULL DEFAULT 1,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "notification_schedule_auth_user_unique_idx" ON "notification_schedule_settings" USING btree ("authUserId");

--
-- Class OpportunityItem as table opportunity_item
--
CREATE TABLE "opportunity_item" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "organization" text NOT NULL,
    "description" text NOT NULL,
    "opportunityKind" text NOT NULL,
    "technologyDomain" text NOT NULL,
    "sourceName" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "normalizedSourceUrl" text NOT NULL,
    "applicationDeadline" timestamp without time zone,
    "eventStartDate" timestamp without time zone,
    "eventEndDate" timestamp without time zone,
    "eligibilityCriteria" json NOT NULL,
    "requiredSkills" json NOT NULL,
    "locationMode" text,
    "status" text NOT NULL DEFAULT 'saved'::text,
    "verificationStatus" text NOT NULL DEFAULT 'sourceProvided'::text,
    "applicationNotes" text,
    "relatedLearningGoalId" bigint,
    "relatedProjectWorkspaceId" bigint,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "opportunity_auth_user_idx" ON "opportunity_item" USING btree ("authUserId");
CREATE INDEX "opportunity_kind_idx" ON "opportunity_item" USING btree ("opportunityKind");
CREATE INDEX "opportunity_domain_idx" ON "opportunity_item" USING btree ("technologyDomain");
CREATE INDEX "opportunity_status_idx" ON "opportunity_item" USING btree ("status");
CREATE INDEX "opportunity_deadline_idx" ON "opportunity_item" USING btree ("applicationDeadline");
CREATE INDEX "opportunity_goal_idx" ON "opportunity_item" USING btree ("relatedLearningGoalId");
CREATE INDEX "opportunity_workspace_idx" ON "opportunity_item" USING btree ("relatedProjectWorkspaceId");
CREATE UNIQUE INDEX "opportunity_user_source_unique_idx" ON "opportunity_item" USING btree ("authUserId", "normalizedSourceUrl");
CREATE INDEX "opportunity_user_status_deadline_idx" ON "opportunity_item" USING btree ("authUserId", "status", "applicationDeadline");

--
-- Class ProjectAnalysis as table project_analysis
--
CREATE TABLE "project_analysis" (
    "id" bigserial PRIMARY KEY,
    "workspaceId" bigint NOT NULL,
    "authUserId" text NOT NULL,
    "analysisType" text NOT NULL,
    "findings" text NOT NULL,
    "assumptions" text NOT NULL,
    "limitations" text NOT NULL,
    "evidenceReferences" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "project_analysis_workspace_idx" ON "project_analysis" USING btree ("workspaceId");
CREATE INDEX "project_analysis_auth_user_idx" ON "project_analysis" USING btree ("authUserId");
CREATE INDEX "project_analysis_type_idx" ON "project_analysis" USING btree ("analysisType");

--
-- Class ProjectPlan as table project_plan
--
CREATE TABLE "project_plan" (
    "id" bigserial PRIMARY KEY,
    "workspaceId" bigint NOT NULL,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "architectureDescription" text NOT NULL,
    "suggestedTechnologyStack" json NOT NULL,
    "mvpScope" text NOT NULL,
    "dependencies" json NOT NULL,
    "risks" json NOT NULL,
    "validationQuestions" json NOT NULL,
    "status" text NOT NULL DEFAULT 'draft'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "project_plan_workspace_idx" ON "project_plan" USING btree ("workspaceId");
CREATE INDEX "project_plan_auth_user_idx" ON "project_plan" USING btree ("authUserId");
CREATE INDEX "project_plan_status_idx" ON "project_plan" USING btree ("status");

--
-- Class ProjectWorkspace as table project_workspace
--
CREATE TABLE "project_workspace" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "problemStatement" text NOT NULL,
    "targetUsers" text NOT NULL,
    "currentAlternatives" text NOT NULL,
    "proposedApproach" text NOT NULL,
    "projectStage" text NOT NULL DEFAULT 'exploration'::text,
    "relatedIdeaId" bigint,
    "relatedLearningGoalId" bigint,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "project_workspace_auth_user_idx" ON "project_workspace" USING btree ("authUserId");
CREATE INDEX "project_workspace_stage_idx" ON "project_workspace" USING btree ("projectStage");
CREATE INDEX "project_workspace_goal_idx" ON "project_workspace" USING btree ("relatedLearningGoalId");
CREATE INDEX "project_workspace_idea_idx" ON "project_workspace" USING btree ("relatedIdeaId");

--
-- Class PushDeviceToken as table push_device_token
--
CREATE TABLE "push_device_token" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "platform" text NOT NULL,
    "token" text NOT NULL,
    "appVersion" text,
    "isActive" boolean NOT NULL DEFAULT true,
    "lastSeenAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "push_device_token_unique_idx" ON "push_device_token" USING btree ("token");
CREATE INDEX "push_device_token_owner_active_idx" ON "push_device_token" USING btree ("authUserId", "isActive");

--
-- Class RoadmapStepHistory as table roadmap_step_history
--
CREATE TABLE "roadmap_step_history" (
    "id" bigserial PRIMARY KEY,
    "roadmapId" bigint NOT NULL,
    "stepId" bigint NOT NULL,
    "authUserId" text NOT NULL,
    "previousStatus" text,
    "newStatus" text NOT NULL,
    "note" text,
    "evidenceSnapshot" text,
    "changedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "roadmap_step_history_roadmap_idx" ON "roadmap_step_history" USING btree ("roadmapId");
CREATE INDEX "roadmap_step_history_step_idx" ON "roadmap_step_history" USING btree ("stepId");
CREATE INDEX "roadmap_step_history_auth_user_idx" ON "roadmap_step_history" USING btree ("authUserId");

--
-- Class RoadmapStepResource as table roadmap_step_resource
--
CREATE TABLE "roadmap_step_resource" (
    "id" bigserial PRIMARY KEY,
    "roadmapId" bigint NOT NULL,
    "stepId" bigint NOT NULL,
    "resourceId" bigint NOT NULL,
    "authUserId" text NOT NULL,
    "attachedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "roadmap_step_resource_roadmap_idx" ON "roadmap_step_resource" USING btree ("roadmapId");
CREATE INDEX "roadmap_step_resource_auth_user_idx" ON "roadmap_step_resource" USING btree ("authUserId");
CREATE UNIQUE INDEX "roadmap_step_resource_unique_idx" ON "roadmap_step_resource" USING btree ("stepId", "resourceId");

--
-- Class SkillHistoryEntry as table skill_history_entry
--
CREATE TABLE "skill_history_entry" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "skillId" bigint,
    "skillNameSnapshot" text NOT NULL,
    "previousProficiencyDescription" text,
    "newProficiencyDescription" text NOT NULL,
    "previousVerificationStatus" text,
    "newVerificationStatus" text NOT NULL,
    "changeNote" text,
    "recordedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "skill_history_auth_user_idx" ON "skill_history_entry" USING btree ("authUserId");
CREATE INDEX "skill_history_skill_idx" ON "skill_history_entry" USING btree ("skillId");
CREATE INDEX "skill_history_skill_recorded_idx" ON "skill_history_entry" USING btree ("skillId", "recordedAt");

--
-- Class TechnologyUpdate as table technology_update
--
CREATE TABLE "technology_update" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "title" text NOT NULL,
    "summary" text NOT NULL,
    "content" text NOT NULL,
    "sourceName" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "normalizedSourceUrl" text NOT NULL,
    "publishedAt" timestamp without time zone,
    "discoveredAt" timestamp without time zone NOT NULL,
    "technologyDomain" text NOT NULL,
    "tags" json NOT NULL,
    "relevanceDescription" text,
    "evidenceStatus" text NOT NULL DEFAULT 'sourceProvided'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "technology_update_auth_user_idx" ON "technology_update" USING btree ("authUserId");
CREATE INDEX "technology_update_domain_idx" ON "technology_update" USING btree ("technologyDomain");
CREATE INDEX "technology_update_evidence_idx" ON "technology_update" USING btree ("evidenceStatus");
CREATE INDEX "technology_update_discovered_idx" ON "technology_update" USING btree ("discoveredAt");
CREATE UNIQUE INDEX "technology_update_user_source_unique_idx" ON "technology_update" USING btree ("authUserId", "normalizedSourceUrl");
CREATE INDEX "technology_update_user_domain_discovered_idx" ON "technology_update" USING btree ("authUserId", "technologyDomain", "discoveredAt");

--
-- Class UserPreferences as table user_preferences
--
CREATE TABLE "user_preferences" (
    "id" bigserial PRIMARY KEY,
    "profileId" bigint NOT NULL,
    "authUserId" text NOT NULL,
    "technologyInterests" json NOT NULL,
    "goalFocusPreferences" json NOT NULL,
    "notificationsEnabled" boolean NOT NULL DEFAULT true,
    "importantUpdatesEnabled" boolean NOT NULL DEFAULT true,
    "ordinaryUpdatesEnabled" boolean NOT NULL DEFAULT true,
    "updateCadence" text NOT NULL DEFAULT 'balancedDigest'::text,
    "guidanceStyle" text NOT NULL DEFAULT 'conciseActionable'::text,
    "proactiveSuggestionsEnabled" boolean NOT NULL DEFAULT true,
    "challengeAssumptionsEnabled" boolean NOT NULL DEFAULT true,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_preferences_auth_user_idx" ON "user_preferences" USING btree ("authUserId");
CREATE UNIQUE INDEX "user_preferences_profile_idx" ON "user_preferences" USING btree ("profileId");

--
-- Class UserSkill as table user_skill
--
CREATE TABLE "user_skill" (
    "id" bigserial PRIMARY KEY,
    "profileId" bigint NOT NULL,
    "authUserId" text NOT NULL,
    "skillName" text NOT NULL,
    "technologyCategory" text NOT NULL,
    "proficiencyDescription" text NOT NULL,
    "verificationStatus" text NOT NULL DEFAULT 'selfReported'::text,
    "evidenceType" text NOT NULL DEFAULT 'none'::text,
    "evidenceReference" text,
    "evidenceDescription" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "user_skill_auth_user_idx" ON "user_skill" USING btree ("authUserId");
CREATE INDEX "user_skill_profile_idx" ON "user_skill" USING btree ("profileId");
CREATE INDEX "user_skill_category_idx" ON "user_skill" USING btree ("technologyCategory");
CREATE INDEX "user_skill_verification_idx" ON "user_skill" USING btree ("verificationStatus");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountOtpLoginRequest as table serverpod_auth_idp_email_account_otp_login_request
--
CREATE TABLE "serverpod_auth_idp_email_account_otp_login_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "completeChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_otp_login_request_email" ON "serverpod_auth_idp_email_account_otp_login_request" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "key" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "key", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "growth_evidence" table
--
ALTER TABLE ONLY "growth_evidence"
    ADD CONSTRAINT "growth_evidence_fk_0"
    FOREIGN KEY("relatedSkillId")
    REFERENCES "user_skill"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "growth_evidence"
    ADD CONSTRAINT "growth_evidence_fk_1"
    FOREIGN KEY("relatedLearningGoalId")
    REFERENCES "learning_goal"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "growth_evidence"
    ADD CONSTRAINT "growth_evidence_fk_2"
    FOREIGN KEY("relatedRoadmapStepId")
    REFERENCES "learning_roadmap_step"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "growth_evidence"
    ADD CONSTRAINT "growth_evidence_fk_3"
    FOREIGN KEY("relatedProjectWorkspaceId")
    REFERENCES "project_workspace"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "growth_evidence"
    ADD CONSTRAINT "growth_evidence_fk_4"
    FOREIGN KEY("relatedMilestoneId")
    REFERENCES "growth_milestone"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "growth_evidence_audit" table
--
ALTER TABLE ONLY "growth_evidence_audit"
    ADD CONSTRAINT "growth_evidence_audit_fk_0"
    FOREIGN KEY("evidenceId")
    REFERENCES "growth_evidence"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "growth_milestone" table
--
ALTER TABLE ONLY "growth_milestone"
    ADD CONSTRAINT "growth_milestone_fk_0"
    FOREIGN KEY("relatedLearningGoalId")
    REFERENCES "learning_goal"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "growth_milestone"
    ADD CONSTRAINT "growth_milestone_fk_1"
    FOREIGN KEY("relatedRoadmapStepId")
    REFERENCES "learning_roadmap_step"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "growth_milestone"
    ADD CONSTRAINT "growth_milestone_fk_2"
    FOREIGN KEY("relatedProjectWorkspaceId")
    REFERENCES "project_workspace"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "guidance_recommendation" table
--
ALTER TABLE ONLY "guidance_recommendation"
    ADD CONSTRAINT "guidance_recommendation_fk_0"
    FOREIGN KEY("relatedTechnologyUpdateId")
    REFERENCES "technology_update"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "guidance_recommendation"
    ADD CONSTRAINT "guidance_recommendation_fk_1"
    FOREIGN KEY("relatedLearningGoalId")
    REFERENCES "learning_goal"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "learning_roadmap" table
--
ALTER TABLE ONLY "learning_roadmap"
    ADD CONSTRAINT "learning_roadmap_fk_0"
    FOREIGN KEY("relatedLearningGoalId")
    REFERENCES "learning_goal"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "learning_roadmap_step" table
--
ALTER TABLE ONLY "learning_roadmap_step"
    ADD CONSTRAINT "learning_roadmap_step_fk_0"
    FOREIGN KEY("roadmapId")
    REFERENCES "learning_roadmap"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "notification_delivery_attempt" table
--
ALTER TABLE ONLY "notification_delivery_attempt"
    ADD CONSTRAINT "notification_delivery_attempt_fk_0"
    FOREIGN KEY("notificationId")
    REFERENCES "notification_item"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "opportunity_item" table
--
ALTER TABLE ONLY "opportunity_item"
    ADD CONSTRAINT "opportunity_item_fk_0"
    FOREIGN KEY("relatedLearningGoalId")
    REFERENCES "learning_goal"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "opportunity_item"
    ADD CONSTRAINT "opportunity_item_fk_1"
    FOREIGN KEY("relatedProjectWorkspaceId")
    REFERENCES "project_workspace"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "project_analysis" table
--
ALTER TABLE ONLY "project_analysis"
    ADD CONSTRAINT "project_analysis_fk_0"
    FOREIGN KEY("workspaceId")
    REFERENCES "project_workspace"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "project_plan" table
--
ALTER TABLE ONLY "project_plan"
    ADD CONSTRAINT "project_plan_fk_0"
    FOREIGN KEY("workspaceId")
    REFERENCES "project_workspace"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "project_workspace" table
--
ALTER TABLE ONLY "project_workspace"
    ADD CONSTRAINT "project_workspace_fk_0"
    FOREIGN KEY("relatedIdeaId")
    REFERENCES "idea"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "project_workspace"
    ADD CONSTRAINT "project_workspace_fk_1"
    FOREIGN KEY("relatedLearningGoalId")
    REFERENCES "learning_goal"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "roadmap_step_history" table
--
ALTER TABLE ONLY "roadmap_step_history"
    ADD CONSTRAINT "roadmap_step_history_fk_0"
    FOREIGN KEY("roadmapId")
    REFERENCES "learning_roadmap"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "roadmap_step_history"
    ADD CONSTRAINT "roadmap_step_history_fk_1"
    FOREIGN KEY("stepId")
    REFERENCES "learning_roadmap_step"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "roadmap_step_resource" table
--
ALTER TABLE ONLY "roadmap_step_resource"
    ADD CONSTRAINT "roadmap_step_resource_fk_0"
    FOREIGN KEY("roadmapId")
    REFERENCES "learning_roadmap"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "roadmap_step_resource"
    ADD CONSTRAINT "roadmap_step_resource_fk_1"
    FOREIGN KEY("stepId")
    REFERENCES "learning_roadmap_step"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "roadmap_step_resource"
    ADD CONSTRAINT "roadmap_step_resource_fk_2"
    FOREIGN KEY("resourceId")
    REFERENCES "learning_resource"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "skill_history_entry" table
--
ALTER TABLE ONLY "skill_history_entry"
    ADD CONSTRAINT "skill_history_entry_fk_0"
    FOREIGN KEY("skillId")
    REFERENCES "user_skill"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "user_preferences" table
--
ALTER TABLE ONLY "user_preferences"
    ADD CONSTRAINT "user_preferences_fk_0"
    FOREIGN KEY("profileId")
    REFERENCES "learner_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "user_skill" table
--
ALTER TABLE ONLY "user_skill"
    ADD CONSTRAINT "user_skill_fk_0"
    FOREIGN KEY("profileId")
    REFERENCES "learner_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_otp_login_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_1"
    FOREIGN KEY("completeChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261225094243722-phase21-push-device-token', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225094243722-phase21-push-device-token', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
