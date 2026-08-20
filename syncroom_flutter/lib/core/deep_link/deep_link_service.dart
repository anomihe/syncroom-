import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../features/room/data/room_repository.dart';
import '../../main.dart';
import '../router/app_router.dart';

/// Handles `syncroom://room/<code>` (and the `https://syncroom.app/room/<code>`
/// web-fallback shape, in case a real domain is ever wired up) — see
/// syncroom_master_prompt.md Section 12 ("Deep Links"): opens the room
/// directly if signed in, or the join-as-guest form pre-filled with the
/// code otherwise.
class DeepLinkService {
  DeepLinkService({required this.authReady});

  /// The in-flight `client.auth.initialize()` call from `main()` — awaited
  /// before checking [isAuthenticated] so a cold-start deep link doesn't
  /// race the session restore and take the wrong branch.
  final Future<void> authReady;

  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _subscription;

  Future<void> start() async {
    final initialUri = await _appLinks.getInitialLink();
    if (initialUri != null) unawaited(_handle(initialUri));

    _subscription = _appLinks.uriLinkStream.listen(_handle);
  }

  void dispose() => _subscription?.cancel();

  Future<void> _handle(Uri uri) async {
    final code = _parseInviteCode(uri);
    if (code == null) return;

    await authReady;

    if (client.auth.isAuthenticated) {
      try {
        final room = await const RoomRepository().getRoomByInviteCode(code);
        if (room != null) {
          appRouter.go('/room/${room.id}');
          return;
        }
      } catch (_) {
        // Fall through — let the join-room screen surface the "not found"
        // error instead of silently dropping the link.
      }
    }

    appRouter.go('/join-room?code=$code');
  }

  String? _parseInviteCode(Uri uri) {
    if (uri.scheme == 'syncroom' &&
        uri.host == 'room' &&
        uri.pathSegments.isNotEmpty) {
      return uri.pathSegments.first;
    }
    if ((uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.pathSegments.length >= 2 &&
        uri.pathSegments.first == 'room') {
      return uri.pathSegments[1];
    }
    return null;
  }
}
