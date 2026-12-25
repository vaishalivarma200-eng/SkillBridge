BEGIN;

--
-- ACTION CREATE TABLE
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
