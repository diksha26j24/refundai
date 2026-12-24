import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/quiz_attempt.dart';
import '../../widgets/refundia_card.dart';

/// Displays the final score and accuracy after completing a quiz session.
class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key, this.attempt});

  final QuizAttempt? attempt;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final RefundiaColors? semantic = Theme.of(context).extension<RefundiaColors>();
    final QuizAttempt? result = attempt;

    if (result == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Result')),
        body: Center(
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Back to Quiz Hub'),
          ),
        ),
      );
    }

    final int pct = (result.accuracy * 100).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Result')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RefundiaCard(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(
                          pct >= 70
                              ? Icons.emoji_events_outlined
                              : Icons.school_outlined,
                          size: 56,
                          color: semantic?.success ?? scheme.primary,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          result.quizTitle,
                          style: Theme.of(context).textTheme.titleLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '${result.score} / ${result.total} ($pct%)',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          pct >= 70
                              ? 'Great job! You have a solid grasp of these refund concepts.'
                              : 'Keep reviewing the topics to strengthen your refund awareness.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Back to Quiz Hub'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
