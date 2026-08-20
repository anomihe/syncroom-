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

abstract class QueueReorderEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  QueueReorderEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.queueItemId,
    required this.newPosition,
  });

  factory QueueReorderEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue queueItemId,
    required int newPosition,
  }) = _QueueReorderEventImpl;

  factory QueueReorderEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueReorderEvent(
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
      newPosition: jsonSerialization['newPosition'] as int,
    );
  }

  _i2.UuidValue queueItemId;

  int newPosition;

  /// Returns a shallow copy of this [QueueReorderEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  QueueReorderEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i2.UuidValue? queueItemId,
    int? newPosition,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueReorderEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'queueItemId': queueItemId.toJson(),
      'newPosition': newPosition,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueReorderEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'queueItemId': queueItemId.toJson(),
      'newPosition': newPosition,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _QueueReorderEventImpl extends QueueReorderEvent {
  _QueueReorderEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue queueItemId,
    required int newPosition,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         queueItemId: queueItemId,
         newPosition: newPosition,
       );

  /// Returns a shallow copy of this [QueueReorderEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  QueueReorderEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i2.UuidValue? queueItemId,
    int? newPosition,
  }) {
    return QueueReorderEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      queueItemId: queueItemId ?? this.queueItemId,
      newPosition: newPosition ?? this.newPosition,
    );
  }
}
