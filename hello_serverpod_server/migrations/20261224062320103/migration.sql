BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "project_analysis"
    ADD CONSTRAINT "project_analysis_fk_0"
    FOREIGN KEY("workspaceId")
    REFERENCES "project_workspace"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "project_plan"
    ADD CONSTRAINT "project_plan_fk_0"
    FOREIGN KEY("workspaceId")
    REFERENCES "project_workspace"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261224062320103', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224062320103', "timestamp" = now();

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
