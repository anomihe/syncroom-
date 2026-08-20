import 'dart:async';
import 'dart:math';

import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

enum RoomConnectionState { connecting, connected, reconnecting, disconnected }

/// Wraps `client.room.subscribe(roomId)` with the reconnect-with-backoff
/// behavior from syncroom_master_prompt.md Section 13. Serverpod's
/// `Stream<T>` method streaming reconnects the underlying websocket lazily
/// per call but does not retry a dropped stream on its own — that's this
/// class's job, plus signalling callers to refetch a snapshot after a
/// reconnect so they don't miss anything that happened while offline.
class RoomEventChannel {
  RoomEventChannel(this.roomId);

  final UuidValue roomId;

  static const _maxRetries = 10;
  static const _baseDelay = Duration(milliseconds: 500);
  static const _maxDelay = Duration(seconds: 30);

  final _eventsController = StreamController<RoomEvent>.broadcast();
  final _stateController = StreamController<RoomConnectionState>.broadcast();

  StreamSubscription<RoomEvent>? _subscription;
  Timer? _retryTimer;
  int _retryCount = 0;
  bool _closed = false;

  /// Called whenever the channel re-establishes a connection after having
  /// dropped — the listener should refetch a full snapshot.
  void Function()? onReconnected;

  Stream<RoomEvent> get events => _eventsController.stream;
  Stream<RoomConnectionState> get connectionState => _stateController.stream;

  void connect() {
    _closed = false;
    final isRetry = _retryCount > 0;
    _stateController.add(
      isRetry
          ? RoomConnectionState.reconnecting
          : RoomConnectionState.connecting,
    );

    _subscription = client.room
        .subscribe(roomId)
        .listen(
          (event) {
            if (_retryCount != 0) {
              _retryCount = 0;
              _stateController.add(RoomConnectionState.connected);
            }
            _eventsController.add(event);
          },
          onError: (_) => _scheduleReconnect(),
          onDone: () => _scheduleReconnect(),
        );

    // The stream call didn't throw synchronously — treat the connection as
    // up. If this was a retry, tell the caller to refetch a snapshot now
    // rather than waiting for the next event (there may not be one soon).
    _stateController.add(RoomConnectionState.connected);
    if (isRetry) onReconnected?.call();
  }

  void _scheduleReconnect() {
    if (_closed) return;

    if (_retryCount >= _maxRetries) {
      _stateController.add(RoomConnectionState.disconnected);
      return;
    }

    _stateController.add(RoomConnectionState.reconnecting);
    final delayMs = min(
      _baseDelay.inMilliseconds * pow(2, _retryCount).toInt(),
      _maxDelay.inMilliseconds,
    );

    _retryTimer = Timer(Duration(milliseconds: delayMs), () {
      _retryCount++;
      connect();
    });
  }

  /// Manually retry after the channel gave up (exceeded [_maxRetries]).
  void retry() {
    _retryCount = 0;
    connect();
  }

  Future<void> close() async {
    _closed = true;
    _retryTimer?.cancel();
    await _subscription?.cancel();
    await _eventsController.close();
    await _stateController.close();
  }
}
