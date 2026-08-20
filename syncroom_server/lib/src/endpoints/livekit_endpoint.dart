import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:serverpod/serverpod.dart';

import '../business/room_service.dart';
import '../generated/protocol.dart';

/// Issues Livekit access tokens. The secret never leaves the server — see
/// syncroom_master_prompt.md Section 11. Requires `livekitUrl`,
/// `livekitApiKey`, `livekitApiSecret` in config/passwords.yaml, matching
/// the `livekit` service in docker-compose.yaml.
class LivekitEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  Future<LivekitJoinInfo> getToken(Session session, UuidValue roomId) async {
    final (_, _, profile) = await _roomService.requireMembership(session, roomId);

    final url = session.passwords['livekitUrl'];
    final apiKey = session.passwords['livekitApiKey'];
    final apiSecret = session.passwords['livekitApiSecret'];
    if (url == null || apiKey == null || apiSecret == null) {
      throw StateError(
        'Livekit is not configured — set livekitUrl/livekitApiKey/'
        'livekitApiSecret in config/passwords.yaml.',
      );
    }

    // Participant identity == our own userId (AppUserProfile.id), so
    // Livekit speaker-detection callbacks map straight back to a
    // RoomMember without a lookup.
    final jwt = JWT(
      {
        'video': {
          'room': roomId.toString(),
          'roomJoin': true,
          'canPublish': true,
          'canSubscribe': true,
        },
        'name': profile.displayName,
      },
      subject: profile.id!.toString(),
      issuer: apiKey,
    );

    final token = jwt.sign(SecretKey(apiSecret), expiresIn: const Duration(hours: 24));

    return LivekitJoinInfo(url: url, token: token);
  }
}
