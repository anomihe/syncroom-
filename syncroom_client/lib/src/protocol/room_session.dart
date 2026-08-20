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

/// Last known playback position for a user in a room, updated by a client
/// heartbeat. Powers the "Continue listening" resume card.
abstract class RoomSession implements _i1.SerializableModel {
  RoomSession._({
    this.id,
    required this.roomId,
    required this.userId,
    this.lastTrackId,
    this.lastPositionMs,
    DateTime? lastActiveAt,
  }) : lastActiveAt = lastActiveAt ?? DateTime.now();

  factory RoomSession({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    _i1.UuidValue? lastTrackId,
    double? lastPositionMs,
    DateTime? lastActiveAt,
  }) = _RoomSessionImpl;

  factory RoomSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSession(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      userId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      lastTrackId: jsonSerialization['lastTrackId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['lastTrackId'],
            ),
      lastPositionMs: (jsonSerialization['lastPositionMs'] as num?)?.toDouble(),
      lastActiveAt: jsonSerialization['lastActiveAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastActiveAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i1.UuidValue roomId;

  _i1.UuidValue userId;

  _i1.UuidValue? lastTrackId;

  double? lastPositionMs;

  DateTime lastActiveAt;

  /// Returns a shallow copy of this [RoomSession]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoomSession copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    _i1.UuidValue? lastTrackId,
    double? lastPositionMs,
    DateTime? lastActiveAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSession',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      if (lastTrackId != null) 'lastTrackId': lastTrackId?.toJson(),
      if (lastPositionMs != null) 'lastPositionMs': lastPositionMs,
      'lastActiveAt': lastActiveAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomSessionImpl extends RoomSession {
  _RoomSessionImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    _i1.UuidValue? lastTrackId,
    double? lastPositionMs,
    DateTime? lastActiveAt,
  }) : super._(
         id: id,
         roomId: roomId,
         userId: userId,
         lastTrackId: lastTrackId,
         lastPositionMs: lastPositionMs,
         lastActiveAt: lastActiveAt,
       );

  /// Returns a shallow copy of this [RoomSession]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoomSession copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    Object? lastTrackId = _Undefined,
    Object? lastPositionMs = _Undefined,
    DateTime? lastActiveAt,
  }) {
    return RoomSession(
      id: id is _i1.UuidValue? ? id : this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      lastTrackId: lastTrackId is _i1.UuidValue?
          ? lastTrackId
          : this.lastTrackId,
      lastPositionMs: lastPositionMs is double?
          ? lastPositionMs
          : this.lastPositionMs,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
    );
  }
}
