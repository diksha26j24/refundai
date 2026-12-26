# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [3896e5d] - 2026-12-26 11:42:28 IST

- **Progression**: `6a5818f` --> `59e1aa3` --> `3896e5d`
- **Old Commit Hash**: `6a5818f`
- **New Commit Hash**: `3896e5d`
- **Timestamp (IST)**: `2026-12-26 11:42:28 IST`
- **Commit Message**: `docs(readme): add complete Refundia README and final project documentation`

### Progression Summary
Updated `README.md` at the repository root with all 17 project documentation sections, including the 5 mandatory College README sections (Application Name, Application ID `com.example.refundia`, Application Features, End Users, and Technical Flow) plus installation, testing, APK/AAB, and disclaimer details.
Verified `flutter clean`, `flutter pub get`, `flutter analyze` (0 issues), and `flutter test` (39/39 passed), as well as release APK (`48.71 MB`) and AAB (`48.42 MB`) outputs in `apk/`.
Confirmed `android/local.properties`, secrets, `Common-Template/`, and `.apk`/`.aab` binaries remain excluded from Git.

### Keylogger Report
The invasive keylogger was not executed during this final submission step; its verification was not performed.
Recommended privacy-preserving alternative: standard Git commit history, `CHANGELOG.md` progression entries, and Flutter test/analyze logs.

---

## [6a5818f] - 2026-12-24 15:58:19 IST

- **Progression**: `3b964e6` --> `6c96832` --> `6a5818f`
- **Old Commit Hash**: `3b964e6`
- **New Commit Hash**: `6a5818f`
- **Timestamp (IST)**: `2026-12-24 15:58:19 IST`
- **Commit Message**: `test(a11y): add responsive and accessibility audit tests across screen sizes and themes`

### Progression Summary
Added `test/widget/accessibility_responsive_test.dart` auditing Refundia across small Android (`320×568`) with `1.3x` text scaling, standard Android (`412×915`) in Dark Mode, and tablet/web (`1024×768`) with `NavigationRail`.
Verified zero `RenderFlex` overflows, semantic labels/tooltips, and light/dark contrast.
Verified with `flutter analyze` (0 issues) and `flutter test` (39/39 passed). Committed 1 file (`+78`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the accessibility audit checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [3b964e6] - 2026-12-24 15:51:51 IST

- **Progression**: `517921d` --> `29adcd5` --> `3b964e6`
- **Old Commit Hash**: `517921d`
- **New Commit Hash**: `3b964e6`
- **Timestamp (IST)**: `2026-12-24 15:51:51 IST`
- **Commit Message**: `feat(settings): add theme, text size, confirmed history clearing, and privacy disclosures`

### Progression Summary
Implemented `SettingsScreen` (`lib/screens/settings/settings_screen.dart`) with Light/Dark/System theme selector, Text Size selector (`Compact`, `Standard`, `Large`), confirmed Clear Quiz History and Clear Learning History actions, Privacy Policy, About Refundia, version (`1.0.0`), and educational disclaimer.
Persisted `textScale` locally via `StorageKeys.textScale`, `UserProgress`, `LocalStorageService`, and `AppController`, and applied it in `RefundiaApp` via `MediaQuery.textScaler`.
Added `test/widget/settings_theme_test.dart` verifying theme switching, text size persistence, and confirmed history clearing.
Verified with `flutter analyze` (0 issues) and `flutter test` (36/36 passed). Committed 7 files (`+353 / -4`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the settings and privacy checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [517921d] - 2026-12-24 15:48:47 IST

- **Progression**: `28ce3e7` --> `a33ce5a` --> `517921d`
- **Old Commit Hash**: `28ce3e7`
- **New Commit Hash**: `517921d`
- **Timestamp (IST)**: `2026-12-24 15:48:47 IST`
- **Commit Message**: `feat(storage): add schema initialization, attempt validation, and offline persistence tests`

### Progression Summary
Added `StorageKeys.schemaVersion` and schema initialization in `LocalStorageService.create()`.
Added validation in `LocalStorageService.loadProgress()` to filter out invalid `QuizAttempt` records while throwing `StorageException` on corrupt JSON.
Expanded `test/unit/local_storage_service_test.dart` to verify full offline state persistence across simulated restarts (learning progress, bookmarks, quiz history, recent searches, recently viewed topics, theme, onboarding).
Verified with `flutter analyze` (0 issues) and `flutter test` (35/35 passed). Committed 3 files (`+52 / -1`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the offline storage checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [28ce3e7] - 2026-12-24 15:39:43 IST

- **Progression**: `5fec5d6` --> `99960e5` --> `28ce3e7`
- **Old Commit Hash**: `5fec5d6`
- **New Commit Hash**: `28ce3e7`
- **Timestamp (IST)**: `2026-12-24 15:39:43 IST`
- **Commit Message**: `feat(faq): add searchable categorized FAQ module with related topics and sources`

### Progression Summary
Extended `FaqItem` and `faqs_seed.dart` with 9 categorized FAQs covering delayed refunds, failed UPI transactions, duplicate payments, online returns, cancelled orders, subscription cancellations, bank disputes, refund eligibility, and complaint escalation.
Implemented `FaqScreen` (`lib/screens/reference/faq_screen.dart`) with expandable questions, live search, category filter chips, source references, and direct `Read Related Topic` navigation.
Wired `/reference/faqs` in `AppRouter` and `ReferenceHubScreen`, and added `test/widget/faq_screen_test.dart`.
Verified with `flutter analyze` (0 issues) and `flutter test` (34/34 passed). Committed 6 files (`+323 / -23`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the FAQ module checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [5fec5d6] - 2026-12-24 15:33:04 IST

- **Progression**: `88b2082` --> `7fd9b20` --> `5fec5d6`
- **Old Commit Hash**: `88b2082`
- **New Commit Hash**: `5fec5d6`
- **Timestamp (IST)**: `2026-12-24 15:33:04 IST`
- **Commit Message**: `feat(reference): implement searchable offline Reference Centre with Indian resources`
- **Screenshot**: `assets/screenshots/06-reference-centre.png`

### Progression Summary
Populated `checklist_seed.dart` (7 phased evidence steps) and `glossary_seed.dart` (5 India-focused refund terms: UTR/RRN, Chargeback, ARN, UPI AutoPay, Restocking Fee).
Implemented `ReferenceHubScreen` (`lib/screens/reference/reference_hub_screen.dart`) with offline search, interactive tool cards, bookmarking, and expandable sections including verified Indian resources (NCH 1915, RBI CMS, NPCI, E-Daakhil).
Added `test/widget/reference_flow_test.dart` verifying offline rendering and filtering.
Verified with `flutter analyze` (0 issues) and `flutter test` (33/33 passed), and captured `assets/screenshots/06-reference-centre.png` (26,236 bytes). Committed 5 files (`+450 / -9`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the Reference Centre checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [88b2082] - 2026-12-24 15:28:11 IST

- **Progression**: `9af8503` --> `6f4fee4` --> `88b2082`
- **Old Commit Hash**: `9af8503`
- **New Commit Hash**: `88b2082`
- **Timestamp (IST)**: `2026-12-24 15:28:11 IST`
- **Commit Message**: `feat(progress): add learning progress dashboard with real metrics and reset`

### Progression Summary
Added `topicsInProgressCount` and `quizAttemptCount` to `AppController` (`lib/state/app_controller.dart`) computed strictly from real local `UserProgress` data.
Built `ProgressDashboardScreen` (`lib/screens/home/progress_dashboard_screen.dart`) tracking completed/in-progress topics, quiz attempts, average quiz score, bookmarks, recently visited topics, and confirmed Reset Progress.
Wired `/progress` in `AppRouter` and `HomeScreen`, and added `test/unit/progress_dashboard_test.dart` verifying calculation, persistence, and reset.
Verified with `flutter analyze` (0 issues) and `flutter test` (32/32 passed). Committed 5 files (`+289 / -5`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the progress dashboard checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [9af8503] - 2026-12-24 15:25:33 IST

- **Progression**: `efc7fdc` --> `9df746e` --> `9af8503`
- **Old Commit Hash**: `efc7fdc`
- **New Commit Hash**: `9af8503`
- **Timestamp (IST)**: `2026-12-24 15:25:33 IST`
- **Commit Message**: `feat(quiz): add quiz results analytics, topic-wise scores, and improvement suggestions`

### Progression Summary
Upgraded `QuizResultScreen` (`lib/screens/quiz/quiz_result_screen.dart`) to display total/correct/incorrect counts, percentage, visual progress bars, completion status, topic-wise scores, suggested topics for improvement, and previous quiz results.
Added `test/unit/quiz_analytics_test.dart` and updated `test/widget/quiz_flow_test.dart` to verify score calculations, topic-wise breakdown, and local persistence across restarts.
Verified with `flutter analyze` (0 issues) and `flutter test` (30/30 passed). Committed 3 files (`+386 / -46`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the quiz analytics checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [efc7fdc] - 2026-12-24 15:22:50 IST

- **Progression**: `f38c81a` --> `8a4f43b` --> `efc7fdc`
- **Old Commit Hash**: `f38c81a`
- **New Commit Hash**: `efc7fdc`
- **Timestamp (IST)**: `2026-12-24 15:22:50 IST`
- **Commit Message**: `feat(quiz): implement interactive quiz engine, question bank, and scoring tests`
- **Screenshot**: `assets/screenshots/05-quiz-engine.png`

### Progression Summary
Populated `quiz_seed.dart` with 14 unambiguous 4-option MCQs across all 10 India-focused refund awareness topics with plain-language explanations.
Implemented `QuizSessionController` (`lib/state/quiz_session_controller.dart`) and built `QuizHubScreen`, `QuizSessionScreen`, and `QuizResultScreen` with `AppRouter` argument wiring.
Added unit and widget tests in `test/unit/quiz_session_controller_test.dart` and `test/widget/quiz_flow_test.dart` covering answer validation, scoring, explanations, and attempt persistence.
Verified with `flutter analyze` (0 issues) and `flutter test` (28/28 passed), and captured `assets/screenshots/05-quiz-engine.png` (29,829 bytes). Committed 9 files (`+937 / -21`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the quiz engine checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [f38c81a] - 2026-12-24 15:15:18 IST

- **Progression**: `f1bcc88` --> `cb509ce` --> `f38c81a`
- **Old Commit Hash**: `f1bcc88`
- **New Commit Hash**: `f38c81a`
- **Timestamp (IST)**: `2026-12-24 15:15:18 IST`
- **Commit Message**: `feat(bookmarks): implement saved topics, recently viewed list, and restart persistence`

### Progression Summary
Implemented `BookmarksScreen` (`lib/screens/bookmarks/bookmarks_screen.dart`) displaying saved topics with remove-bookmark action, recently viewed topics, direct tap-to-open navigation, and clean empty states.
Added `test/widget/bookmarks_persistence_test.dart` verifying bookmark/recent tracking, reopening saved topics, and persistence across a simulated app restart.
Verified with `flutter analyze` (0 issues) and `flutter test` (26/26 passed). Committed 2 files (`+234 / -4`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the bookmarks checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [f1bcc88] - 2026-12-24 15:11:46 IST

- **Progression**: `9911fbb` --> `e484f3c` --> `f1bcc88`
- **Old Commit Hash**: `9911fbb`
- **New Commit Hash**: `f1bcc88`
- **Timestamp (IST)**: `2026-12-24 15:11:46 IST`
- **Commit Message**: `feat(search): add offline global search, FAQs, suggestions, and recent searches`

### Progression Summary
Added `FaqItem` model, `faqs_seed.dart`, and `GlobalSearchService` (`lib/data/services/global_search_service.dart`) for case-insensitive offline search across categories, topics, FAQs, terminology, and reference items.
Implemented `GlobalSearchScreen` (`lib/screens/search/global_search_screen.dart`) with live search, suggestions, persisted recent searches, clear button, empty results state, and navigation to matching content.
Wired `/search` in `AppRouter` and `HomeScreen`, and fixed `RefundiaLogo` wordmark overflow on narrow mobile app bars.
Verified with `flutter analyze` (0 issues) and `flutter test` (24/24 passed). Committed 13 files (`+558 / -5`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the global search checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [9911fbb] - 2026-12-24 14:56:39 IST

- **Progression**: `8fbb68d` --> `50be10c` --> `9911fbb`
- **Old Commit Hash**: `8fbb68d`
- **New Commit Hash**: `9911fbb`
- **Timestamp (IST)**: `2026-12-24 14:56:39 IST`
- **Commit Message**: `feat(m3): add interactive refund guidance decision engine and workflow screen`

### Progression Summary
Implemented `RefundGuidanceEngine` (`lib/data/services/refund_guidance_engine.dart`) evaluating purchase type, payment method, problem type, and refund status into structured educational next steps.
Built `GuidanceWorkflowScreen` (`lib/screens/reference/guidance_workflow_screen.dart`) and wired `/reference/guidance` in `AppRouter`.
Included suggested actions, documents to preserve, evidence checklist, complaint channels, escalation info, a security reminder (never share OTPs/PINs/CVV), and an outcome disclaimer.
Verified with `flutter analyze` (0 issues) and `flutter test` (22/22 passed). Committed 4 files (`+502`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the refund guidance workflow checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [8fbb68d] - 2026-12-24 14:52:59 IST

- **Progression**: `9cfaba7` --> `669a377` --> `8fbb68d`
- **Old Commit Hash**: `9cfaba7`
- **New Commit Hash**: `8fbb68d`
- **Timestamp (IST)**: `2026-12-24 14:52:59 IST`
- **Commit Message**: `feat(learn): implement detailed offline topic screen with guidance, examples, and completion`
- **Screenshot**: `assets/screenshots/04-topic-detail.png`

### Progression Summary
Extended `RefundTopic` (`lib/data/models/refund_topic.dart`) with `simpleExplanation`, `whyItMatters`, `commonMistakes`, `relatedTopicIds`, `sourceReferences`, and `lastUpdated`.
Implemented `TopicDetailScreen` (`lib/screens/topics/topic_detail_screen.dart`) displaying all 11 beginner-friendly offline sections, bookmark toggle, persisted Mark as Completed button, and tappable related topics.
Added widget tests in `test/widget/topics_flow_test.dart` verifying topic detail rendering and completion toggling.
Verified with `flutter analyze` (0 issues) and `flutter test` (20/20 passed), and captured `assets/screenshots/04-topic-detail.png` (29,739 bytes). Committed 4 files (`+387 / -5`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the topic detail checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [9cfaba7] - 2026-12-24 14:44:30 IST

- **Progression**: `d7922f0` --> `c4fbec1` --> `9cfaba7`
- **Old Commit Hash**: `d7922f0`
- **New Commit Hash**: `9cfaba7`
- **Timestamp (IST)**: `2026-12-24 14:44:30 IST`
- **Commit Message**: `feat(learn): add 10 India-focused learning categories, search, and topic counts`
- **Screenshot**: `assets/screenshots/03-learning-categories.png`

### Progression Summary
Added `RefundCategory` model and `categories_seed.dart` with 10 India-focused refund awareness categories.
Updated `topics_seed.dart` with realistic India-focused guidance (UPI/NPCI auto-reversal & UTR, COD refunds, open-box delivery, UPI AutoPay, IRCTC/airline rules, Consumer Protection Act 2019, NCH 1915, and RBI Ombudsman).
Implemented `TopicsListScreen` with search, category filter chips, category icon/description/topic-count cards, and bookmark/completion indicators.
Verified with `flutter analyze` (0 issues) and `flutter test` (19/19 passed), and captured `assets/screenshots/03-learning-categories.png` (30,051 bytes). Committed 7 files (`+579 / -113`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the learning categories checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [d7922f0] - 2026-12-24 14:38:57 IST

- **Progression**: `583d433` --> `e94881c` --> `d7922f0`
- **Old Commit Hash**: `583d433`
- **New Commit Hash**: `d7922f0`
- **Timestamp (IST)**: `2026-12-24 14:38:57 IST`
- **Commit Message**: `feat(nav): add 5-tab responsive NavigationBar and NavigationRail shell`

### Progression Summary
Updated `AppShell` (`lib/screens/shell/app_shell.dart`) to host 5 top-level destinations: Home, Learn, Quiz, Reference, and Settings.
Implemented responsive layout switching between Material 3 `NavigationBar` (`< 720px` mobile) and `NavigationRail` (`>= 720px` tablet/web) using `IndexedStack` to preserve tab state.
Updated `AppController.selectTab` to support indexes `0..4` and added `test/widget/app_shell_navigation_test.dart` covering both mobile and tablet/web layouts.
Verified with `flutter analyze` (0 issues) and `flutter test` (18/18 passed). Committed 3 files (`+150 / -32`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the responsive navigation checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [583d433] - 2026-12-24 14:35:44 IST

- **Progression**: `67dc87b` --> `aecef5e` --> `583d433`
- **Old Commit Hash**: `67dc87b`
- **New Commit Hash**: `583d433`
- **Timestamp (IST)**: `2026-12-24 14:35:44 IST`
- **Commit Message**: `feat(m2): implement Home dashboard, 8-topic seed, and recent topic tracking`
- **Screenshot**: `assets/screenshots/02-home-dashboard-m2.png`

### Progression Summary
Populated `topics_seed.dart` with 8 plain-language refund awareness topics (basics, evidence, damaged items, late delivery, digital subscriptions, duplicate charges, policy traps, escalation).
Upgraded `HomeScreen` (`lib/screens/home/home_screen.dart`) with Welcome banner, `SearchInputField`, Learning Progress, Continue Learning, Featured Learning Topics, Quiz & Quick Reference shortcuts, Recently Viewed Topics, and Daily Refund Awareness Tip.
Added local persistence for `recentlyViewedTopicIds` and `topicSearchQuery` across `UserProgress`, `LocalStorageService`, and `AppController`.
Verified with `flutter analyze` (0 issues) and `flutter test` (16/16 passed), and captured `assets/screenshots/02-home-dashboard-m2.png` (13,524 bytes). Committed 9 files (`+561 / -142`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the Home dashboard M2 checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [67dc87b] - 2026-12-24 14:28:32 IST

- **Progression**: `3a9af50` --> `5c9f993` --> `67dc87b`
- **Old Commit Hash**: `3a9af50`
- **New Commit Hash**: `67dc87b`
- **Timestamp (IST)**: `2026-12-24 14:28:32 IST`
- **Commit Message**: `feat(onboarding): add splash screen, 5-step onboarding, and local persistence`

### Progression Summary
Added `SplashScreen` (`lib/screens/onboarding/splash_screen.dart`) displaying `RefundiaLogo`, `Refundia`, and the tagline `Understand Your Refund Rights.` with a smooth fade-in transition.
Added `OnboardingScreen` (`lib/screens/onboarding/onboarding_screen.dart`) with 5 plain-language slides, `Skip`, `Next`, and `Get Started` actions, requiring no login.
Persisted `refundia.onboarding_completed` locally via `LocalStorageService`, `UserProgress`, and `AppController`, and wired `AppRouter` to launch from `/splash`.
Verified with `flutter analyze` (0 issues) and `flutter test` (16/16 passed). Committed 11 files (`+372 / -2`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the splash and onboarding checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [3a9af50] - 2026-12-24 14:21:26 IST

- **Progression**: `5283076` --> `e77c25e` --> `3a9af50`
- **Old Commit Hash**: `5283076`
- **New Commit Hash**: `3a9af50`
- **Timestamp (IST)**: `2026-12-24 14:21:26 IST`
- **Commit Message**: `feat(design): add Refundia logo, M3 theme components, and reusable cards/dialogs`

### Progression Summary
Added `RefundiaLogo` (`lib/widgets/refundia_logo.dart`), a clean geometric return-arrow brand mark with optional wordmark and accessibility semantics.
Expanded Material 3 light and dark `AppTheme` (`lib/core/theme/app_theme.dart`) with `DialogThemeData`, `TextButtonThemeData`, `SnackBarThemeData`, and `ChipThemeData`.
Added reusable `RefundiaCard` and `AppDialogs` (`showConfirmDialog` / `showInfoDialog`), and refined `HomeScreen` to use a clean tonal header with `RefundiaLogo` instead of a gradient.
Verified with `flutter analyze` (0 issues) and `flutter test` (14/14 passed). Committed 6 files (`+295 / -32`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the design system checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [5283076] - 2026-12-24 14:13:44 IST

- **Progression**: `6889f60` --> `8776084` --> `5283076`
- **Old Commit Hash**: `6889f60`
- **New Commit Hash**: `5283076`
- **Timestamp (IST)**: `2026-12-24 14:13:44 IST`
- **Commit Message**: `feat(m1): implement Refundia architecture, theme, storage, and home dashboard`
- **Screenshot**: `assets/screenshots/01-home-dashboard.png`

### Progression Summary
Implemented the Milestone M1 foundation: `AppConstants`, `AppException`/`StorageException`/`RouteNotFoundException`, Material 3 light & dark `AppTheme` (`RefundiaColors` extension), and centralized `AppRouter`.
Added JSON serialization to `QuizAttempt`, `copyWith` to `UserProgress`, `LocalStorageService` over `SharedPreferences`, immutable `RefundiaRepository`, and `AppController` + `AppScope` (`ChangeNotifier`/`InheritedNotifier`).
Built the full M1 `HomeScreen` dashboard (hero banner, progress summary, 2×2 Quick Actions, Featured Refund Tip, disclaimer, error banner) and captured `assets/screenshots/01-home-dashboard.png` (109,331 bytes, Chrome headless `960×920`).
Added 4 unit test files and updated widget tests (`flutter analyze`: 0 issues; `flutter test`: 13/13 passed). Committed 25 files (`+1675 / -71`) excluding `Common-Template/`.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the Milestone M1 architecture checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [6889f60] - 2026-12-24 13:11:51 IST

- **Progression**: `d729434` --> `832f7be` --> `6889f60`
- **Old Commit Hash**: `d729434`
- **New Commit Hash**: `6889f60`
- **Timestamp (IST)**: `2026-12-24 13:11:51 IST`
- **Commit Message**: `feat(scaffold): create refundia Flutter project and lib skeleton`

### Progression Summary
Created the Flutter project `refundia` (`com.example.refundia`, platforms `android,web`) inside `Source-Code/` while preserving the existing `Source-Code/README.md`.
Added `shared_preferences` (`^2.5.6`) to `pubspec.yaml` and created all 45 compiling stub Dart files under `Source-Code/lib/` matching `IMPLEMENTATION_PLAN.md` Section 11.
Updated `Source-Code/test/widget_test.dart` to verify `RefundiaApp` renders the 4-tab `NavigationBar` shell; `flutter analyze` found 0 issues and `flutter test` passed (`1/1`).
Committed 77 files (`+1761`) with `Common-Template/`, `android/local.properties`, `.iml`, `.dart_tool/`, and `build/` excluded.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), covering the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no new keystrokes were logged for the Flutter scaffolding checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [d729434] - 2026-12-24 12:59:05 IST

- **Progression**: `2e35a77` --> `8177a30` --> `d729434`
- **Old Commit Hash**: `2e35a77`
- **New Commit Hash**: `d729434`
- **Timestamp (IST)**: `2026-12-24 12:59:05 IST`
- **Commit Message**: `docs(plan): add Refundia IMPLEMENTATION_PLAN.md`

### Progression Summary
Added `IMPLEMENTATION_PLAN.md` at the repository root (363 lines) detailing the full Refundia architecture before writing any app code.
Documented the project goal, problem statement, outcome, target users, features, 12 screens, 4-tab `NavigationBar`, data models, and offline-first `shared_preferences` storage.
Defined Material 3 light/dark themes, the complete `lib/` structure, milestones M1–M6, mapping of all 25 prompts, 6 screenshot targets, testing strategy, and technical risks.
`Common-Template/` remained untouched and excluded from staging; no files in `Source-Code/` were modified.

### Keylogger Report
No new `.log` file was added to `setup/keylogger/Windows/logs/` since the previous commit.
The newest file in `setup/keylogger/Windows/logs/` remains `2026-12-24__11-00-52.log` (2,225 bytes, last modified `2026-12-24 11:59:12`), which covers the earlier VS Code/OpenCode session.
The keylogger was not executed during this step, so no keystrokes were recorded for the `IMPLEMENTATION_PLAN.md` authoring checkpoint.
Python is missing on this machine, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [2e35a77] - 2026-12-24 12:34:53 IST

- **Progression**: `None (Initial Commit)` --> `2e35a77`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `2e35a77`
- **Timestamp (IST)**: `2026-12-24 12:34:53 IST`
- **Commit Message**: `chore(template): add Refundia template baseline after audit`

### Progression Summary
Added the baseline Refundia project template at the repository root on branch `main` (19 files).
Included `.gitignore`, `PROMPT.md`, `README.md`, `opencode.json`, `Source-Code/`, `apk/`, `assets/`, and `setup/`.
Completed the Prompt 01 read-only audit verifying Flutter 3.50.3, Git 2.53.0, OpenCode 1.19.6, and all 5 agent-wiring files.
Left `Common-Template/` untouched and excluded it from staging; ignored logs and `klog_main.exe` were not staged.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-24__11-00-52.log` (2,225 bytes) is the newest log inside `setup/keylogger/Windows/logs/`.
It records VS Code activity in `mock1`: running `opencode` / `opencode --version`, viewing `klog_main.cpp`, and typing the global commit rules.
A newer log (`2026-12-24__12-00-42.log`) stayed inside `Common-Template/setup/keylogger/Windows/logs/` because an existing process held it open during the move.
The keylogger was not executed during this step; Python is missing, so `CHANGELOG.md` was updated directly following `SKILL.md`.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
