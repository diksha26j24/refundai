import '../models/faq_item.dart';

/// Bundled offline-first FAQs for refund awareness.
const List<FaqItem> kFaqsSeed = <FaqItem>[
  FaqItem(
    id: 'faq-upi-reversal',
    question: 'How long does a failed UPI transaction refund take?',
    answer:
        'Failed UPI debits are typically auto-reversed by your bank within T+1 '
        'to T+5 working days. Keep your 12-digit UTR/RRN handy.',
    category: 'UPI Refund Awareness',
  ),
  FaqItem(
    id: 'faq-cod-refund',
    question: 'How do I get a refund for a Cash on Delivery (COD) order?',
    answer:
        'Most marketplaces credit COD refunds to your bank account or UPI ID '
        'after you add payout details in the app.',
    category: 'Online Shopping Refunds',
  ),
  FaqItem(
    id: 'faq-otp-scam',
    question: 'Should I share an OTP or UPI PIN to receive a refund?',
    answer:
        'No. Receiving a refund never requires entering your UPI PIN, OTP, or '
        'card CVV. Anyone asking for these is attempting a scam.',
    category: 'Consumer Rights Awareness',
  ),
  FaqItem(
    id: 'faq-chargeback',
    question: 'When should I ask my bank for a chargeback?',
    answer:
        'Try resolving with the merchant in writing first. If they remain '
        'unresponsive or refuse a valid reversal, contact your card issuer.',
    category: 'Bank Transaction Disputes',
  ),
  FaqItem(
    id: 'faq-nch-1915',
    question: 'What is the National Consumer Helpline (1915)?',
    answer:
        'NCH (1915 / consumerhelpline.gov.in) is an official government helpline '
        'where consumers can register unresolved merchant grievances.',
    category: 'Complaint and Escalation Guidance',
  ),
];
