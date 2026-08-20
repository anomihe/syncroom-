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
import 'enums/room_status.dart' as _i2;
import 'enums/room_type.dart' as _i3;
import 'values/room_permissions.dart' as _i4;
import 'enums/price_tier.dart' as _i5;
import 'package:syncroom_client/src/protocol/protocol.dart' as _i6;

abstract class Room implements _i1.SerializableModel {
  Room._({
    this.id,
    required this.name,
    this.description,
    this.coverImageUrl,
    required this.hostId,
    required this.status,
    required this.type,
    int? maxListeners,
    DateTime? createdAt,
    this.endedAt,
    this.scheduledAt,
    required this.defaultPermissions,
    this.lastPlayedTrackId,
    this.lastPlayedPositionMs,
    bool? isPaidRoom,
    this.priceTier,
    this.entryPriceKobo,
    this.paystackPlanCode,
    required this.inviteCode,
  }) : maxListeners = maxListeners ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       isPaidRoom = isPaidRoom ?? false;

  factory Room({
    _i1.UuidValue? id,
    required String name,
    String? description,
    String? coverImageUrl,
    required _i1.UuidValue hostId,
    required _i2.RoomStatus status,
    required _i3.RoomType type,
    int? maxListeners,
    DateTime? createdAt,
    DateTime? endedAt,
    DateTime? scheduledAt,
    required _i4.RoomPermissions defaultPermissions,
    _i1.UuidValue? lastPlayedTrackId,
    double? lastPlayedPositionMs,
    bool? isPaidRoom,
    _i5.PriceTier? priceTier,
    int? entryPriceKobo,
    String? paystackPlanCode,
    required String inviteCode,
  }) = _RoomImpl;

  factory Room.fromJson(Map<String, dynamic> jsonSerialization) {
    return Room(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      coverImageUrl: jsonSerialization['coverImageUrl'] as String?,
      hostId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['hostId']),
      status: _i2.RoomStatus.fromJson((jsonSerialization['status'] as String)),
      type: _i3.RoomType.fromJson((jsonSerialization['type'] as String)),
      maxListeners: jsonSerialization['maxListeners'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      scheduledAt: jsonSerialization['scheduledAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledAt'],
            ),
      defaultPermissions: _i6.Protocol().deserialize<_i4.RoomPermissions>(
        jsonSerialization['defaultPermissions'],
      ),
      lastPlayedTrackId: jsonSerialization['lastPlayedTrackId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['lastPlayedTrackId'],
            ),
      lastPlayedPositionMs: (jsonSerialization['lastPlayedPositionMs'] as num?)
          ?.toDouble(),
      isPaidRoom: jsonSerialization['isPaidRoom'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isPaidRoom']),
      priceTier: jsonSerialization['priceTier'] == null
          ? null
          : _i5.PriceTier.fromJson((jsonSerialization['priceTier'] as String)),
      entryPriceKobo: jsonSerialization['entryPriceKobo'] as int?,
      paystackPlanCode: jsonSerialization['paystackPlanCode'] as String?,
      inviteCode: jsonSerialization['inviteCode'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  String name;

  String? description;

  String? coverImageUrl;

  _i1.UuidValue hostId;

  _i2.RoomStatus status;

  _i3.RoomType type;

  int maxListeners;

  DateTime createdAt;

  DateTime? endedAt;

  DateTime? scheduledAt;

  _i4.RoomPermissions defaultPermissions;

  _i1.UuidValue? lastPlayedTrackId;

  double? lastPlayedPositionMs;

  /// Paid room fields — provisioned, inactive until PAYMENTS_ENABLED=true.
  bool isPaidRoom;

  _i5.PriceTier? priceTier;

  int? entryPriceKobo;

  String? paystackPlanCode;

  /// Short shareable code, e.g. "SYNC-A7X2".
  String inviteCode;

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Room copyWith({
    _i1.UuidValue? id,
    String? name,
    String? description,
    String? coverImageUrl,
    _i1.UuidValue? hostId,
    _i2.RoomStatus? status,
    _i3.RoomType? type,
    int? maxListeners,
    DateTime? createdAt,
    DateTime? endedAt,
    DateTime? scheduledAt,
    _i4.RoomPermissions? defaultPermissions,
    _i1.UuidValue? lastPlayedTrackId,
    double? lastPlayedPositionMs,
    bool? isPaidRoom,
    _i5.PriceTier? priceTier,
    int? entryPriceKobo,
    String? paystackPlanCode,
    String? inviteCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id?.toJson(),
      'name': name,
      if (description != null) 'description': description,
      if (coverImageUrl != null) 'coverImageUrl': coverImageUrl,
      'hostId': hostId.toJson(),
      'status': status.toJson(),
      'type': type.toJson(),
      'maxListeners': maxListeners,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      if (scheduledAt != null) 'scheduledAt': scheduledAt?.toJson(),
      'defaultPermissions': defaultPermissions.toJson(),
      if (lastPlayedTrackId != null)
        'lastPlayedTrackId': lastPlayedTrackId?.toJson(),
      if (lastPlayedPositionMs != null)
        'lastPlayedPositionMs': lastPlayedPositionMs,
      'isPaidRoom': isPaidRoom,
      if (priceTier != null) 'priceTier': priceTier?.toJson(),
      if (entryPriceKobo != null) 'entryPriceKobo': entryPriceKobo,
      if (paystackPlanCode != null) 'paystackPlanCode': paystackPlanCode,
      'inviteCode': inviteCode,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomImpl extends Room {
  _RoomImpl({
    _i1.UuidValue? id,
    required String name,
    String? description,
    String? coverImageUrl,
    required _i1.UuidValue hostId,
    required _i2.RoomStatus status,
    required _i3.RoomType type,
    int? maxListeners,
    DateTime? createdAt,
    DateTime? endedAt,
    DateTime? scheduledAt,
    required _i4.RoomPermissions defaultPermissions,
    _i1.UuidValue? lastPlayedTrackId,
    double? lastPlayedPositionMs,
    bool? isPaidRoom,
    _i5.PriceTier? priceTier,
    int? entryPriceKobo,
    String? paystackPlanCode,
    required String inviteCode,
  }) : super._(
         id: id,
         name: name,
         description: description,
         coverImageUrl: coverImageUrl,
         hostId: hostId,
         status: status,
         type: type,
         maxListeners: maxListeners,
         createdAt: createdAt,
         endedAt: endedAt,
         scheduledAt: scheduledAt,
         defaultPermissions: defaultPermissions,
         lastPlayedTrackId: lastPlayedTrackId,
         lastPlayedPositionMs: lastPlayedPositionMs,
         isPaidRoom: isPaidRoom,
         priceTier: priceTier,
         entryPriceKobo: entryPriceKobo,
         paystackPlanCode: paystackPlanCode,
         inviteCode: inviteCode,
       );

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Room copyWith({
    Object? id = _Undefined,
    String? name,
    Object? description = _Undefined,
    Object? coverImageUrl = _Undefined,
    _i1.UuidValue? hostId,
    _i2.RoomStatus? status,
    _i3.RoomType? type,
    int? maxListeners,
    DateTime? createdAt,
    Object? endedAt = _Undefined,
    Object? scheduledAt = _Undefined,
    _i4.RoomPermissions? defaultPermissions,
    Object? lastPlayedTrackId = _Undefined,
    Object? lastPlayedPositionMs = _Undefined,
    bool? isPaidRoom,
    Object? priceTier = _Undefined,
    Object? entryPriceKobo = _Undefined,
    Object? paystackPlanCode = _Undefined,
    String? inviteCode,
  }) {
    return Room(
      id: id is _i1.UuidValue? ? id : this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      coverImageUrl: coverImageUrl is String?
          ? coverImageUrl
          : this.coverImageUrl,
      hostId: hostId ?? this.hostId,
      status: status ?? this.status,
      type: type ?? this.type,
      maxListeners: maxListeners ?? this.maxListeners,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is DateTime? ? endedAt : this.endedAt,
      scheduledAt: scheduledAt is DateTime? ? scheduledAt : this.scheduledAt,
      defaultPermissions:
          defaultPermissions ?? this.defaultPermissions.copyWith(),
      lastPlayedTrackId: lastPlayedTrackId is _i1.UuidValue?
          ? lastPlayedTrackId
          : this.lastPlayedTrackId,
      lastPlayedPositionMs: lastPlayedPositionMs is double?
          ? lastPlayedPositionMs
          : this.lastPlayedPositionMs,
      isPaidRoom: isPaidRoom ?? this.isPaidRoom,
      priceTier: priceTier is _i5.PriceTier? ? priceTier : this.priceTier,
      entryPriceKobo: entryPriceKobo is int?
          ? entryPriceKobo
          : this.entryPriceKobo,
      paystackPlanCode: paystackPlanCode is String?
          ? paystackPlanCode
          : this.paystackPlanCode,
      inviteCode: inviteCode ?? this.inviteCode,
    );
  }
}
