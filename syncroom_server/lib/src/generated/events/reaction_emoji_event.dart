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

/// Floating emoji — client animates it upward over the room screen.
abstract class ReactionEmojiEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  ReactionEmojiEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.emoji,
    required this.fromDisplayName,
  });

  factory ReactionEmojiEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required String emoji,
    required String fromDisplayName,
  }) = _ReactionEmojiEventImpl;

  factory ReactionEmojiEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReactionEmojiEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      emoji: jsonSerialization['emoji'] as String,
      fromDisplayName: jsonSerialization['fromDisplayName'] as String,
    );
  }

  String emoji;

  String fromDisplayName;

  /// Returns a shallow copy of this [ReactionEmojiEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  ReactionEmojiEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    String? emoji,
    String? fromDisplayName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReactionEmojiEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'emoji': emoji,
      'fromDisplayName': fromDisplayName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReactionEmojiEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'emoji': emoji,
      'fromDisplayName': fromDisplayName,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _ReactionEmojiEventImpl extends ReactionEmojiEvent {
  _ReactionEmojiEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required String emoji,
    required String fromDisplayName,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         emoji: emoji,
         fromDisplayName: fromDisplayName,
       );

  /// Returns a shallow copy of this [ReactionEmojiEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  ReactionEmojiEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    String? emoji,
    String? fromDisplayName,
  }) {
    return ReactionEmojiEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      emoji: emoji ?? this.emoji,
      fromDisplayName: fromDisplayName ?? this.fromDisplayName,
    );
  }
}
