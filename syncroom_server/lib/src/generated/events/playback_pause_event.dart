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

abstract class PlaybackPauseEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  PlaybackPauseEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.positionMs,
  });

  factory PlaybackPauseEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required double positionMs,
  }) = _PlaybackPauseEventImpl;

  factory PlaybackPauseEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaybackPauseEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      positionMs: (jsonSerialization['positionMs'] as num).toDouble(),
    );
  }

  double positionMs;

  /// Returns a shallow copy of this [PlaybackPauseEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  PlaybackPauseEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    double? positionMs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaybackPauseEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'positionMs': positionMs,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaybackPauseEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'positionMs': positionMs,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _PlaybackPauseEventImpl extends PlaybackPauseEvent {
  _PlaybackPauseEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required double positionMs,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         positionMs: positionMs,
       );

  /// Returns a shallow copy of this [PlaybackPauseEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  PlaybackPauseEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    double? positionMs,
  }) {
    return PlaybackPauseEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      positionMs: positionMs ?? this.positionMs,
    );
  }
}
