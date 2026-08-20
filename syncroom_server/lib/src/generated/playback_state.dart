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

/// Cached in Redis at `room:{roomId}:playback`, refreshed by the host's
/// 5s heartbeat (Section 13). Used to give rejoining clients an accurate
/// position without waiting for the next playback.play broadcast.
abstract class PlaybackState
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  PlaybackState._({
    this.trackId,
    required this.positionMs,
    required this.isPlaying,
    required this.updatedAt,
  });

  factory PlaybackState({
    _i1.UuidValue? trackId,
    required double positionMs,
    required bool isPlaying,
    required DateTime updatedAt,
  }) = _PlaybackStateImpl;

  factory PlaybackState.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaybackState(
      trackId: jsonSerialization['trackId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['trackId']),
      positionMs: (jsonSerialization['positionMs'] as num).toDouble(),
      isPlaying: _i1.BoolJsonExtension.fromJson(jsonSerialization['isPlaying']),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  _i1.UuidValue? trackId;

  double positionMs;

  bool isPlaying;

  DateTime updatedAt;

  /// Returns a shallow copy of this [PlaybackState]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PlaybackState copyWith({
    _i1.UuidValue? trackId,
    double? positionMs,
    bool? isPlaying,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaybackState',
      if (trackId != null) 'trackId': trackId?.toJson(),
      'positionMs': positionMs,
      'isPlaying': isPlaying,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaybackState',
      if (trackId != null) 'trackId': trackId?.toJson(),
      'positionMs': positionMs,
      'isPlaying': isPlaying,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlaybackStateImpl extends PlaybackState {
  _PlaybackStateImpl({
    _i1.UuidValue? trackId,
    required double positionMs,
    required bool isPlaying,
    required DateTime updatedAt,
  }) : super._(
         trackId: trackId,
         positionMs: positionMs,
         isPlaying: isPlaying,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PlaybackState]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PlaybackState copyWith({
    Object? trackId = _Undefined,
    double? positionMs,
    bool? isPlaying,
    DateTime? updatedAt,
  }) {
    return PlaybackState(
      trackId: trackId is _i1.UuidValue? ? trackId : this.trackId,
      positionMs: positionMs ?? this.positionMs,
      isPlaying: isPlaying ?? this.isPlaying,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
