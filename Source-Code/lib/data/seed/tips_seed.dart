import '../models/refund_tip.dart';

/// Starter tip displayed on the M1 Home dashboard (full set added in Milestone M2).
const List<RefundTip> kTipsSeed = <RefundTip>[
  RefundTip(
    id: 'tip-keep-records',
    title: 'Save your receipt and order screenshot early',
    body:
        'Keep invoices, delivery photos, and chat screenshots in one folder. '
        'Clear timestamps make refund requests and escalations much smoother.',
    category: 'Evidence',
  ),
];
