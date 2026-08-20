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
import '../auth_navigation.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  late final EmailAuthController _controller;

  @override
  void initState() {
    super.initState();
    _controller = EmailAuthController(
      client: client,
      startScreen: EmailFlowScreen.startRegistration,
      onAuthenticated: () => navigateAfterAuth(context, ref),
    );
    _controller.addListener(_onControllerChanged);
  }

  void _onControllerChanged() => setState(() {});

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            if (_controller.canNavigateBack) {
              _controller.navigateBack();
            } else {
              context.go('/welcome');
            }
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: switch (_controller.currentScreen) {
            EmailFlowScreen.verifyRegistration => _VerifyCodeForm(
              controller: _controller,
            ),
            EmailFlowScreen.completeRegistration => _SetPasswordForm(
              controller: _controller,
            ),
            _ => _StartRegistrationForm(controller: _controller),
          },
        ),
      ),
    );
  }
}

class _StartRegistrationForm extends StatelessWidget {
  const _StartRegistrationForm({required this.controller});

  final EmailAuthController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Create your account', style: AppTextStyles.display),
        const SizedBox(height: AppSpacing.lg),
        TextField(
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(hintText: 'Email'),
        ),
        if (controller.error != null) ...[
          const SizedBox(height: AppSpacing.sm),
          ErrorBanner(
            message: controller.errorMessage ?? 'Something went wrong.',
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        SyncRoomButton(
          label: 'Continue',
          isLoading: controller.isLoading,
          onPressed: controller.emailController.text.isNotEmpty
              ? controller.startRegistration
              : null,
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Already have an account? ',
              style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            GestureDetector(
              onTap: () => context.go('/login'),
              child: Text(
                'Sign in',
                style: AppTextStyles.label.copyWith(
                  color: AppColors.brandLight,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _VerifyCodeForm extends StatelessWidget {
  const _VerifyCodeForm({required this.controller});

  final EmailAuthController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Check your email', style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Enter the verification code we just sent you.',
          style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSpacing.lg),
        TextField(
          controller: controller.verificationCodeController,
          decoration: const InputDecoration(hintText: 'Verification code'),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: controller.resendVerificationCode,
            child: const Text('Resend code'),
          ),
        ),
        if (controller.error != null) ...[
          ErrorBanner(
            message: controller.errorMessage ?? 'Something went wrong.',
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        SyncRoomButton(
          label: 'Verify',
          isLoading: controller.isLoading,
          onPressed: controller.verificationCodeController.text.isNotEmpty
              ? controller.verifyRegistrationCode
              : null,
        ),
      ],
    );
  }
}

class _SetPasswordForm extends StatelessWidget {
  const _SetPasswordForm({required this.controller});

  final EmailAuthController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Set a password', style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'At least 8 characters.',
          style: AppTextStyles.caption,
        ),
        const SizedBox(height: AppSpacing.md),
        TextField(
          controller: controller.passwordController,
          obscureText: true,
          decoration: const InputDecoration(hintText: 'Password'),
        ),
        if (controller.error != null) ...[
          const SizedBox(height: AppSpacing.sm),
          ErrorBanner(
            message: controller.errorMessage ?? 'Something went wrong.',
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        SyncRoomButton(
          label: 'Create account',
          isLoading: controller.isLoading,
          onPressed: controller.passwordController.text.isNotEmpty
              ? controller.finishRegistration
              : null,
        ),
      ],
    );
  }
}
