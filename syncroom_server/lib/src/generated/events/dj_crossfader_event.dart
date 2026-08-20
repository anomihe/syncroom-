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

/// `position` is 0.0 (full deck A) to 1.0 (full deck B) — desktop DJ booth.
abstract class DjCrossfaderEvent extends _i1.RoomEvent
    implements _i2.SerializableModel, _i2.ProtocolSerialization {
  DjCrossfaderEvent._({
    required super.roomId,
    super.fromUserId,
    required super.createdAt,
    required this.position,
  });

  factory DjCrossfaderEvent({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required double position,
  }) = _DjCrossfaderEventImpl;

  factory DjCrossfaderEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return DjCrossfaderEvent(
      roomId: _i2.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      fromUserId: jsonSerialization['fromUserId'] == null
          ? null
          : _i2.UuidValueJsonExtension.fromJson(
              jsonSerialization['fromUserId'],
            ),
      createdAt: _i2.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      position: (jsonSerialization['position'] as num).toDouble(),
    );
  }

  double position;

  /// Returns a shallow copy of this [DjCrossfaderEvent]
  /// with some or all fields replaced by the given arguments.
  @override
  @_i2.useResult
  DjCrossfaderEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId,
    DateTime? createdAt,
    double? position,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DjCrossfaderEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'position': position,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DjCrossfaderEvent',
      'roomId': roomId.toJson(),
      if (fromUserId != null) 'fromUserId': fromUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'position': position,
    };
  }

  @override
  String toString() {
    return _i2.SerializationManager.encode(this);
  }
}

class _DjCrossfaderEventImpl extends DjCrossfaderEvent {
  _DjCrossfaderEventImpl({
    required _i2.UuidValue roomId,
    _i2.UuidValue? fromUserId,
    required DateTime createdAt,
    required double position,
  }) : super._(
         roomId: roomId,
         fromUserId: fromUserId,
         createdAt: createdAt,
         position: position,
       );

  /// Returns a shallow copy of this [DjCrossfaderEvent]
  /// with some or all fields replaced by the given arguments.
  @_i2.useResult
  @override
  DjCrossfaderEvent copyWith({
    _i2.UuidValue? roomId,
    Object? fromUserId = _Undefined,
    DateTime? createdAt,
    double? position,
  }) {
    return DjCrossfaderEvent(
      roomId: roomId ?? this.roomId,
      fromUserId: fromUserId is _i2.UuidValue? ? fromUserId : this.fromUserId,
      createdAt: createdAt ?? this.createdAt,
      position: position ?? this.position,
    );
  }
}
