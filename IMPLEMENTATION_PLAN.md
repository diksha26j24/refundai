# Refundia — Implementation Plan

> **Document status:** Draft awaiting user approval (Prompt 02 / Step 2 of `PROMPT.md`).  
> **Application code status:** Not started — no files created or modified inside `Source-Code/` yet.

---

## 1. Project Goal

Build **Refundia**, an offline-first Flutter mobile and web application (Material 3, light & dark themes) that teaches refund awareness in clear, plain language. Users can browse structured topic guides with practical examples, test their understanding through interactive concept quizzes, and access a concise, ready-to-use reference (step-by-step checklist, glossary, and request templates) whenever a refund situation arises.

- **App Name:** Refundia
- **Flutter Project Name:** `refundia`
- **Package / Organization ID:** `com.example.refundia`
- **Working Folder:** `Source-Code/`
- **Target Platforms:** Android & Web (Chrome preview)
- **Authentication:** None required (100% offline-first, local device storage only)

---

## 2. Problem Statement

> Many people are unsure about their rights or the correct steps related to refund awareness. This app explains the topic in plain language and organizes key points, examples, and practical guidance.

Consumers frequently encounter damaged deliveries, duplicate charges, unwanted subscriptions, or unclear return policies, yet struggle to know:
- What counts as a valid refund ground vs. a discretionary store return.
- What evidence to gather and which steps to follow in the right order.
- How to communicate clearly with sellers, payment providers, or banks.
- What common refund terms (e.g., chargeback, restocking fee, cool-off period) actually mean.

---

## 3. Expected Outcome

> Users can understand refund awareness through topic-specific explanations and examples, test key concepts, and access a concise reference when needed.

When Refundia is complete, a user opening the app offline can:
1. Explore plain-language refund awareness topics organized with key points, real-world examples, and red flags.
2. Track reading progress and bookmark important topics for quick recall.
3. Test key concepts through topic-specific and mixed multiple-choice quizzes with immediate plain-language feedback and score history.
4. Use a concise quick-reference toolkit containing an interactive refund action checklist, a searchable glossary of terms, and copy-ready refund request message templates.
5. Switch smoothly between Material 3 light, dark, and system themes, with all personal progress saved locally on the device.

> **Educational Disclaimer:** Because refund laws vary by country, state, and merchant policy, Refundia frames all content as general educational awareness and practical best practices — not legal advice.

---

## 4. Target Users

- **Everyday online & retail shoppers** unsure how to handle damaged, defective, late, or missing items.
- **First-time digital payment / card users** wanting plain-language guidance on cancellations, duplicate charges, and chargebacks.
- **Students & young adults** learning practical consumer-rights habits and how to keep purchase evidence.
- **Anyone preparing a refund request** who needs a quick checklist and message template without signing up or browsing ad-heavy pages.

---

## 5. Application Features

| Category | Feature | Description |
|---|---|---|
| **Dashboard** | Home Overview | Learning progress summary, continue-reading shortcut, daily refund tip, and quick cards for Quiz & Reference. |
| **Learn** | Topic Catalog | 8 curated refund awareness topics with search bar, category filter chips, completion badges, and bookmark icons. |
| **Learn** | Topic Detail Guide | Plain-language summary, key takeaways, "Do / Don't" real-world examples, red flags, mark-as-completed toggle, and launch-quiz action. |
| **Learn** | Bookmarks | Dedicated saved list for quick offline access to bookmarked topics and key reference tips. |
| **Quiz** | Concept Check Hub | Overall accuracy metric, topic-specific quizzes, mixed practice quiz, and recent attempt history. |
| **Quiz** | Interactive Quiz Session | Multiple-choice questions (32+ total) with instant answer validation, plain-language explanations, and progress bar. |
| **Quiz** | Results & Review | Score summary, accuracy badge, question-by-question answer review, retry option, and link to related topic. |
| **Reference** | Interactive Checklist | Step-by-step refund action checklist grouped by phase (Document → Contact → Escalate) with persistent checkboxes and reset. |
| **Reference** | Searchable Glossary | Plain-language definitions for common refund, return, warranty, and payment dispute terms. |
| **Reference** | Message Templates | Copy-ready refund request templates (damaged item, non-delivery, duplicate charge, subscription cancel, follow-up). |
| **Personalization** | Theme & Progress Controls | Light / Dark / System Material 3 theme selector, progress reset with confirmation dialog, and educational disclaimer. |
| **Platform** | Offline-First Persistence | All content bundled in-app; user progress, quiz history, checklist states, bookmarks, and theme preference persisted locally. |

### Initial 8 Refund Awareness Topics
1. Understanding Refund vs. Return vs. Exchange
2. Evidence to Gather Before Requesting a Refund
3. Damaged, Defective, or Wrong Items
4. Late Delivery & Non-Delivery Issues
5. Digital Purchases & Unwanted Subscriptions
6. Duplicate Charges & Billing Errors
7. Store Credit, Restocking Fees & Policy Traps
8. Escalation Paths & Chargebacks

---

## 6. Complete Screen List

| # | Screen | One-Line Description |
|---|---|---|
| 1 | `HomeScreen` | Displays overall learning progress, continue-learning shortcut, featured refund tip, and quick links to Quiz, Reference, and Bookmarks. |
| 2 | `TopicsListScreen` | Lists all 8 refund awareness topics with live search, category filter chips, completion badges, and bookmark toggles. |
| 3 | `TopicDetailScreen` | Presents a topic's plain-language explanation, key takeaways, real-world examples, red flags, completion toggle, and topic quiz button. |
| 4 | `QuizHubScreen` | Summarizes overall quiz accuracy and lists topic quizzes, a mixed concept quiz launcher, and recent quiz attempts. |
| 5 | `QuizSessionScreen` | Runs an interactive multiple-choice quiz with progress indicator, immediate feedback, and plain-language explanations. |
| 6 | `QuizResultScreen` | Shows final score, accuracy percentage, per-question review with explanations, retry trigger, and related topic link. |
| 7 | `ReferenceHubScreen` | Acts as the concise quick-reference directory linking to Checklist, Glossary, Templates, Bookmarks, and Settings. |
| 8 | `ChecklistScreen` | Provides a phased, interactive refund action checklist with persisted check states, completion bar, and reset action. |
| 9 | `GlossaryScreen` | Offers a searchable A–Z dictionary of plain-language refund and dispute terms with expandable definitions. |
| 10 | `TemplatesScreen` | Displays structured refund request message templates with scenario tags and one-tap copy-to-clipboard feedback. |
| 11 | `BookmarksScreen` | Collects all user-bookmarked topics in one view with quick navigation and a clear empty state. |
| 12 | `SettingsScreen` | Provides Light/Dark/System theme mode selection, reset-progress confirmation dialog, disclaimer, and app version info. |

---

## 7. Bottom Navigation

A single persistent Material 3 `NavigationBar` hosts 4 top-level destinations inside `AppShell` (preserving tab state with `IndexedStack`). Secondary screens open via `Navigator.push` cleanly on top of the shell.

| Tab # | Label | Unselected Icon | Selected Icon | Root Screen |
|---|---|---|---|---|
| 1 | **Home** | `Icons.home_outlined` | `Icons.home` | `HomeScreen` |
| 2 | **Learn** | `Icons.menu_book_outlined` | `Icons.menu_book` | `TopicsListScreen` |
| 3 | **Quiz** | `Icons.quiz_outlined` | `Icons.quiz` | `QuizHubScreen` |
| 4 | **Reference** | `Icons.fact_check_outlined` | `Icons.fact_check` | `ReferenceHubScreen` |

---

## 8. Data Models

All models are immutable plain Dart classes with `fromJson` / `toJson` (where persisted) and `copyWith` helpers — zero code-generation required to keep builds fast and predictable.

| Model | Key Fields | Purpose |
|---|---|---|
| `RefundTopic` | `id`, `title`, `category`, `summary`, `readMinutes`, `keyPoints: List<String>`, `examples: List<TopicExample>`, `redFlags: List<String>`, `iconName` | Static educational guide for one refund awareness topic. |
| `TopicExample` | `title`, `scenario`, `recommendedAction`, `avoidAction` | Plain-language "Do / Don't" real-world refund scenario inside a topic. |
| `QuizQuestion` | `id`, `topicId`, `prompt`, `options: List<String>`, `correctIndex`, `explanation` | Multiple-choice question tied to a specific topic (also usable in mixed quiz). |
| `QuizAttempt` | `id`, `quizTitle`, `topicId?`, `score`, `total`, `completedAt: DateTime`, `selectedAnswers: Map<String, int>` | Persisted history record of a finished quiz session. |
| `ChecklistItem` | `id`, `phase`, `title`, `detail`, `order` | Static step entry in the refund action checklist. |
| `GlossaryTerm` | `id`, `term`, `definition`, `example` | Plain-language dictionary term for quick reference. |
| `MessageTemplate` | `id`, `title`, `scenario`, `subject`, `body` | Copy-ready refund request template with `[placeholder]` fields. |
| `RefundTip` | `id`, `title`, `body`, `category` | Concise everyday awareness tip featured on Home & Reference. |
| `AppState` / `UserProgress` | `completedTopicIds: Set<String>`, `bookmarkedTopicIds: Set<String>`, `checkedStepIds: Set<String>`, `quizAttempts: List<QuizAttempt>`, `themeMode: ThemeMode` | Complete user-specific state persisted offline in local storage. |

---

## 9. Offline-First Storage Approach

- **Read-only educational content** (topics, examples, quiz bank, checklist items, glossary, templates, tips) is bundled directly in Dart constant data files under `Source-Code/lib/data/seed/`. Zero network calls, instant startup, works identically on Android and Web.
- **Mutable user progress** is persisted locally using `shared_preferences` (supports Android & Web out of the box with zero native database setup issues):
  - `refundia.completed_topics` → `List<String>`
  - `refundia.bookmarked_topics` → `List<String>`
  - `refundia.checked_checklist_ids` → `List<String>`
  - `refundia.quiz_attempts` → JSON-encoded `List<String>` (capped to latest 50 attempts)
  - `refundia.theme_mode` → `String` (`system` | `light` | `dark`)
- **State management:** Lightweight `ChangeNotifier` controller (`AppController`) provided down the tree via `ListenableBuilder` / `InheritedNotifier` — zero heavy third-party state boilerplate, easy to unit-test with in-memory/mock storage.
- **No external backend, no API keys, no login, no telemetry.**

---

## 10. Material 3 Light and Dark Themes

- **Framework:** `ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(...))`
- **Brand Seed Color:** Trustworthy teal-indigo palette — calm, approachable, clear consumer-guidance aesthetic:
  - Seed Color: `#0F766E` (Deep Teal — clarity, fairness, financial trust)
  - Secondary Accent: `#D97706` (Warm Amber — highlights, tips, caution/red-flag cues)
  - Error / Alert: Material 3 semantic error role (distinct "Avoid" / red-flag states)
  - Success: `#15803D` (light) / `#4ADE80` (dark) for completed topics, checked steps, and correct answers
- **Light Theme:** Warm neutral surface (`#F6F8F8`), elevated white cards with subtle tonal outlines, high-contrast dark slate ink (`#0F172A`).
- **Dark Theme:** Deep cool slate surface (`#0D1514`), tonal dark containers (`#162221`), crisp light ink (`#ECFDF5` / `#E2E8F0`), softened semantic accents for comfortable low-light reading.
- **Component Styling:** Rounded cards (`BorderRadius.circular(16)`), spacious `16dp` outer padding, `FilledButton` / `OutlinedButton` with `12dp` radius, clean `NavigationBar` indicator pill, accessible tap targets (`>= 48dp`).
- **Typography:** Clear Material 3 text scale (`display/headline/title/body/label`) with generous line height (`1.45`–`1.5`) for effortless plain-language reading.
- **Theme Mode:** Defaults to `ThemeMode.system`; user can override to `Light`, `Dark`, or `System` in `SettingsScreen` (persisted immediately).

---

## 11. Complete `lib/` Folder Structure

All Flutter source lives under `Source-Code/lib/` (tests under `Source-Code/test/`).

```text
Source-Code/
  pubspec.yaml
  lib/
    main.dart
    app.dart
    core/
      constants/
        app_constants.dart
        storage_keys.dart
      theme/
        app_colors.dart
        app_theme.dart
      utils/
        clipboard_helper.dart
        date_formatter.dart
    data/
      models/
        glossary_term.dart
        message_template.dart
        quiz_attempt.dart
        quiz_question.dart
        refund_tip.dart
        refund_topic.dart
        topic_example.dart
        user_progress.dart
        checklist_item.dart
      seed/
        checklist_seed.dart
        glossary_seed.dart
        quiz_seed.dart
        templates_seed.dart
        tips_seed.dart
        topics_seed.dart
      services/
        local_storage_service.dart
      repositories/
        refundia_repository.dart
    state/
      app_controller.dart
      quiz_session_controller.dart
    widgets/
      empty_state_view.dart
      progress_summary_card.dart
      search_input_field.dart
      section_header.dart
      topic_card.dart
    screens/
      shell/
        app_shell.dart
      home/
        home_screen.dart
      topics/
        topics_list_screen.dart
        topic_detail_screen.dart
      quiz/
        quiz_hub_screen.dart
        quiz_session_screen.dart
        quiz_result_screen.dart
      reference/
        reference_hub_screen.dart
        checklist_screen.dart
        glossary_screen.dart
        templates_screen.dart
      bookmarks/
        bookmarks_screen.dart
      settings/
        settings_screen.dart
  test/
    unit/
      app_controller_test.dart
      local_storage_service_test.dart
      models_serialization_test.dart
      quiz_session_controller_test.dart
      refundia_repository_test.dart
    widget/
      app_shell_navigation_test.dart
      home_screen_test.dart
      topics_flow_test.dart
      quiz_flow_test.dart
      reference_flow_test.dart
      settings_theme_test.dart
```

---

## 12. Milestones (M1 – M6)

Each milestone produces a compiling, tested, commit-ready app increment and captures one real Chrome screenshot into `assets/screenshots/`.

| Milestone | Scope / Deliverable | Primary Screens | Screenshot Target | Verification |
|---|---|---|---|---|
| **M1** | Material 3 light/dark theme, domain models, offline storage service, repository, 4-tab `AppShell`, and `HomeScreen` dashboard. | `AppShell`, `HomeScreen` | `01-home-dashboard.png` | `flutter analyze` + `flutter test` |
| **M2** | Bundled 8-topic dataset, searchable/filterable `TopicsListScreen`, and full `TopicDetailScreen` with completion & bookmarks. | `TopicsListScreen`, `TopicDetailScreen` | `02-topics-detail.png` | `flutter analyze` + `flutter test` |
| **M3** | Bundled 32+ question quiz bank, `QuizHubScreen`, interactive `QuizSessionScreen` with explanations, and `QuizResultScreen` with persisted history. | `QuizHubScreen`, `QuizSessionScreen`, `QuizResultScreen` | `03-quiz-session.png` | `flutter analyze` + `flutter test` |
| **M4** | Bundled reference content, `ReferenceHubScreen`, persisted interactive `ChecklistScreen`, and searchable `GlossaryScreen`. | `ReferenceHubScreen`, `ChecklistScreen`, `GlossaryScreen` | `04-reference-checklist.png` | `flutter analyze` + `flutter test` |
| **M5** | Copy-ready `TemplatesScreen`, unified `BookmarksScreen`, and `SettingsScreen` with persisted theme switcher & progress reset. | `TemplatesScreen`, `BookmarksScreen`, `SettingsScreen` | `05-templates-bookmarks.png` | `flutter analyze` + `flutter test` |
| **M6** | Responsive layout, accessibility semantics, empty-state polish, dark-mode visual refinement, and full unit/widget test suite. | All screens (dark mode & polish) | `06-dark-mode-polish.png` | `flutter analyze` + `flutter test` |

---

## 13. Complete 25-Prompt Mapping

| Prompt | Phase / Milestone | Concrete Deliverable |
|---|---|---|
| **01** | Setup (Step 1) | Read-only repository audit, tool check, baseline commit (`2e35a77` / `8177a30`) — **Done** |
| **02** | Planning (Step 2) | `IMPLEMENTATION_PLAN.md` at repository root — **Current** |
| **03** | Skeleton (Step 3) | Initialize Flutter project in `Source-Code/` (`refundia`, `com.example.refundia`, `android,web`) and configure `pubspec.yaml` (`shared_preferences`) |
| **04** | Skeleton (Step 3) | Create full `lib/` folder & stub file skeleton matching Section 11, verify tree & compiling build |
| **05** | **M1** | Implement `AppColors`, `AppTheme` (Material 3 light & dark), `AppConstants`, and `StorageKeys` |
| **06** | **M1** | Implement all domain data models in `lib/data/models/` with `copyWith` and JSON serialization |
| **07** | **M1** | Implement `LocalStorageService` (`shared_preferences`), `RefundiaRepository`, and `AppController` |
| **08** | **M1** | Implement 4-tab `AppShell` (`NavigationBar`), `HomeScreen`, `ProgressSummaryCard` — capture `01-home-dashboard.png` |
| **09** | **M2** | Author bundled `topics_seed.dart` (8 plain-language topics, key points, examples, red flags) and `tips_seed.dart` |
| **10** | **M2** | Implement `TopicsListScreen` with `SearchInputField`, category filter chips, badges & bookmark toggle |
| **11** | **M2** | Implement `TopicDetailScreen` with structured sections, mark-as-completed persistence & topic quiz launch — capture `02-topics-detail.png` |
| **12** | **M3** | Author bundled `quiz_seed.dart` (32+ MCQs across all 8 topics with explanations) and `QuizSessionController` |
| **13** | **M3** | Implement `QuizHubScreen` with accuracy summary, topic quizzes, mixed quiz card & recent attempt history |
| **14** | **M3** | Implement `QuizSessionScreen` & `QuizResultScreen` with instant feedback, review list & persistence — capture `03-quiz-session.png` |
| **15** | **M4** | Author bundled `checklist_seed.dart` (phased refund steps) and `glossary_seed.dart` (plain-language terms) |
| **16** | **M4** | Implement `ReferenceHubScreen` with quick-reference directory cards & searchable quick tips |
| **17** | **M4** | Implement interactive `ChecklistScreen` with persisted checkboxes, progress indicator & reset action — capture `04-reference-checklist.png` |
| **18** | **M4** | Implement searchable `GlossaryScreen` with filter & expandable plain-language definitions |
| **19** | **M5** | Author bundled `templates_seed.dart` and implement `TemplatesScreen` with copy-to-clipboard feedback |
| **20** | **M5** | Implement `BookmarksScreen` unifying saved topics with clear empty state & direct navigation |
| **21** | **M5** | Implement `SettingsScreen` with persisted Light/Dark/System theme mode, reset-progress dialog & disclaimer — capture `05-templates-bookmarks.png` |
| **22** | **M6** | Responsive layout pass (mobile & web widths), accessibility semantics, empty states & cross-tab state sync |
| **23** | **M6** | Dark-mode visual polish & complete unit + widget test suite (`flutter analyze`, `flutter test`) — capture `06-dark-mode-polish.png` |
| **24** | Release (Step 5) | Build release APK & AAB (`apk/refundia-1.0.0.apk`, `apk/refundia-1.0.0.aab`), report sizes (do not commit binaries) |
| **25** | Release (Step 5) | Final `flutter analyze` & `flutter test`, Windows keylogger status check, final report & closing checkpoint |

> **Commit cadence note:** Under the two-commit checkpoint workflow (primary commit + `docs(changelog): record progression for <hash>`), completing all 25 prompts comfortably exceeds the 20-commit target with genuine, meaningful increments and zero empty/no-op commits.

---

## 14. Screenshot Targets

All screenshots are saved sequentially under `assets/screenshots/` from a real running Chrome build (`flutter run -d chrome --web-port=8080`) and referenced in the matching `CHANGELOG.md` entry. If capture ever fails, the changelog records `"screenshot not captured"` rather than fabricating or reusing an older image.

| # | File Path | Milestone | Prompt | What It Shows |
|---|---|---|---|---|
| 1 | `assets/screenshots/01-home-dashboard.png` | M1 | Prompt 08 | Material 3 Home dashboard, progress card, daily tip, quick actions & 4-tab `NavigationBar`. |
| 2 | `assets/screenshots/02-topics-detail.png` | M2 | Prompt 11 | Topic detail view with plain-language explanation, key takeaways, examples, red flags & completion toggle. |
| 3 | `assets/screenshots/03-quiz-session.png` | M3 | Prompt 14 | Active concept quiz session showing question options, instant feedback & explanation card. |
| 4 | `assets/screenshots/04-reference-checklist.png` | M4 | Prompt 17 | Phased interactive refund checklist with checked steps & progress bar inside Reference flow. |
| 5 | `assets/screenshots/05-templates-bookmarks.png` | M5 | Prompt 21 | Refund request message templates / settings & bookmark capabilities (light theme). |
| 6 | `assets/screenshots/06-dark-mode-polish.png` | M6 | Prompt 23 | Final polished Material 3 dark theme view verifying contrast, spacing & typography. |

---

## 15. Testing Strategy

At the end of every coding prompt and every milestone (`M1`–`M6`), run inside `Source-Code/`:

1. **Static Analysis:** `flutter analyze` — target: **0 errors**, address any warnings/lints cleanly.
2. **Automated Tests:** `flutter test` — target: **all tests passing**, real output pasted in chat.
3. **Unit Tests (`test/unit/`):**
   - `models_serialization_test.dart` — round-trip `toJson` / `fromJson` for persisted models (`QuizAttempt`, `UserProgress`).
   - `local_storage_service_test.dart` — mock `SharedPreferences` reads/writes, missing-key defaults, reset clearing, attempt history cap.
   - `refundia_repository_test.dart` — seed integrity (unique IDs, valid `topicId` references for all quiz questions, non-empty fields).
   - `app_controller_test.dart` — mark topic complete, toggle bookmark, toggle checklist item, record quiz attempt, switch theme mode, reset progress.
   - `quiz_session_controller_test.dart` — answer selection, lock-after-answer feedback, score calculation, completion detection, retry reset.
4. **Widget Tests (`test/widget/`):**
   - `app_shell_navigation_test.dart` — switching all 4 `NavigationBar` tabs preserves state.
   - `home_screen_test.dart` — renders progress summary, tip card, and quick-action navigation.
   - `topics_flow_test.dart` — search filtering, category chip filtering, opening topic detail, toggling bookmark/complete.
   - `quiz_flow_test.dart` — launching a quiz, selecting an option, verifying explanation appears, completing and viewing result screen.
   - `reference_flow_test.dart` — opening checklist, toggling items & verifying progress update, searching glossary terms.
   - `settings_theme_test.dart` — switching Light/Dark mode updates app theme, reset dialog cancels/confirms safely.
5. **Release Build Verification (Prompt 24):**
   - `flutter build apk --release` → copy to `apk/refundia-1.0.0.apk` (verify size, keep untracked).
   - `flutter build appbundle --release` → copy to `apk/refundia-1.0.0.aab` (verify size, keep untracked).

---

## 16. Technical Risks & Open Questions

| Risk / Question | Impact | Mitigation |
|---|---|---|
| **Python missing on host machine** | `update_changelog.py` helper cannot be invoked via `python`. | Update `CHANGELOG.md` directly following `SKILL.md` format (exact same structure), or user may install Python 3 later if desired. |
| **Android toolchain / Gradle / Java compatibility** | Release APK/AAB build (Prompt 24) may fail if Android SDK, JDK, or Gradle versions mismatch Flutter `3.50.3`. | Verify early during Prompt 03 (`flutter doctor` check) without modifying system config silently; report any missing component plainly. |
| **`adb` not on PATH & no Android device connected** | Cannot preview on physical Android device unless connected or added to PATH. | Use Chrome web preview (`flutter run -d chrome --web-port=8080`) and build release APK/AAB via Flutter CLI. |
| **Whole-screen Chrome screenshot capture** | PowerShell screen capture grabs the entire primary display, including overlapping windows. | Keep Chrome focused & maximized during screenshot prompts; if capture fails, record `"screenshot not captured"` honestly. |
| **Jurisdictional variance in refund rights** | Statutory refund timelines/rights differ by country (e.g., India, EU, UK, US). | Write plain-language, jurisdiction-neutral awareness guidance + explicit non-legal-advice disclaimer in `SettingsScreen` / `ReferenceHubScreen`. |
| **Leftover `Common-Template/` directory** | Running `git add .` would accidentally stage `Common-Template/` as an embedded git repo. | Keep `Common-Template/` untouched per instruction and always stage explicit paths only. |
| **Keylogger status / existing locked log** | `2026-12-24__12-00-42.log` remains locked inside `Common-Template/setup/keylogger/Windows/logs/`. | Do not force-kill, build, or execute the keylogger unprompted; perform a read-only `check.ps1` status check in Prompt 25. |
| **Large APK/AAB binary sizes** | Committing 50 MB+ release binaries triggers GitHub warnings/limits. | Copy outputs to `apk/` for local reporting only; do not commit `.apk` or `.aab` unless explicitly requested. |
| **Web clipboard restrictions** | `Clipboard.setData` works on HTTPS / `localhost`, but can vary in restricted browser contexts. | Wrap clipboard calls in `clipboard_helper.dart` with graceful error handling and SnackBar confirmation/fallback. |

### Open Questions for User Approval
1. Are the **8 refund awareness topics** and **4 bottom navigation tabs** (`Home`, `Learn`, `Quiz`, `Reference`) approved as planned?
2. Is **teal-indigo (`#0F766E`) + warm amber (`#D97706`)** good for the Material 3 brand palette, or do you prefer another seed color?
3. Is **general, jurisdiction-neutral educational content** (with a non-legal-advice disclaimer) preferred, or would you like examples tailored to a specific country (e.g., India consumer protection)?
4. Is `com.example.refundia` fine as the Android package ID?
