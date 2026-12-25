BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261224060340204', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224060340204', "timestamp" = now();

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
