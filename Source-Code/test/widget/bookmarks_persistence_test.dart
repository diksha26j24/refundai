import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/core/routing/app_router.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/data/services/local_storage_service.dart';
import 'package:refundia/screens/bookmarks/bookmarks_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('bookmarks and recently viewed persist across simulated app restart', () async {
    final LocalStorageService storage1 = await LocalStorageService.create();
    final AppController controller1 = AppController(
      repository: const RefundiaRepository(),
      storage: storage1,
    );
    await controller1.initialize();

    await controller1.toggleBookmark('topic-upi-refunds');
    await controller1.markTopicViewed('topic-upi-refunds');
    await controller1.markTopicViewed('topic-refund-vs-return');

    // Simulate app restart with a fresh LocalStorageService & AppController
    final LocalStorageService storage2 = await LocalStorageService.create();
    final AppController controller2 = AppController(
      repository: const RefundiaRepository(),
      storage: storage2,
    );
    await controller2.initialize();

    expect(
      controller2.progress.bookmarkedTopicIds,
      contains('topic-upi-refunds'),
    );
    expect(
      controller2.progress.recentlyViewedTopicIds,
      <String>['topic-refund-vs-return', 'topic-upi-refunds'],
    );
  });

  testWidgets('BookmarksScreen shows empty states, saved topics, and reopens topic', (
    WidgetTester tester,
  ) async {
    final LocalStorageService storage = await LocalStorageService.create();
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
      storage: storage,
    );
    await controller.initialize();

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: MaterialApp(
          onGenerateRoute: AppRouter.onGenerateRoute,
          home: const BookmarksScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No saved topics yet'), findsOneWidget);
    expect(find.text('No recently viewed topics'), findsOneWidget);

    await controller.toggleBookmark('topic-upi-refunds');
    await controller.markTopicViewed('topic-upi-refunds');
    await tester.pumpAndSettle();

    expect(find.text('Saved Topics (1)'), findsOneWidget);
    expect(find.text('Recently Viewed (1)'), findsOneWidget);

    await tester.tap(find.text('UPI Failed & Pending Transactions').first);
    await tester.pumpAndSettle();

    expect(find.text('Step-by-Step Guidance'), findsOneWidget);
  });
}
