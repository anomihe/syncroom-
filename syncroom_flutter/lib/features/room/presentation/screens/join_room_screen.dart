import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../main.dart';
import '../../../../shared/widgets/error_banner.dart';
import '../../../../shared/widgets/syncroom_button.dart';
import '../../data/room_repository.dart';

class JoinRoomScreen extends ConsumerStatefulWidget {
  const JoinRoomScreen({super.key, this.initialCode});

  /// Pre-fills the code field when arriving from a `syncroom://room/<code>`
  /// deep link — see DeepLinkService. Signed-in users auto-submit
  /// immediately ("opens the room directly"); guests still need to enter a
  /// display name, so their form is just pre-filled.
  final String? initialCode;

  @override
  ConsumerState<JoinRoomScreen> createState() => _JoinRoomScreenState();
}

class _JoinRoomScreenState extends ConsumerState<JoinRoomScreen> {
  final _codeController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isSubmitting = false;
  String? _error;

  bool get _isGuest => !client.auth.isAuthenticated;

  @override
  void initState() {
    super.initState();
    final code = widget.initialCode;
    if (code == null || code.isEmpty) return;
    _codeController.text = code;
    if (!_isGuest) unawaited(_join());
  }

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    final code = _codeController.text.trim();
    if (code.isEmpty) return;
    final name = _nameController.text.trim();
    if (_isGuest && name.isEmpty) return;

    setState(() {
      _isSubmitting = true;
      _error = null;
    });

    try {
      if (_isGuest) {
        final authSuccess = await client.guest.createGuestSession(
          inviteCode: code,
          displayName: name,
        );
        await client.auth.updateSignedInUser(authSuccess);
      }

      final room = await const RoomRepository().getRoomByInviteCode(code);
      if (room == null) {
        setState(() {
          _isSubmitting = false;
          _error = 'No room found for that code.';
        });
        return;
      }
      if (!mounted) return;
      context.go('/room/${room.id}');
    } catch (e) {
      setState(() {
        _isSubmitting = false;
        _error = '$e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Join a room')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Enter an invite code', style: AppTextStyles.title),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'e.g. SYNC-A7X2',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _codeController,
                textCapitalization: TextCapitalization.characters,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(hintText: 'Invite code'),
              ),
              if (_isGuest) ...[
                const SizedBox(height: AppSpacing.sm),
                TextField(
                  controller: _nameController,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(hintText: 'Your name'),
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.sm),
                ErrorBanner(message: _error!),
              ],
              const SizedBox(height: AppSpacing.md),
              SyncRoomButton(
                label: 'Join room',
                isLoading: _isSubmitting,
                onPressed:
                    _codeController.text.trim().isEmpty ||
                        (_isGuest && _nameController.text.trim().isEmpty)
                    ? null
                    : _join,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
