import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/error_banner.dart';
import '../../../../shared/widgets/syncroom_button.dart';
import '../providers/payment_provider.dart';

/// Provisioned, inactive at launch — see syncroom_master_prompt.md Section
/// 20. Reachable from a paid room's join flow once one exists; today
/// `PaymentEndpoint.initiatePayment` always rejects because
/// `PAYMENTS_ENABLED` defaults to false, so this honestly surfaces that
/// instead of pretending to check out.
class RoomEntryPaymentScreen extends ConsumerStatefulWidget {
  const RoomEntryPaymentScreen({super.key, required this.room});

  final Room room;

  @override
  ConsumerState<RoomEntryPaymentScreen> createState() =>
      _RoomEntryPaymentScreenState();
}

class _RoomEntryPaymentScreenState
    extends ConsumerState<RoomEntryPaymentScreen> {
  bool _isSubmitting = false;
  String? _error;

  Future<void> _payToJoin() async {
    setState(() {
      _isSubmitting = true;
      _error = null;
    });
    try {
      await ref
          .read(paymentRepositoryProvider)
          .initiatePayment(widget.room.id!);
      // A real integration would open the returned checkout URL in a
      // WebView here and wait for PaymentWebhookRoute to mark it completed.
    } catch (e) {
      setState(() {
        _isSubmitting = false;
        _error = '$e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final priceTier = widget.room.priceTier;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Pay to join')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.lg),
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceHigh,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.lock,
                    size: 32,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Center(child: Text(widget.room.name, style: AppTextStyles.title)),
              const SizedBox(height: AppSpacing.sm),
              Center(
                child: Text(
                  priceTier != null ? _priceLabel(priceTier) : 'Paid room',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (_error != null) ...[
                ErrorBanner(message: _error!),
                const SizedBox(height: AppSpacing.sm),
              ],
              SyncRoomButton(
                label: 'Pay to join',
                isLoading: _isSubmitting,
                onPressed: _payToJoin,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _priceLabel(PriceTier tier) {
    final naira = switch (tier) {
      PriceTier.tier1 => 500,
      PriceTier.tier2 => 1000,
      PriceTier.tier3 => 2000,
      PriceTier.tier4 => 5000,
      PriceTier.tier5 => 10000,
    };
    return '₦$naira to join this room';
  }
}
