import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/avatar_presets.dart';
import '../../../../shared/widgets/error_banner.dart';
import '../../../../shared/widgets/syncroom_button.dart';
import '../providers/user_profile_provider.dart';

const _interestOptions = [
  'Pop',
  'Hip-Hop',
  'R&B',
  'Electronic',
  'Rock',
  'Indie',
  'Jazz',
  'Classical',
  'Country',
  'Latin',
  'Afrobeats',
  'K-Pop',
  'Lo-fi',
  'Reggae',
  'Podcasts',
  'Comedy',
  'True Crime',
  'News',
];

/// Two steps — profile (name + avatar) then interests — see
/// syncroom_master_prompt.md Section 7 ("Pick display name + avatar" →
/// "Choose interests ... used to personalise home screen and discovery").
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _displayNameController = TextEditingController();
  final _usernameController = TextEditingController();
  AvatarPreset _selectedAvatar = avatarPresets.first;
  final Set<String> _selectedInterests = {};

  int _step = 0;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _displayNameController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  bool get _canSubmitProfile =>
      !_isSubmitting &&
      _displayNameController.text.trim().isNotEmpty &&
      _usernameController.text.trim().isNotEmpty;

  Future<void> _submitProfile() async {
    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      await ref
          .read(userProfileRepositoryProvider)
          .completeOnboarding(
            username: _usernameController.text,
            displayName: _displayNameController.text.trim(),
            avatarUrl: _selectedAvatar.storageValue,
          );
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _step = 1;
      });
    } catch (e) {
      setState(() {
        _isSubmitting = false;
        _errorMessage = 'Could not save your profile: $e';
      });
    }
  }

  Future<void> _submitInterests() async {
    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      await ref
          .read(userProfileRepositoryProvider)
          .updateInterests(_selectedInterests.toList());
      ref.invalidate(userProfileProvider);
      if (!mounted) return;
      context.go('/home');
    } catch (e) {
      setState(() {
        _isSubmitting = false;
        _errorMessage = 'Could not save your interests: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: _step == 0 ? _buildProfileStep() : _buildInterestsStep(),
        ),
      ),
    );
  }

  Widget _buildProfileStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.lg),
        Center(
          child: Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: _selectedAvatar.color,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            alignment: Alignment.center,
            child: Text(
              _selectedAvatar.emoji,
              style: const TextStyle(fontSize: 40),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('Set up your profile', style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'This is how other listeners will see you.',
          style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSpacing.lg),
        TextField(
          controller: _displayNameController,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(hintText: 'Display name'),
        ),
        const SizedBox(height: AppSpacing.sm),
        TextField(
          controller: _usernameController,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(hintText: 'Username'),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final preset in avatarPresets)
              _AvatarChoice(
                preset: preset,
                isSelected: preset.id == _selectedAvatar.id,
                onTap: () => setState(() => _selectedAvatar = preset),
              ),
          ],
        ),
        if (_errorMessage != null) ...[
          const SizedBox(height: AppSpacing.sm),
          ErrorBanner(message: _errorMessage!),
        ],
        const SizedBox(height: AppSpacing.md),
        SyncRoomButton(
          label: 'Continue',
          isLoading: _isSubmitting,
          onPressed: _canSubmitProfile ? _submitProfile : null,
        ),
      ],
    );
  }

  Widget _buildInterestsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.lg),
        Center(
          child: Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.surfaceHigh,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              LucideIcons.sparkles,
              size: 28,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('What do you listen to?', style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Pick a few — we\'ll use this to personalise your home feed.',
          style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSpacing.lg),
        Expanded(
          child: SingleChildScrollView(
            child: Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final interest in _interestOptions)
                  _InterestChip(
                    label: interest,
                    isSelected: _selectedInterests.contains(interest),
                    onTap: () => setState(() {
                      if (!_selectedInterests.remove(interest)) {
                        _selectedInterests.add(interest);
                      }
                    }),
                  ),
              ],
            ),
          ),
        ),
        if (_errorMessage != null) ...[
          ErrorBanner(message: _errorMessage!),
          const SizedBox(height: AppSpacing.sm),
        ],
        SyncRoomButton(
          label: _selectedInterests.isEmpty ? 'Skip for now' : 'Continue',
          isLoading: _isSubmitting,
          onPressed: _isSubmitting ? null : _submitInterests,
        ),
      ],
    );
  }
}

class _AvatarChoice extends StatelessWidget {
  const _AvatarChoice({
    required this.preset,
    required this.isSelected,
    required this.onTap,
  });

  final AvatarPreset preset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: preset.color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? AppColors.textPrimary : Colors.transparent,
            width: 2.5,
          ),
        ),
        alignment: Alignment.center,
        child: Text(preset.emoji, style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}

class _InterestChip extends StatelessWidget {
  const _InterestChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.brand : AppColors.surfaceHigh,
          borderRadius: BorderRadius.circular(AppRadius.button),
          border: Border.all(
            color: isSelected ? AppColors.brand : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.label.copyWith(
            color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
