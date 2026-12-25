BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "learning_roadmap"
    ADD CONSTRAINT "learning_roadmap_fk_0"
    FOREIGN KEY("relatedLearningGoalId")
    REFERENCES "learning_goal"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "learning_roadmap_step"
    ADD CONSTRAINT "learning_roadmap_step_fk_0"
    FOREIGN KEY("roadmapId")
    REFERENCES "learning_roadmap"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261224061153379', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224061153379', "timestamp" = now();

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
