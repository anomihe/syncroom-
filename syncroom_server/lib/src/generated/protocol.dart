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
import 'package:serverpod/protocol.dart' as _i2;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i3;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i4;
import 'app_notification.dart' as _i5;
import 'app_user_profile.dart' as _i6;
import 'chat_message.dart' as _i7;
import 'contact.dart' as _i8;
import 'dj_session_event.dart' as _i9;
import 'dj_set.dart' as _i10;
import 'enums/auth_provider_type.dart' as _i11;
import 'enums/chat_message_type.dart' as _i12;
import 'enums/contact_status.dart' as _i13;
import 'enums/dj_action_type.dart' as _i14;
import 'enums/member_presence_status.dart' as _i15;
import 'enums/member_role.dart' as _i16;
import 'enums/notification_type.dart' as _i17;
import 'enums/payment_provider.dart' as _i18;
import 'enums/payment_status.dart' as _i19;
import 'enums/price_tier.dart' as _i20;
import 'enums/room_status.dart' as _i21;
import 'enums/room_type.dart' as _i22;
import 'enums/subscription_tier.dart' as _i23;
import 'enums/track_source.dart' as _i24;
import 'events/room_event.dart' as _i25;
import 'exceptions/not_room_member_exception.dart' as _i26;
import 'exceptions/permission_denied_exception.dart' as _i27;
import 'exceptions/profile_not_found_exception.dart' as _i28;
import 'exceptions/room_not_found_exception.dart' as _i29;
import 'exceptions/room_not_joinable_exception.dart' as _i30;
import 'livekit_join_info.dart' as _i31;
import 'playback_state.dart' as _i32;
import 'playlist.dart' as _i33;
import 'playlist_item.dart' as _i34;
import 'queue_item.dart' as _i35;
import 'room.dart' as _i36;
import 'room_member.dart' as _i37;
import 'room_payment.dart' as _i38;
import 'room_session.dart' as _i39;
import 'room_snapshot.dart' as _i40;
import 'scheduled_room.dart' as _i41;
import 'track.dart' as _i42;
import 'values/dj_set_analytics.dart' as _i43;
import 'values/last_session_detail.dart' as _i44;
import 'values/listener_drop_off_point.dart' as _i45;
import 'values/online_friend.dart' as _i46;
import 'values/playlist_detail.dart' as _i47;
import 'values/room_permissions.dart' as _i48;
import 'values/upcoming_set_detail.dart' as _i49;
import 'values/user_settings.dart' as _i50;
import 'package:syncroom_server/src/generated/app_user_profile.dart' as _i51;
import 'package:syncroom_server/src/generated/contact.dart' as _i52;
import 'package:syncroom_server/src/generated/values/online_friend.dart'
    as _i53;
import 'package:syncroom_server/src/generated/app_notification.dart' as _i54;
import 'package:syncroom_server/src/generated/playlist.dart' as _i55;
import 'package:syncroom_server/src/generated/room.dart' as _i56;
import 'package:syncroom_server/src/generated/values/upcoming_set_detail.dart'
    as _i57;
export 'app_notification.dart';
export 'app_user_profile.dart';
export 'chat_message.dart';
export 'contact.dart';
export 'dj_session_event.dart';
export 'dj_set.dart';
export 'enums/auth_provider_type.dart';
export 'enums/chat_message_type.dart';
export 'enums/contact_status.dart';
export 'enums/dj_action_type.dart';
export 'enums/member_presence_status.dart';
export 'enums/member_role.dart';
export 'enums/notification_type.dart';
export 'enums/payment_provider.dart';
export 'enums/payment_status.dart';
export 'enums/price_tier.dart';
export 'enums/room_status.dart';
export 'enums/room_type.dart';
export 'enums/subscription_tier.dart';
export 'enums/track_source.dart';
export 'events/room_event.dart';
export 'exceptions/not_room_member_exception.dart';
export 'exceptions/permission_denied_exception.dart';
export 'exceptions/profile_not_found_exception.dart';
export 'exceptions/room_not_found_exception.dart';
export 'exceptions/room_not_joinable_exception.dart';
export 'livekit_join_info.dart';
export 'playback_state.dart';
export 'playlist.dart';
export 'playlist_item.dart';
export 'queue_item.dart';
export 'room.dart';
export 'room_member.dart';
export 'room_payment.dart';
export 'room_session.dart';
export 'room_snapshot.dart';
export 'scheduled_room.dart';
export 'track.dart';
export 'values/dj_set_analytics.dart';
export 'values/last_session_detail.dart';
export 'values/listener_drop_off_point.dart';
export 'values/online_friend.dart';
export 'values/playlist_detail.dart';
export 'values/room_permissions.dart';
export 'values/upcoming_set_detail.dart';
export 'values/user_settings.dart';

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'app_notifications',
      dartName: 'AppNotification',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'type',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:NotificationType',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'body',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'data',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'Map<String,String>?',
        ),
        _i2.ColumnDefinition(
          name: 'isRead',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'app_notifications_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'app_notifications_user_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'app_user_profiles',
      dartName: 'AppUserProfile',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'authUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'username',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'displayName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'avatarUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'authProvider',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AuthProviderType',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'settings',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:UserSettings',
        ),
        _i2.ColumnDefinition(
          name: 'tier',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SubscriptionTier',
        ),
        _i2.ColumnDefinition(
          name: 'isDJVerified',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'fcmToken',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'isOnline',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'app_user_profiles_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'app_user_profiles_auth_user_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'app_user_profiles_username',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'username',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'chat_messages',
      dartName: 'ChatMessage',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'content',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'type',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ChatMessageType',
        ),
        _i2.ColumnDefinition(
          name: 'sentAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'isDeleted',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'chat_messages_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'chat_messages_room_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'contacts',
      dartName: 'Contact',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'contactUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContactStatus',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'acceptedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'contacts_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'contacts_user_contact_unique',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'contactUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'contacts_contact_user_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'contactUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'dj_session_events',
      dartName: 'DjSessionEvent',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'actionType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DjActionType',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'dj_session_events_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'dj_session_events_room_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'dj_sets',
      dartName: 'DJSet',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'hostId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'startedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'endedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'trackIds',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _i2.ColumnDefinition(
          name: 'analytics',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:DJSetAnalytics',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'dj_sets_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'dj_sets_room_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'playlist_items',
      dartName: 'PlaylistItem',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'playlistId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'trackId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'position',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'addedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'playlist_items_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'playlist_items_playlist_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'playlistId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'playlists',
      dartName: 'Playlist',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'coverImageUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'isPublic',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'playlists_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'playlists_user_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'queue_items',
      dartName: 'QueueItem',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'trackId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'position',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'addedByUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'addedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'played',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'queue_items_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'queue_items_room_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'room_members',
      dartName: 'RoomMember',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'role',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MemberRole',
        ),
        _i2.ColumnDefinition(
          name: 'isMuted',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'isDeafened',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'hasRaisedHand',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'joinedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'leftAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'hasPaidEntry',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'overridePermissions',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'Map<String,bool>?',
        ),
        _i2.ColumnDefinition(
          name: 'presenceStatus',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MemberPresenceStatus',
        ),
        _i2.ColumnDefinition(
          name: 'disconnectedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'lastKnownPositionMs',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'room_members_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'room_members_room_user_unique',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'room_members_room_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'room_payments',
      dartName: 'RoomPayment',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'amountKobo',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'currency',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'provider',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PaymentProvider',
        ),
        _i2.ColumnDefinition(
          name: 'providerReference',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PaymentStatus',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'completedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'room_payments_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'room_payments_room_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'room_payments_provider_reference',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'providerReference',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'room_sessions',
      dartName: 'RoomSession',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'lastTrackId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'lastPositionMs',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'lastActiveAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'room_sessions_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'room_sessions_user_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'room_sessions_room_user_unique',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'rooms',
      dartName: 'Room',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'coverImageUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'hostId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RoomStatus',
        ),
        _i2.ColumnDefinition(
          name: 'type',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RoomType',
        ),
        _i2.ColumnDefinition(
          name: 'maxListeners',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'endedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'defaultPermissions',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:RoomPermissions',
        ),
        _i2.ColumnDefinition(
          name: 'lastPlayedTrackId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'lastPlayedPositionMs',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'isPaidRoom',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'priceTier',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:PriceTier?',
        ),
        _i2.ColumnDefinition(
          name: 'entryPriceKobo',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'paystackPlanCode',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'inviteCode',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'rooms_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'rooms_invite_code',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'inviteCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'rooms_host_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'hostId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'rooms_status',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'scheduled_rooms',
      dartName: 'ScheduledRoom',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'hostId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'coverImageUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'preloadedPlaylistId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'isPaid',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'priceTier',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:PriceTier?',
        ),
        _i2.ColumnDefinition(
          name: 'rsvpCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'rsvpUserIds',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'scheduled_rooms_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'scheduled_rooms_host_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'hostId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'scheduled_rooms_scheduled_at',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'scheduledAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'tracks',
      dartName: 'Track',
      schema: 'public',
      module: 'syncroom',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'source',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TrackSource',
        ),
        _i2.ColumnDefinition(
          name: 'sourceId',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'artist',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'albumArt',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'durationMs',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'streamUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'addedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'addedByUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'bpm',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'tracks_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'tracks_source_source_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'source',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    ..._i3.Protocol.targetTableDefinitions,
    ..._i4.Protocol.targetTableDefinitions,
    ..._i2.Protocol.targetTableDefinitions,
  ];

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i5.AppNotification) {
      return _i5.AppNotification.fromJson(data) as T;
    }
    if (t == _i6.AppUserProfile) {
      return _i6.AppUserProfile.fromJson(data) as T;
    }
    if (t == _i7.ChatMessage) {
      return _i7.ChatMessage.fromJson(data) as T;
    }
    if (t == _i8.Contact) {
      return _i8.Contact.fromJson(data) as T;
    }
    if (t == _i9.DjSessionEvent) {
      return _i9.DjSessionEvent.fromJson(data) as T;
    }
    if (t == _i10.DJSet) {
      return _i10.DJSet.fromJson(data) as T;
    }
    if (t == _i11.AuthProviderType) {
      return _i11.AuthProviderType.fromJson(data) as T;
    }
    if (t == _i12.ChatMessageType) {
      return _i12.ChatMessageType.fromJson(data) as T;
    }
    if (t == _i13.ContactStatus) {
      return _i13.ContactStatus.fromJson(data) as T;
    }
    if (t == _i14.DjActionType) {
      return _i14.DjActionType.fromJson(data) as T;
    }
    if (t == _i15.MemberPresenceStatus) {
      return _i15.MemberPresenceStatus.fromJson(data) as T;
    }
    if (t == _i16.MemberRole) {
      return _i16.MemberRole.fromJson(data) as T;
    }
    if (t == _i17.NotificationType) {
      return _i17.NotificationType.fromJson(data) as T;
    }
    if (t == _i18.PaymentProvider) {
      return _i18.PaymentProvider.fromJson(data) as T;
    }
    if (t == _i19.PaymentStatus) {
      return _i19.PaymentStatus.fromJson(data) as T;
    }
    if (t == _i20.PriceTier) {
      return _i20.PriceTier.fromJson(data) as T;
    }
    if (t == _i21.RoomStatus) {
      return _i21.RoomStatus.fromJson(data) as T;
    }
    if (t == _i22.RoomType) {
      return _i22.RoomType.fromJson(data) as T;
    }
    if (t == _i23.SubscriptionTier) {
      return _i23.SubscriptionTier.fromJson(data) as T;
    }
    if (t == _i24.TrackSource) {
      return _i24.TrackSource.fromJson(data) as T;
    }
    if (t == _i25.ChatDeletedEvent) {
      return _i25.ChatDeletedEvent.fromJson(data) as T;
    }
    if (t == _i25.ChatMessageEvent) {
      return _i25.ChatMessageEvent.fromJson(data) as T;
    }
    if (t == _i25.DjCrossfaderEvent) {
      return _i25.DjCrossfaderEvent.fromJson(data) as T;
    }
    if (t == _i25.DjSyncEvent) {
      return _i25.DjSyncEvent.fromJson(data) as T;
    }
    if (t == _i25.PermissionForceMuteEvent) {
      return _i25.PermissionForceMuteEvent.fromJson(data) as T;
    }
    if (t == _i25.PermissionRoleChangeEvent) {
      return _i25.PermissionRoleChangeEvent.fromJson(data) as T;
    }
    if (t == _i25.PermissionRoomUpdateEvent) {
      return _i25.PermissionRoomUpdateEvent.fromJson(data) as T;
    }
    if (t == _i25.PermissionUserUpdateEvent) {
      return _i25.PermissionUserUpdateEvent.fromJson(data) as T;
    }
    if (t == _i25.PlaybackEndedEvent) {
      return _i25.PlaybackEndedEvent.fromJson(data) as T;
    }
    if (t == _i25.PlaybackNextEvent) {
      return _i25.PlaybackNextEvent.fromJson(data) as T;
    }
    if (t == _i25.PlaybackPauseEvent) {
      return _i25.PlaybackPauseEvent.fromJson(data) as T;
    }
    if (t == _i25.PlaybackPlayEvent) {
      return _i25.PlaybackPlayEvent.fromJson(data) as T;
    }
    if (t == _i25.PlaybackSeekEvent) {
      return _i25.PlaybackSeekEvent.fromJson(data) as T;
    }
    if (t == _i25.PlaybackTrackChangedEvent) {
      return _i25.PlaybackTrackChangedEvent.fromJson(data) as T;
    }
    if (t == _i25.PresenceAwayEvent) {
      return _i25.PresenceAwayEvent.fromJson(data) as T;
    }
    if (t == _i25.PresenceBackEvent) {
      return _i25.PresenceBackEvent.fromJson(data) as T;
    }
    if (t == _i25.PresenceHostChangedEvent) {
      return _i25.PresenceHostChangedEvent.fromJson(data) as T;
    }
    if (t == _i25.PresenceJoinEvent) {
      return _i25.PresenceJoinEvent.fromJson(data) as T;
    }
    if (t == _i25.PresenceKickedEvent) {
      return _i25.PresenceKickedEvent.fromJson(data) as T;
    }
    if (t == _i25.PresenceLeaveEvent) {
      return _i25.PresenceLeaveEvent.fromJson(data) as T;
    }
    if (t == _i25.PresenceListenerCountEvent) {
      return _i25.PresenceListenerCountEvent.fromJson(data) as T;
    }
    if (t == _i25.PresenceRejoinEvent) {
      return _i25.PresenceRejoinEvent.fromJson(data) as T;
    }
    if (t == _i25.PresenceRoomEndedEvent) {
      return _i25.PresenceRoomEndedEvent.fromJson(data) as T;
    }
    if (t == _i25.QueueAddEvent) {
      return _i25.QueueAddEvent.fromJson(data) as T;
    }
    if (t == _i25.QueueRemoveEvent) {
      return _i25.QueueRemoveEvent.fromJson(data) as T;
    }
    if (t == _i25.QueueReorderEvent) {
      return _i25.QueueReorderEvent.fromJson(data) as T;
    }
    if (t == _i25.ReactionEmojiEvent) {
      return _i25.ReactionEmojiEvent.fromJson(data) as T;
    }
    if (t == _i25.VoiceHandRaiseEvent) {
      return _i25.VoiceHandRaiseEvent.fromJson(data) as T;
    }
    if (t == _i25.VoiceMutedEvent) {
      return _i25.VoiceMutedEvent.fromJson(data) as T;
    }
    if (t == _i25.VoiceSpeakApprovedEvent) {
      return _i25.VoiceSpeakApprovedEvent.fromJson(data) as T;
    }
    if (t == _i25.VoiceSpeakDeniedEvent) {
      return _i25.VoiceSpeakDeniedEvent.fromJson(data) as T;
    }
    if (t == _i25.VoiceSpeakingEvent) {
      return _i25.VoiceSpeakingEvent.fromJson(data) as T;
    }
    if (t == _i25.VoiceUnmutedEvent) {
      return _i25.VoiceUnmutedEvent.fromJson(data) as T;
    }
    if (t == _i26.NotRoomMemberException) {
      return _i26.NotRoomMemberException.fromJson(data) as T;
    }
    if (t == _i27.PermissionDeniedException) {
      return _i27.PermissionDeniedException.fromJson(data) as T;
    }
    if (t == _i28.ProfileNotFoundException) {
      return _i28.ProfileNotFoundException.fromJson(data) as T;
    }
    if (t == _i29.RoomNotFoundException) {
      return _i29.RoomNotFoundException.fromJson(data) as T;
    }
    if (t == _i30.RoomNotJoinableException) {
      return _i30.RoomNotJoinableException.fromJson(data) as T;
    }
    if (t == _i31.LivekitJoinInfo) {
      return _i31.LivekitJoinInfo.fromJson(data) as T;
    }
    if (t == _i32.PlaybackState) {
      return _i32.PlaybackState.fromJson(data) as T;
    }
    if (t == _i33.Playlist) {
      return _i33.Playlist.fromJson(data) as T;
    }
    if (t == _i34.PlaylistItem) {
      return _i34.PlaylistItem.fromJson(data) as T;
    }
    if (t == _i35.QueueItem) {
      return _i35.QueueItem.fromJson(data) as T;
    }
    if (t == _i36.Room) {
      return _i36.Room.fromJson(data) as T;
    }
    if (t == _i37.RoomMember) {
      return _i37.RoomMember.fromJson(data) as T;
    }
    if (t == _i38.RoomPayment) {
      return _i38.RoomPayment.fromJson(data) as T;
    }
    if (t == _i39.RoomSession) {
      return _i39.RoomSession.fromJson(data) as T;
    }
    if (t == _i40.RoomSnapshot) {
      return _i40.RoomSnapshot.fromJson(data) as T;
    }
    if (t == _i41.ScheduledRoom) {
      return _i41.ScheduledRoom.fromJson(data) as T;
    }
    if (t == _i42.Track) {
      return _i42.Track.fromJson(data) as T;
    }
    if (t == _i43.DJSetAnalytics) {
      return _i43.DJSetAnalytics.fromJson(data) as T;
    }
    if (t == _i44.LastSessionDetail) {
      return _i44.LastSessionDetail.fromJson(data) as T;
    }
    if (t == _i45.ListenerDropOffPoint) {
      return _i45.ListenerDropOffPoint.fromJson(data) as T;
    }
    if (t == _i46.OnlineFriend) {
      return _i46.OnlineFriend.fromJson(data) as T;
    }
    if (t == _i47.PlaylistDetail) {
      return _i47.PlaylistDetail.fromJson(data) as T;
    }
    if (t == _i48.RoomPermissions) {
      return _i48.RoomPermissions.fromJson(data) as T;
    }
    if (t == _i49.UpcomingSetDetail) {
      return _i49.UpcomingSetDetail.fromJson(data) as T;
    }
    if (t == _i50.UserSettings) {
      return _i50.UserSettings.fromJson(data) as T;
    }
    if (t == _i1.getType<_i5.AppNotification?>()) {
      return (data != null ? _i5.AppNotification.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.AppUserProfile?>()) {
      return (data != null ? _i6.AppUserProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.ChatMessage?>()) {
      return (data != null ? _i7.ChatMessage.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Contact?>()) {
      return (data != null ? _i8.Contact.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.DjSessionEvent?>()) {
      return (data != null ? _i9.DjSessionEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.DJSet?>()) {
      return (data != null ? _i10.DJSet.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.AuthProviderType?>()) {
      return (data != null ? _i11.AuthProviderType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.ChatMessageType?>()) {
      return (data != null ? _i12.ChatMessageType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.ContactStatus?>()) {
      return (data != null ? _i13.ContactStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.DjActionType?>()) {
      return (data != null ? _i14.DjActionType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.MemberPresenceStatus?>()) {
      return (data != null ? _i15.MemberPresenceStatus.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i16.MemberRole?>()) {
      return (data != null ? _i16.MemberRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.NotificationType?>()) {
      return (data != null ? _i17.NotificationType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.PaymentProvider?>()) {
      return (data != null ? _i18.PaymentProvider.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.PaymentStatus?>()) {
      return (data != null ? _i19.PaymentStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.PriceTier?>()) {
      return (data != null ? _i20.PriceTier.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.RoomStatus?>()) {
      return (data != null ? _i21.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.RoomType?>()) {
      return (data != null ? _i22.RoomType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.SubscriptionTier?>()) {
      return (data != null ? _i23.SubscriptionTier.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.TrackSource?>()) {
      return (data != null ? _i24.TrackSource.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.ChatDeletedEvent?>()) {
      return (data != null ? _i25.ChatDeletedEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.ChatMessageEvent?>()) {
      return (data != null ? _i25.ChatMessageEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.DjCrossfaderEvent?>()) {
      return (data != null ? _i25.DjCrossfaderEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.DjSyncEvent?>()) {
      return (data != null ? _i25.DjSyncEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.PermissionForceMuteEvent?>()) {
      return (data != null
              ? _i25.PermissionForceMuteEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i25.PermissionRoleChangeEvent?>()) {
      return (data != null
              ? _i25.PermissionRoleChangeEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i25.PermissionRoomUpdateEvent?>()) {
      return (data != null
              ? _i25.PermissionRoomUpdateEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i25.PermissionUserUpdateEvent?>()) {
      return (data != null
              ? _i25.PermissionUserUpdateEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i25.PlaybackEndedEvent?>()) {
      return (data != null ? _i25.PlaybackEndedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.PlaybackNextEvent?>()) {
      return (data != null ? _i25.PlaybackNextEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.PlaybackPauseEvent?>()) {
      return (data != null ? _i25.PlaybackPauseEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.PlaybackPlayEvent?>()) {
      return (data != null ? _i25.PlaybackPlayEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.PlaybackSeekEvent?>()) {
      return (data != null ? _i25.PlaybackSeekEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.PlaybackTrackChangedEvent?>()) {
      return (data != null
              ? _i25.PlaybackTrackChangedEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i25.PresenceAwayEvent?>()) {
      return (data != null ? _i25.PresenceAwayEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.PresenceBackEvent?>()) {
      return (data != null ? _i25.PresenceBackEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.PresenceHostChangedEvent?>()) {
      return (data != null
              ? _i25.PresenceHostChangedEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i25.PresenceJoinEvent?>()) {
      return (data != null ? _i25.PresenceJoinEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.PresenceKickedEvent?>()) {
      return (data != null ? _i25.PresenceKickedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.PresenceLeaveEvent?>()) {
      return (data != null ? _i25.PresenceLeaveEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.PresenceListenerCountEvent?>()) {
      return (data != null
              ? _i25.PresenceListenerCountEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i25.PresenceRejoinEvent?>()) {
      return (data != null ? _i25.PresenceRejoinEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.PresenceRoomEndedEvent?>()) {
      return (data != null ? _i25.PresenceRoomEndedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.QueueAddEvent?>()) {
      return (data != null ? _i25.QueueAddEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.QueueRemoveEvent?>()) {
      return (data != null ? _i25.QueueRemoveEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.QueueReorderEvent?>()) {
      return (data != null ? _i25.QueueReorderEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.ReactionEmojiEvent?>()) {
      return (data != null ? _i25.ReactionEmojiEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.VoiceHandRaiseEvent?>()) {
      return (data != null ? _i25.VoiceHandRaiseEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.VoiceMutedEvent?>()) {
      return (data != null ? _i25.VoiceMutedEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.VoiceSpeakApprovedEvent?>()) {
      return (data != null ? _i25.VoiceSpeakApprovedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.VoiceSpeakDeniedEvent?>()) {
      return (data != null ? _i25.VoiceSpeakDeniedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.VoiceSpeakingEvent?>()) {
      return (data != null ? _i25.VoiceSpeakingEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.VoiceUnmutedEvent?>()) {
      return (data != null ? _i25.VoiceUnmutedEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.NotRoomMemberException?>()) {
      return (data != null ? _i26.NotRoomMemberException.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i27.PermissionDeniedException?>()) {
      return (data != null
              ? _i27.PermissionDeniedException.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i28.ProfileNotFoundException?>()) {
      return (data != null
              ? _i28.ProfileNotFoundException.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i29.RoomNotFoundException?>()) {
      return (data != null ? _i29.RoomNotFoundException.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i30.RoomNotJoinableException?>()) {
      return (data != null
              ? _i30.RoomNotJoinableException.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i31.LivekitJoinInfo?>()) {
      return (data != null ? _i31.LivekitJoinInfo.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.PlaybackState?>()) {
      return (data != null ? _i32.PlaybackState.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.Playlist?>()) {
      return (data != null ? _i33.Playlist.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.PlaylistItem?>()) {
      return (data != null ? _i34.PlaylistItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i35.QueueItem?>()) {
      return (data != null ? _i35.QueueItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i36.Room?>()) {
      return (data != null ? _i36.Room.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i37.RoomMember?>()) {
      return (data != null ? _i37.RoomMember.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.RoomPayment?>()) {
      return (data != null ? _i38.RoomPayment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i39.RoomSession?>()) {
      return (data != null ? _i39.RoomSession.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i40.RoomSnapshot?>()) {
      return (data != null ? _i40.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i41.ScheduledRoom?>()) {
      return (data != null ? _i41.ScheduledRoom.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i42.Track?>()) {
      return (data != null ? _i42.Track.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i43.DJSetAnalytics?>()) {
      return (data != null ? _i43.DJSetAnalytics.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i44.LastSessionDetail?>()) {
      return (data != null ? _i44.LastSessionDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i45.ListenerDropOffPoint?>()) {
      return (data != null ? _i45.ListenerDropOffPoint.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i46.OnlineFriend?>()) {
      return (data != null ? _i46.OnlineFriend.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i47.PlaylistDetail?>()) {
      return (data != null ? _i47.PlaylistDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i48.RoomPermissions?>()) {
      return (data != null ? _i48.RoomPermissions.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i49.UpcomingSetDetail?>()) {
      return (data != null ? _i49.UpcomingSetDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i50.UserSettings?>()) {
      return (data != null ? _i50.UserSettings.fromJson(data) : null) as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == _i1.getType<Map<String, String>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<String>(v)),
                )
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == Map<String, bool>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<bool>(v)),
          )
          as T;
    }
    if (t == _i1.getType<Map<String, bool>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<bool>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_i37.RoomMember>) {
      return (data as List).map((e) => deserialize<_i37.RoomMember>(e)).toList()
          as T;
    }
    if (t == List<_i35.QueueItem>) {
      return (data as List).map((e) => deserialize<_i35.QueueItem>(e)).toList()
          as T;
    }
    if (t == List<_i42.Track>) {
      return (data as List).map((e) => deserialize<_i42.Track>(e)).toList()
          as T;
    }
    if (t == List<_i7.ChatMessage>) {
      return (data as List).map((e) => deserialize<_i7.ChatMessage>(e)).toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == _i1.getType<Map<String, int>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<int>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_i45.ListenerDropOffPoint>) {
      return (data as List)
              .map((e) => deserialize<_i45.ListenerDropOffPoint>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i45.ListenerDropOffPoint>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i45.ListenerDropOffPoint>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i34.PlaylistItem>) {
      return (data as List)
              .map((e) => deserialize<_i34.PlaylistItem>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i51.AppUserProfile>) {
      return (data as List)
              .map((e) => deserialize<_i51.AppUserProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_i52.Contact>) {
      return (data as List).map((e) => deserialize<_i52.Contact>(e)).toList()
          as T;
    }
    if (t == List<_i53.OnlineFriend>) {
      return (data as List)
              .map((e) => deserialize<_i53.OnlineFriend>(e))
              .toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_i54.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_i54.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == Map<String, bool>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<bool>(v)),
          )
          as T;
    }
    if (t == List<_i55.Playlist>) {
      return (data as List).map((e) => deserialize<_i55.Playlist>(e)).toList()
          as T;
    }
    if (t == List<_i56.Room>) {
      return (data as List).map((e) => deserialize<_i56.Room>(e)).toList() as T;
    }
    if (t == List<_i57.UpcomingSetDetail>) {
      return (data as List)
              .map((e) => deserialize<_i57.UpcomingSetDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_i1.UuidValue>) {
      return (data as List).map((e) => deserialize<_i1.UuidValue>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    try {
      return _i3.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i4.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i5.AppNotification => 'AppNotification',
      _i6.AppUserProfile => 'AppUserProfile',
      _i7.ChatMessage => 'ChatMessage',
      _i8.Contact => 'Contact',
      _i9.DjSessionEvent => 'DjSessionEvent',
      _i10.DJSet => 'DJSet',
      _i11.AuthProviderType => 'AuthProviderType',
      _i12.ChatMessageType => 'ChatMessageType',
      _i13.ContactStatus => 'ContactStatus',
      _i14.DjActionType => 'DjActionType',
      _i15.MemberPresenceStatus => 'MemberPresenceStatus',
      _i16.MemberRole => 'MemberRole',
      _i17.NotificationType => 'NotificationType',
      _i18.PaymentProvider => 'PaymentProvider',
      _i19.PaymentStatus => 'PaymentStatus',
      _i20.PriceTier => 'PriceTier',
      _i21.RoomStatus => 'RoomStatus',
      _i22.RoomType => 'RoomType',
      _i23.SubscriptionTier => 'SubscriptionTier',
      _i24.TrackSource => 'TrackSource',
      _i25.ChatDeletedEvent => 'ChatDeletedEvent',
      _i25.ChatMessageEvent => 'ChatMessageEvent',
      _i25.DjCrossfaderEvent => 'DjCrossfaderEvent',
      _i25.DjSyncEvent => 'DjSyncEvent',
      _i25.PermissionForceMuteEvent => 'PermissionForceMuteEvent',
      _i25.PermissionRoleChangeEvent => 'PermissionRoleChangeEvent',
      _i25.PermissionRoomUpdateEvent => 'PermissionRoomUpdateEvent',
      _i25.PermissionUserUpdateEvent => 'PermissionUserUpdateEvent',
      _i25.PlaybackEndedEvent => 'PlaybackEndedEvent',
      _i25.PlaybackNextEvent => 'PlaybackNextEvent',
      _i25.PlaybackPauseEvent => 'PlaybackPauseEvent',
      _i25.PlaybackPlayEvent => 'PlaybackPlayEvent',
      _i25.PlaybackSeekEvent => 'PlaybackSeekEvent',
      _i25.PlaybackTrackChangedEvent => 'PlaybackTrackChangedEvent',
      _i25.PresenceAwayEvent => 'PresenceAwayEvent',
      _i25.PresenceBackEvent => 'PresenceBackEvent',
      _i25.PresenceHostChangedEvent => 'PresenceHostChangedEvent',
      _i25.PresenceJoinEvent => 'PresenceJoinEvent',
      _i25.PresenceKickedEvent => 'PresenceKickedEvent',
      _i25.PresenceLeaveEvent => 'PresenceLeaveEvent',
      _i25.PresenceListenerCountEvent => 'PresenceListenerCountEvent',
      _i25.PresenceRejoinEvent => 'PresenceRejoinEvent',
      _i25.PresenceRoomEndedEvent => 'PresenceRoomEndedEvent',
      _i25.QueueAddEvent => 'QueueAddEvent',
      _i25.QueueRemoveEvent => 'QueueRemoveEvent',
      _i25.QueueReorderEvent => 'QueueReorderEvent',
      _i25.ReactionEmojiEvent => 'ReactionEmojiEvent',
      _i25.VoiceHandRaiseEvent => 'VoiceHandRaiseEvent',
      _i25.VoiceMutedEvent => 'VoiceMutedEvent',
      _i25.VoiceSpeakApprovedEvent => 'VoiceSpeakApprovedEvent',
      _i25.VoiceSpeakDeniedEvent => 'VoiceSpeakDeniedEvent',
      _i25.VoiceSpeakingEvent => 'VoiceSpeakingEvent',
      _i25.VoiceUnmutedEvent => 'VoiceUnmutedEvent',
      _i26.NotRoomMemberException => 'NotRoomMemberException',
      _i27.PermissionDeniedException => 'PermissionDeniedException',
      _i28.ProfileNotFoundException => 'ProfileNotFoundException',
      _i29.RoomNotFoundException => 'RoomNotFoundException',
      _i30.RoomNotJoinableException => 'RoomNotJoinableException',
      _i31.LivekitJoinInfo => 'LivekitJoinInfo',
      _i32.PlaybackState => 'PlaybackState',
      _i33.Playlist => 'Playlist',
      _i34.PlaylistItem => 'PlaylistItem',
      _i35.QueueItem => 'QueueItem',
      _i36.Room => 'Room',
      _i37.RoomMember => 'RoomMember',
      _i38.RoomPayment => 'RoomPayment',
      _i39.RoomSession => 'RoomSession',
      _i40.RoomSnapshot => 'RoomSnapshot',
      _i41.ScheduledRoom => 'ScheduledRoom',
      _i42.Track => 'Track',
      _i43.DJSetAnalytics => 'DJSetAnalytics',
      _i44.LastSessionDetail => 'LastSessionDetail',
      _i45.ListenerDropOffPoint => 'ListenerDropOffPoint',
      _i46.OnlineFriend => 'OnlineFriend',
      _i47.PlaylistDetail => 'PlaylistDetail',
      _i48.RoomPermissions => 'RoomPermissions',
      _i49.UpcomingSetDetail => 'UpcomingSetDetail',
      _i50.UserSettings => 'UserSettings',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('syncroom.', '');
    }

    switch (data) {
      case _i5.AppNotification():
        return 'AppNotification';
      case _i6.AppUserProfile():
        return 'AppUserProfile';
      case _i7.ChatMessage():
        return 'ChatMessage';
      case _i8.Contact():
        return 'Contact';
      case _i9.DjSessionEvent():
        return 'DjSessionEvent';
      case _i10.DJSet():
        return 'DJSet';
      case _i11.AuthProviderType():
        return 'AuthProviderType';
      case _i12.ChatMessageType():
        return 'ChatMessageType';
      case _i13.ContactStatus():
        return 'ContactStatus';
      case _i14.DjActionType():
        return 'DjActionType';
      case _i15.MemberPresenceStatus():
        return 'MemberPresenceStatus';
      case _i16.MemberRole():
        return 'MemberRole';
      case _i17.NotificationType():
        return 'NotificationType';
      case _i18.PaymentProvider():
        return 'PaymentProvider';
      case _i19.PaymentStatus():
        return 'PaymentStatus';
      case _i20.PriceTier():
        return 'PriceTier';
      case _i21.RoomStatus():
        return 'RoomStatus';
      case _i22.RoomType():
        return 'RoomType';
      case _i23.SubscriptionTier():
        return 'SubscriptionTier';
      case _i24.TrackSource():
        return 'TrackSource';
      case _i25.ChatDeletedEvent():
        return 'ChatDeletedEvent';
      case _i25.ChatMessageEvent():
        return 'ChatMessageEvent';
      case _i25.DjCrossfaderEvent():
        return 'DjCrossfaderEvent';
      case _i25.DjSyncEvent():
        return 'DjSyncEvent';
      case _i25.PermissionForceMuteEvent():
        return 'PermissionForceMuteEvent';
      case _i25.PermissionRoleChangeEvent():
        return 'PermissionRoleChangeEvent';
      case _i25.PermissionRoomUpdateEvent():
        return 'PermissionRoomUpdateEvent';
      case _i25.PermissionUserUpdateEvent():
        return 'PermissionUserUpdateEvent';
      case _i25.PlaybackEndedEvent():
        return 'PlaybackEndedEvent';
      case _i25.PlaybackNextEvent():
        return 'PlaybackNextEvent';
      case _i25.PlaybackPauseEvent():
        return 'PlaybackPauseEvent';
      case _i25.PlaybackPlayEvent():
        return 'PlaybackPlayEvent';
      case _i25.PlaybackSeekEvent():
        return 'PlaybackSeekEvent';
      case _i25.PlaybackTrackChangedEvent():
        return 'PlaybackTrackChangedEvent';
      case _i25.PresenceAwayEvent():
        return 'PresenceAwayEvent';
      case _i25.PresenceBackEvent():
        return 'PresenceBackEvent';
      case _i25.PresenceHostChangedEvent():
        return 'PresenceHostChangedEvent';
      case _i25.PresenceJoinEvent():
        return 'PresenceJoinEvent';
      case _i25.PresenceKickedEvent():
        return 'PresenceKickedEvent';
      case _i25.PresenceLeaveEvent():
        return 'PresenceLeaveEvent';
      case _i25.PresenceListenerCountEvent():
        return 'PresenceListenerCountEvent';
      case _i25.PresenceRejoinEvent():
        return 'PresenceRejoinEvent';
      case _i25.PresenceRoomEndedEvent():
        return 'PresenceRoomEndedEvent';
      case _i25.QueueAddEvent():
        return 'QueueAddEvent';
      case _i25.QueueRemoveEvent():
        return 'QueueRemoveEvent';
      case _i25.QueueReorderEvent():
        return 'QueueReorderEvent';
      case _i25.ReactionEmojiEvent():
        return 'ReactionEmojiEvent';
      case _i25.VoiceHandRaiseEvent():
        return 'VoiceHandRaiseEvent';
      case _i25.VoiceMutedEvent():
        return 'VoiceMutedEvent';
      case _i25.VoiceSpeakApprovedEvent():
        return 'VoiceSpeakApprovedEvent';
      case _i25.VoiceSpeakDeniedEvent():
        return 'VoiceSpeakDeniedEvent';
      case _i25.VoiceSpeakingEvent():
        return 'VoiceSpeakingEvent';
      case _i25.VoiceUnmutedEvent():
        return 'VoiceUnmutedEvent';
      case _i26.NotRoomMemberException():
        return 'NotRoomMemberException';
      case _i27.PermissionDeniedException():
        return 'PermissionDeniedException';
      case _i28.ProfileNotFoundException():
        return 'ProfileNotFoundException';
      case _i29.RoomNotFoundException():
        return 'RoomNotFoundException';
      case _i30.RoomNotJoinableException():
        return 'RoomNotJoinableException';
      case _i31.LivekitJoinInfo():
        return 'LivekitJoinInfo';
      case _i32.PlaybackState():
        return 'PlaybackState';
      case _i33.Playlist():
        return 'Playlist';
      case _i34.PlaylistItem():
        return 'PlaylistItem';
      case _i35.QueueItem():
        return 'QueueItem';
      case _i36.Room():
        return 'Room';
      case _i37.RoomMember():
        return 'RoomMember';
      case _i38.RoomPayment():
        return 'RoomPayment';
      case _i39.RoomSession():
        return 'RoomSession';
      case _i40.RoomSnapshot():
        return 'RoomSnapshot';
      case _i41.ScheduledRoom():
        return 'ScheduledRoom';
      case _i42.Track():
        return 'Track';
      case _i43.DJSetAnalytics():
        return 'DJSetAnalytics';
      case _i44.LastSessionDetail():
        return 'LastSessionDetail';
      case _i45.ListenerDropOffPoint():
        return 'ListenerDropOffPoint';
      case _i46.OnlineFriend():
        return 'OnlineFriend';
      case _i47.PlaylistDetail():
        return 'PlaylistDetail';
      case _i48.RoomPermissions():
        return 'RoomPermissions';
      case _i49.UpcomingSetDetail():
        return 'UpcomingSetDetail';
      case _i50.UserSettings():
        return 'UserSettings';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
    }
    className = _i3.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i4.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppNotification') {
      return deserialize<_i5.AppNotification>(data['data']);
    }
    if (dataClassName == 'AppUserProfile') {
      return deserialize<_i6.AppUserProfile>(data['data']);
    }
    if (dataClassName == 'ChatMessage') {
      return deserialize<_i7.ChatMessage>(data['data']);
    }
    if (dataClassName == 'Contact') {
      return deserialize<_i8.Contact>(data['data']);
    }
    if (dataClassName == 'DjSessionEvent') {
      return deserialize<_i9.DjSessionEvent>(data['data']);
    }
    if (dataClassName == 'DJSet') {
      return deserialize<_i10.DJSet>(data['data']);
    }
    if (dataClassName == 'AuthProviderType') {
      return deserialize<_i11.AuthProviderType>(data['data']);
    }
    if (dataClassName == 'ChatMessageType') {
      return deserialize<_i12.ChatMessageType>(data['data']);
    }
    if (dataClassName == 'ContactStatus') {
      return deserialize<_i13.ContactStatus>(data['data']);
    }
    if (dataClassName == 'DjActionType') {
      return deserialize<_i14.DjActionType>(data['data']);
    }
    if (dataClassName == 'MemberPresenceStatus') {
      return deserialize<_i15.MemberPresenceStatus>(data['data']);
    }
    if (dataClassName == 'MemberRole') {
      return deserialize<_i16.MemberRole>(data['data']);
    }
    if (dataClassName == 'NotificationType') {
      return deserialize<_i17.NotificationType>(data['data']);
    }
    if (dataClassName == 'PaymentProvider') {
      return deserialize<_i18.PaymentProvider>(data['data']);
    }
    if (dataClassName == 'PaymentStatus') {
      return deserialize<_i19.PaymentStatus>(data['data']);
    }
    if (dataClassName == 'PriceTier') {
      return deserialize<_i20.PriceTier>(data['data']);
    }
    if (dataClassName == 'RoomStatus') {
      return deserialize<_i21.RoomStatus>(data['data']);
    }
    if (dataClassName == 'RoomType') {
      return deserialize<_i22.RoomType>(data['data']);
    }
    if (dataClassName == 'SubscriptionTier') {
      return deserialize<_i23.SubscriptionTier>(data['data']);
    }
    if (dataClassName == 'TrackSource') {
      return deserialize<_i24.TrackSource>(data['data']);
    }
    if (dataClassName == 'ChatDeletedEvent') {
      return deserialize<_i25.ChatDeletedEvent>(data['data']);
    }
    if (dataClassName == 'ChatMessageEvent') {
      return deserialize<_i25.ChatMessageEvent>(data['data']);
    }
    if (dataClassName == 'DjCrossfaderEvent') {
      return deserialize<_i25.DjCrossfaderEvent>(data['data']);
    }
    if (dataClassName == 'DjSyncEvent') {
      return deserialize<_i25.DjSyncEvent>(data['data']);
    }
    if (dataClassName == 'PermissionForceMuteEvent') {
      return deserialize<_i25.PermissionForceMuteEvent>(data['data']);
    }
    if (dataClassName == 'PermissionRoleChangeEvent') {
      return deserialize<_i25.PermissionRoleChangeEvent>(data['data']);
    }
    if (dataClassName == 'PermissionRoomUpdateEvent') {
      return deserialize<_i25.PermissionRoomUpdateEvent>(data['data']);
    }
    if (dataClassName == 'PermissionUserUpdateEvent') {
      return deserialize<_i25.PermissionUserUpdateEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackEndedEvent') {
      return deserialize<_i25.PlaybackEndedEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackNextEvent') {
      return deserialize<_i25.PlaybackNextEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackPauseEvent') {
      return deserialize<_i25.PlaybackPauseEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackPlayEvent') {
      return deserialize<_i25.PlaybackPlayEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackSeekEvent') {
      return deserialize<_i25.PlaybackSeekEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackTrackChangedEvent') {
      return deserialize<_i25.PlaybackTrackChangedEvent>(data['data']);
    }
    if (dataClassName == 'PresenceAwayEvent') {
      return deserialize<_i25.PresenceAwayEvent>(data['data']);
    }
    if (dataClassName == 'PresenceBackEvent') {
      return deserialize<_i25.PresenceBackEvent>(data['data']);
    }
    if (dataClassName == 'PresenceHostChangedEvent') {
      return deserialize<_i25.PresenceHostChangedEvent>(data['data']);
    }
    if (dataClassName == 'PresenceJoinEvent') {
      return deserialize<_i25.PresenceJoinEvent>(data['data']);
    }
    if (dataClassName == 'PresenceKickedEvent') {
      return deserialize<_i25.PresenceKickedEvent>(data['data']);
    }
    if (dataClassName == 'PresenceLeaveEvent') {
      return deserialize<_i25.PresenceLeaveEvent>(data['data']);
    }
    if (dataClassName == 'PresenceListenerCountEvent') {
      return deserialize<_i25.PresenceListenerCountEvent>(data['data']);
    }
    if (dataClassName == 'PresenceRejoinEvent') {
      return deserialize<_i25.PresenceRejoinEvent>(data['data']);
    }
    if (dataClassName == 'PresenceRoomEndedEvent') {
      return deserialize<_i25.PresenceRoomEndedEvent>(data['data']);
    }
    if (dataClassName == 'QueueAddEvent') {
      return deserialize<_i25.QueueAddEvent>(data['data']);
    }
    if (dataClassName == 'QueueRemoveEvent') {
      return deserialize<_i25.QueueRemoveEvent>(data['data']);
    }
    if (dataClassName == 'QueueReorderEvent') {
      return deserialize<_i25.QueueReorderEvent>(data['data']);
    }
    if (dataClassName == 'ReactionEmojiEvent') {
      return deserialize<_i25.ReactionEmojiEvent>(data['data']);
    }
    if (dataClassName == 'VoiceHandRaiseEvent') {
      return deserialize<_i25.VoiceHandRaiseEvent>(data['data']);
    }
    if (dataClassName == 'VoiceMutedEvent') {
      return deserialize<_i25.VoiceMutedEvent>(data['data']);
    }
    if (dataClassName == 'VoiceSpeakApprovedEvent') {
      return deserialize<_i25.VoiceSpeakApprovedEvent>(data['data']);
    }
    if (dataClassName == 'VoiceSpeakDeniedEvent') {
      return deserialize<_i25.VoiceSpeakDeniedEvent>(data['data']);
    }
    if (dataClassName == 'VoiceSpeakingEvent') {
      return deserialize<_i25.VoiceSpeakingEvent>(data['data']);
    }
    if (dataClassName == 'VoiceUnmutedEvent') {
      return deserialize<_i25.VoiceUnmutedEvent>(data['data']);
    }
    if (dataClassName == 'NotRoomMemberException') {
      return deserialize<_i26.NotRoomMemberException>(data['data']);
    }
    if (dataClassName == 'PermissionDeniedException') {
      return deserialize<_i27.PermissionDeniedException>(data['data']);
    }
    if (dataClassName == 'ProfileNotFoundException') {
      return deserialize<_i28.ProfileNotFoundException>(data['data']);
    }
    if (dataClassName == 'RoomNotFoundException') {
      return deserialize<_i29.RoomNotFoundException>(data['data']);
    }
    if (dataClassName == 'RoomNotJoinableException') {
      return deserialize<_i30.RoomNotJoinableException>(data['data']);
    }
    if (dataClassName == 'LivekitJoinInfo') {
      return deserialize<_i31.LivekitJoinInfo>(data['data']);
    }
    if (dataClassName == 'PlaybackState') {
      return deserialize<_i32.PlaybackState>(data['data']);
    }
    if (dataClassName == 'Playlist') {
      return deserialize<_i33.Playlist>(data['data']);
    }
    if (dataClassName == 'PlaylistItem') {
      return deserialize<_i34.PlaylistItem>(data['data']);
    }
    if (dataClassName == 'QueueItem') {
      return deserialize<_i35.QueueItem>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_i36.Room>(data['data']);
    }
    if (dataClassName == 'RoomMember') {
      return deserialize<_i37.RoomMember>(data['data']);
    }
    if (dataClassName == 'RoomPayment') {
      return deserialize<_i38.RoomPayment>(data['data']);
    }
    if (dataClassName == 'RoomSession') {
      return deserialize<_i39.RoomSession>(data['data']);
    }
    if (dataClassName == 'RoomSnapshot') {
      return deserialize<_i40.RoomSnapshot>(data['data']);
    }
    if (dataClassName == 'ScheduledRoom') {
      return deserialize<_i41.ScheduledRoom>(data['data']);
    }
    if (dataClassName == 'Track') {
      return deserialize<_i42.Track>(data['data']);
    }
    if (dataClassName == 'DJSetAnalytics') {
      return deserialize<_i43.DJSetAnalytics>(data['data']);
    }
    if (dataClassName == 'LastSessionDetail') {
      return deserialize<_i44.LastSessionDetail>(data['data']);
    }
    if (dataClassName == 'ListenerDropOffPoint') {
      return deserialize<_i45.ListenerDropOffPoint>(data['data']);
    }
    if (dataClassName == 'OnlineFriend') {
      return deserialize<_i46.OnlineFriend>(data['data']);
    }
    if (dataClassName == 'PlaylistDetail') {
      return deserialize<_i47.PlaylistDetail>(data['data']);
    }
    if (dataClassName == 'RoomPermissions') {
      return deserialize<_i48.RoomPermissions>(data['data']);
    }
    if (dataClassName == 'UpcomingSetDetail') {
      return deserialize<_i49.UpcomingSetDetail>(data['data']);
    }
    if (dataClassName == 'UserSettings') {
      return deserialize<_i50.UserSettings>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i3.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i4.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i3.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i4.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i5.AppNotification:
        return _i5.AppNotification.t;
      case _i6.AppUserProfile:
        return _i6.AppUserProfile.t;
      case _i7.ChatMessage:
        return _i7.ChatMessage.t;
      case _i8.Contact:
        return _i8.Contact.t;
      case _i9.DjSessionEvent:
        return _i9.DjSessionEvent.t;
      case _i10.DJSet:
        return _i10.DJSet.t;
      case _i33.Playlist:
        return _i33.Playlist.t;
      case _i34.PlaylistItem:
        return _i34.PlaylistItem.t;
      case _i35.QueueItem:
        return _i35.QueueItem.t;
      case _i36.Room:
        return _i36.Room.t;
      case _i37.RoomMember:
        return _i37.RoomMember.t;
      case _i38.RoomPayment:
        return _i38.RoomPayment.t;
      case _i39.RoomSession:
        return _i39.RoomSession.t;
      case _i41.ScheduledRoom:
        return _i41.ScheduledRoom.t;
      case _i42.Track:
        return _i42.Track.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'syncroom';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i3.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i4.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
