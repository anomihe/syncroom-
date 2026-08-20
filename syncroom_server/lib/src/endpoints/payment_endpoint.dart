import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../business/feature_flags_service.dart';
import '../business/price_tiers.dart';
import '../generated/protocol.dart';

/// Paid-room entry — see syncroom_master_prompt.md Section 20. Provisioned,
/// inactive at launch: every method is gated on
/// [FeatureFlagsService.paymentsEnabled], which reads `PAYMENTS_ENABLED`
/// from the environment and defaults to `false`.
class PaymentEndpoint extends Endpoint {
  static const _featureFlags = FeatureFlagsService();

  @override
  bool get requireLogin => true;

  Future<AppUserProfile> _requireProfile(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw ProfileNotFoundException(message: 'Complete onboarding first.');
    }
    return profile;
  }

  /// Creates a pending [RoomPayment] row. Once a real Paystack/Stripe
  /// integration exists, this is where you'd call the provider's
  /// "initialize transaction" API and return its hosted checkout URL for
  /// the client to open in a WebView — see the payment flow diagram in
  /// Section 20.
  Future<RoomPayment> initiatePayment(Session session, UuidValue roomId) async {
    if (!_featureFlags.paymentsEnabled) {
      throw Exception('Payments are not available yet.');
    }

    final me = await _requireProfile(session);
    final room = await Room.db.findById(session, roomId);
    if (room == null) {
      throw RoomNotFoundException(message: 'Room not found.');
    }
    final priceTier = room.priceTier;
    if (!room.isPaidRoom || priceTier == null) {
      throw Exception('This room does not require payment.');
    }

    final existing = await RoomPayment.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(roomId) &
          t.userId.equals(me.id!) &
          t.status.equals(PaymentStatus.completed),
    );
    if (existing != null) return existing;

    return RoomPayment.db.insertRow(
      session,
      RoomPayment(
        roomId: roomId,
        userId: me.id!,
        amountKobo: priceTier.amountKobo,
        currency: 'NGN',
        provider: PaymentProvider.paystack,
        providerReference:
            'pending_${DateTime.now().microsecondsSinceEpoch}_${Random.secure().nextInt(1 << 32)}',
        status: PaymentStatus.pending,
      ),
    );
  }

  Future<bool> hasCompletedPayment(Session session, UuidValue roomId) async {
    final me = await _requireProfile(session);
    final payment = await RoomPayment.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(roomId) &
          t.userId.equals(me.id!) &
          t.status.equals(PaymentStatus.completed),
    );
    return payment != null;
  }
}
