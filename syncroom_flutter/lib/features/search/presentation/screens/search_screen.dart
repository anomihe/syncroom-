import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/bottom_nav_bar.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../playlist/presentation/providers/playlist_provider.dart';
import '../../data/track_search_result.dart';
import '../providers/search_provider.dart';

/// YouTube track search — see syncroom_master_prompt.md's "search" feature.
/// Runs entirely on-device (no server proxy — see TrackSearchService); a
/// result is added straight to one of the user's playlists.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  String _submittedQuery = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() => _submittedQuery = _controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(trackSearchResultsProvider(_submittedQuery));

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Search')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _submit(),
                style: AppTextStyles.body,
                decoration: InputDecoration(
                  hintText: 'Search for a track on YouTube',
                  prefixIcon: const Icon(LucideIcons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(LucideIcons.arrowRight),
                    onPressed: _submit,
                  ),
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.button),
                    borderSide: BorderSide(color: AppColors.border),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: _submittedQuery.isEmpty
                    ? const EmptyState(
                        icon: LucideIcons.search,
                        message: 'Search for a track to add to a playlist.',
                      )
                    : results.when(
                        data: (items) => items.isEmpty
                            ? EmptyState(
                                icon: LucideIcons.searchX,
                                message: 'No results for "$_submittedQuery".',
                              )
                            : ListView.separated(
                                itemCount: items.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: AppSpacing.sm),
                                itemBuilder: (context, index) =>
                                    _SearchResultTile(result: items[index]),
                              ),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (error, _) => EmptyState(
                          icon: LucideIcons.alertTriangle,
                          message: 'Search failed: $error',
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const SyncRoomBottomNav(currentIndex: 1),
    );
  }
}

class _SearchResultTile extends StatelessWidget {
  const _SearchResultTile({required this.result});

  final TrackSearchResult result;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.card),
      onTap: () => _showAddToPlaylistSheet(context, result),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.button),
              child: CachedNetworkImage(
                imageUrl: result.thumbnailUrl,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => Container(
                  width: 56,
                  height: 56,
                  color: AppColors.surfaceHigh,
                  child: const Icon(
                    Icons.music_note,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    result.title,
                    style: AppTextStyles.body,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    [
                      result.author,
                      if (result.duration != null) _formatDuration(result.duration!),
                    ].join(' • '),
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(LucideIcons.plus, color: AppColors.brandLight),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes;
    final seconds = d.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}

void _showAddToPlaylistSheet(BuildContext context, TrackSearchResult result) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.card)),
    ),
    builder: (sheetContext) => _AddToPlaylistSheet(result: result),
  );
}

class _AddToPlaylistSheet extends ConsumerWidget {
  const _AddToPlaylistSheet({required this.result});

  final TrackSearchResult result;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlists = ref.watch(myPlaylistsProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add to playlist', style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.md),
            playlists.when(
              data: (items) => items.isEmpty
                  ? const EmptyState(
                      icon: LucideIcons.listMusic,
                      message:
                          "You don't have any playlists yet — create one from the Playlists tab first.",
                    )
                  : Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final playlist = items[index];
                          return ListTile(
                            leading: const Icon(
                              LucideIcons.listMusic,
                              color: AppColors.brandLight,
                            ),
                            title: Text(playlist.name, style: AppTextStyles.body),
                            onTap: () => _addTrack(context, ref, playlist),
                          );
                        },
                      ),
                    ),
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, _) => EmptyState(
                icon: LucideIcons.alertTriangle,
                message: 'Could not load playlists: $error',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addTrack(
    BuildContext context,
    WidgetRef ref,
    Playlist playlist,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await ref
          .read(playlistRepositoryProvider)
          .addTrack(
            playlist.id!,
            source: TrackSource.youtube,
            sourceId: result.videoId,
            title: result.title,
            artist: result.author,
            albumArt: result.thumbnailUrl,
            durationMs: result.duration?.inMilliseconds ?? 0,
          );
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(content: Text('Added to ${playlist.name}')),
      );
    } catch (error) {
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(content: Text('Could not add track: $error')),
      );
    }
  }
}
