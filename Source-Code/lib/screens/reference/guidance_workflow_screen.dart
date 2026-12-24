import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../data/services/refund_guidance_engine.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/section_header.dart';

/// Interactive educational refund guidance workflow powered by [RefundGuidanceEngine].
class GuidanceWorkflowScreen extends StatefulWidget {
  const GuidanceWorkflowScreen({super.key});

  @override
  State<GuidanceWorkflowScreen> createState() => _GuidanceWorkflowScreenState();
}

class _GuidanceWorkflowScreenState extends State<GuidanceWorkflowScreen> {
  PurchaseType _purchaseType = PurchaseType.onlineShopping;
  PaymentMethod _paymentMethod = PaymentMethod.upi;
  ProblemType _problemType = ProblemType.damagedOrWrong;
  RefundStatus _refundStatus = RefundStatus.notRequested;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final RefundGuidanceResult result = RefundGuidanceEngine.evaluate(
      purchaseType: _purchaseType,
      paymentMethod: _paymentMethod,
      problemType: _problemType,
      refundStatus: _refundStatus,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Refund Guidance')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                RefundiaCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(title: 'Describe Your Situation'),
                      const SizedBox(height: 12),
                      _DropdownField<PurchaseType>(
                        label: 'Purchase Type',
                        value: _purchaseType,
                        items: PurchaseType.values,
                        labelBuilder: (PurchaseType v) => v.label,
                        onChanged: (PurchaseType? v) {
                          if (v != null) setState(() => _purchaseType = v);
                        },
                      ),
                      const SizedBox(height: 12),
                      _DropdownField<PaymentMethod>(
                        label: 'Payment Method',
                        value: _paymentMethod,
                        items: PaymentMethod.values,
                        labelBuilder: (PaymentMethod v) => v.label,
                        onChanged: (PaymentMethod? v) {
                          if (v != null) setState(() => _paymentMethod = v);
                        },
                      ),
                      const SizedBox(height: 12),
                      _DropdownField<ProblemType>(
                        label: 'Problem Type',
                        value: _problemType,
                        items: ProblemType.values,
                        labelBuilder: (ProblemType v) => v.label,
                        onChanged: (ProblemType? v) {
                          if (v != null) setState(() => _problemType = v);
                        },
                      ),
                      const SizedBox(height: 12),
                      _DropdownField<RefundStatus>(
                        label: 'Current Refund Status',
                        value: _refundStatus,
                        items: RefundStatus.values,
                        labelBuilder: (RefundStatus v) => v.label,
                        onChanged: (RefundStatus? v) {
                          if (v != null) setState(() => _refundStatus = v);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                _BulletCard(
                  title: 'Suggested Actions',
                  icon: Icons.check_circle_outline,
                  items: result.suggestedActions,
                ),
                const SizedBox(height: 12),
                _BulletCard(
                  title: 'Documents to Preserve',
                  icon: Icons.folder_copy_outlined,
                  items: result.documentsToPreserve,
                ),
                const SizedBox(height: 12),
                _BulletCard(
                  title: 'Evidence Checklist',
                  icon: Icons.fact_check_outlined,
                  items: result.evidenceChecklist,
                ),
                const SizedBox(height: 12),
                _BulletCard(
                  title: 'Relevant Complaint Channels',
                  icon: Icons.support_agent_outlined,
                  items: result.complaintChannels,
                ),
                const SizedBox(height: 12),
                RefundiaCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(title: 'Escalation Information'),
                      const SizedBox(height: 6),
                      Text(result.escalationInfo),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: scheme.errorContainer.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.security_outlined,
                        color: scheme.onErrorContainer,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          RefundGuidanceResult.securityReminder,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: scheme.onErrorContainer),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  RefundGuidanceResult.outcomeDisclaimer,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DropdownField<T> extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.value,
    required this.items,
    required this.labelBuilder,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<T> items;
  final String Function(T) labelBuilder;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: items
          .map(
            (T item) => DropdownMenuItem<T>(
              value: item,
              child: Text(labelBuilder(item)),
            ),
          )
          .toList(growable: false),
      onChanged: onChanged,
    );
  }
}

class _BulletCard extends StatelessWidget {
  const _BulletCard({
    required this.title,
    required this.icon,
    required this.items,
  });

  final String title;
  final IconData icon;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return RefundiaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: scheme.primary),
              const SizedBox(width: 8),
              SectionHeader(title: title),
            ],
          ),
          const SizedBox(height: 10),
          ...items.map(
            (String item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  '),
                  Expanded(child: Text(item)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
