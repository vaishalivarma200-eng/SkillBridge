BEGIN;

--
-- ACTION CREATE TABLE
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
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261224121423061-phase16-dashboard-insight', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224121423061-phase16-dashboard-insight', "timestamp" = now();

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
