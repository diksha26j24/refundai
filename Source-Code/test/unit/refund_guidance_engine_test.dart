import 'package:flutter_test/flutter_test.dart';
import 'package:refundia/data/services/refund_guidance_engine.dart';

void main() {
  group('RefundGuidanceEngine decision paths', () {
    test('UPI failed debit recommends auto-reversal window & UTR', () {
      final result = RefundGuidanceEngine.evaluate(
        purchaseType: PurchaseType.onlineShopping,
        paymentMethod: PaymentMethod.upi,
        problemType: ProblemType.failedOrPending,
        refundStatus: RefundStatus.waitingReply,
      );

      expect(
        result.suggestedActions.any((s) => s.contains('auto-reversal')),
        isTrue,
      );
      expect(
        result.documentsToPreserve.any((s) => s.contains('UTR')),
        isTrue,
      );
      expect(
        result.complaintChannels.any((s) => s.contains('UPI App')),
        isTrue,
      );
    });

    test('Card duplicate charge processed-not-credited points to RBI Ombudsman', () {
      final result = RefundGuidanceEngine.evaluate(
        purchaseType: PurchaseType.travelBooking,
        paymentMethod: PaymentMethod.card,
        problemType: ProblemType.duplicateCharge,
        refundStatus: RefundStatus.processedNotCredited,
      );

      expect(
        result.complaintChannels.any((s) => s.contains('Chargeback')),
        isTrue,
      );
      expect(
        result.escalationInfo.contains('RBI Integrated Ombudsman'),
        isTrue,
      );
      expect(
        result.documentsToPreserve.any((s) => s.contains('PNR')),
        isTrue,
      );
    });
  });
}
