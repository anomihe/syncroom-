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

/// fromUserId is the host/co-host who removed them; [kickedUserId] is who
/// was removed — see syncroom_master_prompt.md's presence table
/// ("Kicked by host" -> "You were removed from this room" screen).
abstract class PresenceKickedEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  PresenceKickedEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.kickedUserId,
  });

  factory PresenceKickedEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue kickedUserId,
  }) = _PresenceKickedEventImpl;

  factory PresenceKickedEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PresenceKickedEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      kickedUserId: _i2.UuidValueJsonExtension.fromJson(
        jsonSerialization['kickedUserId'],
      ),
    );
  }

  _i2.UuidValue kickedUserId;

  /// Returns a shallow copy of this [PresenceKickedEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  PresenceKickedEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i2.UuidValue? kickedUserId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PresenceKickedEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'kickedUserId': kickedUserId.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PresenceKickedEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'kickedUserId': kickedUserId.toJson(),
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _PresenceKickedEventImpl extends PresenceKickedEvent {
  _PresenceKickedEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue kickedUserId,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         kickedUserId: kickedUserId,
       );

  /// Returns a shallow copy of this [PresenceKickedEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  PresenceKickedEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i2.UuidValue? kickedUserId,
  }) {
    return PresenceKickedEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      kickedUserId: kickedUserId ?? this.kickedUserId,
    );
  }
}
