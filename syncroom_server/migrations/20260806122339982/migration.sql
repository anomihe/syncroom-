BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_notifications" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userId" uuid NOT NULL,
    "type" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "data" json,
    "isRead" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "app_notifications_user_id" ON "app_notifications" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user_profiles" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "username" text NOT NULL,
    "displayName" text NOT NULL,
    "avatarUrl" text,
    "authProvider" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastSeenAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "settings" json NOT NULL,
    "tier" text NOT NULL,
    "isDJVerified" boolean NOT NULL,
    "fcmToken" text,
    "isOnline" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "app_user_profiles_auth_user_id" ON "app_user_profiles" USING btree ("authUserId");
CREATE UNIQUE INDEX "app_user_profiles_username" ON "app_user_profiles" USING btree ("username");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "chat_messages" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "roomId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    "content" text NOT NULL,
    "type" text NOT NULL,
    "sentAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "isDeleted" boolean NOT NULL
);

-- Indexes
CREATE INDEX "chat_messages_room_id" ON "chat_messages" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "contacts" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userId" uuid NOT NULL,
    "contactUserId" uuid NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "acceptedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "contacts_user_contact_unique" ON "contacts" USING btree ("userId", "contactUserId");
CREATE INDEX "contacts_contact_user_id" ON "contacts" USING btree ("contactUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "dj_sets" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "hostId" uuid NOT NULL,
    "roomId" uuid NOT NULL,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endedAt" timestamp without time zone,
    "trackIds" json NOT NULL,
    "analytics" json NOT NULL
);

-- Indexes
CREATE INDEX "dj_sets_room_id" ON "dj_sets" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "playlist_items" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "playlistId" uuid NOT NULL,
    "trackId" uuid NOT NULL,
    "position" bigint NOT NULL,
    "addedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "playlist_items_playlist_id" ON "playlist_items" USING btree ("playlistId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "playlists" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userId" uuid NOT NULL,
    "name" text NOT NULL,
    "description" text,
    "coverImageUrl" text,
    "isPublic" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "playlists_user_id" ON "playlists" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "queue_items" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "roomId" uuid NOT NULL,
    "trackId" uuid NOT NULL,
    "position" bigint NOT NULL,
    "addedByUserId" uuid NOT NULL,
    "addedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "played" boolean NOT NULL
);

-- Indexes
CREATE INDEX "queue_items_room_id" ON "queue_items" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room_members" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "roomId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    "role" text NOT NULL,
    "isMuted" boolean NOT NULL,
    "isDeafened" boolean NOT NULL,
    "hasRaisedHand" boolean NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "leftAt" timestamp without time zone,
    "hasPaidEntry" boolean NOT NULL,
    "overridePermissions" json,
    "presenceStatus" text NOT NULL,
    "disconnectedAt" timestamp without time zone,
    "lastKnownPositionMs" double precision
);

-- Indexes
CREATE UNIQUE INDEX "room_members_room_user_unique" ON "room_members" USING btree ("roomId", "userId");
CREATE INDEX "room_members_room_id" ON "room_members" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room_payments" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "roomId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    "amountKobo" bigint NOT NULL,
    "currency" text NOT NULL,
    "provider" text NOT NULL,
    "providerReference" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "room_payments_room_id" ON "room_payments" USING btree ("roomId");
CREATE UNIQUE INDEX "room_payments_provider_reference" ON "room_payments" USING btree ("providerReference");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room_sessions" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "roomId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    "lastTrackId" uuid,
    "lastPositionMs" double precision,
    "lastActiveAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "room_sessions_user_id" ON "room_sessions" USING btree ("userId");
CREATE UNIQUE INDEX "room_sessions_room_user_unique" ON "room_sessions" USING btree ("roomId", "userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rooms" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "name" text NOT NULL,
    "description" text,
    "coverImageUrl" text,
    "hostId" uuid NOT NULL,
    "status" text NOT NULL,
    "type" text NOT NULL,
    "maxListeners" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endedAt" timestamp without time zone,
    "scheduledAt" timestamp without time zone,
    "defaultPermissions" json NOT NULL,
    "lastPlayedTrackId" uuid,
    "lastPlayedPositionMs" double precision,
    "isPaidRoom" boolean NOT NULL,
    "priceTier" text,
    "entryPriceKobo" bigint,
    "paystackPlanCode" text,
    "inviteCode" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "rooms_invite_code" ON "rooms" USING btree ("inviteCode");
CREATE INDEX "rooms_host_id" ON "rooms" USING btree ("hostId");
CREATE INDEX "rooms_status" ON "rooms" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "scheduled_rooms" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "hostId" uuid NOT NULL,
    "title" text NOT NULL,
    "description" text,
    "coverImageUrl" text,
    "scheduledAt" timestamp without time zone NOT NULL,
    "preloadedPlaylistId" uuid,
    "isPaid" boolean NOT NULL,
    "priceTier" text,
    "rsvpCount" bigint NOT NULL,
    "rsvpUserIds" json NOT NULL
);

-- Indexes
CREATE INDEX "scheduled_rooms_host_id" ON "scheduled_rooms" USING btree ("hostId");
CREATE INDEX "scheduled_rooms_scheduled_at" ON "scheduled_rooms" USING btree ("scheduledAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tracks" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "source" text NOT NULL,
    "sourceId" text NOT NULL,
    "title" text NOT NULL,
    "artist" text,
    "albumArt" text,
    "durationMs" bigint NOT NULL,
    "streamUrl" text,
    "addedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "addedByUserId" uuid NOT NULL,
    "bpm" double precision
);

-- Indexes
CREATE INDEX "tracks_source_source_id" ON "tracks" USING btree ("source", "sourceId");


--
-- MIGRATION VERSION FOR syncroom
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('syncroom', '20260806122339982', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260806122339982', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260129180959368', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129180959368', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260213194423028', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260213194423028', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260129181112269', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181112269', "timestamp" = now();


COMMIT;
