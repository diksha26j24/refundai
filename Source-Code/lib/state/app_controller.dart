import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/errors/app_exception.dart';
import '../data/models/quiz_attempt.dart';
import '../data/models/refund_tip.dart';
import '../data/models/refund_topic.dart';
import '../data/models/user_progress.dart';
import '../data/repositories/refundia_repository.dart';
import '../data/services/local_storage_service.dart';

/// Lightweight ChangeNotifier managing Refundia's state and business logic.
class AppController extends ChangeNotifier {
  AppController({
    required this._repository,
    this._storage,
  });

  final RefundiaRepository _repository;
  final LocalStorageService? _storage;

  UserProgress _progress = const UserProgress();
  bool _isInitialized = false;
  bool _isLoading = false;
  String? _errorMessage;
  int _selectedTabIndex = 0;
  String _topicSearchQuery = '';

  RefundiaRepository get repository => _repository;
  UserProgress get progress => _progress;
  bool get isInitialized => _isInitialized;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get selectedTabIndex => _selectedTabIndex;
  String get topicSearchQuery => _topicSearchQuery;
  ThemeMode get themeMode => _progress.themeMode;
  double get textScale => _progress.textScale;
  bool get hasCompletedOnboarding => _progress.onboardingCompleted;

  List<RefundTopic> get topics => _repository.getTopics();
  RefundTip? get featuredTip => _repository.getFeaturedTip();

  RefundTopic? get continueLearningTopic {
    for (final RefundTopic topic in topics) {
      if (!_progress.completedTopicIds.contains(topic.id)) {
        return topic;
      }
    }
    return topics.isEmpty ? null : topics.first;
  }

  List<RefundTopic> get recentlyViewedTopics {
    final List<RefundTopic> result = <RefundTopic>[];
    for (final String id in _progress.recentlyViewedTopicIds) {
      final RefundTopic? topic = _repository.getTopicById(id);
      if (topic != null) result.add(topic);
    }
    return result;
  }

  int get totalTopicCount => _repository.getTopics().length;
  int get completedTopicCount => _progress.completedTopicIds.length;
  int get topicsInProgressCount => _progress.recentlyViewedTopicIds
      .where((String id) => !_progress.completedTopicIds.contains(id))
      .length;
  int get quizAttemptCount => _progress.quizAttempts.length;
  int get bookmarkedTopicCount => _progress.bookmarkedTopicIds.length;
  int get checkedChecklistCount => _progress.checkedStepIds.length;
  int get totalChecklistCount => _repository.getChecklistItems().length;

  double get topicCompletionRate {
    if (totalTopicCount == 0) return 0;
    return (completedTopicCount / totalTopicCount).clamp(0.0, 1.0);
  }

  double get quizAccuracy {
    int totalAnswered = 0;
    int totalCorrect = 0;
    for (final QuizAttempt attempt in _progress.quizAttempts) {
      totalAnswered += attempt.total;
      totalCorrect += attempt.score;
    }
    if (totalAnswered == 0) return 0;
    return (totalCorrect / totalAnswered).clamp(0.0, 1.0);
  }

  /// Loads saved progress from offline storage without crashing on read issues.
  Future<void> initialize() async {
    if (_isInitialized) return;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final LocalStorageService? storage = _storage;
      if (storage != null) {
        _progress = storage.loadProgress();
      }
    } on StorageException catch (error) {
      _errorMessage = error.message;
      _progress = const UserProgress();
    } catch (_) {
      _errorMessage = 'Unexpected error loading saved data. Using defaults.';
      _progress = const UserProgress();
    } finally {
      _isLoading = false;
      _isInitialized = true;
      notifyListeners();
    }
  }

  void selectTab(int index) {
    if (index < 0 || index > 4 || _selectedTabIndex == index) return;
    _selectedTabIndex = index;
    notifyListeners();
  }

  void setTopicSearchQuery(String query) {
    if (_topicSearchQuery == query) return;
    _topicSearchQuery = query;
    notifyListeners();
  }

  Future<void> markTopicViewed(String topicId) async {
    final List<String> updated = <String>[
      topicId,
      ..._progress.recentlyViewedTopicIds.where((String id) => id != topicId),
    ].take(5).toList(growable: false);
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(recentlyViewedTopicIds: updated);
    notifyListeners();

    try {
      await _storage?.saveRecentlyViewedTopics(updated);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> addRecentSearch(String query) async {
    final String trimmed = query.trim();
    if (trimmed.isEmpty) return;
    final List<String> updated = <String>[
      trimmed,
      ..._progress.recentSearches.where(
        (String q) => q.toLowerCase() != trimmed.toLowerCase(),
      ),
    ].take(6).toList(growable: false);
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(recentSearches: updated);
    notifyListeners();

    try {
      await _storage?.saveRecentSearches(updated);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> clearRecentSearches() async {
    if (_progress.recentSearches.isEmpty) return;
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(recentSearches: const <String>[]);
    notifyListeners();

    try {
      await _storage?.saveRecentSearches(const <String>[]);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_progress.themeMode == mode) return;
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(themeMode: mode);
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.saveThemeMode(mode);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> completeOnboarding() async {
    if (_progress.onboardingCompleted) return;
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(onboardingCompleted: true);
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.saveOnboardingCompleted(true);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> toggleTopicCompleted(String topicId) async {
    final Set<String> updated = Set<String>.from(_progress.completedTopicIds);
    if (!updated.add(topicId)) {
      updated.remove(topicId);
    }
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(completedTopicIds: updated);
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.saveCompletedTopics(updated);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> toggleBookmark(String topicId) async {
    final Set<String> updated = Set<String>.from(_progress.bookmarkedTopicIds);
    if (!updated.add(topicId)) {
      updated.remove(topicId);
    }
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(bookmarkedTopicIds: updated);
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.saveBookmarkedTopics(updated);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> toggleChecklistItem(String stepId) async {
    final Set<String> updated = Set<String>.from(_progress.checkedStepIds);
    if (!updated.add(stepId)) {
      updated.remove(stepId);
    }
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(checkedStepIds: updated);
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.saveCheckedChecklistIds(updated);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> recordQuizAttempt(QuizAttempt attempt) async {
    final List<QuizAttempt> updated = <QuizAttempt>[
      attempt,
      ..._progress.quizAttempts,
    ].take(AppConstants.maxSavedQuizAttempts).toList(growable: false);
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(quizAttempts: updated);
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.saveQuizAttempts(updated);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> setTextScale(double scale) async {
    final double clamped = scale.clamp(0.85, 1.3);
    if ((_progress.textScale - clamped).abs() < 0.001) return;
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(textScale: clamped);
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.saveTextScale(clamped);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> clearQuizHistory() async {
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(quizAttempts: const <QuizAttempt>[]);
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.saveQuizAttempts(const <QuizAttempt>[]);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> clearLearningHistory() async {
    final UserProgress previous = _progress;
    _progress = _progress.copyWith(
      completedTopicIds: const <String>{},
      bookmarkedTopicIds: const <String>{},
      checkedStepIds: const <String>{},
      recentlyViewedTopicIds: const <String>[],
    );
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.saveCompletedTopics(const <String>{});
      await _storage?.saveBookmarkedTopics(const <String>{});
      await _storage?.saveCheckedChecklistIds(const <String>{});
      await _storage?.saveRecentlyViewedTopics(const <String>[]);
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> resetProgress() async {
    final UserProgress previous = _progress;
    _progress = UserProgress(themeMode: _progress.themeMode);
    _errorMessage = null;
    notifyListeners();

    try {
      await _storage?.clearProgress();
    } on StorageException catch (error) {
      _progress = previous;
      _errorMessage = error.message;
      notifyListeners();
    }
  }
}
