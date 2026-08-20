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

abstract class QueueItem implements _i1.SerializableModel {
  QueueItem._({
    this.id,
    required this.roomId,
    required this.trackId,
    required this.position,
    required this.addedByUserId,
    DateTime? addedAt,
    bool? played,
  }) : addedAt = addedAt ?? DateTime.now(),
       played = played ?? false;

  factory QueueItem({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue trackId,
    required int position,
    required _i1.UuidValue addedByUserId,
    DateTime? addedAt,
    bool? played,
  }) = _QueueItemImpl;

  factory QueueItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueItem(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      trackId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['trackId'],
      ),
      position: jsonSerialization['position'] as int,
      addedByUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['addedByUserId'],
      ),
      addedAt: jsonSerialization['addedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['addedAt']),
      played: jsonSerialization['played'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['played']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i1.UuidValue roomId;

  _i1.UuidValue trackId;

  int position;

  _i1.UuidValue addedByUserId;

  DateTime addedAt;

  bool played;

  /// Returns a shallow copy of this [QueueItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  QueueItem copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? roomId,
    _i1.UuidValue? trackId,
    int? position,
    _i1.UuidValue? addedByUserId,
    DateTime? addedAt,
    bool? played,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueItem',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'trackId': trackId.toJson(),
      'position': position,
      'addedByUserId': addedByUserId.toJson(),
      'addedAt': addedAt.toJson(),
      'played': played,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueItemImpl extends QueueItem {
  _QueueItemImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue trackId,
    required int position,
    required _i1.UuidValue addedByUserId,
    DateTime? addedAt,
    bool? played,
  }) : super._(
         id: id,
         roomId: roomId,
         trackId: trackId,
         position: position,
         addedByUserId: addedByUserId,
         addedAt: addedAt,
         played: played,
       );

  /// Returns a shallow copy of this [QueueItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  QueueItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? roomId,
    _i1.UuidValue? trackId,
    int? position,
    _i1.UuidValue? addedByUserId,
    DateTime? addedAt,
    bool? played,
  }) {
    return QueueItem(
      id: id is _i1.UuidValue? ? id : this.id,
      roomId: roomId ?? this.roomId,
      trackId: trackId ?? this.trackId,
      position: position ?? this.position,
      addedByUserId: addedByUserId ?? this.addedByUserId,
      addedAt: addedAt ?? this.addedAt,
      played: played ?? this.played,
    );
  }
}
