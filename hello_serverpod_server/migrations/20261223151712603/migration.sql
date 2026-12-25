BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "learning_goal" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "targetDate" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'active'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "learning_goal_status_idx" ON "learning_goal" USING btree ("status");
CREATE INDEX "learning_goal_category_idx" ON "learning_goal" USING btree ("category");


--
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261223151712603', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261223151712603', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
