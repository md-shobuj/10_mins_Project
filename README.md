<div align="center">
  <img src="assets/branding/splash_logo.png" alt="Notice 101 App Icon" width="96" />
  <h1>Notice 101</h1>
  <p>
    A calm, accessible, bilingual (<strong>English &amp; বাংলা</strong>) single-screen school notice board built with
    <strong>Flutter</strong>, <strong>Dart 3</strong>, <strong>Riverpod 3 Codegen</strong>, <strong>GoRouter</strong>,
    <strong>Dio (Interceptor + Mock Adapter)</strong>, <strong>Freezed</strong>, and <strong>EasyLocalization</strong>.
  </p>
  <p>
    <a href="https://drive.google.com/file/d/1375xWzOj0XTqiXA80AEd2uA4_1Qz6nJi/view?usp=sharing">
      <strong>&#9654;&#65039; Watch Screen Recording Demo (1m 14s — Google Drive)</strong>
    </a>
  </p>
</div>

---

## Demo & Real-Device Screenshots (iPhone 17 Pro)

> **Screen Recording Demo (1m 14s):** [Watch Full App Walkthrough on Google Drive](https://drive.google.com/file/d/1375xWzOj0XTqiXA80AEd2uA4_1Qz6nJi/view?usp=sharing)

### 1. Launch, Loading & Core Notice Board Flow (Light Mode — English)

| Native Splash | Loading Skeleton (5s) | Notices List (Unread vs Read) | In-Place Expand & Attachment |
| :---: | :---: | :---: | :---: |
| <img src="docs/media/01_splash_screen.png" alt="Native Splash Screen" width="210" /> | <img src="docs/media/02_loading_skeleton.png" alt="Loading State Skeleton" width="210" /> | <img src="docs/media/03_notices_light_en.png" alt="Notices List Light Mode" width="210" /> | <img src="docs/media/04_notice_expanded_attachment.jpg" alt="Notice Opened In Place with Attachment Chip" width="210" /> |

### 2. Rollback, Empty, Error & Deterministic Reviewer Controls

| Save Failed Rollback + Retry | Empty State (`No notices yet`) | Unread Caught Up + Toast | Offline / Load Error + Retry |
| :---: | :---: | :---: | :---: |
| <img src="docs/media/05_save_failed_rollback.png" alt="Save Failed Rollback Toast" width="210" /> | <img src="docs/media/06_empty_no_notices.png" alt="Empty State No Notices Yet" width="210" /> | <img src="docs/media/07_empty_all_caught_up.png" alt="Unread Filter All Caught Up" width="210" /> | <img src="docs/media/08_error_state_en.png" alt="Error State with Retry" width="210" /> |

### 3. Preferences, Dark Mode & Bilingual (বাংলা) Support

| Preferences & Mock Controls | Dark Mode Error (বাংলা) | Unread Caught Up (বাংলা) | Notices & In-Place Expand (বাংলা Dark) |
| :---: | :---: | :---: | :---: |
| <img src="docs/media/09_preferences_and_debug_sheet.jpg" alt="Preferences and Mock Controls Sheet" width="210" /> | <img src="docs/media/10_error_state_dark_bn.png" alt="Dark Mode Error State in Bangla" width="210" /> | <img src="docs/media/11_caught_up_dark_bn.png" alt="All Caught Up Dark Mode Bangla" width="210" /> | <img src="docs/media/13_notice_expanded_dark_bn.png" alt="In-Place Notice Expansion Dark Mode Bangla" width="210" /> |

<details>
<summary>View Dark Mode Bangla Full Notices List Screenshot</summary>
<p align="center">
  <img src="docs/media/12_notices_dark_bn.png" alt="Dark Mode Bangla Notices List" width="240" />
</p>
</details>

---

## Implemented Scope & Requirement Coverage

| Area | Specification Requirement | Status & Implementation |
| :--- | :--- | :--- |
| **Single Screen** | Single screen, no separate detail screen (`go_router`) | Done — `/notices` bound via `appRouterProvider` (`lib/core/router/app_router.dart`) |
| **Mock REST API** | Repository + Dio Mock Adapter + 5s delay + 12 EN/BN notices | Done — `NoticeDioInterceptor` + `NoticeMockAdapter` (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, `POST /notices/read-all`) |
| **All 4 Screen States** | Loading (5s skeleton), Success, Empty (`No notices yet` & `You're all caught up`), Error + Retry | Done — verified visually on iPhone 17 Pro, in 8 pixel-exact 0px Goldens, and via live `connectivity_plus` offline detection |
| **Non-Color Unread Cues** | Obvious without color alone | Done — bold title typography, `"New"` pill badge, unread dot, thicker card border, high-contrast icon tile, and screen-reader `Semantics` |
| **Optimistic UI & Rollback** | Instant mark-read on expand, Mark all read, rollback + Retry toast, double-tap guard | Done — optimistic updates with `inFlightNoticeIds` & `isMarkingAll` guards, rollback collapse matching wireframe, floating `AppToast` with `RETRY`, zero raw errors |
| **Persistence** | Survives app restart + synchronized in-memory mock flags | Done — `NoticeLocalStorage` (`SharedPreferences` `Map<String, bool>`) with corrupted-JSON resilience |
| **Bilingual & Theme** | English & Bangla (`easy_localization`), Light & Dark from theme, zero hardcoded text/colors | Done — compile-time `LocaleKeys` (57/57 parity tested), `AppColorsExtension` (WCAG AA+ contrast including Dark Mode swipe) & `AppSpacingExtension` |
| **Bonus: Category Chips** | Filter by Exams, Classes, General | Done — combines cleanly with `All` / `Unread` and shows category-specific empty view when other categories still have unread notices |
| **Bonus: Swipe + Undo** | Swipe to toggle read/unread with Undo | Done — non-destructive snap-back `Dismissible`, idempotent `UNDO` toast (`setReadStateForUndo`), subtle `AppHaptics` |
| **Bonus: Attachment Chip** | Render attachment chip when notice has a validated link | Done — strict `http/https` + non-empty host validation, opens via `url_launcher` with localized failure fallback toast |
| **Native Branding** | Relevant launcher icon & zero-flash native splash | Done — custom Notice 101 icon (`flutter_launcher_icons`, Android adaptive + iOS) & Light/Dark splash (`flutter_native_splash`, Android 12+ & iOS with `preserve`/`remove`) |

---

## How to Run

### Prerequisites
- Flutter stable SDK (`3.41.x` / Dart `3.11+`)
- An iOS simulator, Android emulator, or physical mobile device

### Commands
```bash
# 1. Install dependencies
flutter pub get

# 2. (Optional) Regenerate Riverpod / Freezed / JSON files after edits
dart run build_runner build --delete-conflicting-outputs

# 3. Launch the app
flutter run

# 4. Run static analysis & formatting checks
flutter analyze
dart format --output=none --set-exit-if-changed .

# 5. Run the complete automated test suite (48 tests: Unit, Widget, Asset Parity, 8 Goldens, E2E)
flutter test

# 6. Run live device/emulator integration test
flutter test integration_test/notice_board_integration_test.dart
```

### Fast Reviewer Verification Guide (No Code Edits Required)
Tap the **tune/sliders icon** in the top-right AppBar to open **Preferences & Test Controls**:
- **Language (`বাংলা` / `EN`)** & **Dark mode**: Switch live between English/Bangla and Light/Dark themes (theme preference persists across restarts).
- **Fail next load once** → tap **Refresh now** (or pull to refresh) → triggers **Error State**, then resets automatically so **Retry** recovers cleanly.
- **Fail next save once** → tap an unread notice or **Mark all read** → triggers **Optimistic Rollback** (collapses back to unread) + floating **Retry** toast.
- **Return empty list once** → refresh → verifies the **"No notices yet"** Empty State.
- **5-second loading delay** → enabled by default per brief so skeleton loading is clearly visible for 5 seconds; toggle off for `0.5s` during rapid manual testing.
- **Reset saved read states** → clears local overrides and reloads the initial mock read flags.
- **Real Offline Test**: Turn off Wi-Fi/internet on the device/emulator → `NoticeDioInterceptor` (`connectivity_plus`) rejects requests cleanly into **Error State**; reconnect and tap **Retry** to recover.

---

## Architecture & Engineering Quality

Strict feature-first Clean Architecture (`features/notices/{data,domain,presentation}`):

```text
lib/
├── main.dart                     # Composition root (FlutterNativeSplash, EasyLocalization, ProviderScope DI)
├── app.dart                      # MaterialApp.router + cached Light/Dark ThemeData
├── core/
│   ├── debug/                    # Deterministic one-shot Mock API switches (zero random errors)
│   ├── l10n/                     # Compile-time safe LocaleKeys
│   ├── network/                  # ConnectivityService interface + connectivity_plus implementation
│   ├── router/                   # go_router configuration (/notices) with disposal hook
│   ├── storage/                  # SharedPreferences provider
│   ├── theme/                    # AppTheme, AppColorsExtension, AppSpacingExtension, AppThemeMode
│   └── ui/                       # AppToast (floating typed snackbar) & AppHaptics (zero-package haptics)
└── features/
    └── notices/
        ├── domain/               # @freezed Notice, enums, sealed NoticeFailure, abstract NoticeRepository
        ├── data/                 # NoticeDto, NoticeLocalStorage, NoticeDioInterceptor, NoticeMockAdapter, NoticeRepositoryImpl
        └── presentation/         # @riverpod NoticeBoardNotifier, @freezed state/events, NoticesScreen & modular widgets
```

- **Strict Layer Isolation:** Neither `domain/` nor `presentation/` imports anything from `data/`. `noticeRepositoryProvider` is declared in `domain/` and bound to `NoticeRepositoryImpl` in `main.dart`.
- **Automated Verification Pyramid (48 Tests + Device `integration_test`):**
  - **Unit Tests:** Theme extensions & Dark Mode WCAG AA swipe contrast, EN/BN localization key parity, `AppThemeMode` persistence, `MockDebugController`, `AppToast`, `Notice` URL host validation, sealed `NoticeFailure` matching, 12-notice JSON dataset schema, `NoticeDto` & corrupted-storage fallback, `NoticeDioInterceptor`, `NoticeMockAdapter`, `NoticeRepositoryImpl`, `NoticeBoardNotifier` (optimistic updates, rollback collapse, double-tap & concurrent-mutation guards, idempotent undo, filter preservation across Error retry), and `NoticeTimeFormatter` (including out-of-range fallback).
  - **Widget Tests:** Skeleton loading, Error + Retry recovery, Empty views (`No notices yet`, `You're all caught up`, and combined `Unread + Category`), inline expansion + attachment chip + launch failure fallback toast, rollback + Retry toast, swipe + Undo, and 360dp narrow-screen Bangla Dark Mode layout.
  - **Golden Tests (`test/goldens/baselines/`):** 8 pixel-exact PNG baselines (0px diff tolerance) covering Loading, Light List, Expanded In Place, Rollback Toast, Empty, All Caught Up, Error, and Dark Mode.
  - **Integration Tests:** Full-stack headless E2E (`test/integration/notice_board_e2e_test.dart`) covering cold-restart persistence + real-device Flutter `integration_test` (`integration_test/notice_board_integration_test.dart`).

---

## Key Decisions

1. **Intentional Stale-While-Revalidate (SWR) Trade-Off vs. Spec Compliance:**
   In a high-traffic production app, the optimal loading strategy is **Stale-While-Revalidate (SWR)** backed by a local database stream: (1) emit cached notices immediately (`0ms`), (2) silently revalidate via Dio in the background, and (3) persist fresh data so the UI updates reactively. Because this brief explicitly requires visually verifying a **5-second skeleton loading state** and an **Offline Error State** when internet is disabled, serving cached lists immediately on cold start would mask both states during evaluation. I therefore persisted **read/unread flags** locally so read state always survives app restarts while keeping the fetch lifecycle 100% faithful to the brief—and designed the repository boundary so stream-backed SWR can be layered in cleanly later.
2. **5-Second vs. 0.5-Second Mock Delay:** The brief mentions `5s` under *Loading State* and *Must have*, and `~0.5s` under *Mock API*. Defaulted to **5 seconds** for strict loading verification, with a one-tap debug toggle to `0.5s`.
3. **Disabling Riverpod 3 Default Auto-Retry (`@Riverpod(retry: _noAutoRetry)`):** Riverpod 3 automatically retries failed async providers after 200ms by default, which auto-dismissed simulated one-shot load failures before the user could see or tap **Retry**. Explicitly opting out keeps Error State deterministic until the user taps **Retry**.
4. **Concurrency & Stale-Load Protection:** Added a monotonic `_loadGeneration` token across `build()`, `refresh()`, and `retry()` so a slow 5s initial load can never overwrite a faster user-triggered refresh, and guarded `markAllAsRead()` against concurrent in-flight single-item saves.
5. **Golden-Driven UX & Accessibility Refinements:**
   - Moving Language & Dark Mode toggles into the Preferences sheet kept the AppBar clean and faithful to the wireframe on 360dp phones.
   - Dedicated `onSwipe` color token ensures >= 4.5:1 WCAG AA contrast on swipe actions in Dark Mode.
   - `ExcludeSemantics` on the duplicate card title avoids double-reading titles in VoiceOver/TalkBack while preserving interactive attachment chip semantics.
6. **Pinned Expansion on the `Unread` Tab:** Only the currently expanded notice stays pinned in `pinnedVisibleIds` so a student can finish reading an opened notice without it disappearing mid-read, while opening a second notice drops the first collapsed read card cleanly.

---

## What I Cut

- **No backend server or API keys:** Strictly offline mock JSON + Dio adapter per brief.
- **No GraphQL or artificial pagination:** The specification defines a 12-item REST contract (`{ server_time, notices }`); avoiding speculative complexity keeps the codebase clean, readable, and maintainable.
- **No search bar or multi-select toolbar:** Preserves the calm, scannable single-screen wireframe hierarchy.

---

## What I Would Do With More Time

- **Product Analytics & Reliability Telemetry:** Inject a vendor-agnostic `NoticeAnalytics` interface (no real API keys in this mock build; swappable to Firebase Analytics / Mixpanel / Amplitude in production) to measure student engagement and failure rates (`notice_opened` by category, `notice_attachment_tapped`, `notice_filter_changed`, `notice_mark_all_read`, `notice_save_rollback`, and `notice_load_error`) so PMs can track read-through rates and spot low-bandwidth pain points.
- **Stream-backed Stale-While-Revalidate (SWR) cache** (Drift/SQLite + subtle background sync indicator + `ETag` conditional requests) for instant `0ms` warm launches and minimal mobile data usage.
- **Offline mutation outbox queue** that automatically replays pending read/unread mutations once `ConnectivityService.onConnectivityChanged` emits online.
- **Cursor-based pagination, urgent notice pinning & FCM deep-linking** (`/notices?open=<id>` via `go_router`) so students tapping a push notification land directly on the expanded notice.
- **Relative timestamps** (`2h ago`, `Yesterday`) computed from ISO-8601 `published_at` timestamps relative to `server_time`.

---

## AI Usage Log

All development prompts (in chronological order) along with manual code reviews, architectural trade-offs, and QA verification notes are documented in [AI_USAGE_LOG.md](AI_USAGE_LOG.md).
