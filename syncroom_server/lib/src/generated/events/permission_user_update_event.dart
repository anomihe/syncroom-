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

abstract class PermissionUserUpdateEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  PermissionUserUpdateEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.targetUserId,
    required this.overrides,
  });

  factory PermissionUserUpdateEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue targetUserId,
    required Map<String, bool> overrides,
  }) = _PermissionUserUpdateEventImpl;

  factory PermissionUserUpdateEvent.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PermissionUserUpdateEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      targetUserId: _i2.UuidValueJsonExtension.fromJson(
        jsonSerialization['targetUserId'],
      ),
      overrides: _i6.Protocol().deserialize<Map<String, bool>>(
        jsonSerialization['overrides'],
      ),
    );
  }

  _i2.UuidValue targetUserId;

  Map<String, bool> overrides;

  /// Returns a shallow copy of this [PermissionUserUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  PermissionUserUpdateEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i2.UuidValue? targetUserId,
    Map<String, bool>? overrides,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PermissionUserUpdateEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'targetUserId': targetUserId.toJson(),
      'overrides': overrides.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PermissionUserUpdateEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'targetUserId': targetUserId.toJson(),
      'overrides': overrides.toJson(),
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _PermissionUserUpdateEventImpl extends PermissionUserUpdateEvent {
  _PermissionUserUpdateEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i2.UuidValue targetUserId,
    required Map<String, bool> overrides,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         targetUserId: targetUserId,
         overrides: overrides,
       );

  /// Returns a shallow copy of this [PermissionUserUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  PermissionUserUpdateEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i2.UuidValue? targetUserId,
    Map<String, bool>? overrides,
  }) {
    return PermissionUserUpdateEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      targetUserId: targetUserId ?? this.targetUserId,
      overrides:
          overrides ??
          this.overrides.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
    );
  }
}
