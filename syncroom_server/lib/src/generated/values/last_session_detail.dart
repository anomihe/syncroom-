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
import '../room_session.dart' as _i2;
import '../room.dart' as _i3;
import '../track.dart' as _i4;
import 'package:syncroom_server/src/generated/protocol.dart' as _i5;

/// Bundles a [RoomSession] with what the home screen's "Continue listening"
/// card needs to render (Section 17) — [RoomSession] only carries ids.
abstract class LastSessionDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  LastSessionDetail._({
    required this.session,
    required this.room,
    this.track,
    required this.activeListenerCount,
  });

  factory LastSessionDetail({
    required _i2.RoomSession session,
    required _i3.Room room,
    _i4.Track? track,
    required int activeListenerCount,
  }) = _LastSessionDetailImpl;

  factory LastSessionDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return LastSessionDetail(
      session: _i5.Protocol().deserialize<_i2.RoomSession>(
        jsonSerialization['session'],
      ),
      room: _i5.Protocol().deserialize<_i3.Room>(jsonSerialization['room']),
      track: jsonSerialization['track'] == null
          ? null
          : _i5.Protocol().deserialize<_i4.Track>(jsonSerialization['track']),
      activeListenerCount: jsonSerialization['activeListenerCount'] as int,
    );
  }

  _i2.RoomSession session;

  _i3.Room room;

  _i4.Track? track;

  int activeListenerCount;

  /// Returns a shallow copy of this [LastSessionDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  LastSessionDetail copyWith({
    _i2.RoomSession? session,
    _i3.Room? room,
    _i4.Track? track,
    int? activeListenerCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LastSessionDetail',
      'session': session.toJson(),
      'room': room.toJson(),
      if (track != null) 'track': track?.toJson(),
      'activeListenerCount': activeListenerCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LastSessionDetail',
      'session': session.toJsonForProtocol(),
      'room': room.toJsonForProtocol(),
      if (track != null) 'track': track?.toJsonForProtocol(),
      'activeListenerCount': activeListenerCount,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LastSessionDetailImpl extends LastSessionDetail {
  _LastSessionDetailImpl({
    required _i2.RoomSession session,
    required _i3.Room room,
    _i4.Track? track,
    required int activeListenerCount,
  }) : super._(
         session: session,
         room: room,
         track: track,
         activeListenerCount: activeListenerCount,
       );

  /// Returns a shallow copy of this [LastSessionDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  LastSessionDetail copyWith({
    _i2.RoomSession? session,
    _i3.Room? room,
    Object? track = _Undefined,
    int? activeListenerCount,
  }) {
    return LastSessionDetail(
      session: session ?? this.session.copyWith(),
      room: room ?? this.room.copyWith(),
      track: track is _i4.Track? ? track : this.track?.copyWith(),
      activeListenerCount: activeListenerCount ?? this.activeListenerCount,
    );
  }
}
