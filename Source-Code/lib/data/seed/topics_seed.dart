import '../models/refund_topic.dart';
import '../models/topic_example.dart';

/// Bundled offline-first India-focused refund awareness topics.
const List<RefundTopic> kTopicsSeed = <RefundTopic>[
  RefundTopic(
    id: 'topic-refund-vs-return',
    title: 'Refund vs. Return vs. Exchange',
    category: 'Refund Basics',
    summary:
        'Understand the difference between getting money back to your bank/card, '
        'returning an item, and accepting store credit.',
    readMinutes: 3,
    iconName: 'school',
    keyPoints: <String>[
      'A refund returns money to your original payment source.',
      'A return sends an item back; it may result in a refund, replacement, or store credit.',
      'Defective or misdescribed items carry stronger refund rights than preference returns.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Defective appliance on delivery',
        scenario: 'A mixer grinder fails to power on right out of the box.',
        recommendedAction:
            'Report the defect within the return window with photos/video and request a full refund or replacement.',
        avoidAction:
            'Accepting a "no return" tag when the product arrived dead on arrival.',
      ),
    ],
    redFlags: <String>[
      'Blanket "no refunds ever" claims even for damaged or wrong items.',
    ],
  ),
  RefundTopic(
    id: 'topic-online-shopping',
    title: 'E-Commerce & COD Refund Timelines',
    category: 'Online Shopping Refunds',
    summary:
        'How marketplace refunds work for prepaid orders, Cash on Delivery (COD), '
        'and seller-cancelled orders in India.',
    readMinutes: 4,
    iconName: 'shopping_cart',
    keyPoints: <String>[
      'Prepaid card/UPI refunds typically credit back to the original source within 3–7 working days after pickup.',
      'COD refunds usually require adding your bank account or UPI ID in the app.',
      'Keep order IDs and cancellation emails until the amount reflects in your statement.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Seller cancels prepaid order',
        scenario: 'An online seller cancels your order due to stock-out after payment.',
        recommendedAction:
            'Track the auto-refund reference number in your order details and verify your bank statement.',
        avoidAction:
            'Sharing OTPs or clicking unknown third-party links for a "refund".',
      ),
    ],
    redFlags: <String>[
      'Anyone asking for your UPI PIN or OTP to "receive" a refund.',
    ],
  ),
  RefundTopic(
    id: 'topic-product-returns',
    title: 'Damaged, Defective, or Wrong Items',
    category: 'Product Returns',
    summary:
        'Practical steps for open-box delivery checks, unboxing proof, and '
        'returning wrong or damaged products.',
    readMinutes: 4,
    iconName: 'assignment_return',
    keyPoints: <String>[
      'Record a quick unboxing video for high-value electronics or fragile items.',
      'Keep original packaging, tags, and invoice until pickup is completed.',
      'Collect a pickup receipt or SMS confirmation when handing over the return.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Wrong model delivered',
        scenario: 'You ordered a 256 GB phone and received a 128 GB variant.',
        recommendedAction:
            'Photograph the box IMEI/label with the invoice and raise a wrong-item return immediately.',
        avoidAction:
            'Breaking seals or discarding the outer shipping label before raising the ticket.',
      ),
    ],
    redFlags: <String>[
      'Delivery agents asking you to share the OTP before inspecting an open-box delivery.',
    ],
  ),
  RefundTopic(
    id: 'topic-upi-refunds',
    title: 'UPI Failed & Pending Transactions',
    category: 'UPI Refund Awareness',
    summary:
        'What happens when money is debited via UPI but the merchant shows '
        'payment failed, and when auto-reversal applies.',
    readMinutes: 3,
    iconName: 'qr_code_2',
    keyPoints: <String>[
      'Failed UPI debits are usually auto-reversed by your bank within T+1 to T+5 working days.',
      'Note the 12-digit UTR / RRN number from your UPI app transaction history.',
      'Raise a dispute inside your UPI app first before calling customer care.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'QR scan debited but merchant unpaid',
        scenario: 'Amount left your bank account, but the shopkeeper never received confirmation.',
        recommendedAction:
            'Save the UTR number, wait for the auto-reversal window, and raise an in-app UPI dispute if not credited.',
        avoidAction:
            'Paying again immediately without noting the first UTR reference.',
      ),
    ],
    redFlags: <String>[
      'Scammers sending a "Collect Request" claiming you must enter your UPI PIN to get a refund.',
    ],
  ),
  RefundTopic(
    id: 'topic-digital-payments',
    title: 'Wallets, Net Banking & Gateway Refunds',
    category: 'Digital Payment Refunds',
    summary:
        'How refunds move from merchants through payment gateways back to '
        'digital wallets and net banking accounts.',
    readMinutes: 3,
    iconName: 'account_balance_wallet',
    keyPoints: <String>[
      'Wallet refunds are often faster (1–3 days) than net banking or card refunds (5–7 working days).',
      'Ask the merchant for the Refund Reference Number (RRN) or ARN to trace delayed credits.',
      'Check if the refund was credited to an app wallet instead of your bank account.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Merchant says refund initiated',
        scenario: 'It has been 7 working days since the merchant marked your refund as processed.',
        recommendedAction:
            'Request the ARN/RRN from the merchant and share it with your bank.',
        avoidAction:
            'Waiting indefinitely without a traceable reference ID.',
      ),
    ],
    redFlags: <String>[
      'Merchants refusing to share any refund reference or transaction ID.',
    ],
  ),
  RefundTopic(
    id: 'topic-bank-disputes',
    title: 'Duplicate Charges & Card Disputes',
    category: 'Bank Transaction Disputes',
    summary:
        'Distinguish pending holds from settled duplicate charges and know '
        'how to file a card or bank transaction dispute.',
    readMinutes: 4,
    iconName: 'account_balance',
    keyPoints: <String>[
      'Pending authorizations often drop off automatically; settled duplicate charges require a dispute.',
      'Report unauthorized or duplicate card debits to your bank promptly.',
      'Keep screenshots of both statement entries and your merchant correspondence.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Double debit at POS or checkout',
        scenario: 'A payment gateway timed out and charged your debit card twice.',
        recommendedAction:
            'Contact the merchant with both timestamps; if unresolved, file a chargeback with your bank.',
        avoidAction:
            'Ignoring bank SMS alerts or waiting past your card issuer dispute window.',
      ),
    ],
    redFlags: <String>[
      'Merchants claiming they cannot verify two settled charges with matching amounts.',
    ],
  ),
  RefundTopic(
    id: 'topic-subscriptions',
    title: 'OTT, App & UPI AutoPay Cancellations',
    category: 'Subscription Cancellations',
    summary:
        'Manage recurring mandates, UPI AutoPay, and free-trial renewals '
        'before unexpected charges occur.',
    readMinutes: 3,
    iconName: 'autorenew',
    keyPoints: <String>[
      'Cancel free trials at least 24 hours before renewal and save the confirmation.',
      'Revoke unused UPI AutoPay mandates directly from your UPI app.',
      'Check whether billing is handled by Google Play / Apple or directly by the merchant.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Charged after canceling trial',
        scenario: 'An annual OTT plan billed you despite canceling before the trial ended.',
        recommendedAction:
            'Attach your cancellation email/screenshot and request a refund from the billing platform.',
        avoidAction:
            'Only uninstalling the app without canceling the active mandate.',
      ),
    ],
    redFlags: <String>[
      'Pre-checked auto-renewal boxes with no clear cancellation link.',
    ],
  ),
  RefundTopic(
    id: 'topic-travel',
    title: 'Flight, Train (IRCTC) & Hotel Refunds',
    category: 'Travel and Booking Refunds',
    summary:
        'Understand cancellation slabs, airline-initiated cancellations, '
        'and non-refundable convenience fees.',
    readMinutes: 4,
    iconName: 'flight_takeoff',
    keyPoints: <String>[
      'If an airline or operator cancels your trip, you are generally entitled to a full refund or free reschedule.',
      'IRCTC waitlisted e-tickets cancelled automatically refund to the booking account.',
      'Check whether a travel portal charges its own service fee on top of airline/hotel fees.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Airline reschedules flight by 6 hours',
        scenario: 'Your domestic flight is pushed back significantly, disrupting your plan.',
        recommendedAction:
            'Review the airline passenger charter options for a full refund or alternate flight.',
        avoidAction:
            'Cancelling as a voluntary passenger cancellation before checking involuntary refund eligibility.',
      ),
    ],
    redFlags: <String>[
      'Travel agents offering only short-validity vouchers when a cash refund is due.',
    ],
  ),
  RefundTopic(
    id: 'topic-consumer-rights',
    title: 'Consumer Protection Act 2019 Basics',
    category: 'Consumer Rights Awareness',
    summary:
        'Plain-language awareness of consumer rights against defective goods, '
        'deficient services, and unfair trade practices in India.',
    readMinutes: 4,
    iconName: 'verified_user',
    keyPoints: <String>[
      'Consumers have the right to be informed about quality, quantity, price, and return terms.',
      'Selling defective goods or refusing promised refunds can constitute deficiency in service.',
      'Always keep invoices/bills as primary proof of purchase.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Hidden fees at checkout',
        scenario: 'A service adds undisclosed mandatory charges only after payment.',
        recommendedAction:
            'Capture screenshots of the pricing breakdown and raise a formal written complaint.',
        avoidAction:
            'Discarding digital receipts or order summaries.',
      ),
    ],
    redFlags: <String>[
      'Fine print that contradicts advertised refund guarantees.',
    ],
  ),
  RefundTopic(
    id: 'topic-escalation',
    title: 'NCH (1915) & RBI Ombudsman Escalation',
    category: 'Complaint and Escalation Guidance',
    summary:
        'Step-by-step escalation when merchant support fails: grievance '
        'officer, National Consumer Helpline, and RBI Ombudsman.',
    readMinutes: 4,
    iconName: 'gavel',
    keyPoints: <String>[
      'Start with the merchant customer support and then their designated Grievance Officer.',
      'For unresolved consumer disputes, register a grievance on the National Consumer Helpline (1915 / consumerhelpline.gov.in).',
      'For unresolved bank/UPI/wallet disputes after 30 days, escalate to the RBI Integrated Ombudsman.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Bank ignores failed UPI complaint',
        scenario: 'Your bank has not resolved a failed UPI debit after 30 days.',
        recommendedAction:
            'File a complaint on the RBI CMS portal with your bank ticket number and UTR.',
        avoidAction:
            'Escalating without first logging a formal complaint with the bank.',
      ),
    ],
    redFlags: <String>[
      'Fake "consumer helpline" websites charging fees to file complaints.',
    ],
  ),
];
