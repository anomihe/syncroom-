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
import 'package:serverpod/serverpod.dart' as _i1;
import '../playlist.dart' as _i2;
import '../playlist_item.dart' as _i3;
import '../track.dart' as _i4;
import 'package:syncroom_server/src/generated/protocol.dart' as _i5;

/// A [Playlist] bundled with its items and their resolved [Track] objects —
/// mirrors how [RoomSnapshot] bundles a room's queue, for the same reason:
/// [PlaylistItem] only carries a `trackId`.
abstract class PlaylistDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  PlaylistDetail._({
    required this.playlist,
    required this.items,
    required this.tracks,
  });

  factory PlaylistDetail({
    required _i2.Playlist playlist,
    required List<_i3.PlaylistItem> items,
    required List<_i4.Track> tracks,
  }) = _PlaylistDetailImpl;

  factory PlaylistDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaylistDetail(
      playlist: _i5.Protocol().deserialize<_i2.Playlist>(
        jsonSerialization['playlist'],
      ),
      items: _i5.Protocol().deserialize<List<_i3.PlaylistItem>>(
        jsonSerialization['items'],
      ),
      tracks: _i5.Protocol().deserialize<List<_i4.Track>>(
        jsonSerialization['tracks'],
      ),
    );
  }

  _i2.Playlist playlist;

  List<_i3.PlaylistItem> items;

  List<_i4.Track> tracks;

  /// Returns a shallow copy of this [PlaylistDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PlaylistDetail copyWith({
    _i2.Playlist? playlist,
    List<_i3.PlaylistItem>? items,
    List<_i4.Track>? tracks,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaylistDetail',
      'playlist': playlist.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'tracks': tracks.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaylistDetail',
      'playlist': playlist.toJsonForProtocol(),
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'tracks': tracks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _PlaylistDetailImpl extends PlaylistDetail {
  _PlaylistDetailImpl({
    required _i2.Playlist playlist,
    required List<_i3.PlaylistItem> items,
    required List<_i4.Track> tracks,
  }) : super._(
         playlist: playlist,
         items: items,
         tracks: tracks,
       );

  /// Returns a shallow copy of this [PlaylistDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PlaylistDetail copyWith({
    _i2.Playlist? playlist,
    List<_i3.PlaylistItem>? items,
    List<_i4.Track>? tracks,
  }) {
    return PlaylistDetail(
      playlist: playlist ?? this.playlist.copyWith(),
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      tracks: tracks ?? this.tracks.map((e0) => e0.copyWith()).toList(),
    );
  }
}
