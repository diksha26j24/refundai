import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/screens/topics/topic_detail_screen.dart';
import 'package:refundia/screens/topics/topics_list_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('TopicsListScreen shows all 10 India-focused categories & search', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: const MaterialApp(home: TopicsListScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Learning Categories (10)'), findsOneWidget);
    expect(find.text('Refund Basics'), findsWidgets);

    await tester.enterText(find.byType(TextField), 'UPI');
    await tester.pumpAndSettle();

    expect(find.text('UPI Refund Awareness'), findsWidgets);
  });

  testWidgets('TopicDetailScreen renders all sections & toggles completion', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: const MaterialApp(
          home: TopicDetailScreen(topicId: 'topic-upi-refunds'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('UPI Failed & Pending Transactions'), findsOneWidget);
    expect(find.text('Introduction'), findsOneWidget);
    expect(find.text('Simple Explanation'), findsOneWidget);
    expect(find.text('Why It Matters'), findsOneWidget);
    expect(find.text('Step-by-Step Guidance'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Mark as Completed'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Mark as Completed'));
    await tester.pumpAndSettle();

    expect(
      controller.progress.completedTopicIds.contains('topic-upi-refunds'),
      isTrue,
    );
    expect(find.text('Completed'), findsOneWidget);
  });
}
