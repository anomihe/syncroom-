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

abstract class QueueRemoveEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  QueueRemoveEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.queueItemId,
  });

  factory QueueRemoveEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue queueItemId,
  }) = _QueueRemoveEventImpl;

  factory QueueRemoveEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueRemoveEvent(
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
    );
  }

  _i2.UuidValue queueItemId;

  /// Returns a shallow copy of this [QueueRemoveEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  QueueRemoveEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i2.UuidValue? queueItemId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueRemoveEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'queueItemId': queueItemId.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueRemoveEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'queueItemId': queueItemId.toJson(),
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _QueueRemoveEventImpl extends QueueRemoveEvent {
  _QueueRemoveEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue queueItemId,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         queueItemId: queueItemId,
       );

  /// Returns a shallow copy of this [QueueRemoveEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  QueueRemoveEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i2.UuidValue? queueItemId,
  }) {
    return QueueRemoveEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      queueItemId: queueItemId ?? this.queueItemId,
    );
  }
}
