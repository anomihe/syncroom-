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
import '../scheduled_room.dart' as _i2;
import '../app_user_profile.dart' as _i3;
import 'package:syncroom_server/src/generated/protocol.dart' as _i4;

/// Bundles a [ScheduledRoom] with the host's profile — the home screen's
/// "Upcoming sets" section (Section 17) needs a display name to render, and
/// [ScheduledRoom] only carries hostId.
abstract class UpcomingSetDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  UpcomingSetDetail._({
    required this.scheduledRoom,
    required this.host,
  });

  factory UpcomingSetDetail({
    required _i2.ScheduledRoom scheduledRoom,
    required _i3.AppUserProfile host,
  }) = _UpcomingSetDetailImpl;

  factory UpcomingSetDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return UpcomingSetDetail(
      scheduledRoom: _i4.Protocol().deserialize<_i2.ScheduledRoom>(
        jsonSerialization['scheduledRoom'],
      ),
      host: _i4.Protocol().deserialize<_i3.AppUserProfile>(
        jsonSerialization['host'],
      ),
    );
  }

  _i2.ScheduledRoom scheduledRoom;

  _i3.AppUserProfile host;

  /// Returns a shallow copy of this [UpcomingSetDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UpcomingSetDetail copyWith({
    _i2.ScheduledRoom? scheduledRoom,
    _i3.AppUserProfile? host,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UpcomingSetDetail',
      'scheduledRoom': scheduledRoom.toJson(),
      'host': host.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UpcomingSetDetail',
      'scheduledRoom': scheduledRoom.toJsonForProtocol(),
      'host': host.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _UpcomingSetDetailImpl extends UpcomingSetDetail {
  _UpcomingSetDetailImpl({
    required _i2.ScheduledRoom scheduledRoom,
    required _i3.AppUserProfile host,
  }) : super._(
         scheduledRoom: scheduledRoom,
         host: host,
       );

  /// Returns a shallow copy of this [UpcomingSetDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UpcomingSetDetail copyWith({
    _i2.ScheduledRoom? scheduledRoom,
    _i3.AppUserProfile? host,
  }) {
    return UpcomingSetDetail(
      scheduledRoom: scheduledRoom ?? this.scheduledRoom.copyWith(),
      host: host ?? this.host.copyWith(),
    );
  }
}
