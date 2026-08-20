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

/// Covers both user text messages and server-authored system notices
/// (e.g. "Chidi joined") — [type] tells the client which style to render
/// without a round-trip. fromUserId is null for system notices.
abstract class ChatMessageEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  ChatMessageEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.messageId,
    required this.content,
    required this.type,
    required this.sentAt,
  });

  factory ChatMessageEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue messageId,
    required String content,
    required _i3.ChatMessageType type,
    required DateTime sentAt,
  }) = _ChatMessageEventImpl;

  factory ChatMessageEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatMessageEvent(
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
      content: jsonSerialization['content'] as String,
      type: _i3.ChatMessageType.fromJson((jsonSerialization['type'] as String)),
      sentAt: _i2.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
    );
  }

  _i2.UuidValue messageId;

  String content;

  _i3.ChatMessageType type;

  DateTime sentAt;

  /// Returns a shallow copy of this [ChatMessageEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  ChatMessageEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i2.UuidValue? messageId,
    String? content,
    _i3.ChatMessageType? type,
    DateTime? sentAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChatMessageEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'messageId': messageId.toJson(),
      'content': content,
      'type': type.toJson(),
      'sentAt': sentAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChatMessageEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'messageId': messageId.toJson(),
      'content': content,
      'type': type.toJson(),
      'sentAt': sentAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _ChatMessageEventImpl extends ChatMessageEvent {
  _ChatMessageEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue messageId,
    required String content,
    required _i3.ChatMessageType type,
    required DateTime sentAt,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         messageId: messageId,
         content: content,
         type: type,
         sentAt: sentAt,
       );

  /// Returns a shallow copy of this [ChatMessageEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  ChatMessageEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i2.UuidValue? messageId,
    String? content,
    _i3.ChatMessageType? type,
    DateTime? sentAt,
  }) {
    return ChatMessageEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      messageId: messageId ?? this.messageId,
      content: content ?? this.content,
      type: type ?? this.type,
      sentAt: sentAt ?? this.sentAt,
    );
  }
}
