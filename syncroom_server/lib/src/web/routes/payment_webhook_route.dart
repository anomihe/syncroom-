import 'package:serverpod/serverpod.dart';

import '../../business/feature_flags_service.dart';

/// Paystack/Stripe payment webhook receiver — see
/// syncroom_master_prompt.md Section 20. A raw HTTP route rather than a
/// typed [Endpoint], since payment providers POST signed JSON directly
/// from outside the Serverpod client protocol.
///
/// Provisioned, inactive: while `PAYMENTS_ENABLED` is false this just
/// acknowledges receipt without acting on it. Wiring up a real provider
/// means, in order:
///  1. Verify the signature (Paystack: HMAC-SHA512 of the raw body with
///     `PAYSTACK_SECRET_KEY` in the `x-paystack-signature` header; Stripe:
///     the `Stripe-Signature` header via the Stripe SDK's verifier).
///  2. Parse the payload for `providerReference` and payment status.
///  3. Look up the matching [RoomPayment] by `providerReference`, mark it
///     `completed`, and let the room-join payment gate (Section 20) see it.
class PaymentWebhookRoute extends Route {
  static const _featureFlags = FeatureFlagsService();

  PaymentWebhookRoute() : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    if (!_featureFlags.paymentsEnabled) {
      return Response(501, body: Body.fromString('Payments are not enabled.'));
    }

    final payload = await request.readAsString();
    session.log(
      '[PaymentWebhook] Received (unverified — no provider configured yet): $payload',
    );

    return Response.ok(body: Body.fromString('ok'));
  }
}
