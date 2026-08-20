import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/platform/platform_detector.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../data/deck_track.dart';
import '../../data/dj_deck.dart';
import '../providers/dj_booth_provider.dart';

/// Desktop-only DJ mixer — two decks, a crossfader, and tempo sync built on
/// syncroom_dsp's Rust clock math. See syncroom_master_prompt.md's desktop
/// DJ booth section.
///
/// EQ/effects/BPM-detection live in syncroom_dsp too (tested — see
/// `rust/src/api/{eq,effects,bpm}.rs`) but aren't wired into live playback
/// here: doing that for real needs a PCM decode pipeline this app doesn't
/// have, and faking it would just be a knob that does nothing.
class DjBoothScreen extends ConsumerWidget {
  const DjBoothScreen({super.key, this.roomId});

  final UuidValue? roomId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!PlatformDetector.isDesktop) {
      return Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(title: const Text('DJ Booth')),
        body: const Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: EmptyState(
            icon: LucideIcons.monitor,
            message: 'The DJ booth is a desktop feature — open SyncRoom on '
                'a computer to use it.',
          ),
        ),
      );
    }

    final state = ref.watch(djBoothProvider(roomId));
    final controller = ref.watch(djBoothProvider(roomId).notifier);

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('DJ Booth')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _DeckPanel(
                        label: 'Deck A',
                        deck: controller.engine.deckA,
                        track: state.trackA,
                        bpm: state.bpmA,
                        beatPhase: state.beatPhaseA,
                        onBpmChanged: controller.setBpmA,
                        onLoad: controller.loadDeckA,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: _DeckPanel(
                        label: 'Deck B',
                        deck: controller.engine.deckB,
                        track: state.trackB,
                        bpm: state.bpmB,
                        beatPhase: state.beatPhaseB,
                        onBpmChanged: controller.setBpmB,
                        onLoad: controller.loadDeckB,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () => controller.syncDecks(),
                    child: const Text('Sync B → A'),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  OutlinedButton(
                    onPressed: () => controller.syncDecks(reverse: true),
                    child: const Text('Sync A → B'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  const Text('A', style: TextStyle(color: AppColors.textSecondary)),
                  Expanded(
                    child: Slider(
                      value: state.crossfader,
                      activeColor: AppColors.brand,
                      onChanged: controller.setCrossfader,
                    ),
                  ),
                  const Text('B', style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DeckPanel extends StatelessWidget {
  const _DeckPanel({
    required this.label,
    required this.deck,
    required this.track,
    required this.bpm,
    required this.beatPhase,
    required this.onBpmChanged,
    required this.onLoad,
  });

  final String label;
  final DjDeck deck;
  final DeckTrack? track;
  final double bpm;
  final double beatPhase;
  final ValueChanged<double> onBpmChanged;
  final Future<void> Function(DeckTrack) onLoad;

  @override
  Widget build(BuildContext context) {
    // A pulse right on the beat, fading out as the phase advances.
    final pulseOpacity = (1.0 - beatPhase * 2).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(label, style: AppTextStyles.label),
              const Spacer(),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.brand.withValues(alpha: pulseOpacity),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            track?.title ?? 'No track loaded',
            style: AppTextStyles.body,
            overflow: TextOverflow.ellipsis,
          ),
          if (track?.artist != null)
            Text(track!.artist!, style: AppTextStyles.caption),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton.icon(
            onPressed: () => _LoadTrackSheet.show(context, onLoad),
            icon: const Icon(LucideIcons.upload, color: AppColors.textPrimary),
            label: const Text('Load from YouTube'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textPrimary,
              side: const BorderSide(color: AppColors.border),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              IconButton(
                icon: const Icon(LucideIcons.play, color: AppColors.textPrimary),
                onPressed: () => deck.play(),
              ),
              IconButton(
                icon: const Icon(LucideIcons.pause, color: AppColors.textPrimary),
                onPressed: () => deck.pause(),
              ),
              const SizedBox(width: AppSpacing.sm),
              const Text('BPM', style: TextStyle(color: AppColors.textSecondary)),
              const SizedBox(width: AppSpacing.xs),
              SizedBox(
                width: 64,
                child: TextFormField(
                  initialValue: bpm.toStringAsFixed(0),
                  keyboardType: TextInputType.number,
                  style: AppTextStyles.body,
                  decoration: const InputDecoration(isDense: true),
                  onFieldSubmitted: (value) {
                    final parsed = double.tryParse(value);
                    if (parsed != null && parsed > 0) onBpmChanged(parsed);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LoadTrackSheet extends StatefulWidget {
  const _LoadTrackSheet({required this.onLoad});

  final Future<void> Function(DeckTrack) onLoad;

  static void show(BuildContext context, Future<void> Function(DeckTrack) onLoad) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      builder: (_) => _LoadTrackSheet(onLoad: onLoad),
    );
  }

  @override
  State<_LoadTrackSheet> createState() => _LoadTrackSheetState();
}

class _LoadTrackSheetState extends State<_LoadTrackSheet> {
  final _urlController = TextEditingController();
  bool _isLoading = false;
  String? _error;

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final yt = YoutubeExplode();
    try {
      final video = await yt.videos.get(_urlController.text.trim());
      final manifest = await yt.videos.streamsClient.getManifest(video.id);
      final streamUrl = manifest.audioOnly.withHighestBitrate().url.toString();

      await widget.onLoad(
        DeckTrack(
          title: video.title,
          artist: video.author,
          albumArt: video.thumbnails.highResUrl,
          streamUrl: streamUrl,
          durationMs: video.duration?.inMilliseconds ?? 0,
        ),
      );
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      setState(() {
        _isLoading = false;
        _error = "Couldn't load that link: $e";
      });
    } finally {
      yt.close();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          top: AppSpacing.lg,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Load from YouTube', style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _urlController,
              autofocus: true,
              decoration: const InputDecoration(hintText: 'https://youtube.com/watch?v=…'),
            ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(_error!, style: const TextStyle(color: AppColors.error)),
            ],
            const SizedBox(height: AppSpacing.md),
            ElevatedButton(
              onPressed: _isLoading ? null : _load,
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : const Text('Load'),
            ),
          ],
        ),
      ),
    );
  }
}
