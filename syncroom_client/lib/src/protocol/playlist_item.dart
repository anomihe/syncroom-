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

abstract class PlaylistItem implements _i1.SerializableModel {
  PlaylistItem._({
    this.id,
    required this.playlistId,
    required this.trackId,
    required this.position,
    DateTime? addedAt,
  }) : addedAt = addedAt ?? DateTime.now();

  factory PlaylistItem({
    _i1.UuidValue? id,
    required _i1.UuidValue playlistId,
    required _i1.UuidValue trackId,
    required int position,
    DateTime? addedAt,
  }) = _PlaylistItemImpl;

  factory PlaylistItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaylistItem(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      playlistId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['playlistId'],
      ),
      trackId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['trackId'],
      ),
      position: jsonSerialization['position'] as int,
      addedAt: jsonSerialization['addedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['addedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i1.UuidValue playlistId;

  _i1.UuidValue trackId;

  int position;

  DateTime addedAt;

  /// Returns a shallow copy of this [PlaylistItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PlaylistItem copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? playlistId,
    _i1.UuidValue? trackId,
    int? position,
    DateTime? addedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaylistItem',
      if (id != null) 'id': id?.toJson(),
      'playlistId': playlistId.toJson(),
      'trackId': trackId.toJson(),
      'position': position,
      'addedAt': addedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlaylistItemImpl extends PlaylistItem {
  _PlaylistItemImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue playlistId,
    required _i1.UuidValue trackId,
    required int position,
    DateTime? addedAt,
  }) : super._(
         id: id,
         playlistId: playlistId,
         trackId: trackId,
         position: position,
         addedAt: addedAt,
       );

  /// Returns a shallow copy of this [PlaylistItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PlaylistItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? playlistId,
    _i1.UuidValue? trackId,
    int? position,
    DateTime? addedAt,
  }) {
    return PlaylistItem(
      id: id is _i1.UuidValue? ? id : this.id,
      playlistId: playlistId ?? this.playlistId,
      trackId: trackId ?? this.trackId,
      position: position ?? this.position,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}
