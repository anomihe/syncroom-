/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import '../protocol.dart' as _i1;
import 'package:serverpod/serverpod.dart' as _i2;
import '../enums/chat_message_type.dart' as _i3;
import '../enums/member_role.dart' as _i4;
import '../values/room_permissions.dart' as _i5;
import 'package:syncroom_server/src/generated/protocol.dart' as _i6;
import '../track.dart' as _i7;
part 'chat_deleted_event.dart';
part 'chat_message_event.dart';
part 'dj_crossfader_event.dart';
part 'dj_sync_event.dart';
part 'permission_force_mute_event.dart';
part 'permission_role_change_event.dart';
part 'permission_room_update_event.dart';
part 'permission_user_update_event.dart';
part 'playback_ended_event.dart';
part 'playback_next_event.dart';
part 'playback_pause_event.dart';
part 'playback_play_event.dart';
part 'playback_seek_event.dart';
part 'playback_track_changed_event.dart';
part 'presence_away_event.dart';
part 'presence_back_event.dart';
part 'presence_host_changed_event.dart';
part 'presence_join_event.dart';
part 'presence_kicked_event.dart';
part 'presence_leave_event.dart';
part 'presence_listener_count_event.dart';
part 'presence_rejoin_event.dart';
part 'presence_room_ended_event.dart';
part 'queue_add_event.dart';
part 'queue_remove_event.dart';
part 'queue_reorder_event.dart';
part 'reaction_emoji_event.dart';
part 'voice_hand_raise_event.dart';
part 'voice_muted_event.dart';
part 'voice_speak_approved_event.dart';
part 'voice_speak_denied_event.dart';
part 'voice_speaking_event.dart';
part 'voice_unmuted_event.dart';

/// Base type for everything broadcast over a room's live event stream
/// (RoomEndpoint.subscribe). Sealed so client and server can pattern-match
/// exhaustively instead of routing on a "type" string — see
/// syncroom_master_prompt.md Section 8, adapted to Serverpod's Stream<T>
/// method streaming + session.messages pub/sub instead of a hand-rolled
/// WebSocket envelope.
sealed class RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  RoomEvent({
    required this.roomId,
    this.fromUserId,
    required this.createdAt,
  });

  _i2.UuidValue roomId;

  /// The user who caused this event, if any — null for system-originated
  /// events (room ended, listener count ticks, etc.).
  _i2.UuidValue? fromUserId;

  /// Set explicitly by the server at broadcast time — never trust a
  /// client-supplied timestamp for clock sync.
  DateTime createdAt;

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  RoomEvent copyWith({
    _i2.UuidValue? roomId,
    _i2.UuidValue? fromUserId,
    DateTime? createdAt,
  });
}

class _Undefined {}
