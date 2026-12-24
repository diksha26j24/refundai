import 'package:material_ui/material_ui.dart';

import '../../data/models/quiz_attempt.dart';
import '../../screens/bookmarks/bookmarks_screen.dart';
import '../../screens/home/progress_dashboard_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/onboarding/splash_screen.dart';
import '../../screens/quiz/quiz_result_screen.dart';
import '../../screens/quiz/quiz_session_screen.dart';
import '../../screens/reference/checklist_screen.dart';
import '../../screens/reference/faq_screen.dart';
import '../../screens/reference/glossary_screen.dart';
import '../../screens/reference/guidance_workflow_screen.dart';
import '../../screens/reference/templates_screen.dart';
import '../../screens/search/global_search_screen.dart';
import '../../screens/settings/settings_screen.dart';
import '../../screens/shell/app_shell.dart';
import '../../screens/topics/topic_detail_screen.dart';
import '../../widgets/app_error_view.dart';
import '../errors/app_exception.dart';

/// Named route constants for Refundia.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/';
  static const String topicDetail = '/topics/detail';
  static const String quizSession = '/quiz/session';
  static const String quizResult = '/quiz/result';
  static const String checklist = '/reference/checklist';
  static const String faqs = '/reference/faqs';
  static const String glossary = '/reference/glossary';
  static const String guidanceWorkflow = '/reference/guidance';
  static const String templates = '/reference/templates';
  static const String bookmarks = '/bookmarks';
  static const String settings = '/settings';
  static const String search = '/search';
  static const String progressDashboard = '/progress';
}

/// Centralized route generator separating navigation definitions from UI screens.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    try {
      switch (settings.name) {
        case AppRoutes.splash:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const SplashScreen(),
          );
        case AppRoutes.onboarding:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const OnboardingScreen(),
          );
        case AppRoutes.home:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const AppShell(),
          );
        case AppRoutes.topicDetail:
          final Object? args = settings.arguments;
          if (args is! String || args.isEmpty) {
            throw const RouteNotFoundException('Topic ID is missing.');
          }
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => TopicDetailScreen(topicId: args),
          );
        case AppRoutes.quizSession:
          final Object? args = settings.arguments;
          String quizTitle = 'Mixed Refund Awareness Quiz';
          String? topicId;
          if (args is Map<String, String?>) {
            quizTitle = args['quizTitle'] ?? quizTitle;
            topicId = args['topicId'];
          }
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => QuizSessionScreen(
              quizTitle: quizTitle,
              topicId: topicId,
            ),
          );
        case AppRoutes.quizResult:
          final QuizAttempt? attempt = settings.arguments is QuizAttempt
              ? settings.arguments as QuizAttempt
              : null;
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => QuizResultScreen(attempt: attempt),
          );
        case AppRoutes.checklist:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const ChecklistScreen(),
          );
        case AppRoutes.faqs:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const FaqScreen(),
          );
        case AppRoutes.glossary:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const GlossaryScreen(),
          );
        case AppRoutes.guidanceWorkflow:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const GuidanceWorkflowScreen(),
          );
        case AppRoutes.templates:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const TemplatesScreen(),
          );
        case AppRoutes.bookmarks:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const BookmarksScreen(),
          );
        case AppRoutes.settings:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const SettingsScreen(),
          );
        case AppRoutes.search:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const GlobalSearchScreen(),
          );
        case AppRoutes.progressDashboard:
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const ProgressDashboardScreen(),
          );
        default:
          throw RouteNotFoundException('Page not found: ${settings.name}');
      }
    } on AppException catch (error) {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (BuildContext context) => Scaffold(
          appBar: AppBar(title: const Text('Navigation Error')),
          body: AppErrorView(
            title: 'Could not open screen',
            message: error.message,
            actionLabel: 'Back to Home',
            onAction: () => Navigator.of(context).popUntil((r) => r.isFirst),
          ),
        ),
      );
    }
  }
}
