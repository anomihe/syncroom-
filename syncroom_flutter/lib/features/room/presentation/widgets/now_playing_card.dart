import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';

class NowPlayingCard extends StatelessWidget {
  const NowPlayingCard({super.key, required this.track});

  final Track? track;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.card),
            child: track?.albumArt != null
                ? CachedNetworkImage(
                    imageUrl: track!.albumArt!,
                    fit: BoxFit.cover,
                  )
                : Container(
                    color: AppColors.surfaceHigh,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.music_note,
                      size: 56,
                      color: AppColors.textMuted,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track?.title ?? 'Nothing playing yet',
                    style: AppTextStyles.title,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (track?.artist != null)
                    Text(
                      track!.artist!,
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
