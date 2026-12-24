import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../data/models/checklist_item.dart';
import '../../data/models/glossary_term.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/search_input_field.dart';
import '../../widgets/section_header.dart';

/// Searchable offline-first Quick Reference Centre with expandable sections,
/// bookmarking, and verified Indian consumer resources.
class ReferenceHubScreen extends StatefulWidget {
  const ReferenceHubScreen({super.key});

  @override
  State<ReferenceHubScreen> createState() => _ReferenceHubScreenState();
}

class _ReferenceHubScreenState extends State<ReferenceHubScreen> {
  String _query = '';

  static const List<_OfficialResource> _officialResources = <_OfficialResource>[
    _OfficialResource(
      name: 'National Consumer Helpline (NCH)',
      detail: 'Toll-free 1915 • consumerhelpline.gov.in — Consumer grievances',
    ),
    _OfficialResource(
      name: 'RBI Integrated Ombudsman (CMS)',
      detail: 'cms.rbi.org.in — Unresolved bank, UPI & wallet disputes (>30 days)',
    ),
    _OfficialResource(
      name: 'NPCI UPI Dispute Redressal',
      detail: 'npci.org.in — Official UPI transaction & reversal guidelines',
    ),
    _OfficialResource(
      name: 'E-Daakhil Consumer Portal',
      detail: 'edaakhil.nic.in — Online consumer commission filing portal',
    ),
  ];

  bool _matches(String text) {
    if (_query.trim().isEmpty) return true;
    return text.toLowerCase().contains(_query.trim().toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final List<GlossaryTerm> terms = controller.repository
        .getGlossaryTerms()
        .where((GlossaryTerm t) =>
            _matches('${t.term} ${t.definition} ${t.example}'))
        .toList();
    final List<ChecklistItem> checklist = controller.repository
        .getChecklistItems()
        .where((ChecklistItem c) => _matches('${c.title} ${c.detail}'))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reference Centre'),
        actions: [
          IconButton(
            tooltip: 'Bookmarks',
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.bookmarks),
            icon: const Icon(Icons.bookmark_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [
                SearchInputField(
                  hintText: 'Search terminology, checklist, or resources...',
                  onChanged: (String v) => setState(() => _query = v),
                ),
                const SizedBox(height: 14),
                const SectionHeader(title: 'Interactive Tools'),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: RefundiaCard(
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.guidanceWorkflow),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.alt_route, color: scheme.primary),
                            const SizedBox(height: 8),
                            Text(
                              'Guidance Workflow',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: RefundiaCard(
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.checklist),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.checklist, color: scheme.primary),
                            const SizedBox(height: 8),
                            Text(
                              'Checklist',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: RefundiaCard(
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.templates),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.description_outlined,
                                color: scheme.primary),
                            const SizedBox(height: 8),
                            Text(
                              'Templates',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: RefundiaCard(
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.glossary),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.menu_book_outlined,
                                color: scheme.primary),
                            const SizedBox(height: 8),
                            Text(
                              'Glossary',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                RefundiaCard(
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.faqs),
                  child: Row(
                    children: [
                      Icon(Icons.help_outline, color: scheme.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Frequently Asked Questions (FAQs)',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: 'Offline Quick Reference'),
                const SizedBox(height: 10),
                if (terms.isNotEmpty)
                  _ExpandableSection(
                    title: 'Important Refund Terminology',
                    icon: Icons.abc,
                    children: terms
                        .map(
                          (GlossaryTerm t) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(t.term),
                            subtitle: Text(t.definition),
                          ),
                        )
                        .toList(),
                  ),
                if (checklist.isNotEmpty)
                  _ExpandableSection(
                    title: 'Evidence Preservation Checklist',
                    icon: Icons.fact_check_outlined,
                    children: checklist
                        .map(
                          (ChecklistItem c) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.check_circle_outline,
                                size: 18),
                            title: Text(c.title),
                            subtitle: Text(c.detail),
                          ),
                        )
                        .toList(),
                  ),
                if (_matches('payment guidance upi card cod rrn arn'))
                  const _ExpandableSection(
                    title: 'Payment Guidance',
                    icon: Icons.payments_outlined,
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('UPI & Net Banking'),
                        subtitle: Text(
                          'Note the 12-digit UTR/RRN. Failed UPI debits usually '
                          'auto-reverse within T+1 to T+5 working days.',
                        ),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('Debit / Credit Cards'),
                        subtitle: Text(
                          'Request the ARN if a processed refund is delayed, or '
                          'file a chargeback with written proof.',
                        ),
                      ),
                    ],
                  ),
                if (_matches('complaint escalation grievance officer 1915 rbi'))
                  const _ExpandableSection(
                    title: 'Complaint Information',
                    icon: Icons.support_agent_outlined,
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('Step 1: Merchant & Grievance Officer'),
                        subtitle: Text(
                          'Always log a written ticket first and save the ticket ID.',
                        ),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('Step 2: NCH (1915) / RBI Ombudsman'),
                        subtitle: Text(
                          'Escalate unresolved consumer issues to NCH (1915) or '
                          'bank/UPI issues (>30 days) to RBI CMS.',
                        ),
                      ),
                    ],
                  ),
                if (_matches('official consumer resources nch rbi npci edaakhil'))
                  _ExpandableSection(
                    title: 'Official Consumer Resources (India)',
                    icon: Icons.public,
                    children: _officialResources
                        .map(
                          (_OfficialResource r) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(r.name),
                            subtitle: Text(r.detail),
                          ),
                        )
                        .toList(),
                  ),
                if (_matches('important reminders otp pin cvv scam'))
                  const _ExpandableSection(
                    title: 'Important Reminders',
                    icon: Icons.warning_amber_rounded,
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('Never share OTPs, UPI PINs, or CVV'),
                        subtitle: Text(
                          'Receiving a refund never requires entering a PIN, '
                          'sharing an OTP, or accepting a UPI Collect Request.',
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExpandableSection extends StatelessWidget {
  const _ExpandableSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RefundiaCard(
        padding: EdgeInsets.zero,
        child: ExpansionTile(
          leading: Icon(icon),
          title: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          children: children,
        ),
      ),
    );
  }
}

class _OfficialResource {
  const _OfficialResource({required this.name, required this.detail});
  final String name;
  final String detail;
}
