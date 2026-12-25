BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "growth_evidence_audit"
    ADD CONSTRAINT "growth_evidence_audit_fk_0"
    FOREIGN KEY("evidenceId")
    REFERENCES "growth_evidence"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "skill_history_entry"
    ADD CONSTRAINT "skill_history_entry_fk_0"
    FOREIGN KEY("skillId")
    REFERENCES "user_skill"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261224063428204', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224063428204', "timestamp" = now();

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
