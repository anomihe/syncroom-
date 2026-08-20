import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:syncroom_flutter/core/platform/platform_detector.dart';
import 'package:syncroom_flutter/src/rust/api/clock.dart';
import 'package:syncroom_flutter/src/rust/frb_generated.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // syncroom_dsp's native library has only ever been built for desktop —
  // see main.dart's RustLib.init() gate — so this suite is meaningless
  // (and would fail to load the library) on a mobile/web test target.
  if (!PlatformDetector.isDesktop) return;

  setUpAll(() async => await RustLib.init());

  testWidgets('syncroom_dsp bridge is callable end-to-end', (tester) async {
    final ratio = await syncPitchRatio(
      target: DeckClock(bpm: 128.0, positionSamples: BigInt.zero, sampleRate: 44100),
      follower: DeckClock(bpm: 120.0, positionSamples: BigInt.zero, sampleRate: 44100),
    );
    expect(ratio, closeTo(128.0 / 120.0, 1e-9));
  });
}
