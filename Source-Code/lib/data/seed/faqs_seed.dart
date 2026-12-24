import '../models/faq_item.dart';

/// Bundled offline-first FAQs covering common refund awareness questions.
const List<FaqItem> kFaqsSeed = <FaqItem>[
  FaqItem(
    id: 'faq-delayed-refund',
    question: 'Why is my refund taking longer than expected?',
    answer:
        'Refund timing depends on the merchant, payment gateway, and your bank. '
        'Ask the merchant for the Refund Reference Number (RRN) or ARN so your '
        'bank can trace the credit.',
    category: 'Delayed Refunds',
    relatedTopicId: 'topic-digital-payments',
    sourceReference: 'RBI Consumer Education & Protection Guidelines',
  ),
  FaqItem(
    id: 'faq-upi-reversal',
    question: 'What should I do for a failed UPI transaction where money was debited?',
    answer:
        'Save the 12-digit UTR/RRN from your UPI app. Failed UPI debits are '
        'commonly auto-reversed by banks, and you can raise an in-app UPI '
        'dispute if it does not reflect.',
    category: 'Failed UPI Transactions',
    relatedTopicId: 'topic-upi-refunds',
    sourceReference: 'NPCI UPI Dispute Redressal (npci.org.in)',
  ),
  FaqItem(
    id: 'faq-duplicate-payment',
    question: 'I was charged twice for the same order. What should I check first?',
    answer:
        'Check whether one entry is a temporary pending authorization that '
        'drops off, or two settled/posted debits. Share both statement entries '
        'with the merchant in writing.',
    category: 'Duplicate Payments',
    relatedTopicId: 'topic-bank-disputes',
    sourceReference: 'RBI Card & Digital Payment Guidelines',
  ),
  FaqItem(
    id: 'faq-online-returns',
    question: 'What proof helps most for an online shopping return?',
    answer:
        'Keep the invoice, order ID, and clear photos or an unboxing video '
        'showing the item, shipping label, and any damage before pickup.',
    category: 'Online Shopping Returns',
    relatedTopicId: 'topic-product-returns',
    sourceReference: 'National Consumer Helpline (consumerhelpline.gov.in)',
  ),
  FaqItem(
    id: 'faq-cancelled-orders',
    question: 'How do refunds work when a seller cancels my order?',
    answer:
        'Prepaid orders are typically refunded to the original payment source. '
        'For Cash on Delivery (COD) orders, check if the app needs your bank '
        'account or UPI ID.',
    category: 'Cancelled Orders',
    relatedTopicId: 'topic-online-shopping',
    sourceReference: 'Consumer Protection (E-Commerce) Rules Awareness',
  ),
  FaqItem(
    id: 'faq-subscription-cancel',
    question: 'Does uninstalling an app cancel my subscription?',
    answer:
        'No. Uninstalling an app does not stop recurring billing. Cancel the '
        'plan in your app store or revoke the UPI AutoPay mandate in your UPI app.',
    category: 'Subscription Cancellations',
    relatedTopicId: 'topic-subscriptions',
    sourceReference: 'NPCI UPI AutoPay Mandate Guidelines',
  ),
  FaqItem(
    id: 'faq-bank-disputes',
    question: 'When should I raise a bank or card chargeback dispute?',
    answer:
        'Try resolving with the merchant in writing first. If they remain '
        'unresponsive or refuse a valid reversal, contact your bank or card '
        'issuer with your evidence.',
    category: 'Bank Disputes',
    relatedTopicId: 'topic-bank-disputes',
    sourceReference: 'RBI Integrated Ombudsman Scheme (cms.rbi.org.in)',
  ),
  FaqItem(
    id: 'faq-refund-eligibility',
    question: 'Am I always guaranteed a refund for any return?',
    answer:
        'No. Eligibility depends on the product type, merchant policy, condition '
        'on arrival, and applicable rules. Defective or misdescribed items '
        'generally carry stronger grounds than preference returns.',
    category: 'Refund Eligibility',
    relatedTopicId: 'topic-refund-vs-return',
    sourceReference: 'Consumer Protection Act 2019 Awareness',
  ),
  FaqItem(
    id: 'faq-nch-1915',
    question: 'How do I escalate an unresolved refund complaint in India?',
    answer:
        'Escalate first to the merchant Grievance Officer. If unresolved, '
        'register a grievance on the National Consumer Helpline (1915) or, '
        'for bank/UPI issues after 30 days, the RBI Integrated Ombudsman.',
    category: 'Complaint Escalation',
    relatedTopicId: 'topic-escalation',
    sourceReference: 'National Consumer Helpline (1915) & RBI CMS',
  ),
];
