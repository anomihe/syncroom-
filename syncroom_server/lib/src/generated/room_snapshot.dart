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
import 'package:serverpod/serverpod.dart' as _i1;
import 'room.dart' as _i2;
import 'room_member.dart' as _i3;
import 'queue_item.dart' as _i4;
import 'track.dart' as _i5;
import 'chat_message.dart' as _i6;
import 'playback_state.dart' as _i7;
import 'package:syncroom_server/src/generated/protocol.dart' as _i8;

/// Full room state sent to a client right after subscribing or rejoining —
/// see the network resilience spec (Section 13). Not persisted itself.
abstract class RoomSnapshot
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  RoomSnapshot._({
    required this.room,
    required this.members,
    required this.queue,
    required this.tracks,
    required this.recentChat,
    this.playback,
  });

  factory RoomSnapshot({
    required _i2.Room room,
    required List<_i3.RoomMember> members,
    required List<_i4.QueueItem> queue,
    required List<_i5.Track> tracks,
    required List<_i6.ChatMessage> recentChat,
    _i7.PlaybackState? playback,
  }) = _RoomSnapshotImpl;

  factory RoomSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSnapshot(
      room: _i8.Protocol().deserialize<_i2.Room>(jsonSerialization['room']),
      members: _i8.Protocol().deserialize<List<_i3.RoomMember>>(
        jsonSerialization['members'],
      ),
      queue: _i8.Protocol().deserialize<List<_i4.QueueItem>>(
        jsonSerialization['queue'],
      ),
      tracks: _i8.Protocol().deserialize<List<_i5.Track>>(
        jsonSerialization['tracks'],
      ),
      recentChat: _i8.Protocol().deserialize<List<_i6.ChatMessage>>(
        jsonSerialization['recentChat'],
      ),
      playback: jsonSerialization['playback'] == null
          ? null
          : _i8.Protocol().deserialize<_i7.PlaybackState>(
              jsonSerialization['playback'],
            ),
    );
  }

  _i2.Room room;

  List<_i3.RoomMember> members;

  List<_i4.QueueItem> queue;

  /// Every [Track] referenced by [queue] or `room.lastPlayedTrackId` — the
  /// queue only carries track ids, so the client would otherwise have no
  /// way to render titles/art without an extra round trip.
  List<_i5.Track> tracks;

  List<_i6.ChatMessage> recentChat;

  _i7.PlaybackState? playback;

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoomSnapshot copyWith({
    _i2.Room? room,
    List<_i3.RoomMember>? members,
    List<_i4.QueueItem>? queue,
    List<_i5.Track>? tracks,
    List<_i6.ChatMessage>? recentChat,
    _i7.PlaybackState? playback,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJson(),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
      'queue': queue.toJson(valueToJson: (v) => v.toJson()),
      'tracks': tracks.toJson(valueToJson: (v) => v.toJson()),
      'recentChat': recentChat.toJson(valueToJson: (v) => v.toJson()),
      if (playback != null) 'playback': playback?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJsonForProtocol(),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'queue': queue.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'tracks': tracks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'recentChat': recentChat.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (playback != null) 'playback': playback?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomSnapshotImpl extends RoomSnapshot {
  _RoomSnapshotImpl({
    required _i2.Room room,
    required List<_i3.RoomMember> members,
    required List<_i4.QueueItem> queue,
    required List<_i5.Track> tracks,
    required List<_i6.ChatMessage> recentChat,
    _i7.PlaybackState? playback,
  }) : super._(
         room: room,
         members: members,
         queue: queue,
         tracks: tracks,
         recentChat: recentChat,
         playback: playback,
       );

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoomSnapshot copyWith({
    _i2.Room? room,
    List<_i3.RoomMember>? members,
    List<_i4.QueueItem>? queue,
    List<_i5.Track>? tracks,
    List<_i6.ChatMessage>? recentChat,
    Object? playback = _Undefined,
  }) {
    return RoomSnapshot(
      room: room ?? this.room.copyWith(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
      queue: queue ?? this.queue.map((e0) => e0.copyWith()).toList(),
      tracks: tracks ?? this.tracks.map((e0) => e0.copyWith()).toList(),
      recentChat:
          recentChat ?? this.recentChat.map((e0) => e0.copyWith()).toList(),
      playback: playback is _i7.PlaybackState?
          ? playback
          : this.playback?.copyWith(),
    );
  }
}
