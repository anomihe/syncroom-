/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

part of 'room_event.dart';

abstract class PlaybackTrackChangedEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  PlaybackTrackChangedEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.track,
    required this.positionMs,
  });

  factory PlaybackTrackChangedEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i7.Track track,
    required double positionMs,
  }) = _PlaybackTrackChangedEventImpl;

  factory PlaybackTrackChangedEvent.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PlaybackTrackChangedEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      track: _i6.Protocol().deserialize<_i7.Track>(jsonSerialization['track']),
      positionMs: (jsonSerialization['positionMs'] as num).toDouble(),
    );
  }

  _i7.Track track;

  double positionMs;

  /// Returns a shallow copy of this [PlaybackTrackChangedEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  PlaybackTrackChangedEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i7.Track? track,
    double? positionMs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaybackTrackChangedEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'track': track.toJson(),
      'positionMs': positionMs,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaybackTrackChangedEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'track': track.toJsonForProtocol(),
      'positionMs': positionMs,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _PlaybackTrackChangedEventImpl extends PlaybackTrackChangedEvent {
  _PlaybackTrackChangedEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i7.Track track,
    required double positionMs,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         track: track,
         positionMs: positionMs,
       );

  /// Returns a shallow copy of this [PlaybackTrackChangedEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  PlaybackTrackChangedEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i7.Track? track,
    double? positionMs,
  }) {
    return PlaybackTrackChangedEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      track: track ?? this.track.copyWith(),
      positionMs: positionMs ?? this.positionMs,
    );
  }
}
