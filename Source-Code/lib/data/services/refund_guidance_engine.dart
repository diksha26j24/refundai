/// Purchase category options for the refund guidance workflow.
enum PurchaseType {
  onlineShopping('Online Shopping'),
  digitalSubscription('Digital / Subscription'),
  travelBooking('Travel / Booking'),
  inStoreRetail('In-Store / Retail');

  const PurchaseType(this.label);
  final String label;
}

/// Payment method options for the refund guidance workflow.
enum PaymentMethod {
  upi('UPI'),
  card('Debit / Credit Card'),
  netBankingWallet('Net Banking / Wallet'),
  cashOnDelivery('Cash on Delivery (COD)');

  const PaymentMethod(this.label);
  final String label;
}

/// Problem type options for the refund guidance workflow.
enum ProblemType {
  damagedOrWrong('Damaged / Wrong Item'),
  notDelivered('Item Not Delivered'),
  failedOrPending('Failed / Pending Debit'),
  duplicateCharge('Duplicate Charge'),
  unwantedRenewal('Unwanted Renewal');

  const ProblemType(this.label);
  final String label;
}

/// Current refund status options for the refund guidance workflow.
enum RefundStatus {
  notRequested('Not Requested Yet'),
  waitingReply('Requested (No Reply)'),
  declined('Seller Declined'),
  processedNotCredited('Marked Processed (Not Credited)');

  const RefundStatus(this.label);
  final String label;
}

/// Structured educational output from [RefundGuidanceEngine].
class RefundGuidanceResult {
  const RefundGuidanceResult({
    required this.suggestedActions,
    required this.documentsToPreserve,
    required this.evidenceChecklist,
    required this.complaintChannels,
    required this.escalationInfo,
  });

  final List<String> suggestedActions;
  final List<String> documentsToPreserve;
  final List<String> evidenceChecklist;
  final List<String> complaintChannels;
  final String escalationInfo;

  static const String securityReminder =
      'Never share OTPs, UPI PINs, passwords, or card CVV/security codes with '
      'anyone claiming to process a refund.';

  static const String outcomeDisclaimer =
      'Educational guidance only: actual refund eligibility and timelines '
      'depend on the specific transaction, provider, and applicable rules.';
}

/// Structured local decision engine for educational refund guidance.
abstract final class RefundGuidanceEngine {
  static RefundGuidanceResult evaluate({
    required PurchaseType purchaseType,
    required PaymentMethod paymentMethod,
    required ProblemType problemType,
    required RefundStatus refundStatus,
  }) {
    final List<String> actions = <String>[];
    final List<String> docs = <String>[
      'Order confirmation / booking ID and invoice',
      'Payment receipt showing date, amount, and transaction ID',
    ];
    final List<String> checklist = <String>[
      'Verify transaction status in your bank or payment app.',
      'Keep all communication with the merchant in writing.',
    ];
    final List<String> channels = <String>[
      'Merchant / Platform Customer Support (in-app or email)',
    ];

    // 1. Problem-specific guidance
    switch (problemType) {
      case ProblemType.damagedOrWrong:
        actions.add(
          'Document the defect or wrong item immediately with clear photos or '
          'an unboxing video before discarding packaging.',
        );
        docs.add('Photos/video of item, label, and outer packaging');
        checklist.add('Check the return/replacement window in the order page.');
      case ProblemType.notDelivered:
        actions.add(
          'Check carrier tracking and confirm the delivery address on the order.',
        );
        docs.add('Courier tracking history screenshot');
        checklist.add('Note the promised delivery date.');
      case ProblemType.failedOrPending:
        actions.add(
          'Wait for the standard bank/NPCI auto-reversal window (often T+1 to '
          'T+5 working days) before paying again.',
        );
        checklist.add('Record the 12-digit UTR / RRN reference number.');
      case ProblemType.duplicateCharge:
        actions.add(
          'Confirm whether one entry is a temporary pending hold or two '
          'settled/posted debits.',
        );
        docs.add('Bank statement showing both debits with timestamps');
      case ProblemType.unwantedRenewal:
        actions.add(
          'Cancel the active subscription or UPI AutoPay mandate immediately '
          'and save the cancellation confirmation.',
        );
        docs.add('Cancellation confirmation email or mandate screenshot');
    }

    // 2. Payment-method guidance
    switch (paymentMethod) {
      case PaymentMethod.upi:
        docs.add('12-digit UPI UTR / RRN reference from your UPI app');
        channels.add('UPI App In-App Dispute / Help Center');
      case PaymentMethod.card:
        docs.add('Card statement entry & ARN (Acquirer Reference Number)');
        channels.add('Card Issuer / Bank Dispute Desk (Chargeback)');
      case PaymentMethod.netBankingWallet:
        docs.add('Payment gateway / wallet transaction ID');
        channels.add('Wallet / Bank Customer Care');
      case PaymentMethod.cashOnDelivery:
        actions.add(
          'Ensure your bank account or UPI ID is updated in the merchant app '
          'if a COD refund is required.',
        );
        docs.add('Cash receipt or delivery agent confirmation SMS');
    }

    // 3. Purchase-type context
    if (purchaseType == PurchaseType.travelBooking) {
      channels.add('Airline / IRCTC / Hotel Grievance Desk');
      docs.add('PNR / Ticket number and cancellation policy screenshot');
    } else if (purchaseType == PurchaseType.digitalSubscription) {
      channels.add('App Store (Google Play / Apple) Billing Support');
    }

    // 4. Status-specific next steps & escalation
    String escalationInfo;
    switch (refundStatus) {
      case RefundStatus.notRequested:
        actions.add(
          'Submit a concise written refund request through the official app or '
          'support email with your order ID and evidence.',
        );
        escalationInfo =
            'Start with official merchant support. Escalate only if they do '
            'not respond within their stated timeline.';
      case RefundStatus.waitingReply:
        actions.add(
          'Send a polite follow-up referencing your existing ticket number and '
          'request a written timeline.',
        );
        channels.add('Merchant Designated Grievance Officer');
        escalationInfo =
            'If unresolved after merchant support & Grievance Officer, you can '
            'log a complaint on the National Consumer Helpline (1915).';
      case RefundStatus.declined:
        actions.add(
          'Ask for the specific policy reason in writing and review whether '
          'your evidence addresses it.',
        );
        channels.add('National Consumer Helpline (1915 / consumerhelpline.gov.in)');
        escalationInfo =
            'For consumer disputes, contact NCH (1915). For payment/bank '
            'disputes, raise a dispute with your bank or card issuer.';
      case RefundStatus.processedNotCredited:
        actions.add(
          'Ask the merchant for the Refund Reference Number (RRN) or ARN and '
          'share it with your bank to trace the credit.',
        );
        channels.add('RBI Integrated Ombudsman (after 30 days of bank complaint)');
        escalationInfo =
            'If a bank or UPI provider fails to resolve a formal complaint '
            'within 30 days, you may escalate to the RBI Integrated Ombudsman.';
    }

    return RefundGuidanceResult(
      suggestedActions: actions,
      documentsToPreserve: docs,
      evidenceChecklist: checklist,
      complaintChannels: channels,
      escalationInfo: escalationInfo,
    );
  }
}
