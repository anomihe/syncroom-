import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../providers/room_controller.dart';

/// Floating emoji layer — floats upward with random x-drift, fades out over
/// 2.5s, per syncroom_master_prompt.md Section 3.
class ReactionOverlay extends ConsumerStatefulWidget {
  const ReactionOverlay({super.key, required this.roomId});

  final UuidValue roomId;

  @override
  ConsumerState<ReactionOverlay> createState() => _ReactionOverlayState();
}

class _FloatingReaction {
  _FloatingReaction(this.emoji, this.xDrift);
  final String emoji;
  final double xDrift;
}

class _ReactionOverlayState extends ConsumerState<ReactionOverlay> {
  final _reactions = <_FloatingReaction>[];
  StreamSubscription<RoomEvent>? _sub;
  final _random = Random();

  @override
  void initState() {
    super.initState();
    final notifier = ref.read(roomControllerProvider(widget.roomId).notifier);
    _sub = notifier.rawEvents.listen((event) {
      if (event is! ReactionEmojiEvent) return;
      final reaction = _FloatingReaction(
        event.emoji,
        (_random.nextDouble() - 0.5) * 80,
      );
      setState(() => _reactions.add(reaction));
      Future.delayed(const Duration(milliseconds: 2500), () {
        if (mounted) setState(() => _reactions.remove(reaction));
      });
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          for (final reaction in _reactions)
            _FloatingReactionWidget(
              key: ObjectKey(reaction),
              reaction: reaction,
            ),
        ],
      ),
    );
  }
}

class _FloatingReactionWidget extends StatefulWidget {
  const _FloatingReactionWidget({super.key, required this.reaction});

  final _FloatingReaction reaction;

  @override
  State<_FloatingReactionWidget> createState() =>
      _FloatingReactionWidgetState();
}

class _FloatingReactionWidgetState extends State<_FloatingReactionWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        return Positioned(
          bottom: 40 + (t * 320),
          child: Opacity(
            opacity: 1 - t,
            child: Transform.translate(
              offset: Offset(widget.reaction.xDrift * t, 0),
              child: Text(
                widget.reaction.emoji,
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
        );
      },
    );
  }
}
