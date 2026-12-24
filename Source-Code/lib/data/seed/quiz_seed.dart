import '../models/quiz_question.dart';

/// Verified offline-first multiple-choice questions across Refundia's topics.
const List<QuizQuestion> kQuizSeed = <QuizQuestion>[
  QuizQuestion(
    id: 'q-basics-1',
    topicId: 'topic-refund-vs-return',
    prompt: 'What does a refund typically mean?',
    options: <String>[
      'Returning money to your original payment method',
      'Exchanging an item for a different color only',
      'Paying an extra fee to keep the item',
      'Deleting your order history from the app',
    ],
    correctIndex: 0,
    explanation:
        'A refund returns money to your original payment source (bank, UPI, or card).',
  ),
  QuizQuestion(
    id: 'q-basics-2',
    topicId: 'topic-refund-vs-return',
    prompt: 'Which item generally carries stronger refund rights?',
    options: <String>[
      'A defective or misdescribed item on delivery',
      'An item you simply changed your mind about after months',
      'An item damaged by user misuse',
      'A custom-made item with no defect',
    ],
    correctIndex: 0,
    explanation:
        'Defective or misdescribed goods carry stronger refund rights than change-of-mind returns.',
  ),
  QuizQuestion(
    id: 'q-online-1',
    topicId: 'topic-online-shopping',
    prompt: 'What is usually required to receive a Cash on Delivery (COD) refund?',
    options: <String>[
      'Adding your bank account or UPI ID in the app',
      'Sharing your ATM PIN with the delivery agent',
      'Paying a second time by card',
      'Sending cash by courier',
    ],
    correctIndex: 0,
    explanation:
        'Marketplaces transfer COD refunds to your bank account or UPI ID once you add payout details.',
  ),
  QuizQuestion(
    id: 'q-online-2',
    topicId: 'topic-online-shopping',
    prompt: 'What should you do if someone asks for your OTP to "receive" a refund?',
    options: <String>[
      'Refuse immediately — receiving a refund never needs an OTP',
      'Share the OTP so the refund arrives faster',
      'Share only the last 4 digits of your card',
      'Enter your UPI PIN on a collect request',
    ],
    correctIndex: 0,
    explanation:
        'Receiving a refund never requires an OTP, UPI PIN, or card CVV.',
  ),
  QuizQuestion(
    id: 'q-returns-1',
    topicId: 'topic-product-returns',
    prompt: 'What is the best first step when a fragile parcel arrives damaged?',
    options: <String>[
      'Take clear photos/video of the box, label, and item before discarding packaging',
      'Throw away the box immediately',
      'Wait 30 days before opening the parcel',
      'Share your delivery OTP before checking an open-box delivery',
    ],
    correctIndex: 0,
    explanation:
        'Photos and unboxing videos preserve clear proof of condition on arrival.',
  ),
  QuizQuestion(
    id: 'q-upi-1',
    topicId: 'topic-upi-refunds',
    prompt: 'Which reference number helps trace a failed or pending UPI transaction?',
    options: <String>[
      'The 12-digit UTR / RRN number in your UPI app',
      'Your UPI PIN',
      'Your Aadhaar number',
      'Your device IMEI number',
    ],
    correctIndex: 0,
    explanation:
        'The 12-digit UTR / RRN uniquely identifies your UPI transaction for bank tracing.',
  ),
  QuizQuestion(
    id: 'q-upi-2',
    topicId: 'topic-upi-refunds',
    prompt: 'How are failed UPI debits typically handled?',
    options: <String>[
      'Auto-reversed by your bank within T+1 to T+5 working days',
      'Converted into store gift cards automatically',
      'Held permanently unless you visit a branch the same hour',
      'Reversed only if you accept a Collect Request',
    ],
    correctIndex: 0,
    explanation:
        'Failed UPI debits are generally auto-reversed within T+1 to T+5 working days.',
  ),
  QuizQuestion(
    id: 'q-digital-1',
    topicId: 'topic-digital-payments',
    prompt: 'Which reference should you ask a merchant for if a refund is marked processed but not credited?',
    options: <String>[
      'Refund Reference Number (RRN) or ARN',
      'Your net banking password',
      'Your card CVV',
      'Your SIM card PUK code',
    ],
    correctIndex: 0,
    explanation:
        'An RRN or ARN lets your bank trace the exact settlement.',
  ),
  QuizQuestion(
    id: 'q-bank-1',
    topicId: 'topic-bank-disputes',
    prompt: 'What is the difference between a pending hold and a posted duplicate charge?',
    options: <String>[
      'Pending holds often drop off automatically; posted duplicate charges require a dispute',
      'Pending holds are permanent; posted charges disappear on their own',
      'Both require closing your bank account',
      'Neither can be checked on a bank statement',
    ],
    correctIndex: 0,
    explanation:
        'Temporary pending authorizations usually expire, whereas settled duplicate charges need a dispute.',
  ),
  QuizQuestion(
    id: 'q-sub-1',
    topicId: 'topic-subscriptions',
    prompt: 'How do you stop a recurring UPI AutoPay subscription?',
    options: <String>[
      'Cancel/revoke the mandate in your UPI app and save confirmation',
      'Simply uninstall the app from your phone',
      'Turn off mobile data for one day',
      'Change your phone wallpaper',
    ],
    correctIndex: 0,
    explanation:
        'Uninstalling an app does not cancel an active mandate; revoke it in your UPI app or store.',
  ),
  QuizQuestion(
    id: 'q-travel-1',
    topicId: 'topic-travel',
    prompt: 'What happens to an IRCTC waitlisted e-ticket that is not confirmed?',
    options: <String>[
      'It is cancelled automatically and refunded to the booking account',
      'You must visit the station counter in person',
      'The fare is forfeited completely',
      'It converts to a bus ticket',
    ],
    correctIndex: 0,
    explanation:
        'Fully waitlisted IRCTC e-tickets are auto-cancelled and refunded to the original account.',
  ),
  QuizQuestion(
    id: 'q-rights-1',
    topicId: 'topic-consumer-rights',
    prompt: 'Which primary document should you always keep as proof of purchase?',
    options: <String>[
      'Invoice or digital order receipt',
      'A verbal promise with no record',
      'A deleted browser history',
      'Only the outer cardboard box',
    ],
    correctIndex: 0,
    explanation:
        'Invoices and digital receipts establish date, amount, seller, and item details.',
  ),
  QuizQuestion(
    id: 'q-esc-1',
    topicId: 'topic-escalation',
    prompt: 'Which official helpline in India assists with unresolved consumer grievances?',
    options: <String>[
      'National Consumer Helpline (1915)',
      'Emergency Fire Service (101)',
      'Weather Forecast Line',
      'Paid third-party social media pages',
    ],
    correctIndex: 0,
    explanation:
        'National Consumer Helpline (1915 / consumerhelpline.gov.in) is the official consumer grievance channel.',
  ),
  QuizQuestion(
    id: 'q-esc-2',
    topicId: 'topic-escalation',
    prompt: 'When can you escalate an unresolved bank or UPI complaint to the RBI Integrated Ombudsman?',
    options: <String>[
      'After 30 days if the bank/provider has not resolved your formal complaint',
      'Before contacting your bank at all',
      'Only after 5 years',
      'Only for cash-on-delivery clothing orders',
    ],
    correctIndex: 0,
    explanation:
        'You can escalate to the RBI Integrated Ombudsman if your bank/provider does not resolve a formal complaint within 30 days.',
  ),
];
