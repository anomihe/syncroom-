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
import 'values/dj_set_analytics.dart' as _i2;
import 'package:syncroom_client/src/protocol/protocol.dart' as _i3;

/// Desktop DJ booth session — v2 feature, table created now so the schema
/// is stable ahead of time.
abstract class DJSet implements _i1.SerializableModel {
  DJSet._({
    this.id,
    required this.hostId,
    required this.roomId,
    DateTime? startedAt,
    this.endedAt,
    required this.trackIds,
    required this.analytics,
  }) : startedAt = startedAt ?? DateTime.now();

  factory DJSet({
    _i1.UuidValue? id,
    required _i1.UuidValue hostId,
    required _i1.UuidValue roomId,
    DateTime? startedAt,
    DateTime? endedAt,
    required List<String> trackIds,
    required _i2.DJSetAnalytics analytics,
  }) = _DJSetImpl;

  factory DJSet.fromJson(Map<String, dynamic> jsonSerialization) {
    return DJSet(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      hostId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['hostId']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      trackIds: _i3.Protocol().deserialize<List<String>>(
        jsonSerialization['trackIds'],
      ),
      analytics: _i3.Protocol().deserialize<_i2.DJSetAnalytics>(
        jsonSerialization['analytics'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i1.UuidValue hostId;

  _i1.UuidValue roomId;

  DateTime startedAt;

  DateTime? endedAt;

  List<String> trackIds;

  _i2.DJSetAnalytics analytics;

  /// Returns a shallow copy of this [DJSet]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DJSet copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? hostId,
    _i1.UuidValue? roomId,
    DateTime? startedAt,
    DateTime? endedAt,
    List<String>? trackIds,
    _i2.DJSetAnalytics? analytics,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DJSet',
      if (id != null) 'id': id?.toJson(),
      'hostId': hostId.toJson(),
      'roomId': roomId.toJson(),
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'trackIds': trackIds.toJson(),
      'analytics': analytics.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DJSetImpl extends DJSet {
  _DJSetImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue hostId,
    required _i1.UuidValue roomId,
    DateTime? startedAt,
    DateTime? endedAt,
    required List<String> trackIds,
    required _i2.DJSetAnalytics analytics,
  }) : super._(
         id: id,
         hostId: hostId,
         roomId: roomId,
         startedAt: startedAt,
         endedAt: endedAt,
         trackIds: trackIds,
         analytics: analytics,
       );

  /// Returns a shallow copy of this [DJSet]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DJSet copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? hostId,
    _i1.UuidValue? roomId,
    DateTime? startedAt,
    Object? endedAt = _Undefined,
    List<String>? trackIds,
    _i2.DJSetAnalytics? analytics,
  }) {
    return DJSet(
      id: id is _i1.UuidValue? ? id : this.id,
      hostId: hostId ?? this.hostId,
      roomId: roomId ?? this.roomId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt is DateTime? ? endedAt : this.endedAt,
      trackIds: trackIds ?? this.trackIds.map((e0) => e0).toList(),
      analytics: analytics ?? this.analytics.copyWith(),
    );
  }
}
