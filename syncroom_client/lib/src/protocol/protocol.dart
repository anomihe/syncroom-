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
import 'app_notification.dart' as _i2;
import 'app_user_profile.dart' as _i3;
import 'chat_message.dart' as _i4;
import 'contact.dart' as _i5;
import 'dj_session_event.dart' as _i6;
import 'dj_set.dart' as _i7;
import 'enums/auth_provider_type.dart' as _i8;
import 'enums/chat_message_type.dart' as _i9;
import 'enums/contact_status.dart' as _i10;
import 'enums/dj_action_type.dart' as _i11;
import 'enums/member_presence_status.dart' as _i12;
import 'enums/member_role.dart' as _i13;
import 'enums/notification_type.dart' as _i14;
import 'enums/payment_provider.dart' as _i15;
import 'enums/payment_status.dart' as _i16;
import 'enums/price_tier.dart' as _i17;
import 'enums/room_status.dart' as _i18;
import 'enums/room_type.dart' as _i19;
import 'enums/subscription_tier.dart' as _i20;
import 'enums/track_source.dart' as _i21;
import 'events/room_event.dart' as _i22;
import 'exceptions/not_room_member_exception.dart' as _i23;
import 'exceptions/permission_denied_exception.dart' as _i24;
import 'exceptions/profile_not_found_exception.dart' as _i25;
import 'exceptions/room_not_found_exception.dart' as _i26;
import 'exceptions/room_not_joinable_exception.dart' as _i27;
import 'livekit_join_info.dart' as _i28;
import 'playback_state.dart' as _i29;
import 'playlist.dart' as _i30;
import 'playlist_item.dart' as _i31;
import 'queue_item.dart' as _i32;
import 'room.dart' as _i33;
import 'room_member.dart' as _i34;
import 'room_payment.dart' as _i35;
import 'room_session.dart' as _i36;
import 'room_snapshot.dart' as _i37;
import 'scheduled_room.dart' as _i38;
import 'track.dart' as _i39;
import 'values/dj_set_analytics.dart' as _i40;
import 'values/last_session_detail.dart' as _i41;
import 'values/listener_drop_off_point.dart' as _i42;
import 'values/online_friend.dart' as _i43;
import 'values/playlist_detail.dart' as _i44;
import 'values/room_permissions.dart' as _i45;
import 'values/upcoming_set_detail.dart' as _i46;
import 'values/user_settings.dart' as _i47;
import 'package:syncroom_client/src/protocol/app_user_profile.dart' as _i48;
import 'package:syncroom_client/src/protocol/contact.dart' as _i49;
import 'package:syncroom_client/src/protocol/values/online_friend.dart' as _i50;
import 'package:syncroom_client/src/protocol/app_notification.dart' as _i51;
import 'package:syncroom_client/src/protocol/playlist.dart' as _i52;
import 'package:syncroom_client/src/protocol/room.dart' as _i53;
import 'package:syncroom_client/src/protocol/values/upcoming_set_detail.dart'
    as _i54;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i55;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i56;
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
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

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

    if (t == _i2.AppNotification) {
      return _i2.AppNotification.fromJson(data) as T;
    }
    if (t == _i3.AppUserProfile) {
      return _i3.AppUserProfile.fromJson(data) as T;
    }
    if (t == _i4.ChatMessage) {
      return _i4.ChatMessage.fromJson(data) as T;
    }
    if (t == _i5.Contact) {
      return _i5.Contact.fromJson(data) as T;
    }
    if (t == _i6.DjSessionEvent) {
      return _i6.DjSessionEvent.fromJson(data) as T;
    }
    if (t == _i7.DJSet) {
      return _i7.DJSet.fromJson(data) as T;
    }
    if (t == _i8.AuthProviderType) {
      return _i8.AuthProviderType.fromJson(data) as T;
    }
    if (t == _i9.ChatMessageType) {
      return _i9.ChatMessageType.fromJson(data) as T;
    }
    if (t == _i10.ContactStatus) {
      return _i10.ContactStatus.fromJson(data) as T;
    }
    if (t == _i11.DjActionType) {
      return _i11.DjActionType.fromJson(data) as T;
    }
    if (t == _i12.MemberPresenceStatus) {
      return _i12.MemberPresenceStatus.fromJson(data) as T;
    }
    if (t == _i13.MemberRole) {
      return _i13.MemberRole.fromJson(data) as T;
    }
    if (t == _i14.NotificationType) {
      return _i14.NotificationType.fromJson(data) as T;
    }
    if (t == _i15.PaymentProvider) {
      return _i15.PaymentProvider.fromJson(data) as T;
    }
    if (t == _i16.PaymentStatus) {
      return _i16.PaymentStatus.fromJson(data) as T;
    }
    if (t == _i17.PriceTier) {
      return _i17.PriceTier.fromJson(data) as T;
    }
    if (t == _i18.RoomStatus) {
      return _i18.RoomStatus.fromJson(data) as T;
    }
    if (t == _i19.RoomType) {
      return _i19.RoomType.fromJson(data) as T;
    }
    if (t == _i20.SubscriptionTier) {
      return _i20.SubscriptionTier.fromJson(data) as T;
    }
    if (t == _i21.TrackSource) {
      return _i21.TrackSource.fromJson(data) as T;
    }
    if (t == _i22.ChatDeletedEvent) {
      return _i22.ChatDeletedEvent.fromJson(data) as T;
    }
    if (t == _i22.ChatMessageEvent) {
      return _i22.ChatMessageEvent.fromJson(data) as T;
    }
    if (t == _i22.DjCrossfaderEvent) {
      return _i22.DjCrossfaderEvent.fromJson(data) as T;
    }
    if (t == _i22.DjSyncEvent) {
      return _i22.DjSyncEvent.fromJson(data) as T;
    }
    if (t == _i22.PermissionForceMuteEvent) {
      return _i22.PermissionForceMuteEvent.fromJson(data) as T;
    }
    if (t == _i22.PermissionRoleChangeEvent) {
      return _i22.PermissionRoleChangeEvent.fromJson(data) as T;
    }
    if (t == _i22.PermissionRoomUpdateEvent) {
      return _i22.PermissionRoomUpdateEvent.fromJson(data) as T;
    }
    if (t == _i22.PermissionUserUpdateEvent) {
      return _i22.PermissionUserUpdateEvent.fromJson(data) as T;
    }
    if (t == _i22.PlaybackEndedEvent) {
      return _i22.PlaybackEndedEvent.fromJson(data) as T;
    }
    if (t == _i22.PlaybackNextEvent) {
      return _i22.PlaybackNextEvent.fromJson(data) as T;
    }
    if (t == _i22.PlaybackPauseEvent) {
      return _i22.PlaybackPauseEvent.fromJson(data) as T;
    }
    if (t == _i22.PlaybackPlayEvent) {
      return _i22.PlaybackPlayEvent.fromJson(data) as T;
    }
    if (t == _i22.PlaybackSeekEvent) {
      return _i22.PlaybackSeekEvent.fromJson(data) as T;
    }
    if (t == _i22.PlaybackTrackChangedEvent) {
      return _i22.PlaybackTrackChangedEvent.fromJson(data) as T;
    }
    if (t == _i22.PresenceAwayEvent) {
      return _i22.PresenceAwayEvent.fromJson(data) as T;
    }
    if (t == _i22.PresenceBackEvent) {
      return _i22.PresenceBackEvent.fromJson(data) as T;
    }
    if (t == _i22.PresenceHostChangedEvent) {
      return _i22.PresenceHostChangedEvent.fromJson(data) as T;
    }
    if (t == _i22.PresenceJoinEvent) {
      return _i22.PresenceJoinEvent.fromJson(data) as T;
    }
    if (t == _i22.PresenceKickedEvent) {
      return _i22.PresenceKickedEvent.fromJson(data) as T;
    }
    if (t == _i22.PresenceLeaveEvent) {
      return _i22.PresenceLeaveEvent.fromJson(data) as T;
    }
    if (t == _i22.PresenceListenerCountEvent) {
      return _i22.PresenceListenerCountEvent.fromJson(data) as T;
    }
    if (t == _i22.PresenceRejoinEvent) {
      return _i22.PresenceRejoinEvent.fromJson(data) as T;
    }
    if (t == _i22.PresenceRoomEndedEvent) {
      return _i22.PresenceRoomEndedEvent.fromJson(data) as T;
    }
    if (t == _i22.QueueAddEvent) {
      return _i22.QueueAddEvent.fromJson(data) as T;
    }
    if (t == _i22.QueueRemoveEvent) {
      return _i22.QueueRemoveEvent.fromJson(data) as T;
    }
    if (t == _i22.QueueReorderEvent) {
      return _i22.QueueReorderEvent.fromJson(data) as T;
    }
    if (t == _i22.ReactionEmojiEvent) {
      return _i22.ReactionEmojiEvent.fromJson(data) as T;
    }
    if (t == _i22.VoiceHandRaiseEvent) {
      return _i22.VoiceHandRaiseEvent.fromJson(data) as T;
    }
    if (t == _i22.VoiceMutedEvent) {
      return _i22.VoiceMutedEvent.fromJson(data) as T;
    }
    if (t == _i22.VoiceSpeakApprovedEvent) {
      return _i22.VoiceSpeakApprovedEvent.fromJson(data) as T;
    }
    if (t == _i22.VoiceSpeakDeniedEvent) {
      return _i22.VoiceSpeakDeniedEvent.fromJson(data) as T;
    }
    if (t == _i22.VoiceSpeakingEvent) {
      return _i22.VoiceSpeakingEvent.fromJson(data) as T;
    }
    if (t == _i22.VoiceUnmutedEvent) {
      return _i22.VoiceUnmutedEvent.fromJson(data) as T;
    }
    if (t == _i23.NotRoomMemberException) {
      return _i23.NotRoomMemberException.fromJson(data) as T;
    }
    if (t == _i24.PermissionDeniedException) {
      return _i24.PermissionDeniedException.fromJson(data) as T;
    }
    if (t == _i25.ProfileNotFoundException) {
      return _i25.ProfileNotFoundException.fromJson(data) as T;
    }
    if (t == _i26.RoomNotFoundException) {
      return _i26.RoomNotFoundException.fromJson(data) as T;
    }
    if (t == _i27.RoomNotJoinableException) {
      return _i27.RoomNotJoinableException.fromJson(data) as T;
    }
    if (t == _i28.LivekitJoinInfo) {
      return _i28.LivekitJoinInfo.fromJson(data) as T;
    }
    if (t == _i29.PlaybackState) {
      return _i29.PlaybackState.fromJson(data) as T;
    }
    if (t == _i30.Playlist) {
      return _i30.Playlist.fromJson(data) as T;
    }
    if (t == _i31.PlaylistItem) {
      return _i31.PlaylistItem.fromJson(data) as T;
    }
    if (t == _i32.QueueItem) {
      return _i32.QueueItem.fromJson(data) as T;
    }
    if (t == _i33.Room) {
      return _i33.Room.fromJson(data) as T;
    }
    if (t == _i34.RoomMember) {
      return _i34.RoomMember.fromJson(data) as T;
    }
    if (t == _i35.RoomPayment) {
      return _i35.RoomPayment.fromJson(data) as T;
    }
    if (t == _i36.RoomSession) {
      return _i36.RoomSession.fromJson(data) as T;
    }
    if (t == _i37.RoomSnapshot) {
      return _i37.RoomSnapshot.fromJson(data) as T;
    }
    if (t == _i38.ScheduledRoom) {
      return _i38.ScheduledRoom.fromJson(data) as T;
    }
    if (t == _i39.Track) {
      return _i39.Track.fromJson(data) as T;
    }
    if (t == _i40.DJSetAnalytics) {
      return _i40.DJSetAnalytics.fromJson(data) as T;
    }
    if (t == _i41.LastSessionDetail) {
      return _i41.LastSessionDetail.fromJson(data) as T;
    }
    if (t == _i42.ListenerDropOffPoint) {
      return _i42.ListenerDropOffPoint.fromJson(data) as T;
    }
    if (t == _i43.OnlineFriend) {
      return _i43.OnlineFriend.fromJson(data) as T;
    }
    if (t == _i44.PlaylistDetail) {
      return _i44.PlaylistDetail.fromJson(data) as T;
    }
    if (t == _i45.RoomPermissions) {
      return _i45.RoomPermissions.fromJson(data) as T;
    }
    if (t == _i46.UpcomingSetDetail) {
      return _i46.UpcomingSetDetail.fromJson(data) as T;
    }
    if (t == _i47.UserSettings) {
      return _i47.UserSettings.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.AppNotification?>()) {
      return (data != null ? _i2.AppNotification.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AppUserProfile?>()) {
      return (data != null ? _i3.AppUserProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.ChatMessage?>()) {
      return (data != null ? _i4.ChatMessage.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Contact?>()) {
      return (data != null ? _i5.Contact.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.DjSessionEvent?>()) {
      return (data != null ? _i6.DjSessionEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.DJSet?>()) {
      return (data != null ? _i7.DJSet.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.AuthProviderType?>()) {
      return (data != null ? _i8.AuthProviderType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.ChatMessageType?>()) {
      return (data != null ? _i9.ChatMessageType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.ContactStatus?>()) {
      return (data != null ? _i10.ContactStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.DjActionType?>()) {
      return (data != null ? _i11.DjActionType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.MemberPresenceStatus?>()) {
      return (data != null ? _i12.MemberPresenceStatus.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i13.MemberRole?>()) {
      return (data != null ? _i13.MemberRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.NotificationType?>()) {
      return (data != null ? _i14.NotificationType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.PaymentProvider?>()) {
      return (data != null ? _i15.PaymentProvider.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.PaymentStatus?>()) {
      return (data != null ? _i16.PaymentStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.PriceTier?>()) {
      return (data != null ? _i17.PriceTier.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.RoomStatus?>()) {
      return (data != null ? _i18.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.RoomType?>()) {
      return (data != null ? _i19.RoomType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.SubscriptionTier?>()) {
      return (data != null ? _i20.SubscriptionTier.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.TrackSource?>()) {
      return (data != null ? _i21.TrackSource.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.ChatDeletedEvent?>()) {
      return (data != null ? _i22.ChatDeletedEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.ChatMessageEvent?>()) {
      return (data != null ? _i22.ChatMessageEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.DjCrossfaderEvent?>()) {
      return (data != null ? _i22.DjCrossfaderEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.DjSyncEvent?>()) {
      return (data != null ? _i22.DjSyncEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.PermissionForceMuteEvent?>()) {
      return (data != null
              ? _i22.PermissionForceMuteEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i22.PermissionRoleChangeEvent?>()) {
      return (data != null
              ? _i22.PermissionRoleChangeEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i22.PermissionRoomUpdateEvent?>()) {
      return (data != null
              ? _i22.PermissionRoomUpdateEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i22.PermissionUserUpdateEvent?>()) {
      return (data != null
              ? _i22.PermissionUserUpdateEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i22.PlaybackEndedEvent?>()) {
      return (data != null ? _i22.PlaybackEndedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.PlaybackNextEvent?>()) {
      return (data != null ? _i22.PlaybackNextEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.PlaybackPauseEvent?>()) {
      return (data != null ? _i22.PlaybackPauseEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.PlaybackPlayEvent?>()) {
      return (data != null ? _i22.PlaybackPlayEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.PlaybackSeekEvent?>()) {
      return (data != null ? _i22.PlaybackSeekEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.PlaybackTrackChangedEvent?>()) {
      return (data != null
              ? _i22.PlaybackTrackChangedEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i22.PresenceAwayEvent?>()) {
      return (data != null ? _i22.PresenceAwayEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.PresenceBackEvent?>()) {
      return (data != null ? _i22.PresenceBackEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.PresenceHostChangedEvent?>()) {
      return (data != null
              ? _i22.PresenceHostChangedEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i22.PresenceJoinEvent?>()) {
      return (data != null ? _i22.PresenceJoinEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.PresenceKickedEvent?>()) {
      return (data != null ? _i22.PresenceKickedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.PresenceLeaveEvent?>()) {
      return (data != null ? _i22.PresenceLeaveEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.PresenceListenerCountEvent?>()) {
      return (data != null
              ? _i22.PresenceListenerCountEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i22.PresenceRejoinEvent?>()) {
      return (data != null ? _i22.PresenceRejoinEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.PresenceRoomEndedEvent?>()) {
      return (data != null ? _i22.PresenceRoomEndedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.QueueAddEvent?>()) {
      return (data != null ? _i22.QueueAddEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.QueueRemoveEvent?>()) {
      return (data != null ? _i22.QueueRemoveEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.QueueReorderEvent?>()) {
      return (data != null ? _i22.QueueReorderEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.ReactionEmojiEvent?>()) {
      return (data != null ? _i22.ReactionEmojiEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.VoiceHandRaiseEvent?>()) {
      return (data != null ? _i22.VoiceHandRaiseEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.VoiceMutedEvent?>()) {
      return (data != null ? _i22.VoiceMutedEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.VoiceSpeakApprovedEvent?>()) {
      return (data != null ? _i22.VoiceSpeakApprovedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.VoiceSpeakDeniedEvent?>()) {
      return (data != null ? _i22.VoiceSpeakDeniedEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.VoiceSpeakingEvent?>()) {
      return (data != null ? _i22.VoiceSpeakingEvent.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.VoiceUnmutedEvent?>()) {
      return (data != null ? _i22.VoiceUnmutedEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.NotRoomMemberException?>()) {
      return (data != null ? _i23.NotRoomMemberException.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i24.PermissionDeniedException?>()) {
      return (data != null
              ? _i24.PermissionDeniedException.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i25.ProfileNotFoundException?>()) {
      return (data != null
              ? _i25.ProfileNotFoundException.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i26.RoomNotFoundException?>()) {
      return (data != null ? _i26.RoomNotFoundException.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i27.RoomNotJoinableException?>()) {
      return (data != null
              ? _i27.RoomNotJoinableException.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i28.LivekitJoinInfo?>()) {
      return (data != null ? _i28.LivekitJoinInfo.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i29.PlaybackState?>()) {
      return (data != null ? _i29.PlaybackState.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.Playlist?>()) {
      return (data != null ? _i30.Playlist.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.PlaylistItem?>()) {
      return (data != null ? _i31.PlaylistItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.QueueItem?>()) {
      return (data != null ? _i32.QueueItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.Room?>()) {
      return (data != null ? _i33.Room.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.RoomMember?>()) {
      return (data != null ? _i34.RoomMember.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i35.RoomPayment?>()) {
      return (data != null ? _i35.RoomPayment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i36.RoomSession?>()) {
      return (data != null ? _i36.RoomSession.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i37.RoomSnapshot?>()) {
      return (data != null ? _i37.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.ScheduledRoom?>()) {
      return (data != null ? _i38.ScheduledRoom.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i39.Track?>()) {
      return (data != null ? _i39.Track.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i40.DJSetAnalytics?>()) {
      return (data != null ? _i40.DJSetAnalytics.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i41.LastSessionDetail?>()) {
      return (data != null ? _i41.LastSessionDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i42.ListenerDropOffPoint?>()) {
      return (data != null ? _i42.ListenerDropOffPoint.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i43.OnlineFriend?>()) {
      return (data != null ? _i43.OnlineFriend.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i44.PlaylistDetail?>()) {
      return (data != null ? _i44.PlaylistDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i45.RoomPermissions?>()) {
      return (data != null ? _i45.RoomPermissions.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i46.UpcomingSetDetail?>()) {
      return (data != null ? _i46.UpcomingSetDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i47.UserSettings?>()) {
      return (data != null ? _i47.UserSettings.fromJson(data) : null) as T;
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
    if (t == List<_i34.RoomMember>) {
      return (data as List).map((e) => deserialize<_i34.RoomMember>(e)).toList()
          as T;
    }
    if (t == List<_i32.QueueItem>) {
      return (data as List).map((e) => deserialize<_i32.QueueItem>(e)).toList()
          as T;
    }
    if (t == List<_i39.Track>) {
      return (data as List).map((e) => deserialize<_i39.Track>(e)).toList()
          as T;
    }
    if (t == List<_i4.ChatMessage>) {
      return (data as List).map((e) => deserialize<_i4.ChatMessage>(e)).toList()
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
    if (t == List<_i42.ListenerDropOffPoint>) {
      return (data as List)
              .map((e) => deserialize<_i42.ListenerDropOffPoint>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i42.ListenerDropOffPoint>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i42.ListenerDropOffPoint>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i31.PlaylistItem>) {
      return (data as List)
              .map((e) => deserialize<_i31.PlaylistItem>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i48.AppUserProfile>) {
      return (data as List)
              .map((e) => deserialize<_i48.AppUserProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_i49.Contact>) {
      return (data as List).map((e) => deserialize<_i49.Contact>(e)).toList()
          as T;
    }
    if (t == List<_i50.OnlineFriend>) {
      return (data as List)
              .map((e) => deserialize<_i50.OnlineFriend>(e))
              .toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_i51.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_i51.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == Map<String, bool>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<bool>(v)),
          )
          as T;
    }
    if (t == List<_i52.Playlist>) {
      return (data as List).map((e) => deserialize<_i52.Playlist>(e)).toList()
          as T;
    }
    if (t == List<_i53.Room>) {
      return (data as List).map((e) => deserialize<_i53.Room>(e)).toList() as T;
    }
    if (t == List<_i54.UpcomingSetDetail>) {
      return (data as List)
              .map((e) => deserialize<_i54.UpcomingSetDetail>(e))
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
      return _i55.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i56.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.AppNotification => 'AppNotification',
      _i3.AppUserProfile => 'AppUserProfile',
      _i4.ChatMessage => 'ChatMessage',
      _i5.Contact => 'Contact',
      _i6.DjSessionEvent => 'DjSessionEvent',
      _i7.DJSet => 'DJSet',
      _i8.AuthProviderType => 'AuthProviderType',
      _i9.ChatMessageType => 'ChatMessageType',
      _i10.ContactStatus => 'ContactStatus',
      _i11.DjActionType => 'DjActionType',
      _i12.MemberPresenceStatus => 'MemberPresenceStatus',
      _i13.MemberRole => 'MemberRole',
      _i14.NotificationType => 'NotificationType',
      _i15.PaymentProvider => 'PaymentProvider',
      _i16.PaymentStatus => 'PaymentStatus',
      _i17.PriceTier => 'PriceTier',
      _i18.RoomStatus => 'RoomStatus',
      _i19.RoomType => 'RoomType',
      _i20.SubscriptionTier => 'SubscriptionTier',
      _i21.TrackSource => 'TrackSource',
      _i22.ChatDeletedEvent => 'ChatDeletedEvent',
      _i22.ChatMessageEvent => 'ChatMessageEvent',
      _i22.DjCrossfaderEvent => 'DjCrossfaderEvent',
      _i22.DjSyncEvent => 'DjSyncEvent',
      _i22.PermissionForceMuteEvent => 'PermissionForceMuteEvent',
      _i22.PermissionRoleChangeEvent => 'PermissionRoleChangeEvent',
      _i22.PermissionRoomUpdateEvent => 'PermissionRoomUpdateEvent',
      _i22.PermissionUserUpdateEvent => 'PermissionUserUpdateEvent',
      _i22.PlaybackEndedEvent => 'PlaybackEndedEvent',
      _i22.PlaybackNextEvent => 'PlaybackNextEvent',
      _i22.PlaybackPauseEvent => 'PlaybackPauseEvent',
      _i22.PlaybackPlayEvent => 'PlaybackPlayEvent',
      _i22.PlaybackSeekEvent => 'PlaybackSeekEvent',
      _i22.PlaybackTrackChangedEvent => 'PlaybackTrackChangedEvent',
      _i22.PresenceAwayEvent => 'PresenceAwayEvent',
      _i22.PresenceBackEvent => 'PresenceBackEvent',
      _i22.PresenceHostChangedEvent => 'PresenceHostChangedEvent',
      _i22.PresenceJoinEvent => 'PresenceJoinEvent',
      _i22.PresenceKickedEvent => 'PresenceKickedEvent',
      _i22.PresenceLeaveEvent => 'PresenceLeaveEvent',
      _i22.PresenceListenerCountEvent => 'PresenceListenerCountEvent',
      _i22.PresenceRejoinEvent => 'PresenceRejoinEvent',
      _i22.PresenceRoomEndedEvent => 'PresenceRoomEndedEvent',
      _i22.QueueAddEvent => 'QueueAddEvent',
      _i22.QueueRemoveEvent => 'QueueRemoveEvent',
      _i22.QueueReorderEvent => 'QueueReorderEvent',
      _i22.ReactionEmojiEvent => 'ReactionEmojiEvent',
      _i22.VoiceHandRaiseEvent => 'VoiceHandRaiseEvent',
      _i22.VoiceMutedEvent => 'VoiceMutedEvent',
      _i22.VoiceSpeakApprovedEvent => 'VoiceSpeakApprovedEvent',
      _i22.VoiceSpeakDeniedEvent => 'VoiceSpeakDeniedEvent',
      _i22.VoiceSpeakingEvent => 'VoiceSpeakingEvent',
      _i22.VoiceUnmutedEvent => 'VoiceUnmutedEvent',
      _i23.NotRoomMemberException => 'NotRoomMemberException',
      _i24.PermissionDeniedException => 'PermissionDeniedException',
      _i25.ProfileNotFoundException => 'ProfileNotFoundException',
      _i26.RoomNotFoundException => 'RoomNotFoundException',
      _i27.RoomNotJoinableException => 'RoomNotJoinableException',
      _i28.LivekitJoinInfo => 'LivekitJoinInfo',
      _i29.PlaybackState => 'PlaybackState',
      _i30.Playlist => 'Playlist',
      _i31.PlaylistItem => 'PlaylistItem',
      _i32.QueueItem => 'QueueItem',
      _i33.Room => 'Room',
      _i34.RoomMember => 'RoomMember',
      _i35.RoomPayment => 'RoomPayment',
      _i36.RoomSession => 'RoomSession',
      _i37.RoomSnapshot => 'RoomSnapshot',
      _i38.ScheduledRoom => 'ScheduledRoom',
      _i39.Track => 'Track',
      _i40.DJSetAnalytics => 'DJSetAnalytics',
      _i41.LastSessionDetail => 'LastSessionDetail',
      _i42.ListenerDropOffPoint => 'ListenerDropOffPoint',
      _i43.OnlineFriend => 'OnlineFriend',
      _i44.PlaylistDetail => 'PlaylistDetail',
      _i45.RoomPermissions => 'RoomPermissions',
      _i46.UpcomingSetDetail => 'UpcomingSetDetail',
      _i47.UserSettings => 'UserSettings',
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
      case _i2.AppNotification():
        return 'AppNotification';
      case _i3.AppUserProfile():
        return 'AppUserProfile';
      case _i4.ChatMessage():
        return 'ChatMessage';
      case _i5.Contact():
        return 'Contact';
      case _i6.DjSessionEvent():
        return 'DjSessionEvent';
      case _i7.DJSet():
        return 'DJSet';
      case _i8.AuthProviderType():
        return 'AuthProviderType';
      case _i9.ChatMessageType():
        return 'ChatMessageType';
      case _i10.ContactStatus():
        return 'ContactStatus';
      case _i11.DjActionType():
        return 'DjActionType';
      case _i12.MemberPresenceStatus():
        return 'MemberPresenceStatus';
      case _i13.MemberRole():
        return 'MemberRole';
      case _i14.NotificationType():
        return 'NotificationType';
      case _i15.PaymentProvider():
        return 'PaymentProvider';
      case _i16.PaymentStatus():
        return 'PaymentStatus';
      case _i17.PriceTier():
        return 'PriceTier';
      case _i18.RoomStatus():
        return 'RoomStatus';
      case _i19.RoomType():
        return 'RoomType';
      case _i20.SubscriptionTier():
        return 'SubscriptionTier';
      case _i21.TrackSource():
        return 'TrackSource';
      case _i22.ChatDeletedEvent():
        return 'ChatDeletedEvent';
      case _i22.ChatMessageEvent():
        return 'ChatMessageEvent';
      case _i22.DjCrossfaderEvent():
        return 'DjCrossfaderEvent';
      case _i22.DjSyncEvent():
        return 'DjSyncEvent';
      case _i22.PermissionForceMuteEvent():
        return 'PermissionForceMuteEvent';
      case _i22.PermissionRoleChangeEvent():
        return 'PermissionRoleChangeEvent';
      case _i22.PermissionRoomUpdateEvent():
        return 'PermissionRoomUpdateEvent';
      case _i22.PermissionUserUpdateEvent():
        return 'PermissionUserUpdateEvent';
      case _i22.PlaybackEndedEvent():
        return 'PlaybackEndedEvent';
      case _i22.PlaybackNextEvent():
        return 'PlaybackNextEvent';
      case _i22.PlaybackPauseEvent():
        return 'PlaybackPauseEvent';
      case _i22.PlaybackPlayEvent():
        return 'PlaybackPlayEvent';
      case _i22.PlaybackSeekEvent():
        return 'PlaybackSeekEvent';
      case _i22.PlaybackTrackChangedEvent():
        return 'PlaybackTrackChangedEvent';
      case _i22.PresenceAwayEvent():
        return 'PresenceAwayEvent';
      case _i22.PresenceBackEvent():
        return 'PresenceBackEvent';
      case _i22.PresenceHostChangedEvent():
        return 'PresenceHostChangedEvent';
      case _i22.PresenceJoinEvent():
        return 'PresenceJoinEvent';
      case _i22.PresenceKickedEvent():
        return 'PresenceKickedEvent';
      case _i22.PresenceLeaveEvent():
        return 'PresenceLeaveEvent';
      case _i22.PresenceListenerCountEvent():
        return 'PresenceListenerCountEvent';
      case _i22.PresenceRejoinEvent():
        return 'PresenceRejoinEvent';
      case _i22.PresenceRoomEndedEvent():
        return 'PresenceRoomEndedEvent';
      case _i22.QueueAddEvent():
        return 'QueueAddEvent';
      case _i22.QueueRemoveEvent():
        return 'QueueRemoveEvent';
      case _i22.QueueReorderEvent():
        return 'QueueReorderEvent';
      case _i22.ReactionEmojiEvent():
        return 'ReactionEmojiEvent';
      case _i22.VoiceHandRaiseEvent():
        return 'VoiceHandRaiseEvent';
      case _i22.VoiceMutedEvent():
        return 'VoiceMutedEvent';
      case _i22.VoiceSpeakApprovedEvent():
        return 'VoiceSpeakApprovedEvent';
      case _i22.VoiceSpeakDeniedEvent():
        return 'VoiceSpeakDeniedEvent';
      case _i22.VoiceSpeakingEvent():
        return 'VoiceSpeakingEvent';
      case _i22.VoiceUnmutedEvent():
        return 'VoiceUnmutedEvent';
      case _i23.NotRoomMemberException():
        return 'NotRoomMemberException';
      case _i24.PermissionDeniedException():
        return 'PermissionDeniedException';
      case _i25.ProfileNotFoundException():
        return 'ProfileNotFoundException';
      case _i26.RoomNotFoundException():
        return 'RoomNotFoundException';
      case _i27.RoomNotJoinableException():
        return 'RoomNotJoinableException';
      case _i28.LivekitJoinInfo():
        return 'LivekitJoinInfo';
      case _i29.PlaybackState():
        return 'PlaybackState';
      case _i30.Playlist():
        return 'Playlist';
      case _i31.PlaylistItem():
        return 'PlaylistItem';
      case _i32.QueueItem():
        return 'QueueItem';
      case _i33.Room():
        return 'Room';
      case _i34.RoomMember():
        return 'RoomMember';
      case _i35.RoomPayment():
        return 'RoomPayment';
      case _i36.RoomSession():
        return 'RoomSession';
      case _i37.RoomSnapshot():
        return 'RoomSnapshot';
      case _i38.ScheduledRoom():
        return 'ScheduledRoom';
      case _i39.Track():
        return 'Track';
      case _i40.DJSetAnalytics():
        return 'DJSetAnalytics';
      case _i41.LastSessionDetail():
        return 'LastSessionDetail';
      case _i42.ListenerDropOffPoint():
        return 'ListenerDropOffPoint';
      case _i43.OnlineFriend():
        return 'OnlineFriend';
      case _i44.PlaylistDetail():
        return 'PlaylistDetail';
      case _i45.RoomPermissions():
        return 'RoomPermissions';
      case _i46.UpcomingSetDetail():
        return 'UpcomingSetDetail';
      case _i47.UserSettings():
        return 'UserSettings';
    }
    className = _i55.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i56.Protocol().getClassNameForObject(data);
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
      return deserialize<_i2.AppNotification>(data['data']);
    }
    if (dataClassName == 'AppUserProfile') {
      return deserialize<_i3.AppUserProfile>(data['data']);
    }
    if (dataClassName == 'ChatMessage') {
      return deserialize<_i4.ChatMessage>(data['data']);
    }
    if (dataClassName == 'Contact') {
      return deserialize<_i5.Contact>(data['data']);
    }
    if (dataClassName == 'DjSessionEvent') {
      return deserialize<_i6.DjSessionEvent>(data['data']);
    }
    if (dataClassName == 'DJSet') {
      return deserialize<_i7.DJSet>(data['data']);
    }
    if (dataClassName == 'AuthProviderType') {
      return deserialize<_i8.AuthProviderType>(data['data']);
    }
    if (dataClassName == 'ChatMessageType') {
      return deserialize<_i9.ChatMessageType>(data['data']);
    }
    if (dataClassName == 'ContactStatus') {
      return deserialize<_i10.ContactStatus>(data['data']);
    }
    if (dataClassName == 'DjActionType') {
      return deserialize<_i11.DjActionType>(data['data']);
    }
    if (dataClassName == 'MemberPresenceStatus') {
      return deserialize<_i12.MemberPresenceStatus>(data['data']);
    }
    if (dataClassName == 'MemberRole') {
      return deserialize<_i13.MemberRole>(data['data']);
    }
    if (dataClassName == 'NotificationType') {
      return deserialize<_i14.NotificationType>(data['data']);
    }
    if (dataClassName == 'PaymentProvider') {
      return deserialize<_i15.PaymentProvider>(data['data']);
    }
    if (dataClassName == 'PaymentStatus') {
      return deserialize<_i16.PaymentStatus>(data['data']);
    }
    if (dataClassName == 'PriceTier') {
      return deserialize<_i17.PriceTier>(data['data']);
    }
    if (dataClassName == 'RoomStatus') {
      return deserialize<_i18.RoomStatus>(data['data']);
    }
    if (dataClassName == 'RoomType') {
      return deserialize<_i19.RoomType>(data['data']);
    }
    if (dataClassName == 'SubscriptionTier') {
      return deserialize<_i20.SubscriptionTier>(data['data']);
    }
    if (dataClassName == 'TrackSource') {
      return deserialize<_i21.TrackSource>(data['data']);
    }
    if (dataClassName == 'ChatDeletedEvent') {
      return deserialize<_i22.ChatDeletedEvent>(data['data']);
    }
    if (dataClassName == 'ChatMessageEvent') {
      return deserialize<_i22.ChatMessageEvent>(data['data']);
    }
    if (dataClassName == 'DjCrossfaderEvent') {
      return deserialize<_i22.DjCrossfaderEvent>(data['data']);
    }
    if (dataClassName == 'DjSyncEvent') {
      return deserialize<_i22.DjSyncEvent>(data['data']);
    }
    if (dataClassName == 'PermissionForceMuteEvent') {
      return deserialize<_i22.PermissionForceMuteEvent>(data['data']);
    }
    if (dataClassName == 'PermissionRoleChangeEvent') {
      return deserialize<_i22.PermissionRoleChangeEvent>(data['data']);
    }
    if (dataClassName == 'PermissionRoomUpdateEvent') {
      return deserialize<_i22.PermissionRoomUpdateEvent>(data['data']);
    }
    if (dataClassName == 'PermissionUserUpdateEvent') {
      return deserialize<_i22.PermissionUserUpdateEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackEndedEvent') {
      return deserialize<_i22.PlaybackEndedEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackNextEvent') {
      return deserialize<_i22.PlaybackNextEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackPauseEvent') {
      return deserialize<_i22.PlaybackPauseEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackPlayEvent') {
      return deserialize<_i22.PlaybackPlayEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackSeekEvent') {
      return deserialize<_i22.PlaybackSeekEvent>(data['data']);
    }
    if (dataClassName == 'PlaybackTrackChangedEvent') {
      return deserialize<_i22.PlaybackTrackChangedEvent>(data['data']);
    }
    if (dataClassName == 'PresenceAwayEvent') {
      return deserialize<_i22.PresenceAwayEvent>(data['data']);
    }
    if (dataClassName == 'PresenceBackEvent') {
      return deserialize<_i22.PresenceBackEvent>(data['data']);
    }
    if (dataClassName == 'PresenceHostChangedEvent') {
      return deserialize<_i22.PresenceHostChangedEvent>(data['data']);
    }
    if (dataClassName == 'PresenceJoinEvent') {
      return deserialize<_i22.PresenceJoinEvent>(data['data']);
    }
    if (dataClassName == 'PresenceKickedEvent') {
      return deserialize<_i22.PresenceKickedEvent>(data['data']);
    }
    if (dataClassName == 'PresenceLeaveEvent') {
      return deserialize<_i22.PresenceLeaveEvent>(data['data']);
    }
    if (dataClassName == 'PresenceListenerCountEvent') {
      return deserialize<_i22.PresenceListenerCountEvent>(data['data']);
    }
    if (dataClassName == 'PresenceRejoinEvent') {
      return deserialize<_i22.PresenceRejoinEvent>(data['data']);
    }
    if (dataClassName == 'PresenceRoomEndedEvent') {
      return deserialize<_i22.PresenceRoomEndedEvent>(data['data']);
    }
    if (dataClassName == 'QueueAddEvent') {
      return deserialize<_i22.QueueAddEvent>(data['data']);
    }
    if (dataClassName == 'QueueRemoveEvent') {
      return deserialize<_i22.QueueRemoveEvent>(data['data']);
    }
    if (dataClassName == 'QueueReorderEvent') {
      return deserialize<_i22.QueueReorderEvent>(data['data']);
    }
    if (dataClassName == 'ReactionEmojiEvent') {
      return deserialize<_i22.ReactionEmojiEvent>(data['data']);
    }
    if (dataClassName == 'VoiceHandRaiseEvent') {
      return deserialize<_i22.VoiceHandRaiseEvent>(data['data']);
    }
    if (dataClassName == 'VoiceMutedEvent') {
      return deserialize<_i22.VoiceMutedEvent>(data['data']);
    }
    if (dataClassName == 'VoiceSpeakApprovedEvent') {
      return deserialize<_i22.VoiceSpeakApprovedEvent>(data['data']);
    }
    if (dataClassName == 'VoiceSpeakDeniedEvent') {
      return deserialize<_i22.VoiceSpeakDeniedEvent>(data['data']);
    }
    if (dataClassName == 'VoiceSpeakingEvent') {
      return deserialize<_i22.VoiceSpeakingEvent>(data['data']);
    }
    if (dataClassName == 'VoiceUnmutedEvent') {
      return deserialize<_i22.VoiceUnmutedEvent>(data['data']);
    }
    if (dataClassName == 'NotRoomMemberException') {
      return deserialize<_i23.NotRoomMemberException>(data['data']);
    }
    if (dataClassName == 'PermissionDeniedException') {
      return deserialize<_i24.PermissionDeniedException>(data['data']);
    }
    if (dataClassName == 'ProfileNotFoundException') {
      return deserialize<_i25.ProfileNotFoundException>(data['data']);
    }
    if (dataClassName == 'RoomNotFoundException') {
      return deserialize<_i26.RoomNotFoundException>(data['data']);
    }
    if (dataClassName == 'RoomNotJoinableException') {
      return deserialize<_i27.RoomNotJoinableException>(data['data']);
    }
    if (dataClassName == 'LivekitJoinInfo') {
      return deserialize<_i28.LivekitJoinInfo>(data['data']);
    }
    if (dataClassName == 'PlaybackState') {
      return deserialize<_i29.PlaybackState>(data['data']);
    }
    if (dataClassName == 'Playlist') {
      return deserialize<_i30.Playlist>(data['data']);
    }
    if (dataClassName == 'PlaylistItem') {
      return deserialize<_i31.PlaylistItem>(data['data']);
    }
    if (dataClassName == 'QueueItem') {
      return deserialize<_i32.QueueItem>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_i33.Room>(data['data']);
    }
    if (dataClassName == 'RoomMember') {
      return deserialize<_i34.RoomMember>(data['data']);
    }
    if (dataClassName == 'RoomPayment') {
      return deserialize<_i35.RoomPayment>(data['data']);
    }
    if (dataClassName == 'RoomSession') {
      return deserialize<_i36.RoomSession>(data['data']);
    }
    if (dataClassName == 'RoomSnapshot') {
      return deserialize<_i37.RoomSnapshot>(data['data']);
    }
    if (dataClassName == 'ScheduledRoom') {
      return deserialize<_i38.ScheduledRoom>(data['data']);
    }
    if (dataClassName == 'Track') {
      return deserialize<_i39.Track>(data['data']);
    }
    if (dataClassName == 'DJSetAnalytics') {
      return deserialize<_i40.DJSetAnalytics>(data['data']);
    }
    if (dataClassName == 'LastSessionDetail') {
      return deserialize<_i41.LastSessionDetail>(data['data']);
    }
    if (dataClassName == 'ListenerDropOffPoint') {
      return deserialize<_i42.ListenerDropOffPoint>(data['data']);
    }
    if (dataClassName == 'OnlineFriend') {
      return deserialize<_i43.OnlineFriend>(data['data']);
    }
    if (dataClassName == 'PlaylistDetail') {
      return deserialize<_i44.PlaylistDetail>(data['data']);
    }
    if (dataClassName == 'RoomPermissions') {
      return deserialize<_i45.RoomPermissions>(data['data']);
    }
    if (dataClassName == 'UpcomingSetDetail') {
      return deserialize<_i46.UpcomingSetDetail>(data['data']);
    }
    if (dataClassName == 'UserSettings') {
      return deserialize<_i47.UserSettings>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i55.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i56.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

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
      return _i55.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i56.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
