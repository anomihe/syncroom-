import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'providers/user_profile_provider.dart';

/// Routes a freshly authenticated user to onboarding (no profile yet) or
/// home (returning user). Used after login and after registration finishes.
Future<void> navigateAfterAuth(BuildContext context, WidgetRef ref) async {
  ref.invalidate(userProfileProvider);
  final profile = await ref.read(userProfileProvider.future);
  if (!context.mounted) return;
  context.go(profile == null ? '/onboarding' : '/home');
}
