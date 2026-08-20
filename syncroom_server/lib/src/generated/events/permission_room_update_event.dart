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

abstract class PermissionRoomUpdateEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  PermissionRoomUpdateEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.permissions,
  });

  factory PermissionRoomUpdateEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i5.RoomPermissions permissions,
  }) = _PermissionRoomUpdateEventImpl;

  factory PermissionRoomUpdateEvent.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PermissionRoomUpdateEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      permissions: _i6.Protocol().deserialize<_i5.RoomPermissions>(
        jsonSerialization['permissions'],
      ),
    );
  }

  _i5.RoomPermissions permissions;

  /// Returns a shallow copy of this [PermissionRoomUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  PermissionRoomUpdateEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    _i5.RoomPermissions? permissions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PermissionRoomUpdateEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'permissions': permissions.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PermissionRoomUpdateEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'permissions': permissions.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _PermissionRoomUpdateEventImpl extends PermissionRoomUpdateEvent {
  _PermissionRoomUpdateEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required _i5.RoomPermissions permissions,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         permissions: permissions,
       );

  /// Returns a shallow copy of this [PermissionRoomUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  PermissionRoomUpdateEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    _i5.RoomPermissions? permissions,
  }) {
    return PermissionRoomUpdateEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      permissions: permissions ?? this.permissions.copyWith(),
    );
  }
}
