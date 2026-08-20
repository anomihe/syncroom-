import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../data/deck_track.dart';
import '../../data/dj_repository.dart';
import '../../data/dual_deck_engine.dart';

class DjBoothState {
  const DjBoothState({
    this.crossfader = 0.5,
    this.beatPhaseA = 0.0,
    this.beatPhaseB = 0.0,
    this.bpmA = 120.0,
    this.bpmB = 120.0,
    this.trackA,
    this.trackB,
  });

  final double crossfader;
  final double beatPhaseA;
  final double beatPhaseB;
  final double bpmA;
  final double bpmB;
  final DeckTrack? trackA;
  final DeckTrack? trackB;

  DjBoothState copyWith({
    double? crossfader,
    double? beatPhaseA,
    double? beatPhaseB,
    double? bpmA,
    double? bpmB,
    DeckTrack? trackA,
    DeckTrack? trackB,
  }) => DjBoothState(
    crossfader: crossfader ?? this.crossfader,
    beatPhaseA: beatPhaseA ?? this.beatPhaseA,
    beatPhaseB: beatPhaseB ?? this.beatPhaseB,
    bpmA: bpmA ?? this.bpmA,
    bpmB: bpmB ?? this.bpmB,
    trackA: trackA ?? this.trackA,
    trackB: trackB ?? this.trackB,
  );
}

/// [roomId] is null for standalone practice mode — crossfade/sync actions
/// only broadcast to the room and log analytics when it's set.
final djBoothProvider =
    NotifierProvider.autoDispose.family<DjBoothController, DjBoothState, UuidValue?>(
  DjBoothController.new,
);

class DjBoothController extends AutoDisposeFamilyNotifier<DjBoothState, UuidValue?> {
  static const _repository = DjRepository();
  static const _beatPhaseInterval = Duration(milliseconds: 100);

  final DualDeckEngine engine = DualDeckEngine();
  Timer? _beatPhaseTimer;
  UuidValue? _roomId;

  @override
  DjBoothState build(UuidValue? roomId) {
    _roomId = roomId;
    _beatPhaseTimer = Timer.periodic(_beatPhaseInterval, (_) => _tickBeatPhase());
    ref.onDispose(() {
      _beatPhaseTimer?.cancel();
      unawaited(engine.dispose());
    });
    return const DjBoothState();
  }

  Future<void> _tickBeatPhase() async {
    final phaseA = await engine.beatPhaseFor(engine.deckA);
    final phaseB = await engine.beatPhaseFor(engine.deckB);
    state = state.copyWith(beatPhaseA: phaseA, beatPhaseB: phaseB);
  }

  Future<void> loadDeckA(DeckTrack track) async {
    await engine.deckA.load(track);
    state = state.copyWith(trackA: track);
    if (_roomId != null) unawaited(_repository.logTrackLoad(_roomId!));
  }

  Future<void> loadDeckB(DeckTrack track) async {
    await engine.deckB.load(track);
    state = state.copyWith(trackB: track);
    if (_roomId != null) unawaited(_repository.logTrackLoad(_roomId!));
  }

  void setBpmA(double bpm) {
    engine.deckA.bpm = bpm;
    state = state.copyWith(bpmA: bpm);
  }

  void setBpmB(double bpm) {
    engine.deckB.bpm = bpm;
    state = state.copyWith(bpmB: bpm);
  }

  Future<void> setCrossfader(double value) async {
    await engine.setCrossfader(value);
    state = state.copyWith(crossfader: value);
    if (_roomId != null) unawaited(_repository.broadcastCrossfade(_roomId!, value));
  }

  /// Syncs deck B's tempo to deck A's. [reverse] syncs A to B instead.
  Future<void> syncDecks({bool reverse = false}) async {
    final ratio = reverse
        ? await engine.sync(target: engine.deckB, follower: engine.deckA)
        : await engine.sync(target: engine.deckA, follower: engine.deckB);
    if (_roomId != null) unawaited(_repository.broadcastSync(_roomId!, ratio));
  }
}
