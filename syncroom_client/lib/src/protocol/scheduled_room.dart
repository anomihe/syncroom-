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
import 'enums/price_tier.dart' as _i2;
import 'package:syncroom_client/src/protocol/protocol.dart' as _i3;

abstract class ScheduledRoom implements _i1.SerializableModel {
  ScheduledRoom._({
    this.id,
    required this.hostId,
    required this.title,
    this.description,
    this.coverImageUrl,
    required this.scheduledAt,
    this.preloadedPlaylistId,
    bool? isPaid,
    this.priceTier,
    int? rsvpCount,
    required this.rsvpUserIds,
  }) : isPaid = isPaid ?? false,
       rsvpCount = rsvpCount ?? 0;

  factory ScheduledRoom({
    _i1.UuidValue? id,
    required _i1.UuidValue hostId,
    required String title,
    String? description,
    String? coverImageUrl,
    required DateTime scheduledAt,
    _i1.UuidValue? preloadedPlaylistId,
    bool? isPaid,
    _i2.PriceTier? priceTier,
    int? rsvpCount,
    required List<String> rsvpUserIds,
  }) = _ScheduledRoomImpl;

  factory ScheduledRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScheduledRoom(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      hostId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['hostId']),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      coverImageUrl: jsonSerialization['coverImageUrl'] as String?,
      scheduledAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      preloadedPlaylistId: jsonSerialization['preloadedPlaylistId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['preloadedPlaylistId'],
            ),
      isPaid: jsonSerialization['isPaid'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isPaid']),
      priceTier: jsonSerialization['priceTier'] == null
          ? null
          : _i2.PriceTier.fromJson((jsonSerialization['priceTier'] as String)),
      rsvpCount: jsonSerialization['rsvpCount'] as int?,
      rsvpUserIds: _i3.Protocol().deserialize<List<String>>(
        jsonSerialization['rsvpUserIds'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i1.UuidValue hostId;

  String title;

  String? description;

  String? coverImageUrl;

  DateTime scheduledAt;

  _i1.UuidValue? preloadedPlaylistId;

  bool isPaid;

  _i2.PriceTier? priceTier;

  int rsvpCount;

  List<String> rsvpUserIds;

  /// Returns a shallow copy of this [ScheduledRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ScheduledRoom copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? hostId,
    String? title,
    String? description,
    String? coverImageUrl,
    DateTime? scheduledAt,
    _i1.UuidValue? preloadedPlaylistId,
    bool? isPaid,
    _i2.PriceTier? priceTier,
    int? rsvpCount,
    List<String>? rsvpUserIds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScheduledRoom',
      if (id != null) 'id': id?.toJson(),
      'hostId': hostId.toJson(),
      'title': title,
      if (description != null) 'description': description,
      if (coverImageUrl != null) 'coverImageUrl': coverImageUrl,
      'scheduledAt': scheduledAt.toJson(),
      if (preloadedPlaylistId != null)
        'preloadedPlaylistId': preloadedPlaylistId?.toJson(),
      'isPaid': isPaid,
      if (priceTier != null) 'priceTier': priceTier?.toJson(),
      'rsvpCount': rsvpCount,
      'rsvpUserIds': rsvpUserIds.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScheduledRoomImpl extends ScheduledRoom {
  _ScheduledRoomImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue hostId,
    required String title,
    String? description,
    String? coverImageUrl,
    required DateTime scheduledAt,
    _i1.UuidValue? preloadedPlaylistId,
    bool? isPaid,
    _i2.PriceTier? priceTier,
    int? rsvpCount,
    required List<String> rsvpUserIds,
  }) : super._(
         id: id,
         hostId: hostId,
         title: title,
         description: description,
         coverImageUrl: coverImageUrl,
         scheduledAt: scheduledAt,
         preloadedPlaylistId: preloadedPlaylistId,
         isPaid: isPaid,
         priceTier: priceTier,
         rsvpCount: rsvpCount,
         rsvpUserIds: rsvpUserIds,
       );

  /// Returns a shallow copy of this [ScheduledRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ScheduledRoom copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? hostId,
    String? title,
    Object? description = _Undefined,
    Object? coverImageUrl = _Undefined,
    DateTime? scheduledAt,
    Object? preloadedPlaylistId = _Undefined,
    bool? isPaid,
    Object? priceTier = _Undefined,
    int? rsvpCount,
    List<String>? rsvpUserIds,
  }) {
    return ScheduledRoom(
      id: id is _i1.UuidValue? ? id : this.id,
      hostId: hostId ?? this.hostId,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      coverImageUrl: coverImageUrl is String?
          ? coverImageUrl
          : this.coverImageUrl,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      preloadedPlaylistId: preloadedPlaylistId is _i1.UuidValue?
          ? preloadedPlaylistId
          : this.preloadedPlaylistId,
      isPaid: isPaid ?? this.isPaid,
      priceTier: priceTier is _i2.PriceTier? ? priceTier : this.priceTier,
      rsvpCount: rsvpCount ?? this.rsvpCount,
      rsvpUserIds: rsvpUserIds ?? this.rsvpUserIds.map((e0) => e0).toList(),
    );
  }
}
