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
import '../app_user_profile.dart' as _i2;
import 'package:syncroom_server/src/generated/protocol.dart' as _i3;

/// An accepted friend who currently has an active `RoomMember` row
/// somewhere — backs "Friends online now" on the home screen (Section 17).
abstract class OnlineFriend
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  OnlineFriend._({
    required this.profile,
    required this.roomId,
  });

  factory OnlineFriend({
    required _i2.AppUserProfile profile,
    required _i1.UuidValue roomId,
  }) = _OnlineFriendImpl;

  factory OnlineFriend.fromJson(Map<String, dynamic> jsonSerialization) {
    return OnlineFriend(
      profile: _i3.Protocol().deserialize<_i2.AppUserProfile>(
        jsonSerialization['profile'],
      ),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
    );
  }

  _i2.AppUserProfile profile;

  _i1.UuidValue roomId;

  /// Returns a shallow copy of this [OnlineFriend]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  OnlineFriend copyWith({
    _i2.AppUserProfile? profile,
    _i1.UuidValue? roomId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OnlineFriend',
      'profile': profile.toJson(),
      'roomId': roomId.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OnlineFriend',
      'profile': profile.toJsonForProtocol(),
      'roomId': roomId.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _OnlineFriendImpl extends OnlineFriend {
  _OnlineFriendImpl({
    required _i2.AppUserProfile profile,
    required _i1.UuidValue roomId,
  }) : super._(
         profile: profile,
         roomId: roomId,
       );

  /// Returns a shallow copy of this [OnlineFriend]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  OnlineFriend copyWith({
    _i2.AppUserProfile? profile,
    _i1.UuidValue? roomId,
  }) {
    return OnlineFriend(
      profile: profile ?? this.profile.copyWith(),
      roomId: roomId ?? this.roomId,
    );
  }
}
