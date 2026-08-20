# SyncRoom — Master AI Implementation Prompt
> Use this prompt with Claude Code, Cursor, or any AI coding assistant to generate, extend,
> or debug any part of the SyncRoom codebase. Feed the entire document as context, then
> append your specific request at the bottom.

---

## 1. Product Overview

**App Name:** SyncRoom (working title)

**One-line description:**
A call-like synchronized listening room where friends listen to music, podcasts, and audio
together in real time — with live voice, scrolling chat, emoji reactions, and a
host-controlled permission system. Think YouTube Music + WhatsApp + Clubhouse + Twitch in
one app. Available on iOS, Android, Web, and Desktop (macOS, Windows, Linux).

**Core experience:**
A user opens the app, creates a room (like starting a WhatsApp call), shares a link or
invites contacts, picks a song or podcast, hits play — and everyone hears it in perfect
sync. While listening they can talk (voice, mute/unmute), send messages in a live scrolling
chat, and react with floating emojis. The host controls who can pause, skip, add to queue,
or speak.

**Desktop extends this** with a full DJ experience: dual-deck crossfader, parametric EQ,
audio effects, waveform visualizer (powered by a custom Rust DSP library), BPM detection,
set scheduling, and live audience analytics — making the desktop app the professional tool
for DJs and creators while mobile remains the listener experience.

**Launch policy:** Everything is FREE at launch. All subscription tiers exist in the data
model but are unlocked for all users. Payment infrastructure is provisioned but not
activated. Monetization switches on in a future release via a single feature flag.

---

## 2. Platform Strategy

| Platform | Purpose | Priority |
|---|---|---|
| **Android** | Primary listener experience | v1 |
| **iOS** | Primary listener experience | v1 |
| **Web (Flutter Web)** | Browser join — no install required | v1 |
| **macOS (Flutter Desktop)** | Full DJ/host experience | v2 |
| **Windows (Flutter Desktop)** | Full DJ/host experience | v2 |
| **Linux (Flutter Desktop)** | Full DJ/host experience | v3 |

### Platform Feature Matrix

| Feature | Mobile | Web | Desktop |
|---|---|---|---|
| Join / listen | ✅ | ✅ | ✅ |
| Create room | ✅ | ✅ | ✅ |
| Host controls | ✅ | ✅ | ✅ |
| Voice chat | ✅ | ✅ | ✅ |
| Live chat + reactions | ✅ | ✅ | ✅ |
| Playlist management | ✅ | ✅ | ✅ |
| Background audio | ✅ | ❌ | ✅ |
| DJ dual-deck mixer | ❌ | ❌ | ✅ |
| Waveform visualizer | ❌ | ❌ | ✅ |
| EQ + audio effects | ❌ | ❌ | ✅ |
| BPM detection | ❌ | ❌ | ✅ |
| Live analytics panel | ❌ | limited | ✅ |
| Set scheduling | ❌ | ✅ | ✅ |
| Multi-window | ❌ | ❌ | ✅ |
| Push notifications | ✅ | ✅ (web push) | ✅ |
| Deep link room join | ✅ | ✅ | ✅ |

---

## 3. Design Language & Theming

AI tools generating UI must follow these constraints to produce consistent, attractive output.

**Personality:** Dark, immersive, music-first. Feels like a listening space, not a social
feed. Inspired by Spotify's dark UI, Discord's layout density, and Twitch's live energy.

**Color Palette:**
```dart
// Primary brand
const Color kBrand       = Color(0xFF6C63FF); // electric purple
const Color kBrandLight  = Color(0xFF9D97FF);
const Color kBrandDark   = Color(0xFF3D35CC);

// Backgrounds (dark mode first, only dark mode in v1)
const Color kBg          = Color(0xFF0D0D0D); // near-black
const Color kSurface     = Color(0xFF1A1A1A); // card/panel background
const Color kSurfaceHigh = Color(0xFF242424); // elevated surface
const Color kBorder      = Color(0xFF2E2E2E); // subtle dividers

// Text
const Color kTextPrimary   = Color(0xFFFFFFFF);
const Color kTextSecondary = Color(0xFFAAAAAA);
const Color kTextMuted     = Color(0xFF666666);

// Accents
const Color kSuccess = Color(0xFF1DB954); // green (speaking indicator, online)
const Color kWarning = Color(0xFFFFA500);
const Color kError   = Color(0xFFFF4444);
const Color kLive    = Color(0xFFFF4444); // red live badge

// Speaking glow (avatar border when user is talking)
const Color kSpeakingGlow = Color(0xFF1DB954);
```

**Typography:**
```dart
// Font: Inter (Google Fonts) for all platforms
// Fallback: system-ui

const kFontFamily = 'Inter';

// Scale
// Display:  28sp bold   — room name, big headers
// Title:    20sp semibold — section titles, song title
// Body:     15sp regular  — chat messages, descriptions
// Caption:  12sp regular  — timestamps, muted labels
// Label:    13sp medium   — buttons, tags, badges
```

**Spacing system:** 4px base unit. All padding/margins are multiples of 4.

**Border radius:**
- Cards / panels: 16px
- Buttons: 12px
- Avatars: 50% (circular)
- Chips/tags: 20px (pill)
- Input fields: 10px

**Elevation:** No hard shadows. Use background color steps (kSurface → kSurfaceHigh) for
depth. Subtle blur backdrop on overlays.

**Animations:**
- Emoji reactions: float upward with random x-drift, fade out over 2.5s
- Avatar speaking glow: pulsing green border, 1.5s period
- Room join: slide up from bottom
- Track change: crossfade album art
- Listener count change: number ticks up/down

**Icons:** Use `lucide_icons` package for consistency. Supplement with custom SVG assets
for brand-specific icons (DJ decks, waveform, SyncRoom logo).

---

## 4. Tech Stack

### Flutter / Dart Packages
```yaml
dependencies:
  # Core
  flutter_riverpod: ^2.x
  go_router: ^13.x
  
  # Audio
  just_audio: ^0.9.x
  just_audio_background: ^0.0.x   # background playback on mobile
  audio_session: ^0.1.x           # audio focus (phone calls, etc.)
  youtube_explode_dart: ^2.x
  podcast_search: ^0.x
  
  # Voice
  livekit_client: ^2.x              # replaces Agora — open source, self-hosted
  
  # Real-time
  web_socket_channel: ^2.x        # Serverpod WS client
  
  # UI
  google_fonts: ^6.x
  lucide_icons: ^0.x
  cached_network_image: ^3.x
  shimmer: ^3.x                   # loading skeletons
  
  # Navigation / Deep linking
  app_links: ^6.x                 # deep link handling all platforms
  
  # Notifications
  firebase_messaging: ^14.x       # push notifications mobile
  flutter_local_notifications: ^17.x
  
  # Payments (provisioned, inactive at launch)
  webview_flutter: ^4.x           # Paystack/Stripe web checkout
  
  # Storage
  shared_preferences: ^2.x        # local settings
  flutter_secure_storage: ^9.x    # JWT token storage
  
  # Utilities
  freezed_annotation: ^2.x
  json_annotation: ^4.x
  dio: ^5.x                       # HTTP client
  intl: ^0.x
  uuid: ^4.x
  
  # Rust FFI (desktop only — DSP engine)
  flutter_rust_bridge: ^2.x

dev_dependencies:
  build_runner: ^2.x
  freezed: ^2.x
  json_serializable: ^6.x
  flutter_rust_bridge_codegen: ^2.x
```

### Backend (Serverpod + Dart)
- Serverpod latest stable
- PostgreSQL 15+
- Redis 7+
- Firebase Admin SDK (push notification delivery)

### Rust DSP Library (`syncroom_dsp`)
Custom native library compiled for macOS, Windows, Linux via `flutter_rust_bridge`.
Called only on desktop. Mobile uses simplified Dart equivalents.

| Module | Purpose | Why Rust |
|---|---|---|
| `fft_engine` | Real-time FFT for waveform rendering | Sub-millisecond, runs every audio frame |
| `bpm_detector` | Beat detection via onset analysis | Signal processing, needs native speed |
| `eq_engine` | Parametric EQ filter (biquad) | Per-sample DSP, Dart is too slow |
| `effects_chain` | Reverb, echo, filter | Convolution reverb is compute-heavy |
| `clock_sync` | High-precision time offset math | Microsecond accuracy, avoid Dart GC jitter |

```
syncroom_dsp/          # Rust crate
├── Cargo.toml
├── src/
│   ├── lib.rs
│   ├── fft_engine.rs
│   ├── bpm_detector.rs
│   ├── eq_engine.rs
│   ├── effects_chain.rs
│   └── clock_sync.rs
```

```rust
// Example: FFT engine exposed to Flutter via flutter_rust_bridge
#[flutter_rust_bridge::frb]
pub fn compute_waveform(samples: Vec<f32>, window_size: usize) -> Vec<f32> {
    // Run FFT on audio buffer, return magnitude spectrum for waveform display
    // Uses rustfft crate internally
}

#[flutter_rust_bridge::frb]
pub fn detect_bpm(samples: Vec<f32>, sample_rate: u32) -> f64 {
    // Onset detection + autocorrelation BPM estimation
}

#[flutter_rust_bridge::frb]
pub fn apply_eq(
    samples: Vec<f32>,
    bass_db: f32,
    mid_db: f32,
    treble_db: f32,
    sample_rate: u32,
) -> Vec<f32> {
    // Apply 3-band parametric EQ using biquad filters
}

#[flutter_rust_bridge::frb]
pub fn compensate_clock(
    event_position_ms: f64,
    event_server_time_ms: f64,
    offset_ms: f64,
) -> f64 {
    let now = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap()
        .as_millis() as f64;
    let server_now = now + offset_ms;
    let elapsed = server_now - event_server_time_ms;
    event_position_ms + elapsed
}
```

### Infrastructure
| Service | Tool | Notes |
|---|---|---|
| Compute | DigitalOcean Droplet | Already in use |
| Container | Docker + Docker Compose | Already in use |
| CI/CD | Codemagic | Already in use |
| File storage | DigitalOcean Spaces (S3) | User uploads, set recordings |
| Push notifications | Firebase Cloud Messaging | Mobile + Web |
| Monitoring | Serverpod Insights (built-in) | |

---

## 5. Architecture Overview

```
┌────────────────────────────────────────────────────────────────┐
│               Flutter App (Mobile / Web / Desktop)              │
│                                                                │
│  ┌──────────────┐  ┌──────────────┐  ┌─────────────────────┐  │
│  │  Riverpod    │  │  just_audio  │  │  Livekit Client     │  │
│  │  State Layer │  │  Playback    │  │  Voice (WebRTC)     │  │
│  └──────┬───────┘  └──────┬───────┘  └──────────┬──────────┘  │
│         │                 │                     │              │
│  ┌──────▼─────────────────▼─────────────────────▼──────────┐  │
│  │          Desktop Only: Rust DSP Bridge Layer              │  │
│  │  fft_engine | bpm_detector | eq_engine | effects_chain   │  │
│  │  clock_sync | (called via flutter_rust_bridge FFI)       │  │
│  └──────────────────────────────────────────────────────────┘  │
└──────────────────────┬─────────────────────────────────────────┘
                       │
          ┌────────────┴──────────────┐
          ▼                           ▼
   Serverpod WebSocket          Serverpod REST API
   (sync, chat, reactions,      (auth, rooms, users,
    presence, queue,             playlists, payments,
    permissions, DJ events,      schedules, contacts,
    analytics, notifications)    subscriptions)
          │                           │
          ▼                           ▼
   PostgreSQL + Redis       Self-hosted Livekit Server
          │                  (Docker on DigitalOcean droplet)
          ▼
   Firebase Admin SDK ──► FCM ──► Push Notifications
```

### Four Parallel Real-Time Systems
1. **Serverpod WebSocket** — all non-voice events (sync, chat, reactions, queue, permissions,
   presence, DJ events, analytics, network status)
2. **Livekit (self-hosted WebRTC)** — voice audio streams only (mute/unmute, speaker
   detection). Runs as a Docker container on your existing DigitalOcean droplet. Free.
3. **Rust DSP Engine** (desktop only) — local audio processing (EQ, effects, FFT, BPM) —
   results broadcast via WebSocket to sync guests
4. **Firebase FCM** — push notifications (room invites, scheduled room alerts, friend joins)

---

## 6. Database Models

### User
```dart
class User {
  String id;                      // UUID
  String username;                // unique, lowercase, no spaces
  String displayName;
  String? avatarUrl;
  String? email;
  String? phoneNumber;
  AuthProvider authProvider;      // email | google | apple
  DateTime createdAt;
  DateTime lastSeenAt;
  UserSettings settings;
  SubscriptionTier tier;          // free | pro | dj (all unlocked at launch)
  bool isDJVerified;
  String? fcmToken;               // push notification token
  bool isOnline;
}

class UserSettings {
  bool defaultMuted;              // join rooms muted by default
  String preferredAudioQuality;  // low | medium | high
  bool showInDiscovery;          // appear in public room discovery
  bool allowFriendRequests;
  bool notifyOnRoomInvite;
  bool notifyOnFriendOnline;
  bool notifyOnScheduledRoom;
}

enum SubscriptionTier { free, pro, dj }
enum AuthProvider { email, google, apple }
```

### Contact / Friend
```dart
class Contact {
  String id;
  String userId;                  // the user who has this contact
  String contactUserId;           // the contact
  ContactStatus status;           // pending | accepted | blocked
  DateTime createdAt;
  DateTime? acceptedAt;
}

enum ContactStatus { pending, accepted, blocked }
```

### Room
```dart
class Room {
  String id;                      // UUID, also the invite code
  String name;
  String? description;
  String? coverImageUrl;
  String hostId;
  RoomStatus status;              // active | ended | scheduled
  RoomType type;                  // private | public | paid
  int maxListeners;               // 0 = unlimited
  DateTime createdAt;
  DateTime? endedAt;
  DateTime? scheduledAt;
  RoomPermissions defaultPermissions;
  String? lastPlayedTrackId;
  double? lastPlayedPositionMs;
  // Paid room (provisioned, inactive at launch — gated by PAYMENTS_ENABLED flag)
  bool isPaidRoom;
  PriceTier? priceTier;
  int? entryPriceKobo;
  String? paystackPlanCode;
  String? inviteCode;             // short shareable code e.g. "SYNC-A7X2"
}

enum RoomStatus { active, ended, scheduled }
enum RoomType { private, public, paid }

enum PriceTier {
  tier1,   // ₦500  / ~$0.33
  tier2,   // ₦1000 / ~$0.67
  tier3,   // ₦2000 / ~$1.33
  tier4,   // ₦5000 / ~$3.33
  tier5,   // ₦10000 / ~$6.67
}

class RoomPermissions {
  bool guestsCanPause;
  bool guestsCanSkip;
  bool guestsCanAddToQueue;
  bool guestsCanSpeak;
  bool guestsCanChat;
  bool guestsCanReact;
  bool joinMuted;
  bool handRaiseEnabled;          // guests request to speak
}
```

### RoomMember
```dart
class RoomMember {
  String id;
  String roomId;
  String userId;
  MemberRole role;                // host | coHost | dj | guest | listener
  bool isMuted;
  bool isDeafened;
  bool hasRaisedHand;
  DateTime joinedAt;
  DateTime? leftAt;
  bool hasPaidEntry;              // paid rooms — false for all at launch
  Map<String, bool>? overridePermissions;
}

enum MemberRole { host, coHost, dj, guest, listener }
```

### Track
```dart
class Track {
  String id;
  TrackSource source;             // youtube | podcast | upload | spotify
  String sourceId;                // videoId, episode GUID, Spaces key, etc.
  String title;
  String? artist;
  String? albumArt;
  int durationMs;
  String? streamUrl;              // resolved at play time, never persisted
  DateTime addedAt;
  String addedByUserId;
  double? bpm;                    // detected by Rust BPM engine on desktop
}

enum TrackSource { youtube, podcast, upload, spotify }
```

### Queue
```dart
class QueueItem {
  String id;
  String roomId;
  String trackId;
  int position;
  String addedByUserId;
  DateTime addedAt;
  bool played;
}
```

### Playlist
```dart
class Playlist {
  String id;
  String userId;
  String name;
  String? description;
  String? coverImageUrl;
  bool isPublic;
  DateTime createdAt;
  DateTime updatedAt;
  List<PlaylistItem> items;
}

class PlaylistItem {
  String id;
  String playlistId;
  String trackId;
  int position;
  DateTime addedAt;
}
```

### ChatMessage
```dart
class ChatMessage {
  String id;
  String roomId;
  String userId;
  String content;
  ChatMessageType type;           // text | system | reaction
  DateTime sentAt;
  bool isDeleted;                 // soft delete (host can remove messages)
}

enum ChatMessageType { text, system, reaction }
```

### Notification
```dart
class AppNotification {
  String id;
  String userId;
  NotificationType type;
  String title;
  String body;
  Map<String, String>? data;      // deeplink payload
  bool isRead;
  DateTime createdAt;
}

enum NotificationType {
  roomInvite,
  friendRequest,
  friendAccepted,
  scheduledRoomReminder,
  friendJoinedRoom,
  hostTransferred,
}
```

### RoomSession (resume)
```dart
class RoomSession {
  String id;
  String roomId;
  String userId;
  String? lastTrackId;
  double? lastPositionMs;
  DateTime lastActiveAt;
}
```

### DJSet (desktop)
```dart
class DJSet {
  String id;
  String hostId;
  String roomId;
  DateTime startedAt;
  DateTime? endedAt;
  List<String> trackIds;
  DJSetAnalytics analytics;
}

class DJSetAnalytics {
  int peakListenerCount;
  int totalUniqueListeners;
  Map<String, int> reactionsCount;
  List<ListenerDropOffPoint> dropOffPoints;
}

class ListenerDropOffPoint {
  double positionMs;
  int listenerCount;
}
```

### Payment (provisioned, inactive at launch)
```dart
class RoomPayment {
  String id;
  String roomId;
  String userId;
  int amountKobo;
  String currency;               // NGN | USD
  PaymentProvider provider;      // paystack | stripe
  String providerReference;
  PaymentStatus status;          // pending | completed | refunded
  DateTime createdAt;
  DateTime? completedAt;
}

enum PaymentProvider { paystack, stripe }
enum PaymentStatus { pending, completed, refunded }
```

### ScheduledRoom
```dart
class ScheduledRoom {
  String id;
  String hostId;
  String title;
  String? description;
  String? coverImageUrl;
  DateTime scheduledAt;
  String? preloadedPlaylistId;
  bool isPaid;
  PriceTier? priceTier;
  int rsvpCount;
  List<String> rsvpUserIds;
}
```

---

## 7. Auth & Onboarding

### Auth Providers
- **Email + password** — standard
- **Google Sign-In** — all platforms
- **Apple Sign-In** — iOS + macOS (required by Apple)
- **Guest mode** — join a room via link without an account (listen only, no voice/chat)

### Onboarding Flow
```
Splash screen (2s, animated logo)
        │
        ▼
Welcome screen
  ├── Sign up
  ├── Log in
  └── Join as guest (via room link only)
        │
        ▼ (new user)
Pick display name + avatar
        │
        ▼
Choose interests (music genres / podcast categories)
— used to personalise home screen and discovery
        │
        ▼
Optional: allow contacts sync (find friends on SyncRoom)
        │
        ▼
Home screen
```

### JWT Auth
- Access token: 15 min expiry
- Refresh token: 30 days, stored in `flutter_secure_storage`
- Serverpod validates JWT on every REST request and WebSocket connection

---

## 8. WebSocket Event Protocol

All events use this envelope — server always injects `timestamp` before broadcasting:

```dart
class WsEvent {
  String type;                    // dot-namespaced event type
  String roomId;
  String fromUserId;
  DateTime timestamp;             // server UTC — used for clock sync
  Map<String, dynamic> payload;
}
```

### Playback Events
```dart
{ type: "playback.play",          payload: { trackId, positionMs, serverTimeMs } }
{ type: "playback.pause",         payload: { positionMs } }
{ type: "playback.seek",          payload: { positionMs } }
{ type: "playback.track_changed", payload: { track: Track, positionMs: 0 } }
{ type: "playback.next",          payload: { track: Track } }
{ type: "playback.ended",         payload: {} }   // queue exhausted
```

### DJ Events (desktop host → all clients via WebSocket)
```dart
// Crossfader (0.0 = deck A only, 1.0 = deck B only)
{ type: "dj.crossfade",     payload: { value: double } }

// EQ changed on a deck
{ type: "dj.eq",            payload: { deck: "A"|"B", bass: double, mid: double, treble: double } }

// Effect toggled
{ type: "dj.effect",        payload: { deck: "A"|"B", effect: "reverb"|"echo"|"filter", enabled: bool, intensity: double } }

// Second deck loaded (for crossfade preview)
{ type: "dj.deck_loaded",   payload: { deck: "A"|"B", track: Track } }

// BPM detected — informational, shown to host + guests optionally
{ type: "dj.bpm",           payload: { deck: "A"|"B", bpm: double } }
```

### Queue Events
```dart
{ type: "queue.add",        payload: { track: Track, position: int } }
{ type: "queue.remove",     payload: { queueItemId: String } }
{ type: "queue.reorder",    payload: { queueItemId, newPosition } }
{ type: "queue.sync",       payload: { items: List<QueueItem> } }  // on join
```

### Presence Events
```dart
{ type: "presence.join",          payload: { user: User, role: MemberRole } }
{ type: "presence.leave",         payload: { userId } }
{ type: "presence.sync",          payload: { members: List<RoomMember> } }  // on join
{ type: "presence.room_ended",    payload: {} }
{ type: "presence.host_changed",  payload: { newHostUserId } }
{ type: "presence.listener_count",payload: { count: int } }
```

### Chat Events
```dart
{ type: "chat.message",     payload: { messageId, content, sentAt } }
{ type: "chat.system",      payload: { content: "Chidi joined" } }
{ type: "chat.deleted",     payload: { messageId } }   // host deleted a message
```

### Reaction Events
```dart
// Floating emoji — animates upward over the room screen
{ type: "reaction.emoji",   payload: { emoji: String, fromDisplayName: String } }
```

### Permission Events
```dart
{ type: "permission.room_update",  payload: { permissions: RoomPermissions } }
{ type: "permission.user_update",  payload: { userId, overrides: Map } }
{ type: "permission.role_change",  payload: { userId, newRole: MemberRole } }
{ type: "permission.force_mute",   payload: { userId } }
```

### Voice UI Events (WebSocket only — for avatar state, not audio routing)
```dart
{ type: "voice.muted",          payload: { userId } }
{ type: "voice.unmuted",        payload: { userId } }
{ type: "voice.speaking",       payload: { userId, isSpeaking: bool } }
{ type: "voice.hand_raise",     payload: { userId } }
{ type: "voice.speak_approved", payload: { userId } }
{ type: "voice.speak_denied",   payload: { userId } }
```

### Analytics Events (desktop host)
```dart
{ type: "analytics.reaction",   payload: { emoji, positionMs } }      // client → server
{ type: "analytics.update",     payload: { listenerCount, reactionsPerMinute } }  // server → host
```

### Clock Sync
```dart
{ type: "clock.ping",       payload: { clientTimeMs: int } }
{ type: "clock.pong",       payload: { clientTimeMs: int, serverTimeMs: int } }
```

---

## 9. Clock Synchronization

### Dart Implementation (Mobile / Web)
```dart
class ClockSyncEngine {
  double _offsetMs = 0;

  Future<void> sync(WsChannel channel) async {
    final samples = <double>[];
    for (int i = 0; i < 5; i++) {
      final sendTime = DateTime.now().millisecondsSinceEpoch.toDouble();
      channel.send(WsEvent(type: 'clock.ping', payload: {'clientTimeMs': sendTime}));
      final pong = await channel.nextEvent('clock.pong');
      final receiveTime = DateTime.now().millisecondsSinceEpoch.toDouble();
      final rtt = receiveTime - sendTime;
      final serverTime = (pong.payload['serverTimeMs'] as num).toDouble();
      samples.add(serverTime - (sendTime + rtt / 2));
      await Future.delayed(const Duration(milliseconds: 200));
    }
    samples.sort();
    final trimmed = samples.sublist(1, samples.length - 1);
    _offsetMs = trimmed.reduce((a, b) => a + b) / trimmed.length;
  }

  double compensatedPositionMs(double eventPositionMs, double eventServerTimeMs) {
    final serverNow = DateTime.now().millisecondsSinceEpoch + _offsetMs;
    return eventPositionMs + (serverNow - eventServerTimeMs);
  }
}
```

### Rust Implementation (Desktop — higher precision, GC-free)
```rust
// Called via flutter_rust_bridge — see Section 4 Rust crate
pub fn compensate_clock(
    event_position_ms: f64,
    event_server_time_ms: f64,
    offset_ms: f64,
) -> f64 {
    let now = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap()
        .as_millis() as f64;
    event_position_ms + (now + offset_ms - event_server_time_ms)
}
```

Re-sync every 30 seconds and after any network interruption.

---

## 10. Audio Playback Layer

### Audio Resolvers (all go through abstraction — swappable per Migration 3)
```dart
abstract class AudioResolver {
  Future<String> resolveStreamUrl(Track track);
}

class YoutubeAudioResolver implements AudioResolver {
  Future<String> resolveStreamUrl(Track track) async {
    final yt = YoutubeExplode();
    final manifest = await yt.videos.streamsClient.getManifest(track.sourceId);
    final stream = manifest.audioOnly.withHighestBitrate();
    yt.close();
    return stream.url.toString();
    // NOTE: YouTube stream URLs expire (~6 hours). Never persist. Resolve fresh at play time.
  }
}

class PodcastAudioResolver implements AudioResolver {
  Future<String> resolveStreamUrl(Track track) async {
    // Podcast episode contentUrl is a permanent public MP3/AAC URL
    return track.streamUrl!; // stored permanently in DB
  }
}

class UploadAudioResolver implements AudioResolver {
  Future<String> resolveStreamUrl(Track track) async {
    // DigitalOcean Spaces permanent URL
    return 'https://${env.spacesBucket}.${env.spacesRegion}.digitaloceanspaces.com/${track.sourceId}';
  }
}

// v2 — when Spotify partnership is established
class SpotifyAudioResolver implements AudioResolver { ... }
```

### Playback Service
```dart
class PlaybackService {
  final AudioPlayer _player = AudioPlayer();
  final ClockSyncEngine _clock;
  final WsChannel _ws;
  final bool isHost;

  Future<void> loadAndPrepare(Track track) async {
    final url = await resolverFor(track).resolveStreamUrl(track);
    await _player.setUrl(url);
    // Do NOT auto-play. Wait for WebSocket play event.
  }

  // HOST ONLY: user tapped play
  Future<void> hostPlay() async {
    await _player.play();
    _ws.send(WsEvent(
      type: 'playback.play',
      payload: {
        'trackId': currentTrack.id,
        'positionMs': _player.position.inMilliseconds,
      }
    ));
  }

  // ALL CLIENTS: received play event from server
  void onPlayEvent(WsEvent event) {
    final targetMs = _clock.compensatedPositionMs(
      (event.payload['positionMs'] as num).toDouble(),
      event.timestamp.millisecondsSinceEpoch.toDouble(),
    );
    _player.seek(Duration(milliseconds: targetMs.round()));
    _player.play();
  }
}
```

### Background Audio (Mobile)
```dart
// just_audio_background handles lock screen controls + background playback
// Configure in AndroidManifest.xml and Info.plist
// audio_session handles audio focus (duck on phone call, resume after)

await AudioSession.instance.then((session) {
  session.configure(const AudioSessionConfiguration.music());
  session.interruptionEventStream.listen((event) {
    if (event.begin) _player.pause(); // phone call began
    else if (event.type == AudioInterruptionType.pause) _player.play(); // call ended
  });
});
```

### Desktop DJ Engine (Rust-powered)
```dart
// Desktop only — two just_audio players + Rust DSP
class DJEngine {
  final AudioPlayer deckA = AudioPlayer();
  final AudioPlayer deckB = AudioPlayer();
  double _crossfade = 0.0; // 0.0 = A only, 1.0 = B only

  void setCrossfade(double value) {
    _crossfade = value;
    deckA.setVolume(1.0 - value);
    deckB.setVolume(value);
    _ws.send(WsEvent(type: 'dj.crossfade', payload: {'value': value}));
  }

  Future<void> setEQ(String deck, double bass, double mid, double treble) async {
    // Call Rust FFI
    final processed = await syncroom_dsp.applyEq(
      samples: currentSamples,
      bassDb: bass, midDb: mid, trebleDb: treble,
      sampleRate: 44100,
    );
    // Feed processed samples back to player
    _ws.send(WsEvent(type: 'dj.eq', payload: {
      'deck': deck, 'bass': bass, 'mid': mid, 'treble': treble
    }));
  }

  // Waveform: FFT runs in Rust, frames streamed to WaveformWidget at 30fps
  Stream<List<double>> get waveformStream async* {
    while (true) {
      final samples = await getCurrentSamples();
      final magnitudes = await syncroom_dsp.computeWaveform(
        samples: samples, windowSize: 1024
      );
      yield magnitudes;
      await Future.delayed(const Duration(milliseconds: 33)); // ~30fps
    }
  }
}
```

---

## 11. Voice Integration (Livekit — Self-Hosted)

### Why Livekit Over Agora
- **Free:** self-hosted on your existing DigitalOcean droplet as a Docker container
- **Open source:** full visibility, no black-box billing surprises
- **Lighter Flutter SDK:** `livekit_client` is significantly smaller than `agora_rtc_engine`
- **Standard WebRTC:** no proprietary protocol lock-in
- **Simple JWT tokens:** generated in pure Dart, no external SDK needed for token generation
- **Room model maps perfectly:** Livekit rooms === SyncRoom rooms, same ID

### Livekit Server Setup (Docker on DigitalOcean)
```yaml
# docker-compose.yml — add to existing compose file
livekit:
  image: livekit/livekit-server:latest
  ports:
    - "7880:7880"      # HTTP API
    - "7881:7881"      # HTTPS
    - "7882:7882/udp"  # WebRTC UDP
  environment:
    - LIVEKIT_CONFIG=/etc/livekit.yaml
  volumes:
    - ./livekit.yaml:/etc/livekit.yaml
```

```yaml
# livekit.yaml
port: 7880
rtc:
  tcp_port: 7881
  udp_port: 7882
  use_external_ip: true          # important for DigitalOcean
keys:
  your_api_key: your_api_secret  # match LIVEKIT_API_KEY / LIVEKIT_API_SECRET in .env
```

### Abstract VoiceService Interface (never call Livekit SDK directly from UI)
```dart
abstract class VoiceService {
  Future<void> initialize();
  Future<void> connect(String roomId, String token, String userId);
  Future<void> mute();
  Future<void> unmute();
  Future<void> disconnect();
  Future<void> reconnect();          // explicit reconnect after network drop
  Stream<VoiceEvent> get events;
  bool get isConnected;
}

// Events emitted by VoiceService
sealed class VoiceEvent {}
class VoiceConnectedEvent extends VoiceEvent {}
class VoiceDisconnectedEvent extends VoiceEvent { final bool wasExpected; }
class VoiceReconnectingEvent extends VoiceEvent {}
class VoiceReconnectedEvent extends VoiceEvent {}
class VoiceSpeakingEvent extends VoiceEvent {
  final String userId;
  final bool isSpeaking;
}
class VoiceParticipantJoinedEvent extends VoiceEvent { final String userId; }
class VoiceParticipantLeftEvent extends VoiceEvent { final String userId; }
```

### LivekitVoiceService Implementation
```dart
class LivekitVoiceService implements VoiceService {
  Room? _room;
  LocalAudioTrack? _audioTrack;
  final _eventsController = StreamController<VoiceEvent>.broadcast();
  bool _isMuted = true;           // always join muted
  bool _hasPermission = false;    // set by permission system

  @override
  Future<void> initialize() async {
    // Nothing to init globally — Livekit is per-room
  }

  @override
  Future<void> connect(String roomId, String token, String userId) async {
    _room = Room();

    // Listen to room events
    _room!.addListener(_onRoomEvent);

    await _room!.connect(
      env.livekitUrl,    // wss://your-droplet-ip:7881
      token,
      roomOptions: const RoomOptions(
        adaptiveStream: true,      // adjusts quality to network conditions
        dynacast: true,            // only publish when someone is listening
      ),
      fastConnectOptions: FastConnectOptions(
        microphone: TrackOption(enabled: false),  // join muted
      ),
    );

    _eventsController.add(VoiceConnectedEvent());
  }

  void _onRoomEvent() {
    // Speaker detection — relay to WebSocket for avatar glow UI
    for (final participant in _room!.remoteParticipants.values) {
      final isSpeaking = participant.isSpeaking;
      _eventsController.add(VoiceSpeakingEvent(
        userId: participant.identity,
        isSpeaking: isSpeaking,
      ));
    }

    // Connection state changes
    switch (_room!.connectionState) {
      case ConnectionState.reconnecting:
        _eventsController.add(VoiceReconnectingEvent());
      case ConnectionState.connected:
        if (_wasReconnecting) {
          _eventsController.add(VoiceReconnectedEvent());
          _wasReconnecting = false;
        }
      case ConnectionState.disconnected:
        _eventsController.add(VoiceDisconnectedEvent(wasExpected: _disconnectExpected));
      default: break;
    }
  }

  @override
  Future<void> mute() async {
    await _audioTrack?.mute();
    _isMuted = true;
    // UI state broadcast via Serverpod WebSocket (not Livekit) — see voice.muted event
  }

  @override
  Future<void> unmute() async {
    if (!_hasPermission) return;   // enforced by permission system

    if (_audioTrack == null) {
      // First unmute — create and publish the track
      _audioTrack = await LocalAudioTrack.create(const AudioCaptureOptions(
        noiseSuppression: true,
        echoCancellation: true,
        autoGainControl: true,
      ));
      await _room!.localParticipant?.publishAudioTrack(_audioTrack!);
    } else {
      await _audioTrack!.unmute();
    }
    _isMuted = false;
  }

  @override
  Future<void> disconnect() async {
    _disconnectExpected = true;
    await _room?.disconnect();
    await _room?.dispose();
    _room = null;
    _audioTrack = null;
  }

  @override
  Future<void> reconnect() async {
    // Livekit SDK handles reconnection automatically via adaptiveStream.
    // This method is for manual reconnect after a long disconnect.
    if (_room?.connectionState == ConnectionState.disconnected) {
      final token = await _fetchFreshToken();  // always get a fresh token
      await connect(_currentRoomId, token, _currentUserId);
    }
  }

  void setPermission(bool canSpeak) => _hasPermission = canSpeak;

  @override
  Stream<VoiceEvent> get events => _eventsController.stream;

  @override
  bool get isConnected => _room?.connectionState == ConnectionState.connected;
}
```

### Livekit Token Generation (Serverpod — secret key never leaves server)
```dart
// Pure Dart JWT — no external SDK needed
// Add dart_jsonwebtoken package to server pubspec

Future<String> generateLivekitToken(String roomId, String userId, String displayName) async {
  final now = DateTime.now();
  final claims = {
    'iss': env.livekitApiKey,
    'sub': userId,
    'iat': now.millisecondsSinceEpoch ~/ 1000,
    'exp': (now.add(const Duration(hours: 24))).millisecondsSinceEpoch ~/ 1000,
    'video': {
      'room': roomId,
      'roomJoin': true,
      'canPublish': true,
      'canSubscribe': true,
    },
    'name': displayName,
  };

  final jwt = JWT(claims);
  return jwt.sign(SecretKey(env.livekitApiSecret));
}
```
```

---

## 12. Push Notifications

### Triggers
| Event | Notification |
|---|---|
| Friend invites you to a room | "Chidi invited you to listen to Burna Boy 🎵" |
| Scheduled room starts | "DJ Ada's set is starting now!" |
| Friend joins a room you're in | "Tunde just joined your room" |
| Host transfers room to you | "You're now the host of [Room Name]" |
| Friend accepts your request | "Tunde accepted your friend request" |

### Implementation
```dart
// Serverpod sends via Firebase Admin SDK
class NotificationService {
  Future<void> sendToUser(String userId, AppNotification notif) async {
    final user = await db.users.findById(userId);
    if (user?.fcmToken == null) return;

    await firebaseAdmin.messaging().send(Message(
      token: user!.fcmToken!,
      notification: Notification(title: notif.title, body: notif.body),
      data: notif.data, // deep link payload
      android: AndroidConfig(priority: AndroidMessagePriority.high),
      apns: ApnsConfig(payload: ApnsPayload(
        aps: Aps(sound: 'default', badge: 1)
      )),
    ));

    // Persist notification to DB
    await db.appNotifications.insertRow(notif);
  }
}
```

### Deep Links
All room invites generate a deep link:
```
syncroom://room/SYNC-A7X2        # mobile app
https://syncroom.app/room/SYNC-A7X2  # web fallback
```
Handled by `app_links` package on all platforms. Opens room directly if user is logged in,
or shows room preview + join prompt for guests.

---

## 13. Network Resilience & Seamless Rejoin

This section is critical. Mobile networks in Nigeria (and globally) are unreliable.
The app must handle disconnection gracefully at every level and allow users to rejoin
a live room seamlessly without losing their place.

---

### Three Levels of Disconnection

```
LEVEL 1 — Brief blip (< 3 seconds)
────────────────────────────────────
Both WebSocket and Livekit auto-reconnect silently.
Show subtle pulsing indicator on avatar bar only.
Audio continues from buffer — no interruption if buffered.
On WS reconnect: server resends current position snapshot.
User notices nothing.

LEVEL 2 — Medium drop (3–30 seconds)
──────────────────────────────────────
Pause audio playback immediately at 3s.
Show "Reconnecting..." overlay (non-blocking, dismissible).
RoomMember status set to "away" on server — NOT removed from room.
Others see avatar grayed out with ⚡ icon, NOT removed.
Keep retrying both WS and Livekit with exponential backoff.
On reconnect: full state snapshot → seek to correct position → resume.
Voice reconnects automatically via Livekit adaptiveStream.

LEVEL 3 — Long disconnect (> 30 seconds) or app killed/backgrounded
──────────────────────────────────────────────────────────────────────
RoomMember stays in DB with status = away for up to 2 hours.
WS connection closes cleanly.
Livekit disconnects but room slot remains held.
On app reopen / return from background:
  → Check if room still active (REST call)
  → If yes: rejoin flow (see below) — seamless resume
  → If no: show "Room ended while you were away" screen
             with option to replay the queue from last position
```

---

### RoomMember Status Extension
```dart
// Add to RoomMember model
enum MemberPresenceStatus {
  active,    // connected and in room
  away,      // disconnected but slot held (up to 2 hours)
  left,      // deliberately left
  kicked,    // removed by host
}

class RoomMember {
  // ... existing fields ...
  MemberPresenceStatus presenceStatus;  // NEW
  DateTime? disconnectedAt;             // NEW — when they went away
  String? lastKnownPositionMs;          // NEW — for resume on rejoin
}
```

---

### WebSocket Reconnection with State Recovery
```dart
class WsChannel {
  static const _maxRetries = 10;
  static const _baseDelay = Duration(milliseconds: 500);

  ConnectionState _state = ConnectionState.connected;
  int _retryCount = 0;
  Timer? _retryTimer;

  void _onDisconnected() {
    _state = ConnectionState.reconnecting;
    _stateController.add(WsState.reconnecting);
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_retryCount >= _maxRetries) {
      _state = ConnectionState.disconnected;
      _stateController.add(WsState.disconnected);
      return;
    }

    // Exponential backoff: 500ms, 1s, 2s, 4s, 8s ... capped at 30s
    final delay = Duration(
      milliseconds: min(
        (_baseDelay.inMilliseconds * (1 << _retryCount)),
        30000,
      ),
    );

    _retryTimer = Timer(delay, () async {
      _retryCount++;
      try {
        await _connect();
        await _onReconnected();
      } catch (_) {
        _scheduleReconnect();
      }
    });
  }

  Future<void> _onReconnected() async {
    _retryCount = 0;
    _state = ConnectionState.connected;
    _stateController.add(WsState.reconnected);

    // CRITICAL: re-sync everything after reconnect
    await _clockSyncEngine.sync(this);   // 1. re-sync clock
    _requestStateSnapshot();              // 2. request current room state
  }

  // Server handles this — sends back current state in one batch
  void _requestStateSnapshot() {
    send(WsEvent(type: 'room.request_snapshot', payload: {}));
  }
}
```

---

### Server-Side State Snapshot (Serverpod)
```dart
// When client sends room.request_snapshot, server responds with full state
// This is also sent to every new joiner

Future<void> sendStateSnapshot(Session session, String roomId, String userId) async {
  final room = await db.rooms.findById(roomId);
  final members = await db.roomMembers.findActiveByRoom(roomId);
  final queue = await db.queueItems.findByRoom(roomId, played: false);
  final recentChat = await db.chatMessages.findRecent(roomId, limit: 50);

  // Get current playback position from Redis (updated every 5s by host heartbeat)
  final playbackState = await redis.get('room:$roomId:playback');

  session.messages.sendMessage(userId, WsEvent(
    type: 'room.snapshot',
    payload: {
      'room': room,
      'members': members,
      'queue': queue,
      'recentChat': recentChat,
      'playback': {
        'trackId': playbackState['trackId'],
        'positionMs': playbackState['positionMs'],
        'isPlaying': playbackState['isPlaying'],
        'serverTimeMs': DateTime.now().millisecondsSinceEpoch,
        // Client uses serverTimeMs to compensate for time elapsed since snapshot
      }
    }
  ));
}
```

---

### Seamless Rejoin Flow (Client Side)
```dart
// Called when user returns to app, or taps "Rejoin" after long disconnect
Future<void> rejoinRoom(String roomId) async {
  // 1. Check if room still active
  final room = await roomRepository.getRoom(roomId);
  if (room == null || room.status == RoomStatus.ended) {
    // Room ended — show replay option
    _navigator.push(RoomEndedScreen(lastSession: lastSession));
    return;
  }

  // 2. Tell server we're rejoining (not a fresh join)
  await roomRepository.rejoinRoom(roomId);
  // Server: sets RoomMember.presenceStatus = active, broadcasts presence.rejoin

  // 3. Reconnect WebSocket (if not already)
  await wsChannel.ensureConnected();

  // 4. Request full state snapshot
  wsChannel.send(WsEvent(type: 'room.request_snapshot', payload: {}));

  // 5. Wait for snapshot, then seek audio to correct position
  final snapshot = await wsChannel.nextEvent('room.snapshot');
  final playback = snapshot.payload['playback'];

  if (playback['isPlaying'] == true) {
    final targetMs = clockSyncEngine.compensatedPositionMs(
      (playback['positionMs'] as num).toDouble(),
      (playback['serverTimeMs'] as num).toDouble(),
    );
    await audioPlayer.seek(Duration(milliseconds: targetMs.round()));
    await audioPlayer.play();
  }

  // 6. Reconnect voice
  final voiceToken = await roomRepository.getLivekitToken(roomId);
  await voiceService.connect(roomId, voiceToken, currentUserId);

  // User is now back in sync — same position, same queue, same chat
}
```

---

### New WebSocket Events for Network State
```dart
// Client reconnected after being away
{ type: "presence.rejoin", payload: { userId, wasAwayMs: int } }

// Server broadcasts to room when someone's avatar should gray out
{ type: "presence.away", payload: { userId } }

// Server broadcasts when grayed-out user comes back
{ type: "presence.back", payload: { userId } }

// Client requests current state snapshot
{ type: "room.request_snapshot", payload: {} }

// Server sends full state snapshot
{ type: "room.snapshot", payload: { room, members, queue, recentChat, playback } }

// Host's position heartbeat — stored in Redis, used to sync rejoining users
{ type: "playback.heartbeat", payload: { trackId, positionMs } }  // sent every 5s by host
```

---

### Host Position Heartbeat (Redis)
```dart
// Host client sends every 5 seconds while playing
// Server stores in Redis with 10-minute TTL
// Used to give accurate position to anyone who rejoins

// Server handler:
Future<void> onPlaybackHeartbeat(WsEvent event, String roomId) async {
  await redis.setEx(
    'room:$roomId:playback',
    Duration(minutes: 10),
    jsonEncode({
      'trackId': event.payload['trackId'],
      'positionMs': event.payload['positionMs'],
      'isPlaying': true,
      'updatedAt': DateTime.now().millisecondsSinceEpoch,
    }),
  );
}
```

---

### Audio Focus Handling (Mobile)
```dart
// audio_session package handles all audio focus scenarios
await AudioSession.instance.then((session) async {
  await session.configure(const AudioSessionConfiguration.music());

  session.interruptionEventStream.listen((event) {
    if (event.begin) {
      // Phone call started, alarm triggered, etc.
      _player.pause();
      voiceService.mute();
    } else {
      if (event.type == AudioInterruptionType.pause ||
          event.type == AudioInterruptionType.unknown) {
        _player.play();
        // Don't auto-unmute mic — user should do that manually
      }
    }
  });

  session.becomingNoisyEventStream.listen((_) {
    // Headphones unplugged — pause to avoid blasting audio from speaker
    _player.pause();
  });
});
```

---

### Network Quality Indicator
Show a subtle signal strength icon in the room UI based on WebSocket round-trip time:

```dart
enum NetworkQuality { excellent, good, poor, disconnected }

NetworkQuality get networkQuality {
  if (!wsChannel.isConnected) return NetworkQuality.disconnected;
  final rtt = clockSyncEngine.lastRttMs;
  if (rtt < 100) return NetworkQuality.excellent;
  if (rtt < 300) return NetworkQuality.good;
  return NetworkQuality.poor;
}
// Show in room UI as: ▮▮▮ (green) | ▮▮░ (yellow) | ▮░░ (red) | ✕ (disconnected)
```

---

### UI States to Handle Gracefully
| State | UI Response |
|---|---|
| Brief reconnecting (< 3s) | Pulsing dot on avatar bar only |
| Medium disconnect | "Reconnecting..." non-blocking banner |
| Long disconnect | Full overlay with retry button |
| Reconnected | Green flash + "Back in sync" toast |
| Room ended while away | "Room ended" screen + replay option |
| Kicked by host | "You were removed from this room" screen |
| Room full (tier limit) | "Room is full — host needs Pro" sheet |
| Audio source error | "Can't play this track" + skip to next |
| Mic permission denied | "Allow mic access to speak" prompt |
| YouTube URL expired | Silent re-resolve, no user interruption |

---

## 14. Flutter App Structure

```
lib/
├── main.dart
├── main_mobile.dart
├── main_web.dart
├── main_desktop.dart
├── app.dart                         # MaterialApp + theme + router
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart          # kBrand, kBg, kSurface etc (Section 3)
│   │   ├── app_text_styles.dart     # Inter font scale (Section 3)
│   │   └── app_strings.dart
│   ├── router/
│   │   └── app_router.dart          # go_router — deep links + all routes
│   ├── theme/
│   │   └── app_theme.dart           # ThemeData using Section 3 palette
│   ├── platform/
│   │   ├── platform_detector.dart   # isMobile | isWeb | isDesktop
│   │   └── adaptive_layout.dart    # switch mobile/desktop UI per route
│   ├── env/
│   │   └── env.dart                 # runtime config (Livekit, Spaces etc.)
│   └── utils/
│       ├── extensions.dart
│       └── formatters.dart
│
├── features/
│   │
│   ├── auth/
│   │   ├── data/
│   │   │   └── auth_repository.dart
│   │   ├── domain/
│   │   │   └── auth_state.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   ├── splash_screen.dart
│   │       │   ├── welcome_screen.dart
│   │       │   ├── login_screen.dart
│   │       │   ├── register_screen.dart
│   │       │   └── onboarding_screen.dart  # name + interests + contacts
│   │       └── providers/
│   │           └── auth_provider.dart
│   │
│   ├── contacts/
│   │   ├── data/
│   │   │   └── contacts_repository.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   ├── contacts_screen.dart
│   │       │   └── friend_requests_screen.dart
│   │       └── providers/
│   │           └── contacts_provider.dart
│   │
│   ├── room/
│   │   ├── data/
│   │   │   ├── room_repository.dart
│   │   │   └── ws_channel.dart
│   │   ├── domain/
│   │   │   ├── room.dart
│   │   │   ├── room_member.dart
│   │   │   └── room_permissions.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   ├── room_screen.dart           # mobile + web
│   │       │   ├── room_screen_desktop.dart   # desktop layout wrapper
│   │       │   ├── create_room_screen.dart
│   │       │   ├── schedule_room_screen.dart
│   │       │   └── room_settings_screen.dart
│   │       ├── widgets/
│   │       │   ├── listeners_bar.dart         # avatars + speaking glow
│   │       │   ├── now_playing_card.dart
│   │       │   ├── audio_controls.dart        # play/pause/seek/skip
│   │       │   ├── queue_panel.dart
│   │       │   ├── chat_panel.dart
│   │       │   ├── reaction_overlay.dart      # floating emoji layer
│   │       │   ├── voice_controls.dart        # mute/unmute + hand raise
│   │       │   ├── permission_sheet.dart      # host permission controls
│   │       │   └── room_invite_sheet.dart     # share link + invite contacts
│   │       └── providers/
│   │           ├── room_provider.dart
│   │           ├── room_members_provider.dart
│   │           └── permissions_provider.dart
│   │
│   ├── dj/                                    # DESKTOP ONLY
│   │   ├── data/
│   │   │   ├── dj_engine.dart                 # dual deck + Rust bridge
│   │   │   ├── waveform_renderer.dart         # FFT frames → canvas
│   │   │   ├── bpm_detector.dart              # Rust BPM bridge
│   │   │   └── dj_session_repository.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   └── dj_booth_screen.dart
│   │       ├── widgets/
│   │       │   ├── crossfader_widget.dart
│   │       │   ├── eq_widget.dart
│   │       │   ├── waveform_widget.dart
│   │       │   ├── effects_panel.dart
│   │       │   ├── deck_widget.dart           # single deck (A or B)
│   │       │   └── analytics_panel.dart
│   │       └── providers/
│   │           ├── dj_engine_provider.dart
│   │           └── dj_analytics_provider.dart
│   │
│   ├── playback/
│   │   ├── data/
│   │   │   ├── playback_service.dart
│   │   │   ├── audio_resolver.dart            # abstract + implementations
│   │   │   └── clock_sync_engine.dart
│   │   └── presentation/
│   │       └── providers/
│   │           ├── playback_provider.dart
│   │           └── sync_provider.dart
│   │
│   ├── queue/
│   ├── search/
│   ├── playlist/
│   ├── chat/
│   ├── voice/
│   ├── notifications/
│   │   ├── data/
│   │   │   └── notifications_repository.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   └── notifications_screen.dart
│   │       └── providers/
│   │           └── notifications_provider.dart
│   │
│   ├── payments/                              # provisioned, inactive at launch
│   │   ├── data/
│   │   │   ├── payment_repository.dart
│   │   │   ├── paystack_service.dart
│   │   │   └── stripe_service.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   ├── room_entry_payment_screen.dart
│   │       │   └── subscription_screen.dart
│   │       └── providers/
│   │           └── payment_provider.dart
│   │
│   ├── schedule/
│   └── home/
│       └── presentation/
│           ├── screens/
│           │   └── home_screen.dart
│           └── widgets/
│               ├── recent_rooms_section.dart
│               ├── resume_listening_card.dart  # continue where you left off
│               ├── active_friends_section.dart # friends online now
│               └── upcoming_sets_section.dart  # scheduled rooms
│
└── shared/
    ├── widgets/
    │   ├── user_avatar.dart             # circular, supports speaking glow
    │   ├── loading_skeleton.dart        # shimmer placeholders
    │   ├── error_banner.dart
    │   ├── empty_state.dart
    │   └── syncroom_button.dart         # branded button component
    └── models/
        └── api_response.dart
```

---

## 15. Mobile Room Screen Layout

```
┌─────────────────────────────────────┐
│  ✕  Room Name              ⚙️  ↗    │  ← AppBar (X = leave, ↗ = share)
├─────────────────────────────────────┤
│                                     │
│  ●LIVE  3 listening                 │  ← Live badge + count
│                                     │
│  [🟢][Avatar][Avatar][Avatar][+2]   │  ← Listeners bar
│   ↑ green speaking glow             │
│                                     │
│  ┌───────────────────────────────┐  │
│  │                               │  │
│  │        Album Art              │  │  ← Square, 16px radius
│  │                               │  │    crossfades on track change
│  └───────────────────────────────┘  │
│                                     │
│  Song Title                    ♡    │  ← Title + like button
│  Artist Name                        │
│                                     │
│  ●────────────────────────────      │  ← Seek bar
│  1:23                       4:05    │    disabled if no permission
│                                     │
│    ⏮      ⏸      ⏭    🔀   ≡     │  ← prev/play/next/shuffle/queue
│                                     │
├─────────────────────────────────────┤
│  🎙️ Mute    💬 Chat    🔥 React     │  ← Bottom bar
└─────────────────────────────────────┘

Chat / Queue panels slide up from bottom as overlay.
Emoji reactions float upward with random x-drift, fade over 2.5s.
Room invite sheet slides up when ↗ tapped.
```

---

## 16. Desktop DJ Booth Layout

```
┌────────────────────────────────────────────────────────────────────┐
│  SyncRoom  [Room Name]  ●LIVE  👥 247           ⚙️   End Set   ✕  │
├──────────────────────┬─────────────────┬──────────────────────────┤
│       DECK A         │                 │         DECK B            │
│                      │   CROSSFADER    │                           │
│  [~Waveform~~~~]     │  A ──●────── B  │  [~~Waveform~~~]          │
│                      │                 │                           │
│  Song Title A        │  BPM A: 128     │  Song Title B (cued)      │
│  Artist              │  BPM B: 132     │  Artist                   │
│  ▶ 2:34 ──────5:12   │  ⟳ sync         │  ■ 0:00 ──────4:08       │
│                      │                 │                           │
│  BASS  MID  TREBLE   │                 │  BASS  MID  TREBLE        │
│  [─●─][─●─][─●─]    │                 │  [─●─][─●─][─●─]          │
│                      │                 │                           │
│  FX: Reverb  Echo    │                 │  FX: Reverb  Echo         │
│      Filter  Flange  │                 │      Filter  Flange       │
├──────────────────────┴─────────────────┴──────────────────────────┤
│  ANALYTICS (resizable panel)  │  LIVE CHAT                        │
│  👥 247   📈 +12/min  💬 89   │  Chidi: this mix 🔥               │
│  [Listener count graph]       │  Ada: who is this artist??        │
│  [Reaction heatmap timeline]  │  Tunde: 🔥🔥🔥                   │
│                               │  [──── type a message ────] Send  │
└───────────────────────────────┴───────────────────────────────────┘
```

---

## 17. Home Screen Layout (Mobile)

```
┌─────────────────────────────────────┐
│  SyncRoom              🔔  👤       │  ← notifications + profile
├─────────────────────────────────────┤
│  Continue listening          →      │  ← resume card (if last session exists)
│  [Album art] Song - Artist          │
│  with 3 others                      │
├─────────────────────────────────────┤
│  Friends online now                 │
│  [Avatar+name] [Avatar+name] →      │  ← tap to see their room + join
├─────────────────────────────────────┤
│  Upcoming sets                      │
│  [Cover] DJ Ada · Tonight 9PM       │
│  [Cover] Burna Listening Party      │
├─────────────────────────────────────┤
│  Your rooms                         │
│  [Cover] Recent Room 1              │
│  [Cover] Recent Room 2              │
├─────────────────────────────────────┤
│  🏠 Home   🔍 Search   ➕ Room   👥 Friends   👤 Profile │
└─────────────────────────────────────┘
```

---

## 18. Serverpod Backend Structure

```
syncroom_server/
├── lib/
│   └── src/
│       ├── endpoints/
│       │   ├── auth_endpoint.dart
│       │   ├── room_endpoint.dart
│       │   ├── room_ws_endpoint.dart
│       │   ├── playlist_endpoint.dart
│       │   ├── search_endpoint.dart       # YouTube + podcast search proxy
│       │   ├── queue_endpoint.dart
│       │   ├── livekit_endpoint.dart      # JWT token generation
│       │   ├── contacts_endpoint.dart
│       │   ├── notifications_endpoint.dart
│       │   ├── payment_endpoint.dart      # Paystack + Stripe webhooks
│       │   ├── schedule_endpoint.dart
│       │   ├── analytics_endpoint.dart
│       │   └── subscription_endpoint.dart
│       │
│       ├── handlers/
│       │   ├── playback_handler.dart
│       │   ├── chat_handler.dart
│       │   ├── permission_handler.dart
│       │   ├── presence_handler.dart
│       │   ├── queue_handler.dart
│       │   ├── dj_handler.dart
│       │   └── analytics_handler.dart
│       │
│       ├── services/
│       │   ├── room_service.dart
│       │   ├── clock_service.dart
│       │   ├── livekit_token_service.dart
│       │   ├── notification_service.dart  # FCM dispatch
│       │   ├── paystack_service.dart
│       │   ├── stripe_service.dart
│       │   ├── payout_service.dart
│       │   └── feature_flags_service.dart # PAYMENTS_ENABLED etc.
│       │
│       └── models/
│           ├── user.yaml
│           ├── contact.yaml
│           ├── room.yaml
│           ├── room_member.yaml
│           ├── track.yaml
│           ├── queue_item.yaml
│           ├── playlist.yaml
│           ├── playlist_item.yaml
│           ├── chat_message.yaml
│           ├── app_notification.yaml
│           ├── room_session.yaml
│           ├── dj_set.yaml
│           ├── room_payment.yaml
│           ├── scheduled_room.yaml
│           └── ws_event.yaml
```

---

## 19. Permission Validation (Server-Side — Never Trust Client)

```dart
bool canPerformAction(RoomMember member, Room room, String eventType) {
  if (member.role == MemberRole.host || member.role == MemberRole.coHost) return true;
  if (member.role == MemberRole.dj && eventType.startsWith('dj.')) return true;

  final perms = member.overridePermissions != null
      ? RoomPermissions.fromMap(member.overridePermissions!)
      : room.defaultPermissions;

  return switch (eventType) {
    'playback.play' || 'playback.pause' => perms.guestsCanPause,
    'playback.seek'                     => perms.guestsCanPause,
    'queue.add'                         => perms.guestsCanAddToQueue,
    'playback.next'                     => perms.guestsCanSkip,
    'chat.message'                      => perms.guestsCanChat,
    'chat.deleted'                      => false, // host only
    'reaction.emoji'                    => perms.guestsCanReact,
    'voice.unmuted'                     => perms.guestsCanSpeak,
    'voice.hand_raise'                  => perms.handRaiseEnabled,
    _                                   => false,
  };
}
```

---

## 20. Payment System (Provisioned — Inactive at Launch)

All payment models, endpoints, and UI screens are built but gated behind a server-side
feature flag `PAYMENTS_ENABLED=false`. When monetization launches, flip the flag — no code
changes required.

### Feature Flag Check
```dart
// Server-side — checked before any payment action
Future<bool> paymentsEnabled() async {
  return await featureFlags.get('PAYMENTS_ENABLED') == 'true';
}

// Room join check — skip payment gate if flag is off
Future<bool> canJoinRoom(String roomId, String userId) async {
  final room = await db.rooms.findById(roomId);
  if (!await paymentsEnabled() || !room!.isPaidRoom) return true;
  return await db.roomPayments.hasCompleted(roomId, userId);
}
```

### Preset Price Tiers

| Tier | NGN | USD | Platform Cut | Host Earns |
|---|---|---|---|---|
| Tier 1 | ₦500 | ~$0.33 | 20% | 80% |
| Tier 2 | ₦1,000 | ~$0.67 | 20% | 80% |
| Tier 3 | ₦2,000 | ~$1.33 | 20% | 80% |
| Tier 4 | ₦5,000 | ~$3.33 | 20% | 80% |
| Tier 5 | ₦10,000 | ~$6.67 | 20% | 80% |

### Payment Flow (Web Checkout — No In-App Purchase, No 30% Cut)
```
Guest taps "Pay to Join" → App opens Paystack/Stripe hosted page in WebView
→ Guest pays → Provider sends webhook to Serverpod
→ Backend sets RoomMember.hasPaidEntry = true
→ Guest admitted to room
```

### Subscription Tiers (All Unlocked at Launch)

| | Free | Pro | DJ |
|---|---|---|---|
| Price | Free | $4.99/mo or ₦7,500/mo | $9.99/mo or ₦15,000/mo |
| Room listeners | 5 max | Unlimited | Unlimited |
| Queue length | 10 | Unlimited | Unlimited |
| Room duration | 60 min | Unlimited | Unlimited |
| Playlists | 3 | Unlimited | Unlimited |
| Paid rooms | ❌ | Tier 1–3 | Tier 1–5 |
| Web access | ✅ | ✅ | ✅ |
| Schedule rooms | ❌ | ✅ | ✅ |
| Desktop DJ booth | ❌ | ❌ | ✅ |
| Analytics | ❌ | ❌ | ✅ |
| DJ badge | ❌ | ❌ | ✅ |
| **At launch** | **All limits off** | **All limits off** | **All limits off** |

---

## 21. Resume & Persistence

```dart
// Client sends position heartbeat every 10 seconds while playing
// Server upserts RoomSession for the user

// On app open — fetch last session
Future<RoomSession?> getLastSession(String userId) async {
  return await db.roomSessions.findFirstRow(
    where: (s) => s.userId.equals(userId),
    orderBy: (s) => Order(column: s.lastActiveAt, orderType: OrderType.desc),
  );
}
// Show "Continue listening" card if lastActiveAt within 7 days
// Deep link to room if still active, or replay last track if room ended
```

---

## 22. Environment Variables

```bash
# Serverpod
DATABASE_URL=
REDIS_URL=

# Livekit (self-hosted voice — v1)
LIVEKIT_URL=wss://your-droplet-ip:7881
LIVEKIT_API_KEY=
LIVEKIT_API_SECRET=

# Firebase (push notifications)
FIREBASE_PROJECT_ID=
FIREBASE_SERVICE_ACCOUNT_JSON=

# Payments (provisioned, inactive)
PAYSTACK_SECRET_KEY=
PAYSTACK_PUBLIC_KEY=
STRIPE_SECRET_KEY=
STRIPE_WEBHOOK_SECRET=
PAYMENTS_ENABLED=false

# DigitalOcean Spaces (user uploads)
SPACES_KEY=
SPACES_SECRET=
SPACES_BUCKET=
SPACES_REGION=
SPACES_ENDPOINT=

# App
JWT_SECRET=
JWT_EXPIRY_MINUTES=15
JWT_REFRESH_DAYS=30
BASE_URL=
ENVIRONMENT=development|staging|production
```

---

## 23. Migration Roadmap

Nothing is hardcoded in a way that blocks future migration. Every external dependency is
wrapped behind an abstraction layer.

### Migration 1: Single-Region Livekit → Multi-Region Livekit
**When:** Users outside Nigeria report voice latency > 300ms, or MAU crosses 50k  
**Why:** A single DigitalOcean droplet in one region means high RTT for users in Europe,
US, or other parts of Africa. Livekit supports distributed deployments natively.  
**How to prepare now:**
- Livekit URL is already an env var (`LIVEKIT_URL`) — just point to a load balancer
- `VoiceService` interface hides all Livekit internals — no client code changes needed
- Token generation is already server-side — add region routing logic there
- Livekit Cloud (livekit.io) is also an option if self-hosting multiple regions gets complex

### Migration 2: youtube_explode_dart → Licensed Music API
**When:** Spotify/Apple Music partnership, or YouTube tightens unofficial access  
**Abstraction:** `AudioResolver` interface (Section 10) — add `SpotifyAudioResolver`,
update `TrackSource` handling. No UI changes.

### Migration 3: Single Droplet → Multi-Region
**When:** CPU > 70% sustained, or users complain of latency outside Nigeria  
**Preparation:** All room state in Redis (not in-memory) — already planned. Enable
Serverpod cluster mode. Add DigitalOcean load balancer.

### Migration 4: Web Checkout → In-App Purchases
**When:** Apple/Google policy makes this worthwhile (unlikely before v3)  
**Abstraction:** `PaymentRepository` wraps provider — swap checkout URL for native IAP.

### Migration 5: Monolith → Microservices
**When:** Team > 5 engineers or services need independent scaling  
**Preparation:** Each `handler/` file in Serverpod is already a logical microservice
boundary. Business logic stays in `services/`, not endpoints.

### Migration 6: just_audio FFT → Full Rust Audio on Mobile
**When:** If mobile needs waveform or EQ features too  
**Preparation:** Rust crate is already structured to support mobile targets (Android via
JNI, iOS via C FFI). Add `flutter_rust_bridge` to mobile build, expose same APIs.

### Migration 7: Flutter Web → Native Web
**When:** If Flutter Web bundle size / performance is unacceptable for DJ booth on web  
**Preparation:** All business logic in Serverpod REST — frontend is pure presentation.
REST API is already platform-agnostic.

---

## 24. Implementation Status

### ✅ Decided / Finalized
- Full tech stack (Flutter + Riverpod + Serverpod + Livekit + Rust DSP)
- All platform targets + feature matrix
- Design language (dark theme, Inter font, brand palette)
- Auth strategy (email + Google + Apple + guest)
- Audio sources: YouTube + Podcast RSS + User uploads
- Friend/contact system
- Push notification triggers + FCM
- Deep linking strategy
- WebSocket event protocol (all event types)
- Database models (all defined)
- Clock sync (Dart + Rust implementations)
- Network resilience: 3-level disconnect handling, seamless rejoin, state snapshot
- Host position heartbeat in Redis for accurate rejoin seek
- MemberPresenceStatus (active/away/left/kicked) — avatar grays out, not removed
- Network quality indicator (RTT-based signal strength icon)
- Permission system (host/coHost/dj/guest/listener)
- DJ booth feature set (crossfader, EQ, effects, waveform, BPM, analytics)
- Payment system (provisioned, inactive — feature flag controlled)
- Subscription tiers (all unlocked at launch)
- Rust DSP library plan (FFT, BPM, EQ, effects, clock)
- Migration roadmap (7 migrations, all abstracted)
- Infrastructure (DigitalOcean + Docker + Codemagic)

### 🔄 Planned for v2
- Desktop DJ booth (macOS + Windows)
- Open/public rooms with discovery
- Room scheduling + RSVP
- Spotify SDK integration
- Host earnings dashboard + payouts
- Set recording + export

### 🔄 Planned for v3
- Multi-region Livekit deployment
- Monetization launch (flip PAYMENTS_ENABLED=true)
- Multi-region infrastructure
- Apple Music integration
- Linux desktop
- Artist/creator verified accounts
- Tipping during sessions

### ❌ Not in scope
- Video content or video calling
- DMs outside of rooms
- Algorithmic social feed
- SyncRoom producing its own music catalog

---

## 25. How to Use This Prompt

Feed this entire document as context to Claude Code, Cursor, or any AI assistant, then
append your task below.

**Generate a specific file:**
> "Generate `lib/features/dj/data/dj_engine.dart` per Section 10 — dual deck, Rust bridge calls, WebSocket broadcast."

**Generate Rust DSP module:**
> "Generate `syncroom_dsp/src/fft_engine.rs` with flutter_rust_bridge annotations as described in Section 4."

**Generate a Serverpod endpoint:**
> "Generate the complete `RoomWsEndpoint` with event routing, permission validation per Section 19, and state sync on join."

**Generate a Flutter screen:**
> "Generate `DJBoothScreen` for desktop using the layout in Section 16 and DJ engine from Section 10."

**Generate auth flow:**
> "Generate the full onboarding flow: SplashScreen → WelcomeScreen → RegisterScreen → OnboardingScreen per Section 7."

**Generate notification system:**
> "Generate `NotificationService` on Serverpod and the Flutter `NotificationsRepository` per Section 12."

**Generate payment scaffolding:**
> "Generate the full payment scaffolding — `PaymentRepository`, `PaystackService`, `RoomEntryPaymentScreen`, and the webhook endpoint — all gated by PAYMENTS_ENABLED feature flag per Section 20."

**Implement migration abstraction:**
> "Generate the complete `LivekitVoiceService` from Section 11, including the Livekit Docker compose config, token generation on Serverpod, and all VoiceEvent handling."

**Generate database models:**
> "Generate all Serverpod YAML model files from the models listed in Section 18."

**Generate network resilience system:**
> "Generate the complete network resilience system from Section 13: `WsChannel` with exponential backoff, `rejoinRoom()` flow, `room.request_snapshot` handler on Serverpod, host position heartbeat to Redis, and `MemberPresenceStatus` updates."

**Generate network quality indicator:**
> "Generate the `NetworkQualityIndicator` widget from Section 13 that reads RTT from `ClockSyncEngine` and displays a signal-strength icon in the room UI."

**Debug:**
> "WebSocket disconnects when app backgrounds on Android. Current `ws_channel.dart`: [paste]. Fix per reconnection spec in Section 13, preserving the event protocol in Section 8."

**Platform adaptive layout:**
> "Generate `adaptive_layout.dart` that renders `RoomScreen` on mobile/web and `DJBoothScreen` on desktop, using `platform_detector.dart`."
