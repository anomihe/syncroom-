import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../business/notification_service.dart';
import '../generated/protocol.dart';

/// Friend/contact system — see syncroom_master_prompt.md's Contact/Friend
/// section and Section 17 ("Friends online now").
class ContactsEndpoint extends Endpoint {
  static const _notifications = NotificationService();

  @override
  bool get requireLogin => true;

  Future<AppUserProfile> _requireProfile(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw ProfileNotFoundException(message: 'Complete onboarding first.');
    }
    return profile;
  }

  /// Username-prefix search, excluding the caller — for finding someone to
  /// add as a friend.
  Future<List<AppUserProfile>> searchUsers(
    Session session,
    String query,
  ) async {
    final me = await _requireProfile(session);
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return [];

    final results = await AppUserProfile.db.find(
      session,
      where: (t) => t.username.ilike('$normalized%'),
      limit: 20,
    );
    return results.where((p) => p.id != me.id).toList();
  }

  /// Sends a friend request. If [targetUserId] already sent one to the
  /// caller, accepts that instead of creating a mirrored duplicate row.
  Future<Contact> sendRequest(Session session, UuidValue targetUserId) async {
    final me = await _requireProfile(session);
    if (targetUserId == me.id) {
      throw Exception("You can't add yourself.");
    }

    final incoming = await Contact.db.findFirstRow(
      session,
      where: (t) =>
          t.userId.equals(targetUserId) & t.contactUserId.equals(me.id!),
    );
    if (incoming != null && incoming.status == ContactStatus.pending) {
      return _accept(session, incoming, accepter: me);
    }

    final existing = await Contact.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(me.id!) & t.contactUserId.equals(targetUserId),
    );
    if (existing != null) return existing;

    final contact = await Contact.db.insertRow(
      session,
      Contact(
        userId: me.id!,
        contactUserId: targetUserId,
        status: ContactStatus.pending,
      ),
    );

    await _notifications.notify(
      session,
      userId: targetUserId,
      type: NotificationType.friendRequest,
      title: 'New friend request',
      body: '${me.displayName} wants to add you as a friend.',
    );

    return contact;
  }

  Future<Contact> acceptRequest(Session session, UuidValue contactId) async {
    final me = await _requireProfile(session);
    final contact = await Contact.db.findById(session, contactId);
    if (contact == null || contact.contactUserId != me.id) {
      throw Exception('Request not found.');
    }
    return _accept(session, contact, accepter: me);
  }

  Future<Contact> _accept(
    Session session,
    Contact contact, {
    required AppUserProfile accepter,
  }) async {
    final accepted = await Contact.db.updateRow(
      session,
      contact.copyWith(status: ContactStatus.accepted, acceptedAt: DateTime.now()),
    );

    await _notifications.notify(
      session,
      userId: contact.userId,
      type: NotificationType.friendAccepted,
      title: 'Friend request accepted',
      body: '${accepter.displayName} accepted your friend request.',
    );

    return accepted;
  }

  /// Declines an incoming request, cancels an outgoing one, or removes an
  /// existing friend — same operation from either side of the relationship.
  Future<void> removeContact(Session session, UuidValue contactId) async {
    final me = await _requireProfile(session);
    final contact = await Contact.db.findById(session, contactId);
    if (contact == null) return;
    if (contact.userId != me.id && contact.contactUserId != me.id) {
      throw PermissionDeniedException(message: 'Not your contact.');
    }
    await Contact.db.deleteRow(session, contact);
  }

  Future<Contact> blockUser(Session session, UuidValue targetUserId) async {
    final me = await _requireProfile(session);
    final existing = await Contact.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(me.id!) & t.contactUserId.equals(targetUserId),
    );
    if (existing != null) {
      return Contact.db.updateRow(
        session,
        existing.copyWith(status: ContactStatus.blocked),
      );
    }
    return Contact.db.insertRow(
      session,
      Contact(
        userId: me.id!,
        contactUserId: targetUserId,
        status: ContactStatus.blocked,
      ),
    );
  }

  /// All contact rows touching the caller, in either direction — the client
  /// sorts these into friends / incoming requests / outgoing requests based
  /// on which side of [Contact.userId] the caller is on.
  Future<List<Contact>> getContacts(Session session) async {
    final me = await _requireProfile(session);
    return Contact.db.find(
      session,
      where: (t) => t.userId.equals(me.id!) | t.contactUserId.equals(me.id!),
    );
  }

  /// Accepted friends who currently have an active [RoomMember] row
  /// somewhere — "Friends online now" on the home screen (Section 17).
  Future<List<OnlineFriend>> getOnlineFriends(Session session) async {
    final me = await _requireProfile(session);
    final contacts = await Contact.db.find(
      session,
      where: (t) =>
          (t.userId.equals(me.id!) | t.contactUserId.equals(me.id!)) &
          t.status.equals(ContactStatus.accepted),
    );
    if (contacts.isEmpty) return [];

    final friendIds = contacts
        .map((c) => c.userId == me.id ? c.contactUserId : c.userId)
        .toSet();

    final activeMembers = await RoomMember.db.find(
      session,
      where: (t) =>
          t.userId.inSet(friendIds) &
          t.presenceStatus.equals(MemberPresenceStatus.active),
    );
    if (activeMembers.isEmpty) return [];

    final profiles = {
      for (final p in await AppUserProfile.db.find(
        session,
        where: (t) => t.id.inSet(activeMembers.map((m) => m.userId).toSet()),
      ))
        p.id: p,
    };

    final online = <OnlineFriend>[];
    for (final member in activeMembers) {
      final profile = profiles[member.userId];
      if (profile != null) {
        online.add(OnlineFriend(profile: profile, roomId: member.roomId));
      }
    }
    return online;
  }
}
