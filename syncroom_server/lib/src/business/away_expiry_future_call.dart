import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import 'room_service.dart';

/// Frees "away" room slots after they've been held for 2 hours without the
/// member reconnecting — see syncroom_master_prompt.md Section 13 ("stays
/// in DB with status = away for up to 2 hours"). Reschedules itself so it
/// keeps sweeping for the lifetime of the server — see the
/// serverpod-scheduling skill for the recurring-future-call pattern.
class AwayExpiryFutureCall extends FutureCall {
  /// Public so `server.dart` can cancel/reschedule the same chain on
  /// startup instead of stacking a second one alongside whatever survived
  /// from before a restart.
  static const identifier = 'away-expiry-sweep';

  static const _sweepInterval = Duration(minutes: 15);
  static const _awayTimeout = Duration(hours: 2);
  static const _roomService = RoomService();

  Future<void> sweep(Session session) async {
    final cutoff = DateTime.now().toUtc().subtract(_awayTimeout);
    final expired = await RoomMember.db.find(
      session,
      where: (t) =>
          t.presenceStatus.equals(MemberPresenceStatus.away) &
          (t.disconnectedAt < cutoff),
    );

    for (final member in expired) {
      final room = await Room.db.findById(session, member.roomId);
      if (room == null) continue;
      await _roomService.markMemberLeft(session, room, member);
    }

    await session.serverpod.futureCalls
        .callWithDelay(_sweepInterval, identifier: identifier)
        .awayExpiry
        .sweep();
  }
}
