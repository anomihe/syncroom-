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
import 'enums/dj_action_type.dart' as _i2;

/// One row per DJ booth action in a room — crossfade moves, tempo syncs,
/// track loads. Backs [DjEndpoint.getAnalyticsSummary].
abstract class DjSessionEvent implements _i1.SerializableModel {
  DjSessionEvent._({
    this.id,
    required this.roomId,
    required this.userId,
    required this.actionType,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory DjSessionEvent({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required _i2.DjActionType actionType,
    DateTime? createdAt,
  }) = _DjSessionEventImpl;

  factory DjSessionEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return DjSessionEvent(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      userId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      actionType: _i2.DjActionType.fromJson(
        (jsonSerialization['actionType'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i1.UuidValue roomId;

  _i1.UuidValue userId;

  _i2.DjActionType actionType;

  DateTime createdAt;

  /// Returns a shallow copy of this [DjSessionEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DjSessionEvent copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    _i2.DjActionType? actionType,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DjSessionEvent',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'actionType': actionType.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DjSessionEventImpl extends DjSessionEvent {
  _DjSessionEventImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required _i2.DjActionType actionType,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         userId: userId,
         actionType: actionType,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DjSessionEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DjSessionEvent copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    _i2.DjActionType? actionType,
    DateTime? createdAt,
  }) {
    return DjSessionEvent(
      id: id is _i1.UuidValue? ? id : this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      actionType: actionType ?? this.actionType,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
