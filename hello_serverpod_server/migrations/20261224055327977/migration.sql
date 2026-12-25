BEGIN;

--
-- ACTION CREATE TABLE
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


--
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261224055327977', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224055327977', "timestamp" = now();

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
