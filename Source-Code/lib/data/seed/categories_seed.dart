import '../models/refund_category.dart';

/// Ten India-focused refund awareness learning categories.
const List<RefundCategory> kCategoriesSeed = <RefundCategory>[
  RefundCategory(
    id: 'cat-refund-basics',
    title: 'Refund Basics',
    description:
        'Core differences between refunds, returns, exchanges, and store credit.',
    iconName: 'school',
  ),
  RefundCategory(
    id: 'cat-online-shopping',
    title: 'Online Shopping Refunds',
    description:
        'E-commerce marketplace timelines, COD refunds, and seller cancellations.',
    iconName: 'shopping_cart',
  ),
  RefundCategory(
    id: 'cat-product-returns',
    title: 'Product Returns',
    description:
        'Damaged, defective, or wrong-item returns, unboxing proof, and pickup rules.',
    iconName: 'assignment_return',
  ),
  RefundCategory(
    id: 'cat-upi',
    title: 'UPI Refund Awareness',
    description:
        'Pending UPI debits, failed merchant payments, and NPCI auto-reversal timelines.',
    iconName: 'qr_code_2',
  ),
  RefundCategory(
    id: 'cat-digital-payments',
    title: 'Digital Payment Refunds',
    description:
        'Wallets, net banking, and payment gateway settlement timelines in India.',
    iconName: 'account_balance_wallet',
  ),
  RefundCategory(
    id: 'cat-bank-disputes',
    title: 'Bank Transaction Disputes',
    description:
        'Duplicate card charges, failed ATM/POS debits, and RBI turnaround norms.',
    iconName: 'account_balance',
  ),
  RefundCategory(
    id: 'cat-subscriptions',
    title: 'Subscription Cancellations',
    description:
        'OTT/app auto-renewals, UPI AutoPay mandates, and free-trial cancellations.',
    iconName: 'autorenew',
  ),
  RefundCategory(
    id: 'cat-travel',
    title: 'Travel and Booking Refunds',
    description:
        'Flight, train (IRCTC), bus, and hotel cancellation rules and convenience fees.',
    iconName: 'flight_takeoff',
  ),
  RefundCategory(
    id: 'cat-consumer-rights',
    title: 'Consumer Rights Awareness',
    description:
        'Plain-language overview of Consumer Protection Act 2019 & unfair practices.',
    iconName: 'verified_user',
  ),
  RefundCategory(
    id: 'cat-escalation',
    title: 'Complaint and Escalation Guidance',
    description:
        'National Consumer Helpline (1915), RBI Ombudsman, and written escalation steps.',
    iconName: 'gavel',
  ),
];
