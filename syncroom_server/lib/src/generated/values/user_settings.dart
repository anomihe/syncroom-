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
import 'package:syncroom_server/src/generated/protocol.dart' as _i2;

/// Per-user app preferences, embedded on [AppUserProfile].
abstract class UserSettings
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  UserSettings._({
    bool? defaultMuted,
    this.preferredAudioQuality,
    bool? showInDiscovery,
    bool? allowFriendRequests,
    bool? notifyOnRoomInvite,
    bool? notifyOnFriendOnline,
    bool? notifyOnScheduledRoom,
    this.interests,
  }) : defaultMuted = defaultMuted ?? true,
       showInDiscovery = showInDiscovery ?? true,
       allowFriendRequests = allowFriendRequests ?? true,
       notifyOnRoomInvite = notifyOnRoomInvite ?? true,
       notifyOnFriendOnline = notifyOnFriendOnline ?? true,
       notifyOnScheduledRoom = notifyOnScheduledRoom ?? true;

  factory UserSettings({
    bool? defaultMuted,
    String? preferredAudioQuality,
    bool? showInDiscovery,
    bool? allowFriendRequests,
    bool? notifyOnRoomInvite,
    bool? notifyOnFriendOnline,
    bool? notifyOnScheduledRoom,
    List<String>? interests,
  }) = _UserSettingsImpl;

  factory UserSettings.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserSettings(
      defaultMuted: jsonSerialization['defaultMuted'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['defaultMuted']),
      preferredAudioQuality:
          jsonSerialization['preferredAudioQuality'] as String?,
      showInDiscovery: jsonSerialization['showInDiscovery'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['showInDiscovery'],
            ),
      allowFriendRequests: jsonSerialization['allowFriendRequests'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['allowFriendRequests'],
            ),
      notifyOnRoomInvite: jsonSerialization['notifyOnRoomInvite'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['notifyOnRoomInvite'],
            ),
      notifyOnFriendOnline: jsonSerialization['notifyOnFriendOnline'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['notifyOnFriendOnline'],
            ),
      notifyOnScheduledRoom: jsonSerialization['notifyOnScheduledRoom'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['notifyOnScheduledRoom'],
            ),
      interests: jsonSerialization['interests'] == null
          ? null
          : _i2.Protocol().deserialize<List<String>>(
              jsonSerialization['interests'],
            ),
    );
  }

  bool defaultMuted;

  String? preferredAudioQuality;

  bool showInDiscovery;

  bool allowFriendRequests;

  bool notifyOnRoomInvite;

  bool notifyOnFriendOnline;

  bool notifyOnScheduledRoom;

  List<String>? interests;

  /// Returns a shallow copy of this [UserSettings]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserSettings copyWith({
    bool? defaultMuted,
    String? preferredAudioQuality,
    bool? showInDiscovery,
    bool? allowFriendRequests,
    bool? notifyOnRoomInvite,
    bool? notifyOnFriendOnline,
    bool? notifyOnScheduledRoom,
    List<String>? interests,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserSettings',
      'defaultMuted': defaultMuted,
      if (preferredAudioQuality != null)
        'preferredAudioQuality': preferredAudioQuality,
      'showInDiscovery': showInDiscovery,
      'allowFriendRequests': allowFriendRequests,
      'notifyOnRoomInvite': notifyOnRoomInvite,
      'notifyOnFriendOnline': notifyOnFriendOnline,
      'notifyOnScheduledRoom': notifyOnScheduledRoom,
      if (interests != null) 'interests': interests?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserSettings',
      'defaultMuted': defaultMuted,
      if (preferredAudioQuality != null)
        'preferredAudioQuality': preferredAudioQuality,
      'showInDiscovery': showInDiscovery,
      'allowFriendRequests': allowFriendRequests,
      'notifyOnRoomInvite': notifyOnRoomInvite,
      'notifyOnFriendOnline': notifyOnFriendOnline,
      'notifyOnScheduledRoom': notifyOnScheduledRoom,
      if (interests != null) 'interests': interests?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserSettingsImpl extends UserSettings {
  _UserSettingsImpl({
    bool? defaultMuted,
    String? preferredAudioQuality,
    bool? showInDiscovery,
    bool? allowFriendRequests,
    bool? notifyOnRoomInvite,
    bool? notifyOnFriendOnline,
    bool? notifyOnScheduledRoom,
    List<String>? interests,
  }) : super._(
         defaultMuted: defaultMuted,
         preferredAudioQuality: preferredAudioQuality,
         showInDiscovery: showInDiscovery,
         allowFriendRequests: allowFriendRequests,
         notifyOnRoomInvite: notifyOnRoomInvite,
         notifyOnFriendOnline: notifyOnFriendOnline,
         notifyOnScheduledRoom: notifyOnScheduledRoom,
         interests: interests,
       );

  /// Returns a shallow copy of this [UserSettings]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserSettings copyWith({
    bool? defaultMuted,
    Object? preferredAudioQuality = _Undefined,
    bool? showInDiscovery,
    bool? allowFriendRequests,
    bool? notifyOnRoomInvite,
    bool? notifyOnFriendOnline,
    bool? notifyOnScheduledRoom,
    Object? interests = _Undefined,
  }) {
    return UserSettings(
      defaultMuted: defaultMuted ?? this.defaultMuted,
      preferredAudioQuality: preferredAudioQuality is String?
          ? preferredAudioQuality
          : this.preferredAudioQuality,
      showInDiscovery: showInDiscovery ?? this.showInDiscovery,
      allowFriendRequests: allowFriendRequests ?? this.allowFriendRequests,
      notifyOnRoomInvite: notifyOnRoomInvite ?? this.notifyOnRoomInvite,
      notifyOnFriendOnline: notifyOnFriendOnline ?? this.notifyOnFriendOnline,
      notifyOnScheduledRoom:
          notifyOnScheduledRoom ?? this.notifyOnScheduledRoom,
      interests: interests is List<String>?
          ? interests
          : this.interests?.map((e0) => e0).toList(),
    );
  }
}
