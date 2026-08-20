import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/avatar_presets.dart';

/// Circular avatar with a pulsing green border while [isSpeaking], and a
/// grayed-out look while [isAway] — see syncroom_master_prompt.md Section 3
/// (speaking glow) and Section 13 (away state).
class UserAvatar extends StatefulWidget {
  const UserAvatar({
    super.key,
    required this.displayName,
    this.avatarUrl,
    this.size = 40,
    this.isSpeaking = false,
    this.isAway = false,
  });

  final String displayName;
  final String? avatarUrl;
  final double size;
  final bool isSpeaking;
  final bool isAway;

  @override
  State<UserAvatar> createState() => _UserAvatarState();
}

class _UserAvatarState extends State<UserAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final initials = widget.displayName.isNotEmpty
        ? widget.displayName.trim().substring(0, 1).toUpperCase()
        : '?';
    final preset = avatarPresetFromStorageValue(widget.avatarUrl);

    final avatar = ClipOval(
      child: preset != null
          ? _maybeGrayscale(
              isAway: widget.isAway,
              child: Container(
                width: widget.size,
                height: widget.size,
                color: widget.isAway ? AppColors.surfaceHigh : preset.color,
                alignment: Alignment.center,
                child: Text(
                  preset.emoji,
                  style: TextStyle(fontSize: widget.size * 0.5),
                ),
              ),
            )
          : widget.avatarUrl != null
          ? _maybeGrayscale(
              isAway: widget.isAway,
              child: CachedNetworkImage(
                imageUrl: widget.avatarUrl!,
                width: widget.size,
                height: widget.size,
                fit: BoxFit.cover,
              ),
            )
          : Container(
              width: widget.size,
              height: widget.size,
              color: widget.isAway ? AppColors.surfaceHigh : AppColors.brand,
              alignment: Alignment.center,
              child: Text(
                initials,
                style: TextStyle(
                  color: widget.isAway
                      ? AppColors.textMuted
                      : AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: widget.size * 0.4,
                ),
              ),
            ),
    );

    if (!widget.isSpeaking) {
      return SizedBox(
        width: widget.size,
        height: widget.size,
        child: Opacity(opacity: widget.isAway ? 0.5 : 1, child: avatar),
      );
    }

    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        final glowOpacity = 0.4 + (_pulseController.value * 0.6);
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.speakingGlow.withValues(alpha: glowOpacity),
              width: 2.5,
            ),
          ),
          padding: const EdgeInsets.all(2),
          child: avatar,
        );
      },
    );
  }

  Widget _maybeGrayscale({required bool isAway, required Widget child}) {
    if (!isAway) return child;
    return ColorFiltered(
      colorFilter: const ColorFilter.matrix(<double>[
        0.2126,
        0.7152,
        0.0722,
        0,
        0,
        0.2126,
        0.7152,
        0.0722,
        0,
        0,
        0.2126,
        0.7152,
        0.0722,
        0,
        0,
        0,
        0,
        0,
        1,
        0,
      ]),
      child: child,
    );
  }
}
