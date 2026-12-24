import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/data/services/global_search_service.dart';
import 'package:refundia/screens/search/global_search_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('GlobalSearchService matches case-insensitively across content', () {
    const RefundiaRepository repo = RefundiaRepository();

    final results = GlobalSearchService.search(repo, 'upi');
    expect(results, isNotEmpty);
    expect(results.any((r) => r.type == SearchResultType.category), isTrue);
    expect(results.any((r) => r.type == SearchResultType.topic), isTrue);
    expect(results.any((r) => r.type == SearchResultType.faq), isTrue);

    expect(GlobalSearchService.search(repo, 'xyznonexistent'), isEmpty);
  });

  testWidgets('GlobalSearchScreen shows suggestions, results, empty & clear', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: const MaterialApp(home: GlobalSearchScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Search Suggestions'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'UPI');
    await tester.pumpAndSettle();
    expect(find.textContaining('Results ('), findsOneWidget);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pumpAndSettle();
    expect(find.text('Search Suggestions'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzzzunknown');
    await tester.pumpAndSettle();
    expect(find.text('No matching results'), findsOneWidget);
  });
}
