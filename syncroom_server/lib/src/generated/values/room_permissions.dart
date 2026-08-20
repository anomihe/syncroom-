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

/// Host-configurable guest permission set, embedded on [Room].
/// RoomMember.overridePermissions can override individual flags per member.
abstract class RoomPermissions
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  RoomPermissions._({
    bool? guestsCanPause,
    bool? guestsCanSkip,
    bool? guestsCanAddToQueue,
    bool? guestsCanSpeak,
    bool? guestsCanChat,
    bool? guestsCanReact,
    bool? joinMuted,
    bool? handRaiseEnabled,
  }) : guestsCanPause = guestsCanPause ?? false,
       guestsCanSkip = guestsCanSkip ?? false,
       guestsCanAddToQueue = guestsCanAddToQueue ?? true,
       guestsCanSpeak = guestsCanSpeak ?? false,
       guestsCanChat = guestsCanChat ?? true,
       guestsCanReact = guestsCanReact ?? true,
       joinMuted = joinMuted ?? true,
       handRaiseEnabled = handRaiseEnabled ?? true;

  factory RoomPermissions({
    bool? guestsCanPause,
    bool? guestsCanSkip,
    bool? guestsCanAddToQueue,
    bool? guestsCanSpeak,
    bool? guestsCanChat,
    bool? guestsCanReact,
    bool? joinMuted,
    bool? handRaiseEnabled,
  }) = _RoomPermissionsImpl;

  factory RoomPermissions.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomPermissions(
      guestsCanPause: jsonSerialization['guestsCanPause'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['guestsCanPause']),
      guestsCanSkip: jsonSerialization['guestsCanSkip'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['guestsCanSkip']),
      guestsCanAddToQueue: jsonSerialization['guestsCanAddToQueue'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['guestsCanAddToQueue'],
            ),
      guestsCanSpeak: jsonSerialization['guestsCanSpeak'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['guestsCanSpeak']),
      guestsCanChat: jsonSerialization['guestsCanChat'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['guestsCanChat']),
      guestsCanReact: jsonSerialization['guestsCanReact'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['guestsCanReact']),
      joinMuted: jsonSerialization['joinMuted'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['joinMuted']),
      handRaiseEnabled: jsonSerialization['handRaiseEnabled'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['handRaiseEnabled'],
            ),
    );
  }

  bool guestsCanPause;

  bool guestsCanSkip;

  bool guestsCanAddToQueue;

  bool guestsCanSpeak;

  bool guestsCanChat;

  bool guestsCanReact;

  bool joinMuted;

  bool handRaiseEnabled;

  /// Returns a shallow copy of this [RoomPermissions]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoomPermissions copyWith({
    bool? guestsCanPause,
    bool? guestsCanSkip,
    bool? guestsCanAddToQueue,
    bool? guestsCanSpeak,
    bool? guestsCanChat,
    bool? guestsCanReact,
    bool? joinMuted,
    bool? handRaiseEnabled,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomPermissions',
      'guestsCanPause': guestsCanPause,
      'guestsCanSkip': guestsCanSkip,
      'guestsCanAddToQueue': guestsCanAddToQueue,
      'guestsCanSpeak': guestsCanSpeak,
      'guestsCanChat': guestsCanChat,
      'guestsCanReact': guestsCanReact,
      'joinMuted': joinMuted,
      'handRaiseEnabled': handRaiseEnabled,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomPermissions',
      'guestsCanPause': guestsCanPause,
      'guestsCanSkip': guestsCanSkip,
      'guestsCanAddToQueue': guestsCanAddToQueue,
      'guestsCanSpeak': guestsCanSpeak,
      'guestsCanChat': guestsCanChat,
      'guestsCanReact': guestsCanReact,
      'joinMuted': joinMuted,
      'handRaiseEnabled': handRaiseEnabled,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _RoomPermissionsImpl extends RoomPermissions {
  _RoomPermissionsImpl({
    bool? guestsCanPause,
    bool? guestsCanSkip,
    bool? guestsCanAddToQueue,
    bool? guestsCanSpeak,
    bool? guestsCanChat,
    bool? guestsCanReact,
    bool? joinMuted,
    bool? handRaiseEnabled,
  }) : super._(
         guestsCanPause: guestsCanPause,
         guestsCanSkip: guestsCanSkip,
         guestsCanAddToQueue: guestsCanAddToQueue,
         guestsCanSpeak: guestsCanSpeak,
         guestsCanChat: guestsCanChat,
         guestsCanReact: guestsCanReact,
         joinMuted: joinMuted,
         handRaiseEnabled: handRaiseEnabled,
       );

  /// Returns a shallow copy of this [RoomPermissions]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoomPermissions copyWith({
    bool? guestsCanPause,
    bool? guestsCanSkip,
    bool? guestsCanAddToQueue,
    bool? guestsCanSpeak,
    bool? guestsCanChat,
    bool? guestsCanReact,
    bool? joinMuted,
    bool? handRaiseEnabled,
  }) {
    return RoomPermissions(
      guestsCanPause: guestsCanPause ?? this.guestsCanPause,
      guestsCanSkip: guestsCanSkip ?? this.guestsCanSkip,
      guestsCanAddToQueue: guestsCanAddToQueue ?? this.guestsCanAddToQueue,
      guestsCanSpeak: guestsCanSpeak ?? this.guestsCanSpeak,
      guestsCanChat: guestsCanChat ?? this.guestsCanChat,
      guestsCanReact: guestsCanReact ?? this.guestsCanReact,
      joinMuted: joinMuted ?? this.joinMuted,
      handRaiseEnabled: handRaiseEnabled ?? this.handRaiseEnabled,
    );
  }
}
