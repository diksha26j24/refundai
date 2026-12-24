import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/app_dialogs.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/section_header.dart';

/// Settings & Privacy screen with theme, text size, history controls, and disclosures.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const String _privacyPolicyText =
      'Refundia works 100% offline. Your learning progress, bookmarks, quiz '
      'history, and preferences are stored only on your device.\n\n'
      'Refundia never collects personal accounts, OTPs, UPI PINs, passwords, '
      'or card security codes, and sends no data to external servers.';

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings & Privacy')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [
                const SectionHeader(title: 'Appearance'),
                const SizedBox(height: 10),
                RefundiaCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Theme Mode',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 10),
                      SegmentedButton<ThemeMode>(
                        segments: const <ButtonSegment<ThemeMode>>[
                          ButtonSegment<ThemeMode>(
                            value: ThemeMode.light,
                            label: Text('Light'),
                            icon: Icon(Icons.light_mode_outlined),
                          ),
                          ButtonSegment<ThemeMode>(
                            value: ThemeMode.dark,
                            label: Text('Dark'),
                            icon: Icon(Icons.dark_mode_outlined),
                          ),
                          ButtonSegment<ThemeMode>(
                            value: ThemeMode.system,
                            label: Text('System'),
                            icon: Icon(Icons.brightness_auto_outlined),
                          ),
                        ],
                        selected: <ThemeMode>{controller.themeMode},
                        onSelectionChanged: (Set<ThemeMode> selection) {
                          controller.setThemeMode(selection.first);
                        },
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Text Size',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 10),
                      SegmentedButton<double>(
                        segments: const <ButtonSegment<double>>[
                          ButtonSegment<double>(
                            value: 0.9,
                            label: Text('Compact'),
                          ),
                          ButtonSegment<double>(
                            value: 1.0,
                            label: Text('Standard'),
                          ),
                          ButtonSegment<double>(
                            value: 1.15,
                            label: Text('Large'),
                          ),
                        ],
                        selected: <double>{_nearestScale(controller.textScale)},
                        onSelectionChanged: (Set<double> selection) {
                          controller.setTextScale(selection.first);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Local Data Management'),
                const SizedBox(height: 10),
                RefundiaCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.quiz_outlined, color: scheme.error),
                        title: const Text('Clear Quiz History'),
                        subtitle: Text(
                          '${controller.quizAttemptCount} saved attempts',
                        ),
                        onTap: () async {
                          final bool ok = await AppDialogs.showConfirmDialog(
                            context,
                            title: 'Clear Quiz History?',
                            message:
                                'This removes all saved quiz attempts from this device.',
                            confirmLabel: 'Clear',
                            isDestructive: true,
                          );
                          if (ok) {
                            await controller.clearQuizHistory();
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Quiz history cleared.'),
                              ),
                            );
                          }
                        },
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.history, color: scheme.error),
                        title: const Text('Clear Learning History'),
                        subtitle: Text(
                          '${controller.completedTopicCount} completed • ${controller.bookmarkedTopicCount} bookmarked',
                        ),
                        onTap: () async {
                          final bool ok = await AppDialogs.showConfirmDialog(
                            context,
                            title: 'Clear Learning History?',
                            message:
                                'This clears completed topics, bookmarks, checklist items, and recently viewed topics.',
                            confirmLabel: 'Clear',
                            isDestructive: true,
                          );
                          if (ok) {
                            await controller.clearLearningHistory();
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Learning history cleared.'),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Privacy & About'),
                const SizedBox(height: 10),
                RefundiaCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.privacy_tip_outlined),
                        title: const Text('Privacy Policy'),
                        subtitle: const Text(
                          'Offline-first • No sensitive payment info collected',
                        ),
                        onTap: () => AppDialogs.showInfoDialog(
                          context,
                          title: 'Privacy Policy',
                          message: _privacyPolicyText,
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.info_outline),
                        title: const Text('About Refundia'),
                        subtitle: const Text(
                          'Version ${AppConstants.appVersion}',
                        ),
                        onTap: () => AppDialogs.showInfoDialog(
                          context,
                          title: 'About Refundia',
                          message:
                              '${AppConstants.appName} v${AppConstants.appVersion}\n'
                              '${AppConstants.appTagline}\n\n'
                              '${AppConstants.educationalDisclaimer}',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppConstants.educationalDisclaimer,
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

  double _nearestScale(double value) {
    if (value <= 0.95) return 0.9;
    if (value >= 1.08) return 1.15;
    return 1.0;
  }
}
