import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class ContactsRepository {
  const ContactsRepository();

  Future<List<AppUserProfile>> searchUsers(String query) =>
      client.contacts.searchUsers(query);

  Future<Contact> sendRequest(UuidValue targetUserId) =>
      client.contacts.sendRequest(targetUserId);

  Future<Contact> acceptRequest(UuidValue contactId) =>
      client.contacts.acceptRequest(contactId);

  Future<void> removeContact(UuidValue contactId) =>
      client.contacts.removeContact(contactId);

  Future<Contact> blockUser(UuidValue targetUserId) =>
      client.contacts.blockUser(targetUserId);

  Future<List<Contact>> getContacts() => client.contacts.getContacts();

  Future<List<OnlineFriend>> getOnlineFriends() =>
      client.contacts.getOnlineFriends();
}
