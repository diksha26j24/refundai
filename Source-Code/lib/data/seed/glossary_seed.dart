import '../models/glossary_term.dart';

/// Bundled offline-first India-focused refund terminology glossary.
const List<GlossaryTerm> kGlossarySeed = <GlossaryTerm>[
  GlossaryTerm(
    id: 'term-utr',
    term: 'UTR / RRN (Unique Transaction Reference)',
    definition:
        'A 12-digit reference number assigned to UPI or bank transfers to '
        'trace whether money was settled or reversed.',
    example: 'Share your UTR with your bank if a failed UPI debit is not auto-reversed.',
  ),
  GlossaryTerm(
    id: 'term-chargeback',
    term: 'Chargeback',
    definition:
        'A formal payment dispute raised through your card issuer when a '
        'merchant fails to deliver goods or reverse a duplicate/invalid charge.',
    example: 'Attach return delivery proof when requesting a chargeback.',
  ),
  GlossaryTerm(
    id: 'term-arn',
    term: 'ARN (Acquirer Reference Number)',
    definition:
        'A unique tracking number generated when a merchant processes a card '
        'refund, used by your bank to locate the credit.',
    example: 'Ask the merchant for the ARN if a card refund is delayed past 7 days.',
  ),
  GlossaryTerm(
    id: 'term-autopay',
    term: 'UPI AutoPay Mandate',
    definition:
        'A recurring payment authorization set up in a UPI app for '
        'subscriptions or bills, which can be paused or revoked anytime.',
    example: 'Revoke the UPI AutoPay mandate before a free trial renews.',
  ),
  GlossaryTerm(
    id: 'term-restocking',
    term: 'Restocking Fee',
    definition:
        'A percentage deducted by some sellers for discretionary returns; '
        'typically does not apply when an item arrived damaged or defective.',
    example: 'Check the product page return terms before ordering high-value items.',
  ),
];
