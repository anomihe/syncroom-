import 'package:serverpod/serverpod.dart';

import '../business/room_service.dart';
import '../generated/protocol.dart';

/// Set scheduling — backs the home screen's "Upcoming sets" section
/// (Section 17) and the schedule-a-set flow. See
/// syncroom_master_prompt.md's ScheduledRoom model.
class ScheduleEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  Future<ScheduledRoom> createScheduledSet(
    Session session, {
    required String title,
    required DateTime scheduledAt,
    String? description,
    String? coverImageUrl,
  }) async {
    final me = await _roomService.requireProfile(session);
    if (scheduledAt.isBefore(DateTime.now())) {
      throw Exception('Scheduled time must be in the future.');
    }

    return ScheduledRoom.db.insertRow(
      session,
      ScheduledRoom(
        hostId: me.id!,
        title: title,
        description: description,
        coverImageUrl: coverImageUrl,
        scheduledAt: scheduledAt,
        rsvpUserIds: [],
      ),
    );
  }

  /// The caller's own upcoming sets plus their accepted friends' — soonest
  /// first, past sets excluded. Backs "Upcoming sets" on the home screen.
  Future<List<UpcomingSetDetail>> getUpcomingSets(Session session) async {
    final me = await _roomService.requireProfile(session);

    final contacts = await Contact.db.find(
      session,
      where: (t) =>
          (t.userId.equals(me.id!) | t.contactUserId.equals(me.id!)) &
          t.status.equals(ContactStatus.accepted),
    );
    final hostIds = {
      me.id!,
      ...contacts.map((c) => c.userId == me.id ? c.contactUserId : c.userId),
    };

    final sets = await ScheduledRoom.db.find(
      session,
      where: (t) => t.hostId.inSet(hostIds) & (t.scheduledAt >= DateTime.now()),
      orderBy: (t) => t.scheduledAt,
      limit: 20,
    );
    if (sets.isEmpty) return [];

    final hosts = {
      for (final p in await AppUserProfile.db.find(
        session,
        where: (t) => t.id.inSet(sets.map((s) => s.hostId).toSet()),
      ))
        p.id: p,
    };

    return [
      for (final set in sets)
        if (hosts[set.hostId] case final host?)
          UpcomingSetDetail(scheduledRoom: set, host: host),
    ];
  }

  Future<void> cancelScheduledSet(Session session, UuidValue id) async {
    final me = await _roomService.requireProfile(session);
    final set = await ScheduledRoom.db.findById(session, id);
    if (set == null || set.hostId != me.id) {
      throw PermissionDeniedException(message: 'Not your scheduled set.');
    }
    await ScheduledRoom.db.deleteRow(session, set);
  }
}
