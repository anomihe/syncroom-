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
import 'enums/track_source.dart' as _i2;

/// [streamUrl] is only permanent for podcast/upload sources. YouTube stream
/// URLs expire (~6h) and are resolved fresh at play time — never persisted.
abstract class Track implements _i1.SerializableModel {
  Track._({
    this.id,
    required this.source,
    required this.sourceId,
    required this.title,
    this.artist,
    this.albumArt,
    required this.durationMs,
    this.streamUrl,
    DateTime? addedAt,
    required this.addedByUserId,
    this.bpm,
  }) : addedAt = addedAt ?? DateTime.now();

  factory Track({
    _i1.UuidValue? id,
    required _i2.TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    required int durationMs,
    String? streamUrl,
    DateTime? addedAt,
    required _i1.UuidValue addedByUserId,
    double? bpm,
  }) = _TrackImpl;

  factory Track.fromJson(Map<String, dynamic> jsonSerialization) {
    return Track(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      source: _i2.TrackSource.fromJson((jsonSerialization['source'] as String)),
      sourceId: jsonSerialization['sourceId'] as String,
      title: jsonSerialization['title'] as String,
      artist: jsonSerialization['artist'] as String?,
      albumArt: jsonSerialization['albumArt'] as String?,
      durationMs: jsonSerialization['durationMs'] as int,
      streamUrl: jsonSerialization['streamUrl'] as String?,
      addedAt: jsonSerialization['addedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['addedAt']),
      addedByUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['addedByUserId'],
      ),
      bpm: (jsonSerialization['bpm'] as num?)?.toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i2.TrackSource source;

  String sourceId;

  String title;

  String? artist;

  String? albumArt;

  int durationMs;

  String? streamUrl;

  DateTime addedAt;

  _i1.UuidValue addedByUserId;

  double? bpm;

  /// Returns a shallow copy of this [Track]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Track copyWith({
    _i1.UuidValue? id,
    _i2.TrackSource? source,
    String? sourceId,
    String? title,
    String? artist,
    String? albumArt,
    int? durationMs,
    String? streamUrl,
    DateTime? addedAt,
    _i1.UuidValue? addedByUserId,
    double? bpm,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Track',
      if (id != null) 'id': id?.toJson(),
      'source': source.toJson(),
      'sourceId': sourceId,
      'title': title,
      if (artist != null) 'artist': artist,
      if (albumArt != null) 'albumArt': albumArt,
      'durationMs': durationMs,
      if (streamUrl != null) 'streamUrl': streamUrl,
      'addedAt': addedAt.toJson(),
      'addedByUserId': addedByUserId.toJson(),
      if (bpm != null) 'bpm': bpm,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TrackImpl extends Track {
  _TrackImpl({
    _i1.UuidValue? id,
    required _i2.TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    required int durationMs,
    String? streamUrl,
    DateTime? addedAt,
    required _i1.UuidValue addedByUserId,
    double? bpm,
  }) : super._(
         id: id,
         source: source,
         sourceId: sourceId,
         title: title,
         artist: artist,
         albumArt: albumArt,
         durationMs: durationMs,
         streamUrl: streamUrl,
         addedAt: addedAt,
         addedByUserId: addedByUserId,
         bpm: bpm,
       );

  /// Returns a shallow copy of this [Track]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Track copyWith({
    Object? id = _Undefined,
    _i2.TrackSource? source,
    String? sourceId,
    String? title,
    Object? artist = _Undefined,
    Object? albumArt = _Undefined,
    int? durationMs,
    Object? streamUrl = _Undefined,
    DateTime? addedAt,
    _i1.UuidValue? addedByUserId,
    Object? bpm = _Undefined,
  }) {
    return Track(
      id: id is _i1.UuidValue? ? id : this.id,
      source: source ?? this.source,
      sourceId: sourceId ?? this.sourceId,
      title: title ?? this.title,
      artist: artist is String? ? artist : this.artist,
      albumArt: albumArt is String? ? albumArt : this.albumArt,
      durationMs: durationMs ?? this.durationMs,
      streamUrl: streamUrl is String? ? streamUrl : this.streamUrl,
      addedAt: addedAt ?? this.addedAt,
      addedByUserId: addedByUserId ?? this.addedByUserId,
      bpm: bpm is double? ? bpm : this.bpm,
    );
  }
}
