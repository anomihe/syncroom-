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

/// fromUserId reconnected after being away.
abstract class PresenceRejoinEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  PresenceRejoinEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.wasAwayMs,
  });

  factory PresenceRejoinEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required int wasAwayMs,
  }) = _PresenceRejoinEventImpl;

  factory PresenceRejoinEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PresenceRejoinEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      wasAwayMs: jsonSerialization['wasAwayMs'] as int,
    );
  }

  int wasAwayMs;

  /// Returns a shallow copy of this [PresenceRejoinEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  PresenceRejoinEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    int? wasAwayMs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PresenceRejoinEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'wasAwayMs': wasAwayMs,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PresenceRejoinEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'wasAwayMs': wasAwayMs,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _PresenceRejoinEventImpl extends PresenceRejoinEvent {
  _PresenceRejoinEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required int wasAwayMs,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         wasAwayMs: wasAwayMs,
       );

  /// Returns a shallow copy of this [PresenceRejoinEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  PresenceRejoinEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    int? wasAwayMs,
  }) {
    return PresenceRejoinEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      wasAwayMs: wasAwayMs ?? this.wasAwayMs,
    );
  }
}
