import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../auth/presentation/providers/user_profile_provider.dart';
import '../../data/contacts_repository.dart';

final contactsRepositoryProvider = Provider<ContactsRepository>(
  (ref) => const ContactsRepository(),
);

/// All contact rows touching the caller, in either direction — see
/// [ContactRelationships] for the friends/incoming/outgoing split.
final contactsProvider = FutureProvider<List<Contact>>((ref) {
  return ref.read(contactsRepositoryProvider).getContacts();
});

/// Accepted friends currently in a room somewhere — home screen's "Friends
/// online now" (syncroom_master_prompt.md Section 17).
final onlineFriendsProvider = FutureProvider<List<OnlineFriend>>((ref) {
  return ref.read(contactsRepositoryProvider).getOnlineFriends();
});

class ContactRelationships {
  const ContactRelationships({
    required this.friends,
    required this.incomingRequests,
    required this.outgoingRequests,
  });

  final List<Contact> friends;
  final List<Contact> incomingRequests;
  final List<Contact> outgoingRequests;
}

/// Splits the raw [contactsProvider] list based on which side of
/// [Contact.userId] the signed-in user is on.
final contactRelationshipsProvider = Provider<ContactRelationships?>((ref) {
  final myId = ref.watch(userProfileProvider).valueOrNull?.id;
  final contacts = ref.watch(contactsProvider).valueOrNull;
  if (myId == null || contacts == null) return null;

  final friends = <Contact>[];
  final incoming = <Contact>[];
  final outgoing = <Contact>[];

  for (final contact in contacts) {
    switch (contact.status) {
      case ContactStatus.accepted:
        friends.add(contact);
      case ContactStatus.pending:
        if (contact.contactUserId == myId) {
          incoming.add(contact);
        } else {
          outgoing.add(contact);
        }
      case ContactStatus.blocked:
        break;
    }
  }

  return ContactRelationships(
    friends: friends,
    incomingRequests: incoming,
    outgoingRequests: outgoing,
  );
});

/// Resolves the "other side" of every [Contact] row to a display
/// name/avatar — [Contact] only carries user ids.
final contactProfilesProvider = FutureProvider<Map<UuidValue, AppUserProfile>>((
  ref,
) async {
  final myId = ref.watch(userProfileProvider).valueOrNull?.id;
  final contacts = await ref.watch(contactsProvider.future);
  if (myId == null || contacts.isEmpty) return {};

  final otherIds = contacts
      .map((c) => c.userId == myId ? c.contactUserId : c.userId)
      .toSet()
      .toList();

  final profiles = await ref
      .read(userProfileRepositoryProvider)
      .getProfilesByIds(otherIds);
  return {for (final p in profiles) p.id!: p};
});
