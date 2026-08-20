import '../../../main.dart';

/// Estimates the offset between this device's clock and the server's, so a
/// broadcast `positionMs` + `serverTimeMs` pair can be translated into "what
/// position should be playing right now" on this device. See
/// syncroom_master_prompt.md Section 9. Re-sync every 30s and after any
/// reconnect — jitter drifts, network conditions change.
class ClockSyncEngine {
  double _offsetMs = 0;
  double _lastRttMs = 0;

  double get offsetMs => _offsetMs;
  double get lastRttMs => _lastRttMs;

  Future<void> sync() async {
    final samples = <double>[];
    for (var i = 0; i < 5; i++) {
      final sendTime = DateTime.now().millisecondsSinceEpoch.toDouble();
      final serverTime = await client.clock.ping();
      final receiveTime = DateTime.now().millisecondsSinceEpoch.toDouble();
      final rtt = receiveTime - sendTime;
      _lastRttMs = rtt;
      samples.add(serverTime - (sendTime + rtt / 2));
      if (i < 4) await Future.delayed(const Duration(milliseconds: 200));
    }

    samples.sort();
    final trimmed = samples.length > 2
        ? samples.sublist(1, samples.length - 1)
        : samples;
    _offsetMs = trimmed.reduce((a, b) => a + b) / trimmed.length;
  }

  double compensatedPositionMs(
    double eventPositionMs,
    double eventServerTimeMs,
  ) {
    final serverNow = DateTime.now().millisecondsSinceEpoch + _offsetMs;
    return eventPositionMs + (serverNow - eventServerTimeMs);
  }
}
