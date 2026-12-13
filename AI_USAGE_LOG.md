# AI Usage Log — Notice 101

> **Tool used:** Google Antigravity (AI pair-programming assistant)  
> **Workflow note:** Prompts were written interactively in English and Bangla during development and are logged below in clean, natural English in exact chronological order. Every generated file, state transition, test, and visual render was reviewed, audited, and verified on an iPhone 17 Pro simulator before committing.

---

### Prompt 1 — Brief Analysis Before Coding
> "They sent me this assessment brief (`Assessment_Brief.pdf`). Don't write any code yet — first explain what is required and how I can deliver the strongest implementation."

- **My review & decision:** Confirmed all must-haves, 4 required screen states, bonus items, mock API contract, and deliverables before scaffolding anything.

---

### Prompt 2 — Architecture & Implementation Plan
> "Let's build this project making sure 100% of the requirements are fulfilled. Walk me through your step-by-step plan first."

- **My review & decision:** Agreed on feature-first Clean Architecture (`features/notices/{data,domain,presentation}`) with strict layer boundaries and zero data imports in presentation/domain.

---

### Prompt 3 — Aligning with My Production Codebase
> "Check my existing production app (`tixe_app`) first so we follow the same production-grade structure and code quality."

- **My review & decision:** Kept consistent patterns across ThemeExtensions, Riverpod codegen, GoRouter, Dio interceptors, and clean separation of concerns.

---

### Prompt 4 — Avoiding Over-Engineering (GraphQL & Pagination Check)
> "Would it make sense to use GraphQL, pagination, or similar extra techniques here? Just tell me honestly before we code."

- **My review & decision:** Decided against GraphQL and artificial pagination to keep the solution KISS/YAGNI and faithful to the brief's fixed 12-item REST mock contract.

---

### Prompt 5 — Haptics & Incremental Commit Strategy
> "Let's add subtle HapticFeedback (without any extra package) on notice tap, swipe, and Mark all read so the app feels like a real product. Divide the features into small, clean commits and explain the plan first."

- **My review & decision:** Adopted Flutter's built-in `HapticFeedback` with safe error handling and atomic feature-by-feature commits.

---

### Prompt 6 — Engineering Standards & State Management Details
> "Before starting, explain everything in detail: proper toast feedback, haptic feel, SOLID, DRY, KISS, repository pattern, OOP structure, and the best state management setup with Riverpod."

- **My review & decision:** Verified Riverpod 3 codegen (`@Riverpod`), sealed `NoticeFailure` / `NoticeFeedbackEvent`, typed floating `AppToast`, and abstract `NoticeRepository` bound in `main.dart`.

---

### Prompt 7 — Testing, Dio Interceptor, 4 States & Connectivity
> "Double-check the PDF carefully. Add pixel-exact golden tests, integration/unit/widget tests, a Dio interceptor, all 4 screen states (loading, success, empty, error), and proper `connectivity_plus` offline handling."

- **My review & decision:** Enforced real connectivity checks inside `NoticeDioInterceptor` + `NoticeMockAdapter`, 8 pixel-exact 0px golden tests, unit/widget tests, and full E2E/integration tests.

---

### Prompt 8 — Phase-by-Phase Execution & Production Quality Bar
> "Let's finish and verify each phase individually instead of batching everything at once — start with Phase 1. Keep the code production-grade: no UI freezes, handle UI/API/media/toast errors properly, build a smooth skeleton effect, and focus on readability, optimization, and maintainability."

- **My review & decision:** Stepped through Phases 1–6 sequentially, verifying `flutter analyze`, formatting, and tests after each layer (Bootstrap → Theme → L10n → Core → Domain → Mock JSON → Local Storage → Dio & Repository).

---

### Prompt 9 — API Handling & Stale-While-Revalidate (SWR) Review
> "How are the APIs being handled right now? In production we usually do Stale-While-Revalidate (show cached data in 0ms on launch, revalidate in the background, and update the UI via local storage stream). Are we maintaining that here?"

- **My review & decision:** Discussed the explicit spec trade-off: serving cached notices in `0ms` would hide the brief's required **5-second skeleton loading state** and mask the **offline Error State**. Decided to keep runtime behavior 100% compliant with the brief while persisting bidirectional read/unread flags across restarts, and documented the SWR production upgrade path in `README.md`.

---

### Prompt 10 — Completing Presentation, Routing & Test Suite
> "Follow the PDF behavior strictly and explain the SWR trade-off clearly in `README.md`. Now proceed with the remaining phases: Riverpod notifier, UI widgets, screen, GoRouter DI, and full tests."

- **My review & decision:** Verified Riverpod 3's `@Riverpod(retry: _noAutoRetry)` fix so one-shot simulated errors stay visible until the user taps `Retry`, and confirmed Golden inspection caught AppBar crowding on narrow screens.

---

### Prompt 11 — Live Simulator Verification
> "Run the app on the simulator so I can test all flows interactively."

- **My review & decision:** Verified the app live on iPhone 17 Pro Simulator with zero runtime errors.

---

### Prompt 12 — Full Module-by-Module QA & Debugging Audit
> "Now act as a QA debugger and tester — go through every single module (toast, media/attachments, state, concurrency, UI edge cases) and report even the tiniest bugs you find."

- **My review & decision:** Caught and reviewed real edge cases across modules: Dark Mode swipe foreground contrast (`1.79:1`), save-fail rollback leaving the card expanded, concurrent `markAllAsRead` vs single-save race, stale 5s initial load overwrite, ghost read card on the Unread tab, `Unread + Category` combined empty copy, idempotent swipe `UNDO`, empty-host URL validation, time formatter range bounds, duplicate screen-reader title reading, and real-device integration test shimmer timeout.

---

### Prompt 13 — Auditing Debug Sheet Scope Against the PDF
> *(Shared screenshot of Preferences & Test Controls sheet)* "Were all of these switches actually asked for in the PDF?"

- **My review & decision:** Verified each control against Pages 2–3 of the brief (Language, Dark Mode, `Fail next load once`, `Fail next save once` are directly specified; `Return empty list once`, `5s/0.5s` delay toggle, and `Reset` make deterministic review and recording effortless without code edits). Also spotted the `EN`/`বাংলা` button styling contrast against the primary `Done` CTA.

---

### Prompt 14 — Bug Fixes, Custom Launcher Icon & Native Splash Screen
> "Fix all the audit bugs without breaking any existing features. Add a Flutter native splash screen and custom launcher icon relevant to Notice 101's EdTech motive, and tell me which screenshots and walkthrough flow to capture."

- **My review & decision:** Verified all fixes + new regression tests (`48/48 tests passing`, `0px` updated rollback golden matching Wireframe #3), custom Light/Dark native splash (`FlutterNativeSplash.preserve/remove` + Android 12 safe zone), and Android Adaptive + iOS launcher icon.

---

### Prompt 15 — Final Live Device Testing & Media Capture
> "Run the app again on the simulator so I can verify the fixes, splash screen, and launcher icon, and record the final screenshots and demo video."

- **My review & decision:** Manually tested every light/dark, English/Bangla, rollback, empty, error, and attachment flow on iPhone 17 Pro Simulator, capturing 13 screenshots and a 1m 14s walkthrough recording.

---

### Prompt 16 — Finalizing README Gallery, Direct Video Link & AI Usage Log
> "Add all 13 screenshots and my direct Google Drive demo video link (`1m 14s`) to `README.md`, add this honest AI usage log, and verify the repo is clean and ready for submission."

- **My review & decision:** Confirmed all 14 embedded README image paths exist, zero analyzer/format issues, 48/48 passing tests, and clean Git history on `main`.
