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

abstract class PlaybackPlayEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  PlaybackPlayEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.trackId,
    required this.positionMs,
    required this.serverTimeMs,
  });

  factory PlaybackPlayEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue trackId,
    required double positionMs,
    required double serverTimeMs,
  }) = _PlaybackPlayEventImpl;

  factory PlaybackPlayEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaybackPlayEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      trackId: _i2.UuidValueJsonExtension.fromJson(
        jsonSerialization['trackId'],
      ),
      positionMs: (jsonSerialization['positionMs'] as num).toDouble(),
      serverTimeMs: (jsonSerialization['serverTimeMs'] as num).toDouble(),
    );
  }

  _i2.UuidValue trackId;

  double positionMs;

  double serverTimeMs;

  /// Returns a shallow copy of this [PlaybackPlayEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  PlaybackPlayEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i2.UuidValue? trackId,
    double? positionMs,
    double? serverTimeMs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaybackPlayEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'trackId': trackId.toJson(),
      'positionMs': positionMs,
      'serverTimeMs': serverTimeMs,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaybackPlayEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'trackId': trackId.toJson(),
      'positionMs': positionMs,
      'serverTimeMs': serverTimeMs,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _PlaybackPlayEventImpl extends PlaybackPlayEvent {
  _PlaybackPlayEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue trackId,
    required double positionMs,
    required double serverTimeMs,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         trackId: trackId,
         positionMs: positionMs,
         serverTimeMs: serverTimeMs,
       );

  /// Returns a shallow copy of this [PlaybackPlayEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  PlaybackPlayEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i2.UuidValue? trackId,
    double? positionMs,
    double? serverTimeMs,
  }) {
    return PlaybackPlayEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      trackId: trackId ?? this.trackId,
      positionMs: positionMs ?? this.positionMs,
      serverTimeMs: serverTimeMs ?? this.serverTimeMs,
    );
  }
}
