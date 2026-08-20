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

abstract class PresenceHostChangedEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  PresenceHostChangedEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.newHostUserId,
  });

  factory PresenceHostChangedEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue newHostUserId,
  }) = _PresenceHostChangedEventImpl;

  factory PresenceHostChangedEvent.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PresenceHostChangedEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      newHostUserId: _i2.UuidValueJsonExtension.fromJson(
        jsonSerialization['newHostUserId'],
      ),
    );
  }

  _i2.UuidValue newHostUserId;

  /// Returns a shallow copy of this [PresenceHostChangedEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  PresenceHostChangedEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i2.UuidValue? newHostUserId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PresenceHostChangedEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'newHostUserId': newHostUserId.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PresenceHostChangedEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'newHostUserId': newHostUserId.toJson(),
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _PresenceHostChangedEventImpl extends PresenceHostChangedEvent {
  _PresenceHostChangedEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue newHostUserId,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         newHostUserId: newHostUserId,
       );

  /// Returns a shallow copy of this [PresenceHostChangedEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  PresenceHostChangedEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i2.UuidValue? newHostUserId,
  }) {
    return PresenceHostChangedEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      newHostUserId: newHostUserId ?? this.newHostUserId,
    );
  }
}
