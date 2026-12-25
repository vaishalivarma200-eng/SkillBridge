BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION ALTER TABLE
--
ALTER TABLE "background_job_run" ADD COLUMN "durationMs" bigint;
--
-- ACTION CREATE TABLE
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
-- ACTION ALTER TABLE
--
CREATE INDEX "notification_item_user_created_idx" ON "notification_item" USING btree ("authUserId", "createdAt");
--
-- ACTION ALTER TABLE
--
CREATE INDEX "opportunity_user_status_deadline_idx" ON "opportunity_item" USING btree ("authUserId", "status", "applicationDeadline");
--
-- ACTION ALTER TABLE
--
CREATE INDEX "technology_update_user_domain_discovered_idx" ON "technology_update" USING btree ("authUserId", "technologyDomain", "discoveredAt");

--
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261224150328229-phase18-pro-scaling', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224150328229-phase18-pro-scaling', "timestamp" = now();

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
