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

/// A DJ synced one deck's tempo to the other — `pitchRatio` is the
/// playback-speed multiplier that was applied.
abstract class DjSyncEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  DjSyncEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.pitchRatio,
  });

  factory DjSyncEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required double pitchRatio,
  }) = _DjSyncEventImpl;

  factory DjSyncEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return DjSyncEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      pitchRatio: (jsonSerialization['pitchRatio'] as num).toDouble(),
    );
  }

  double pitchRatio;

  /// Returns a shallow copy of this [DjSyncEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  DjSyncEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    double? pitchRatio,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DjSyncEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'pitchRatio': pitchRatio,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DjSyncEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'pitchRatio': pitchRatio,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _DjSyncEventImpl extends DjSyncEvent {
  _DjSyncEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required double pitchRatio,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         pitchRatio: pitchRatio,
       );

  /// Returns a shallow copy of this [DjSyncEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  DjSyncEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    double? pitchRatio,
  }) {
    return DjSyncEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      pitchRatio: pitchRatio ?? this.pitchRatio,
    );
  }
}
