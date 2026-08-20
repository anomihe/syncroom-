import 'dart:async';

import 'package:syncroom_client/syncroom_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'app.dart';
import 'core/deep_link/deep_link_service.dart';
import 'core/platform/platform_detector.dart';
import 'src/rust/frb_generated.dart';

/// Global client used to talk to the Serverpod server from anywhere in the
/// app. Generated from the server code — see syncroom_server/lib/src.
late final Client client;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // syncroom_dsp: FFT/BPM/EQ/effects/clock for the desktop DJ booth — see
  // syncroom_master_prompt.md's DJ booth section. Desktop-only: the native
  // library has only ever been built for the Windows/GNU target used
  // during development, not cross-compiled for Android/iOS/web, so
  // initializing it on those platforms would crash the app on startup.
  if (PlatformDetector.isDesktop) {
    await RustLib.init();
  }

  // Background playback + lock-screen controls — desktop/web don't need
  // (or support) the notification-channel plumbing this sets up.
  if (PlatformDetector.isMobile) {
    // Android 13+ requires this granted before a foreground service's
    // notification will actually show — a silent no-op on iOS and older
    // Android, so it's safe to call unconditionally here.
    await Permission.notification.request();

    await JustAudioBackground.init(
      androidNotificationChannelId: 'app.syncroom.channel.audio',
      androidNotificationChannelName: 'SyncRoom playback',
      androidNotificationOngoing: true,
    );
  }

  final serverUrl = await getServerUrl();

  client = Client(serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  final authReady = client.auth.initialize();
  unawaited(DeepLinkService(authReady: authReady).start());

  runApp(const ProviderScope(child: App()));
}
