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

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late final EmailAuthController _controller;

  @override
  void initState() {
    super.initState();
    _controller = EmailAuthController(
      client: client,
      startScreen: EmailFlowScreen.login,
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
            EmailFlowScreen.requestPasswordReset => _RequestResetForm(
              controller: _controller,
            ),
            EmailFlowScreen.verifyPasswordReset => _VerifyCodeForm(
              controller: _controller,
              title: 'Check your email',
              onVerify: _controller.verifyPasswordResetCode,
            ),
            EmailFlowScreen.completePasswordReset => _NewPasswordForm(
              controller: _controller,
            ),
            _ => _LoginForm(controller: _controller),
          },
        ),
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({required this.controller});

  final EmailAuthController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Welcome back', style: AppTextStyles.display),
        const SizedBox(height: AppSpacing.lg),
        TextField(
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(hintText: 'Email'),
        ),
        const SizedBox(height: AppSpacing.sm),
        TextField(
          controller: controller.passwordController,
          obscureText: true,
          decoration: const InputDecoration(hintText: 'Password'),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () =>
                controller.navigateTo(EmailFlowScreen.requestPasswordReset),
            child: const Text('Forgot password?'),
          ),
        ),
        if (controller.error != null) ...[
          ErrorBanner(
            message: controller.errorMessage ?? 'Something went wrong.',
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        SyncRoomButton(
          label: 'Log in',
          isLoading: controller.isLoading,
          onPressed:
              controller.emailController.text.isNotEmpty &&
                  controller.passwordController.text.isNotEmpty
              ? controller.login
              : null,
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Don't have an account? ",
              style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            GestureDetector(
              onTap: () => context.go('/register'),
              child: Text(
                'Sign up',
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

class _RequestResetForm extends StatelessWidget {
  const _RequestResetForm({required this.controller});

  final EmailAuthController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Reset your password', style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.sm),
        Text(
          "We'll email you a verification code.",
          style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
        ),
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
          label: 'Send code',
          isLoading: controller.isLoading,
          onPressed: controller.emailController.text.isNotEmpty
              ? controller.startPasswordReset
              : null,
        ),
      ],
    );
  }
}

class _VerifyCodeForm extends StatelessWidget {
  const _VerifyCodeForm({
    required this.controller,
    required this.title,
    required this.onVerify,
  });

  final EmailAuthController controller;
  final String title;
  final Future<void> Function() onVerify;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Enter the verification code we sent to your email.',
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
              ? onVerify
              : null,
        ),
      ],
    );
  }
}

class _NewPasswordForm extends StatelessWidget {
  const _NewPasswordForm({required this.controller});

  final EmailAuthController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Set a new password', style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.lg),
        TextField(
          controller: controller.passwordController,
          obscureText: true,
          decoration: const InputDecoration(hintText: 'New password'),
        ),
        if (controller.error != null) ...[
          const SizedBox(height: AppSpacing.sm),
          ErrorBanner(
            message: controller.errorMessage ?? 'Something went wrong.',
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        SyncRoomButton(
          label: 'Update password',
          isLoading: controller.isLoading,
          onPressed: controller.passwordController.text.isNotEmpty
              ? controller.finishPasswordReset
              : null,
        ),
      ],
    );
  }
}
