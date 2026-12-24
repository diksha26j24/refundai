import '../models/checklist_item.dart';

/// Bundled offline-first India-focused evidence preservation & refund checklist.
const List<ChecklistItem> kChecklistSeed = <ChecklistItem>[
  ChecklistItem(
    id: 'chk-1',
    phase: '1. Document Evidence',
    title: 'Save order confirmation & invoice',
    detail: 'Keep the order ID, seller name, date, and itemized receipt.',
    order: 1,
  ),
  ChecklistItem(
    id: 'chk-2',
    phase: '1. Document Evidence',
    title: 'Record photos or unboxing video',
    detail: 'Capture outer shipping label, packaging, and item condition.',
    order: 2,
  ),
  ChecklistItem(
    id: 'chk-3',
    phase: '1. Document Evidence',
    title: 'Note payment reference (UTR / RRN / ARN)',
    detail: 'Save the 12-digit UPI UTR or card ARN from your banking app.',
    order: 3,
  ),
  ChecklistItem(
    id: 'chk-4',
    phase: '2. Contact & Follow Up',
    title: 'Submit written request via official app/email',
    detail: 'State order ID, issue summary, and requested refund clearly.',
    order: 4,
  ),
  ChecklistItem(
    id: 'chk-5',
    phase: '2. Contact & Follow Up',
    title: 'Save ticket ID & support transcripts',
    detail: 'Screenshot chat logs and keep email replies with timestamps.',
    order: 5,
  ),
  ChecklistItem(
    id: 'chk-6',
    phase: '3. Escalate if Unresolved',
    title: 'Contact Merchant Grievance Officer / NCH (1915)',
    detail: 'Escalate with your timeline if merchant support does not resolve.',
    order: 6,
  ),
  ChecklistItem(
    id: 'chk-7',
    phase: '3. Escalate if Unresolved',
    title: 'Raise bank dispute or RBI Ombudsman complaint',
    detail: 'For unresolved bank/UPI/card issues after 30 days, use RBI CMS.',
    order: 7,
  ),
];
