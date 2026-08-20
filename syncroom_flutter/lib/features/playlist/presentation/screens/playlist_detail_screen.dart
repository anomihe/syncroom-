import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/error_banner.dart';
import '../../../../shared/widgets/syncroom_button.dart';
import '../providers/playlist_provider.dart';

class PlaylistDetailScreen extends ConsumerWidget {
  const PlaylistDetailScreen({super.key, required this.playlistId});

  final UuidValue playlistId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(playlistDetailProvider(playlistId));

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(detail.valueOrNull?.playlist.name ?? 'Playlist'),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.plus, color: AppColors.textPrimary),
            onPressed: () =>
                _AddFromYoutubeSheet.show(context, ref, playlistId),
          ),
        ],
      ),
      body: SafeArea(
        child: detail.when(
          data: (data) {
            final tracks = {for (final t in data.tracks) t.id!: t};
            final items = [...data.items]
              ..sort((a, b) => a.position.compareTo(b.position));

            if (items.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: const EmptyState(
                  icon: LucideIcons.listMusic,
                  message: 'No tracks yet — paste a YouTube link to add one.',
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final track = tracks[item.trackId];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.surfaceHigh,
                    child: Text('${index + 1}', style: AppTextStyles.label),
                  ),
                  title: Text(
                    track?.title ?? 'Unknown track',
                    style: AppTextStyles.body,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: track?.artist != null
                      ? Text(track!.artist!, style: AppTextStyles.caption)
                      : null,
                  trailing: IconButton(
                    icon: const Icon(LucideIcons.x, color: AppColors.textMuted),
                    onPressed: () async {
                      try {
                        await ref
                            .read(playlistRepositoryProvider)
                            .removeTrack(playlistId, item.id!);
                        ref.invalidate(playlistDetailProvider(playlistId));
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text('$e')));
                        }
                      }
                    },
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: EmptyState(
              icon: LucideIcons.alertTriangle,
              message: 'Could not load playlist: $error',
            ),
          ),
        ),
      ),
    );
  }
}

class _AddFromYoutubeSheet extends ConsumerStatefulWidget {
  const _AddFromYoutubeSheet({required this.playlistId});

  final UuidValue playlistId;

  static void show(BuildContext context, WidgetRef ref, UuidValue playlistId) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.card),
        ),
      ),
      builder: (_) => _AddFromYoutubeSheet(playlistId: playlistId),
    );
  }

  @override
  ConsumerState<_AddFromYoutubeSheet> createState() =>
      _AddFromYoutubeSheetState();
}

class _AddFromYoutubeSheetState extends ConsumerState<_AddFromYoutubeSheet> {
  final _urlController = TextEditingController();
  bool _isSubmitting = false;
  String? _error;

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    setState(() {
      _isSubmitting = true;
      _error = null;
    });

    final yt = YoutubeExplode();
    try {
      final video = await yt.videos.get(_urlController.text.trim());
      await ref
          .read(playlistRepositoryProvider)
          .addTrack(
            widget.playlistId,
            source: TrackSource.youtube,
            sourceId: video.id.value,
            title: video.title,
            artist: video.author,
            albumArt: video.thumbnails.highResUrl,
            durationMs: video.duration?.inMilliseconds ?? 0,
          );
      ref.invalidate(playlistDetailProvider(widget.playlistId));
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      setState(() {
        _isSubmitting = false;
        _error = "Couldn't add that link: $e";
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
            Text('Add from YouTube', style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Paste a video link.',
              style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _urlController,
              autofocus: true,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'https://youtube.com/watch?v=…',
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.sm),
              ErrorBanner(message: _error!),
            ],
            const SizedBox(height: AppSpacing.md),
            SyncRoomButton(
              label: 'Add track',
              isLoading: _isSubmitting,
              onPressed: _urlController.text.trim().isEmpty ? null : _add,
            ),
          ],
        ),
      ),
    );
  }
}
