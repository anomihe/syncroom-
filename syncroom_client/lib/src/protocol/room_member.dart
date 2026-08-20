/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'enums/member_role.dart' as _i2;
import 'enums/member_presence_status.dart' as _i3;
import 'package:syncroom_client/src/protocol/protocol.dart' as _i4;

/// One row per (room, user). Kept across disconnects with [presenceStatus]
/// tracking network state — see the network resilience spec (Section 13).
abstract class RoomMember implements _i1.SerializableModel {
  RoomMember._({
    this.id,
    required this.roomId,
    required this.userId,
    required this.role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    this.leftAt,
    bool? hasPaidEntry,
    this.overridePermissions,
    required this.presenceStatus,
    this.disconnectedAt,
    this.lastKnownPositionMs,
  }) : isMuted = isMuted ?? true,
       isDeafened = isDeafened ?? false,
       hasRaisedHand = hasRaisedHand ?? false,
       joinedAt = joinedAt ?? DateTime.now(),
       hasPaidEntry = hasPaidEntry ?? false;

  factory RoomMember({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required _i2.MemberRole role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    DateTime? leftAt,
    bool? hasPaidEntry,
    Map<String, bool>? overridePermissions,
    required _i3.MemberPresenceStatus presenceStatus,
    DateTime? disconnectedAt,
    double? lastKnownPositionMs,
  }) = _RoomMemberImpl;

  factory RoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomMember(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      userId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      role: _i2.MemberRole.fromJson((jsonSerialization['role'] as String)),
      isMuted: jsonSerialization['isMuted'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isMuted']),
      isDeafened: jsonSerialization['isDeafened'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isDeafened']),
      hasRaisedHand: jsonSerialization['hasRaisedHand'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasRaisedHand']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      leftAt: jsonSerialization['leftAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['leftAt']),
      hasPaidEntry: jsonSerialization['hasPaidEntry'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasPaidEntry']),
      overridePermissions: jsonSerialization['overridePermissions'] == null
          ? null
          : _i4.Protocol().deserialize<Map<String, bool>>(
              jsonSerialization['overridePermissions'],
            ),
      presenceStatus: _i3.MemberPresenceStatus.fromJson(
        (jsonSerialization['presenceStatus'] as String),
      ),
      disconnectedAt: jsonSerialization['disconnectedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['disconnectedAt'],
            ),
      lastKnownPositionMs: (jsonSerialization['lastKnownPositionMs'] as num?)
          ?.toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i1.UuidValue roomId;

  _i1.UuidValue userId;

  _i2.MemberRole role;

  bool isMuted;

  bool isDeafened;

  bool hasRaisedHand;

  DateTime joinedAt;

  DateTime? leftAt;

  bool hasPaidEntry;

  Map<String, bool>? overridePermissions;

  _i3.MemberPresenceStatus presenceStatus;

  DateTime? disconnectedAt;

  double? lastKnownPositionMs;

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoomMember copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    _i2.MemberRole? role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    DateTime? leftAt,
    bool? hasPaidEntry,
    Map<String, bool>? overridePermissions,
    _i3.MemberPresenceStatus? presenceStatus,
    DateTime? disconnectedAt,
    double? lastKnownPositionMs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'role': role.toJson(),
      'isMuted': isMuted,
      'isDeafened': isDeafened,
      'hasRaisedHand': hasRaisedHand,
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
      'hasPaidEntry': hasPaidEntry,
      if (overridePermissions != null)
        'overridePermissions': overridePermissions?.toJson(),
      'presenceStatus': presenceStatus.toJson(),
      if (disconnectedAt != null) 'disconnectedAt': disconnectedAt?.toJson(),
      if (lastKnownPositionMs != null)
        'lastKnownPositionMs': lastKnownPositionMs,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomMemberImpl extends RoomMember {
  _RoomMemberImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required _i2.MemberRole role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    DateTime? leftAt,
    bool? hasPaidEntry,
    Map<String, bool>? overridePermissions,
    required _i3.MemberPresenceStatus presenceStatus,
    DateTime? disconnectedAt,
    double? lastKnownPositionMs,
  }) : super._(
         id: id,
         roomId: roomId,
         userId: userId,
         role: role,
         isMuted: isMuted,
         isDeafened: isDeafened,
         hasRaisedHand: hasRaisedHand,
         joinedAt: joinedAt,
         leftAt: leftAt,
         hasPaidEntry: hasPaidEntry,
         overridePermissions: overridePermissions,
         presenceStatus: presenceStatus,
         disconnectedAt: disconnectedAt,
         lastKnownPositionMs: lastKnownPositionMs,
       );

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoomMember copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    _i2.MemberRole? role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    Object? leftAt = _Undefined,
    bool? hasPaidEntry,
    Object? overridePermissions = _Undefined,
    _i3.MemberPresenceStatus? presenceStatus,
    Object? disconnectedAt = _Undefined,
    Object? lastKnownPositionMs = _Undefined,
  }) {
    return RoomMember(
      id: id is _i1.UuidValue? ? id : this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      isMuted: isMuted ?? this.isMuted,
      isDeafened: isDeafened ?? this.isDeafened,
      hasRaisedHand: hasRaisedHand ?? this.hasRaisedHand,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt is DateTime? ? leftAt : this.leftAt,
      hasPaidEntry: hasPaidEntry ?? this.hasPaidEntry,
      overridePermissions: overridePermissions is Map<String, bool>?
          ? overridePermissions
          : this.overridePermissions?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      presenceStatus: presenceStatus ?? this.presenceStatus,
      disconnectedAt: disconnectedAt is DateTime?
          ? disconnectedAt
          : this.disconnectedAt,
      lastKnownPositionMs: lastKnownPositionMs is double?
          ? lastKnownPositionMs
          : this.lastKnownPositionMs,
    );
  }
}
