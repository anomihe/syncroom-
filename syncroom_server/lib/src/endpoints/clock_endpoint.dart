import 'package:serverpod/serverpod.dart';

/// Round-trip clock sync — see syncroom_master_prompt.md Section 9. A plain
/// request/response RPC rather than a broadcast event, since each client
/// syncs independently against the server, not against each other.
class ClockEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<double> ping(Session session) async {
    return DateTime.now().millisecondsSinceEpoch.toDouble();
  }
}
