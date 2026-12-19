BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "asset" (
    "id" bigserial PRIMARY KEY,
    "crewId" bigint NOT NULL,
    "kind" text NOT NULL,
    "label" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "assignment" (
    "id" bigserial PRIMARY KEY,
    "incidentId" bigint NOT NULL,
    "crewId" bigint NOT NULL,
    "facilityId" bigint NOT NULL,
    "status" text NOT NULL,
    "routeNote" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "camera_candidate" (
    "id" bigserial PRIMARY KEY,
    "sourceName" text NOT NULL,
    "area" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "observedAt" timestamp without time zone NOT NULL,
    "status" text NOT NULL,
    "simulated" boolean NOT NULL,
    "incidentId" bigint
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "case_event" (
    "id" bigserial PRIMARY KEY,
    "incidentId" bigint NOT NULL,
    "actorId" text NOT NULL,
    "fromStatus" text NOT NULL,
    "toStatus" text NOT NULL,
    "reason" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "crew" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "area" text NOT NULL,
    "skills" text NOT NULL,
    "tools" text NOT NULL,
    "capacityKg" double precision NOT NULL,
    "available" boolean NOT NULL,
    "leadAuthId" text
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "dust_notification" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "incidentId" bigint NOT NULL,
    "message" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "isRead" boolean NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "facility" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "area" text NOT NULL,
    "acceptedStreams" text NOT NULL,
    "available" boolean NOT NULL,
    "demo" boolean NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "handoff" (
    "id" bigserial PRIMARY KEY,
    "incidentId" bigint NOT NULL,
    "facilityId" bigint NOT NULL,
    "category" text NOT NULL,
    "receivedKg" double precision NOT NULL,
    "receiptReference" text NOT NULL,
    "receiptPhotoPath" text,
    "receivedAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "incident" (
    "id" bigserial PRIMARY KEY,
    "ownerId" text NOT NULL,
    "source" text NOT NULL,
    "description" text NOT NULL,
    "area" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "photoPath" text,
    "status" text NOT NULL,
    "category" text NOT NULL,
    "sizeBand" text NOT NULL,
    "confidence" double precision,
    "modelVersion" text,
    "flags" text NOT NULL,
    "priority" bigint NOT NULL,
    "priorityReason" text NOT NULL,
    "duplicateOfId" bigint,
    "crewId" bigint,
    "facilityId" bigint,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "material_lot" (
    "id" bigserial PRIMARY KEY,
    "incidentId" bigint NOT NULL,
    "category" text NOT NULL,
    "items" text NOT NULL,
    "measuredKg" double precision NOT NULL,
    "dustControl" text NOT NULL,
    "afterPhotoPath" text,
    "recordedAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "role_profile" (
    "id" bigserial PRIMARY KEY,
    "authId" text NOT NULL,
    "role" text NOT NULL,
    "displayName" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "role_profile_auth_idx" ON "role_profile" USING btree ("authId");


--
-- MIGRATION VERSION FOR testing
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('testing', '20261219224502868-dustloop-core', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219224502868-dustloop-core', "timestamp" = now();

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
