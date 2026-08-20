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

/// fromUserId is the host who deleted the message.
abstract class ChatDeletedEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  ChatDeletedEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.messageId,
  });

  factory ChatDeletedEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue messageId,
  }) = _ChatDeletedEventImpl;

  factory ChatDeletedEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatDeletedEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      messageId: _i2.UuidValueJsonExtension.fromJson(
        jsonSerialization['messageId'],
      ),
    );
  }

  _i2.UuidValue messageId;

  /// Returns a shallow copy of this [ChatDeletedEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  ChatDeletedEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i2.UuidValue? messageId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChatDeletedEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'messageId': messageId.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChatDeletedEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'messageId': messageId.toJson(),
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _ChatDeletedEventImpl extends ChatDeletedEvent {
  _ChatDeletedEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue messageId,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         messageId: messageId,
       );

  /// Returns a shallow copy of this [ChatDeletedEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  ChatDeletedEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i2.UuidValue? messageId,
  }) {
    return ChatDeletedEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      messageId: messageId ?? this.messageId,
    );
  }
}
