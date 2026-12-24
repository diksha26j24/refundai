import '../models/refund_topic.dart';
import '../models/topic_example.dart';

/// Bundled offline-first refund awareness topics.
const List<RefundTopic> kTopicsSeed = <RefundTopic>[
  RefundTopic(
    id: 'topic-refund-vs-return',
    title: 'Refund vs. Return vs. Exchange',
    category: 'Basics',
    summary:
        'Understand the difference between getting your money back, returning '
        'an item under store policy, and swapping for a replacement.',
    readMinutes: 3,
    iconName: 'swap_horiz',
    keyPoints: <String>[
      'A refund returns money to your original payment method.',
      'A return is sending an item back, which may yield cash, store credit, or a swap.',
      'Defective or misdescribed items often carry stronger refund rights than change-of-mind returns.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Wrong size vs. faulty zipper',
        scenario: 'A jacket arrives with a broken zipper on delivery.',
        recommendedAction:
            'Report the defect promptly with photos and request a full refund or free replacement.',
        avoidAction:
            'Accepting a "final sale" store-credit-only reply without citing the defect.',
      ),
    ],
    redFlags: <String>[
      'Policies that claim "no refunds ever" even for damaged or non-working goods.',
    ],
  ),
  RefundTopic(
    id: 'topic-evidence',
    title: 'Evidence to Gather First',
    category: 'Preparation',
    summary:
        'Save receipts, order confirmations, photos, and chat logs before '
        'opening a refund request.',
    readMinutes: 3,
    iconName: 'folder_copy',
    keyPoints: <String>[
      'Keep the order number, payment receipt, and item listing screenshot.',
      'Take clear photos or short unboxing videos showing damage or wrong items.',
      'Save every support message with dates and ticket numbers.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Crushed parcel on arrival',
        scenario: 'A fragile item arrives broken inside a dented shipping box.',
        recommendedAction:
            'Photograph the outer shipping label, box damage, and broken item before discarding packaging.',
        avoidAction:
            'Throwing away the box and label before contacting the seller.',
      ),
    ],
    redFlags: <String>[
      'Relying only on phone calls with no written confirmation or ticket ID.',
    ],
  ),
  RefundTopic(
    id: 'topic-damaged-items',
    title: 'Damaged, Defective, or Wrong Items',
    category: 'Orders',
    summary:
        'Know your practical steps when an order arrives broken, faulty, or '
        'different from what you purchased.',
    readMinutes: 4,
    iconName: 'report_problem',
    keyPoints: <String>[
      'Inspect deliveries promptly and report issues within the platform window.',
      'State clearly whether you want a refund to your original payment method.',
      'Ask for a prepaid return label when the seller made the error.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Wrong model shipped',
        scenario: 'You ordered a 256 GB drive and received a 64 GB version.',
        recommendedAction:
            'Send a photo of the item label alongside your order confirmation and request a prepaid return.',
        avoidAction:
            'Paying return shipping out of pocket before confirming seller responsibility.',
      ),
    ],
    redFlags: <String>[
      'Sellers asking you to close a dispute before they issue the refund.',
    ],
  ),
  RefundTopic(
    id: 'topic-late-delivery',
    title: 'Late Delivery & Non-Delivery',
    category: 'Orders',
    summary:
        'What to do when tracking stalls, a package never arrives, or a '
        'promised delivery date passes.',
    readMinutes: 3,
    iconName: 'local_shipping',
    keyPoints: <String>[
      'Check carrier tracking and confirm the delivery address on the order.',
      'Request a written status update or refund if the item is lost in transit.',
      'Note the dispute deadline on your card or payment app.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Tracking stuck for two weeks',
        scenario: 'A parcel shows "label created" with no carrier movement.',
        recommendedAction:
            'Contact the seller in writing with a clear deadline for shipment or refund.',
        avoidAction:
            'Waiting silently until the payment dispute window expires.',
      ),
    ],
    redFlags: <String>[
      'Repeated promises of "it will ship tomorrow" with no valid tracking number.',
    ],
  ),
  RefundTopic(
    id: 'topic-subscriptions',
    title: 'Digital Purchases & Subscriptions',
    category: 'Digital',
    summary:
        'Navigate free-trial renewals, app store billing, and recurring '
        'charges in plain language.',
    readMinutes: 4,
    iconName: 'autorenew',
    keyPoints: <String>[
      'Cancel trials at least 24 hours before renewal and save the confirmation.',
      'Check whether billing was handled by the app store or directly by the merchant.',
      'Request a prompt refund if charged immediately after a documented cancellation.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Charged after canceling trial',
        scenario: 'An annual subscription billed you despite a cancellation email.',
        recommendedAction:
            'Attach your cancellation confirmation screenshot when requesting a refund.',
        avoidAction:
            'Simply deleting the app from your phone without canceling the subscription.',
      ),
    ],
    redFlags: <String>[
      'Hidden auto-renewal checkboxes or missing cancellation confirmation emails.',
    ],
  ),
  RefundTopic(
    id: 'topic-duplicate-charges',
    title: 'Duplicate Charges & Billing Errors',
    category: 'Payments',
    summary:
        'Distinguish temporary pending holds from actual duplicate charges '
        'and resolve billing mistakes.',
    readMinutes: 3,
    iconName: 'receipt_long',
    keyPoints: <String>[
      'Pending authorizations often drop off automatically within a few business days.',
      'Posted duplicate charges with matching amounts should be reported with statement proof.',
      'Contact the merchant first; escalate to your bank if unresolved.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Two identical posted charges',
        scenario: 'Checkout timed out and billed your card twice as posted transactions.',
        recommendedAction:
            'Share both transaction timestamps with the merchant and request reversal of the extra charge.',
        avoidAction:
            'Ignoring statements until several months later.',
      ),
    ],
    redFlags: <String>[
      'Merchants blaming your bank for two settled/posted charges.',
    ],
  ),
  RefundTopic(
    id: 'topic-policy-traps',
    title: 'Store Credit & Restocking Fees',
    category: 'Policies',
    summary:
        'Spot common return policy catches like restocking fees, short '
        'windows, and store-credit-only offers.',
    readMinutes: 3,
    iconName: 'policy',
    keyPoints: <String>[
      'Read return windows and restocking fee terms before high-value purchases.',
      'Restocking fees typically apply to discretionary returns, not defective items.',
      'Know when you can decline store credit and request original-method reimbursement.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Restocking fee on a faulty item',
        scenario: 'A store tries to deduct 15% from a refund for a dead-on-arrival gadget.',
        recommendedAction:
            'Politely point out that the item was defective on arrival, not a preference return.',
        avoidAction:
            'Assuming every deduction is mandatory without checking the policy.',
      ),
    ],
    redFlags: <String>[
      'Undisclosed fees added only after you ship the return.',
    ],
  ),
  RefundTopic(
    id: 'topic-escalation',
    title: 'Escalation Paths & Chargebacks',
    category: 'Escalation',
    summary:
        'Know when and how to escalate from merchant support to your payment '
        'provider or card issuer.',
    readMinutes: 4,
    iconName: 'gavel',
    keyPoints: <String>[
      'Always try resolving with the merchant in writing first.',
      'Use your payment provider or card chargeback process if the merchant is unresponsive.',
      'Submit a concise timeline with your order, evidence, and support attempts.',
    ],
    examples: <TopicExample>[
      TopicExample(
        title: 'Unresponsive seller after return',
        scenario: 'Tracking shows your return was delivered 14 days ago with no refund.',
        recommendedAction:
            'Open a payment dispute with return tracking and your unanswered support messages.',
        avoidAction:
            'Sending angry messages without attaching delivery proof.',
      ),
    ],
    redFlags: <String>[
      'Being told to wait indefinitely past your card issuer dispute deadline.',
    ],
  ),
];
