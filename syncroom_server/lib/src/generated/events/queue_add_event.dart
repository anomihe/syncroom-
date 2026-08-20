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

abstract class QueueAddEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  QueueAddEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.queueItemId,
    required this.track,
    required this.position,
  });

  factory QueueAddEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue queueItemId,
    required _i7.Track track,
    required int position,
  }) = _QueueAddEventImpl;

  factory QueueAddEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueAddEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      queueItemId: _i2.UuidValueJsonExtension.fromJson(
        jsonSerialization['queueItemId'],
      ),
      track: _i6.Protocol().deserialize<_i7.Track>(jsonSerialization['track']),
      position: jsonSerialization['position'] as int,
    );
  }

  _i2.UuidValue queueItemId;

  _i7.Track track;

  int position;

  /// Returns a shallow copy of this [QueueAddEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  QueueAddEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i2.UuidValue? queueItemId,
    _i7.Track? track,
    int? position,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueAddEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'queueItemId': queueItemId.toJson(),
      'track': track.toJson(),
      'position': position,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueAddEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'queueItemId': queueItemId.toJson(),
      'track': track.toJsonForProtocol(),
      'position': position,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _QueueAddEventImpl extends QueueAddEvent {
  _QueueAddEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue queueItemId,
    required _i7.Track track,
    required int position,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         queueItemId: queueItemId,
         track: track,
         position: position,
       );

  /// Returns a shallow copy of this [QueueAddEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  QueueAddEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i2.UuidValue? queueItemId,
    _i7.Track? track,
    int? position,
  }) {
    return QueueAddEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      queueItemId: queueItemId ?? this.queueItemId,
      track: track ?? this.track.copyWith(),
      position: position ?? this.position,
    );
  }
}
