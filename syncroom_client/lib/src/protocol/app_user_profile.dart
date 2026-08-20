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
import 'enums/auth_provider_type.dart' as _i2;
import 'values/user_settings.dart' as _i3;
import 'enums/subscription_tier.dart' as _i4;
import 'package:syncroom_client/src/protocol/protocol.dart' as _i5;

/// App-specific profile data for a SyncRoom user. Linked 1:1 to the
/// Serverpod auth core `AuthUser` by [authUserId] — credentials, email
/// verification and social sign-in live there, not here.
abstract class AppUserProfile implements _i1.SerializableModel {
  AppUserProfile._({
    this.id,
    required this.authUserId,
    required this.username,
    required this.displayName,
    this.avatarUrl,
    required this.authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    required this.settings,
    required this.tier,
    bool? isDJVerified,
    this.fcmToken,
    bool? isOnline,
  }) : createdAt = createdAt ?? DateTime.now(),
       lastSeenAt = lastSeenAt ?? DateTime.now(),
       isDJVerified = isDJVerified ?? false,
       isOnline = isOnline ?? false;

  factory AppUserProfile({
    _i1.UuidValue? id,
    required _i1.UuidValue authUserId,
    required String username,
    required String displayName,
    String? avatarUrl,
    required _i2.AuthProviderType authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    required _i3.UserSettings settings,
    required _i4.SubscriptionTier tier,
    bool? isDJVerified,
    String? fcmToken,
    bool? isOnline,
  }) = _AppUserProfileImpl;

  factory AppUserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUserProfile(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      username: jsonSerialization['username'] as String,
      displayName: jsonSerialization['displayName'] as String,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      authProvider: _i2.AuthProviderType.fromJson(
        (jsonSerialization['authProvider'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeenAt']),
      settings: _i5.Protocol().deserialize<_i3.UserSettings>(
        jsonSerialization['settings'],
      ),
      tier: _i4.SubscriptionTier.fromJson(
        (jsonSerialization['tier'] as String),
      ),
      isDJVerified: jsonSerialization['isDJVerified'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isDJVerified']),
      fcmToken: jsonSerialization['fcmToken'] as String?,
      isOnline: jsonSerialization['isOnline'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isOnline']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i1.UuidValue authUserId;

  String username;

  String displayName;

  String? avatarUrl;

  _i2.AuthProviderType authProvider;

  DateTime createdAt;

  DateTime lastSeenAt;

  _i3.UserSettings settings;

  _i4.SubscriptionTier tier;

  bool isDJVerified;

  String? fcmToken;

  bool isOnline;

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AppUserProfile copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? authUserId,
    String? username,
    String? displayName,
    String? avatarUrl,
    _i2.AuthProviderType? authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    _i3.UserSettings? settings,
    _i4.SubscriptionTier? tier,
    bool? isDJVerified,
    String? fcmToken,
    bool? isOnline,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUserProfile',
      if (id != null) 'id': id?.toJson(),
      'authUserId': authUserId.toJson(),
      'username': username,
      'displayName': displayName,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'authProvider': authProvider.toJson(),
      'createdAt': createdAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
      'settings': settings.toJson(),
      'tier': tier.toJson(),
      'isDJVerified': isDJVerified,
      if (fcmToken != null) 'fcmToken': fcmToken,
      'isOnline': isOnline,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppUserProfileImpl extends AppUserProfile {
  _AppUserProfileImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue authUserId,
    required String username,
    required String displayName,
    String? avatarUrl,
    required _i2.AuthProviderType authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    required _i3.UserSettings settings,
    required _i4.SubscriptionTier tier,
    bool? isDJVerified,
    String? fcmToken,
    bool? isOnline,
  }) : super._(
         id: id,
         authUserId: authUserId,
         username: username,
         displayName: displayName,
         avatarUrl: avatarUrl,
         authProvider: authProvider,
         createdAt: createdAt,
         lastSeenAt: lastSeenAt,
         settings: settings,
         tier: tier,
         isDJVerified: isDJVerified,
         fcmToken: fcmToken,
         isOnline: isOnline,
       );

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AppUserProfile copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? authUserId,
    String? username,
    String? displayName,
    Object? avatarUrl = _Undefined,
    _i2.AuthProviderType? authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    _i3.UserSettings? settings,
    _i4.SubscriptionTier? tier,
    bool? isDJVerified,
    Object? fcmToken = _Undefined,
    bool? isOnline,
  }) {
    return AppUserProfile(
      id: id is _i1.UuidValue? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      authProvider: authProvider ?? this.authProvider,
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      settings: settings ?? this.settings.copyWith(),
      tier: tier ?? this.tier,
      isDJVerified: isDJVerified ?? this.isDJVerified,
      fcmToken: fcmToken is String? ? fcmToken : this.fcmToken,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}
