# Refundia

**Application Name:** Refundia  
**Application ID:** `com.example.refundia`  
**Version:** `1.0.0+1`  
**Platform:** Flutter (Android & Web) — 100% Offline-First

---

## 1. Application Name
**Refundia** — A plain-language refund awareness, interactive guidance, and consumer-rights education mobile application.

---

## 2. Application ID
`com.example.refundia` (configured in `Source-Code/android/app/build.gradle.kts`).

---

## 3. Problem Statement
Many people are unsure about their rights or the correct steps related to refund awareness. Consumers frequently encounter damaged deliveries, failed UPI debits, duplicate card charges, or unwanted subscriptions without knowing what evidence to preserve or how to escalate. Refundia explains refund awareness in plain language and organizes key points, examples, and practical guidance in one offline-first app.

---

## 4. Application Outcome
Users can understand refund awareness through topic-specific explanations and real-world examples, test key concepts with interactive quizzes and analytics, and access a concise offline reference (checklist, glossary, FAQs, and guidance workflow) whenever needed.

---

## 5. Application Features
- **Splash & 5-Step Onboarding:** Introduces Refundia's offline-first capabilities with `Skip` and `Get Started` actions, persisted locally with no mandatory login.
- **Home Dashboard:** Welcome banner, global search shortcut, real-time learning progress bar, Continue Learning card, Featured Learning Topics, Quiz & Quick Reference shortcuts, Recently Viewed Topics, and Daily Refund Awareness Tip.
- **5-Destination Responsive Shell:** Mobile `NavigationBar` (`< 720px`) and Tablet/Web `NavigationRail` (`>= 720px`) for **Home**, **Learn**, **Quiz**, **Reference**, and **Settings**, preserving tab state via `IndexedStack`.
- **10 India-Focused Learning Categories & Detailed Topic Guides:** Covers Refund Basics, Online Shopping Refunds, Product Returns, UPI Refund Awareness, Digital Payment Refunds, Bank Transaction Disputes, Subscription Cancellations, Travel and Booking Refunds, Consumer Rights Awareness, and Complaint & Escalation Guidance. Each topic includes Introduction, Simple Explanation, Why It Matters, Step-by-Step Guidance, Practical Example (Do/Avoid), Common Mistakes, Important Reminders, Related Topics, Source References, and Last Updated date.
- **Interactive Refund Guidance Workflow:** Structured local decision engine (`RefundGuidanceEngine`) evaluating Purchase Type, Payment Method, Problem Type, and Current Refund Status into tailored next steps, documents to preserve, evidence checklist, complaint channels, and escalation info.
- **Offline Global Search:** Case-insensitive live search across categories, topics, FAQs, terminology, and reference items with search suggestions, persisted recent searches, and clear/empty states.
- **Bookmarks & Recently Viewed:** Locally persisted saved topics and recently viewed history with direct reopen navigation and empty states.
- **Quiz Engine & Learning Analytics:** 14+ unambiguous 4-option MCQs across topics, instant answer validation, plain-language explanations, topic-wise score breakdown, suggested topics for improvement, and persisted attempt history.
- **Learning Progress Dashboard:** Real local metrics (topics completed, topics in progress, quiz attempts, average quiz score, bookmarked & recently visited counts) with confirmed Reset Progress.
- **Quick Reference Centre & FAQ Module:** Searchable expandable cards for Refund Terminology, Evidence Preservation Checklist, Payment Guidance, Complaint Information, Official Indian Consumer Resources (NCH 1915, RBI CMS, NPCI, E-Daakhil), and categorized FAQs.
- **Settings & Privacy:** Material 3 Light/Dark/System theme switcher, Text Size selector (`Compact`, `Standard`, `Large`), confirmed Clear Quiz History & Clear Learning History, Privacy Policy, About Refundia, and Educational Disclaimer.

---

## 6. Target End Users
- **Everyday online and retail shoppers** handling damaged, defective, late, or wrong-item deliveries.
- **Digital payment & UPI users in India** learning how to track UTR/RRN numbers, failed debits, and bank disputes.
- **Students and young adults** building practical consumer-rights habits and evidence-preservation skills.
- **Anyone preparing a refund request** who needs a concise offline reference without sign-up or ads.

---

## 7. Technical Architecture
- **Presentation (`lib/screens/`, `lib/widgets/`):** Stateless/stateful Material 3 views constrained to `maxContentWidth = 840` for mobile, tablet, and web.
- **State Management (`lib/state/`):** Lightweight `AppController` (`ChangeNotifier`) exposed via `AppScope` (`InheritedNotifier`), plus `QuizSessionController` for active quiz sessions.
- **Domain & Services (`lib/data/models/`, `lib/data/services/`):** Immutable data models, `LocalStorageService` (`SharedPreferences` with `schemaVersion = 1` and `StorageException` handling), `RefundGuidanceEngine`, and `GlobalSearchService`.
- **Repository & Seed Data (`lib/data/repositories/`, `lib/data/seed/`):** `RefundiaRepository` separating read-only bundled educational content from mutable local user state.
- **Core (`lib/core/`):** `AppConstants`, `StorageKeys`, `AppException`, `AppRouter`, `AppColors`, and `AppTheme` (Material 3 light & dark).

---

## 8. Technical Flow
1. **Startup & Initialization:** `main()` initializes `LocalStorageService` (`SharedPreferences`) and `AppController`, loading persisted `UserProgress` (completed topics, bookmarks, checklist, quiz attempts, recent searches, recently viewed, theme, text scale, onboarding status).
2. **Routing:** `RefundiaApp` launches `/splash` via `AppRouter.onGenerateRoute`, transitioning to `/onboarding` (first run) or `/` (`AppShell`).
3. **User Interaction & Logic:** UI widgets dispatch actions to `AppController` (e.g., `toggleBookmark`, `toggleTopicCompleted`, `recordQuizAttempt`, `setThemeMode`), which updates immutable `UserProgress`, notifies listeners, and persists to `SharedPreferences` (rolling back with an error banner if storage fails).
4. **Offline Operation:** All educational content is bundled in `lib/data/seed/`; zero network calls, zero login, and zero sensitive payment data collection.

---

## 9. Technologies
- **Framework:** Flutter `3.50.3` (Channel `stable`, Dart `3.14.3`)
- **UI:** Material 3 (`material_ui`)
- **Local Persistence:** `shared_preferences` (`^2.5.6`)
- **Testing:** `flutter_test` (unit + widget + responsive/accessibility tests)

---

## 10. Screenshots
Development screenshots captured in `assets/screenshots/`:
- `assets/screenshots/01-home-dashboard.png` — M1 Home Dashboard
- `assets/screenshots/02-home-dashboard-m2.png` — M2 Home Dashboard with Topics & Recent Tracking
- `assets/screenshots/03-learning-categories.png` — 10 India-Focused Learning Categories
- `assets/screenshots/04-topic-detail.png` — Detailed Offline Topic Guide
- `assets/screenshots/05-quiz-engine.png` — Interactive Quiz Engine
- `assets/screenshots/06-reference-centre.png` — Searchable Offline Reference Centre

---

## 11. Installation & Running Instructions
```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080   # Web preview
flutter run                              # Connected Android device / emulator
```

---

## 12. Testing Results
- **`flutter analyze`:** `No issues found!`
- **`flutter test`:** `39/39` unit and widget tests passed.

---

## 13. APK Information
- **Path:** `apk/refundia-1.0.0.apk`
- **Size:** `51,076,713 bytes` (`48.71 MB`)
- **Status:** Built via `flutter build apk --release` (kept local, not committed to Git).

---

## 14. AAB Information
- **Path:** `apk/refundia-1.0.0.aab`
- **Size:** `50,768,328 bytes` (`48.42 MB`)
- **Status:** Built via `flutter build appbundle --release` (kept local, not committed to Git).

---

## 15. GitHub Repository Information
- **Remote (`origin`):** `https://github.com/diksha26j24/refundai.git`
- **Branch:** `main`

---

## 16. Privacy & Educational Disclaimer
- **Privacy:** Refundia operates 100% offline. It never collects personal accounts, OTPs, UPI PINs, passwords, or card security codes, and sends no telemetry or analytics to external servers.
- **Educational Disclaimer:** Refundia provides general educational awareness and practical best practices — not legal advice. Actual refund eligibility and timelines depend on the specific transaction, provider, and applicable rules.

---

## 17. References
- National Consumer Helpline (NCH): `1915` / `consumerhelpline.gov.in`
- RBI Integrated Ombudsman Scheme (CMS): `cms.rbi.org.in`
- NPCI UPI Dispute Redressal: `npci.org.in`
- E-Daakhil Consumer Portal: `edaakhil.nic.in`
