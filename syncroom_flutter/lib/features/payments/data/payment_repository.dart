import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

/// Provisioned, inactive at launch — see syncroom_master_prompt.md Section
/// 20. Every call throws until the server's `PAYMENTS_ENABLED` flag flips;
/// swapping in a real Paystack/Stripe checkout is isolated to the server
/// side (`PaymentEndpoint`, `PaymentWebhookRoute`) — nothing here changes.
class PaymentRepository {
  const PaymentRepository();

  Future<RoomPayment> initiatePayment(UuidValue roomId) =>
      client.payment.initiatePayment(roomId);

  Future<bool> hasCompletedPayment(UuidValue roomId) =>
      client.payment.hasCompletedPayment(roomId);
}
