BEGIN;

--
-- ACTION CREATE TABLE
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
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "background_job_run_unique_idx" ON "background_job_run" USING btree ("jobName", "runKey");
CREATE INDEX "background_job_run_started_idx" ON "background_job_run" USING btree ("startedAt");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "notification_delivery_attempt"
    ADD CONSTRAINT "notification_delivery_attempt_fk_0"
    FOREIGN KEY("notificationId")
    REFERENCES "notification_item"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261224064548982', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224064548982', "timestamp" = now();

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
