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

/// fromUserId's avatar should gray out client-side — see network resilience
/// spec (Section 13). Fired on Level 2/3 disconnect, not on brief blips.
abstract class PresenceAwayEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  PresenceAwayEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
  });

  factory PresenceAwayEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
  }) = _PresenceAwayEventImpl;

  factory PresenceAwayEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PresenceAwayEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// Returns a shallow copy of this [PresenceAwayEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  PresenceAwayEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PresenceAwayEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PresenceAwayEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _PresenceAwayEventImpl extends PresenceAwayEvent {
  _PresenceAwayEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PresenceAwayEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  PresenceAwayEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
  }) {
    return PresenceAwayEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
