# Notice 101

A calm, accessible, bilingual (English & Bangla) school notice board built on a single screen with Flutter, Dart 3, Riverpod codegen, GoRouter, Dio (Interceptor + Mock Adapter), Freezed, and EasyLocalization.

---

## Implemented Scope

### Core (Must-Have)
- **Single-screen notice board** (`go_router` bound to `/notices`, no separate detail screen).
- **Repository + Dio Interceptor + Dio Mock Adapter**:
  - `NoticeDioInterceptor` injects standard client headers (`Accept`, `X-Client-App`, monotonic `X-Request-Id`), enforces real-time `connectivity_plus` offline rejection, and emits debug-only structured logs (`dart:developer`).
  - `NoticeMockAdapter` (`HttpClientAdapter`) implements the full mock REST contract:
    - `GET /notices` (`200 { server_time, notices }`)
    - `GET /notices?filter=unread` (`200 { server_time, notices }`)
    - `POST /notices/{id}/read` (`200 { id, is_read: true }`)
    - `POST /notices/read-all` (`200 { updated }`)
    - `POST /notices/{id}/unread` (`200 { id, is_read: false }` for bonus swipe/undo)
- **All required screen states**:
  - **Loading State:** Calm theme-aware shimmer skeleton placeholders visible for the full 5-second fetch delay.
  - **Success State:** Unread cards stand out without color alone (bold typography, `"New"` pill, unread dot, elevated border weight, `Semantics`), read cards calmly fade back, pull-to-refresh enabled.
  - **Empty State:** `"No notices yet"` when the server returns an empty list, and `"You're all caught up"` on the `Unread` filter when every notice is read.
  - **Error State:** Friendly `"Couldn't load notices"` view with working **Retry**, triggered either by turning off device internet (`connectivity_plus`) **or** via the deterministic debug switch (*Fail next load once*).
- **Optimistic Updates, Rollback, Double-Tap Guard & Haptics**:
  - Tapping an unread notice expands it in place, marks it read immediately, and decrements the unread count badge at once.
  - **Mark all read** updates optimistically and rolls back **only** previously unread notices on failure.
  - Failed saves roll back kindly with a typed floating `AppToast` (`#0F2530`, semantic icon, **RETRY** action, zero raw errors) and subtle `AppHaptics` feedback.
  - Double-tap and concurrent-refresh guards prevent duplicate `POST`/`GET` requests while mutations or refreshes are in flight.
- **Persistent Read State**: In-memory read flags in the mock API stay synchronized with `SharedPreferences` (`Map<String, bool>` overrides) so both read and unread changes survive app restarts.
- **Bilingual (EN & BN) + Light & Dark Theme**: Zero hardcoded user-facing strings (compile-time safe `LocaleKeys` + `easy_localization`), zero hardcoded colors/spacing (`ThemeExtension`).

### Bonus Features Implemented
1. **Category filter chips** (`Exams`, `Classes`, `General`) alongside `All` and `Unread (count)`.
2. **Swipe to mark read / unread with Undo** (non-destructive snap-back `Dismissible`, `UNDO` toast, rollback on save failure).
3. **Attachment chip** rendered inside expanded notices that include a validated `http/https` link, launching externally via `url_launcher` with safe fallback toast.

---

## How to Run

### Prerequisites
- Flutter stable SDK (`3.41.x` / Dart `3.11+`)
- An Android emulator, iOS simulator, or physical phone

### Commands
```bash
# 1. Install dependencies
flutter pub get

# 2. (Optional) Regenerate Riverpod / Freezed / JSON files after edits
dart run build_runner build --delete-conflicting-outputs

# 3. Run the app
flutter run

# 4. Run static analysis and formatting checks
flutter analyze
dart format --output=none --set-exit-if-changed .

# 5. Run all Unit, Widget, Asset, Golden (0px diff), and E2E tests
flutter test

# 6. Run full device/emulator integration test
flutter test integration_test/notice_board_integration_test.dart
```

### Verifying Every State Quickly (Without Editing Code)
Tap the **tune/sliders icon** in the top-right AppBar to open **Preferences & Test Controls**:
- **Language / Dark mode** toggles for live English ↔ বাংলা and Light ↔ Dark verification.
- **Fail next load once** → tap *Refresh now* (or pull to refresh) → verifies **Error State** + **Retry**.
- **Fail next save once** → tap an unread notice or **Mark all read** → verifies **Optimistic Rollback** + **Retry toast**.
- **Return empty list once** → refresh → verifies **"No notices yet"** empty state.
- **5-second loading delay** → enabled by default per brief to verify skeleton loading; toggle off for `0.5s` during rapid interaction checks.
- **Reset saved read states** → clears local storage overrides and restores initial mock flags.
- Turning off device Wi-Fi/internet also triggers **Error State** via `NoticeDioInterceptor` + `connectivity_plus`, and reconnecting + tapping **Retry** recovers cleanly.

---

## Architecture & Engineering Principles

Strict feature-first Clean Architecture (`features/notices/{data,domain,presentation}`):

```text
lib/
├── main.dart                     # Composition root (ProviderScope overrides + EasyLocalization)
├── app.dart                      # MaterialApp.router + Light/Dark ThemeData
├── core/
│   ├── debug/                    # Deterministic mock failure/empty/delay switches
│   ├── l10n/                     # Compile-time safe LocaleKeys
│   ├── network/                  # ConnectivityService interface + connectivity_plus stream/check
│   ├── router/                   # go_router configuration
│   ├── storage/                  # SharedPreferences provider
│   ├── theme/                    # AppTheme + AppColorsExtension + AppSpacingExtension + AppThemeMode
│   └── ui/                       # AppToast (floating feedback) + AppHaptics
└── features/
    └── notices/
        ├── domain/               # @freezed Notice, enums, sealed NoticeFailure, NoticeRepository contract
        ├── data/                 # NoticeDto, NoticeLocalStorage, NoticeDioInterceptor, NoticeMockAdapter, NoticeRepositoryImpl
        └── presentation/         # @riverpod NoticeBoardNotifier, @freezed state, NoticesScreen & small const widgets
```

- **Strict Layer Isolation:** Neither `presentation/` nor `domain/` imports anything from `data/`. `noticeRepositoryProvider` is declared in `domain/` and bound to `NoticeRepositoryImpl` in `main.dart`.
- **Test Pyramid (44 automated tests + device `integration_test`):**
  - **Unit Tests:** Theme extensions, Localization key parity, Core services (`AppThemeMode`, `MockDebugController`, `AppToast`), Domain entities & failures, 12-notice JSON dataset schema, `NoticeDto` & corrupted-storage resilience, `NoticeDioInterceptor`, `NoticeMockAdapter`, `NoticeRepositoryImpl`, `NoticeBoardNotifier`, and `NoticeTimeFormatter`.
  - **Widget Tests:** Loading skeleton, Error + Retry, Empty states, inline expansion + attachment chip, rollback toast, swipe + Undo, and 360dp Bangla dark mode.
  - **Golden Tests (`test/goldens/`):** 8 pixel-exact PNG baselines (0px tolerance) covering Loading, Light, Expanded, Rollback Toast, Empty, All Caught Up, Error, and Dark Mode.
  - **Integration Tests:** Full-stack headless E2E (`test/integration/notice_board_e2e_test.dart`) + Flutter `integration_test` (`integration_test/notice_board_integration_test.dart`).

---

## Key Decisions

1. **Why Stale-While-Revalidate (SWR) Caching Was Intentionally Deferred (Spec Trade-Off):**
   In a large-scale production feed, the ideal UX pattern is **Stale-While-Revalidate (SWR)** backed by a local database stream: (1) emit cached notices in `0ms` on launch, (2) revalidate silently in the background via Dio, and (3) persist fresh data to local storage so the UI updates automatically via stream. Here, however, the assessment brief explicitly requires verifying a **5-second skeleton loading state** on launch/fetch and an explicit **Offline Error State** when internet is turned off. Serving cached notices immediately on cold start would hide the 5-second skeleton and mask the offline Error State during review. Therefore, I persisted **read/unread flags** locally so read state always survives app restarts, while keeping the fetch lifecycle strictly spec-compliant—and would layer stream-based SWR + background revalidation in production.
2. **5-second vs. 0.5-second Mock Delay:** The brief specifies 5s under *Loading State* and *Must have*, while *Mock API* mentions ~0.5s. Defaulted to **5 seconds** for strict loading verification, with a debug switch for `0.5s`.
3. **Disabling Riverpod 3 Auto-Retry (`@Riverpod(retry: _noAutoRetry)`):** Caught via widget tests—Riverpod 3 automatically retries failed providers after 200ms by default, which auto-dismissed one-shot simulated load errors before the user could tap **Retry**.
4. **Golden Visual Inspection Catch (AppBar Breathing Room):** Reviewing the generated golden PNGs revealed that placing 4 actions in `AppBar.actions` squeezed the `"Notices"` title on narrow phones. Moving Language & Dark Mode switches into the Preferences & Test Controls sheet restored an uncluttered AppBar faithful to the wireframe.
5. **Pinned Expansion on the `Unread` Tab:** `pinnedVisibleIds` keeps a newly opened notice visible while expanded on the `Unread` filter so it does not vanish while the student reads it, while still decrementing the unread badge immediately.
6. **Bidirectional Persistence (`Map<String, bool>`):** Stores explicit `id -> isRead` overrides with corrupted-JSON fallback so both unread → read and swipe-to-unread changes survive cold restarts cleanly.

---

## What I Cut

- **No backend server or API keys:** Strictly mock data per specification.
- **No GraphQL or artificial pagination:** The spec defines a fixed 12-item REST contract (`{ server_time, notices }`); avoiding unnecessary abstractions keeps the code simple, readable, and faithful to the brief.
- **No search bar or batch multi-select:** Preserves the calm, scannable single-screen wireframe mood.

---

## What I Would Do With More Time

- **Stream-backed Stale-While-Revalidate (SWR) cache** (local SQLite/Drift or Hive cache + background silent refresh with a subtle top sync indicator) for instant `0ms` warm launches at production scale.
- **Offline mutation outbox queue** that automatically replays failed read/unread mutations when `connectivityStatusProvider` transitions back online.
- **Cursor-based pagination** and `/notices?open=<id>` deep-linking via `go_router` for large real-world notice feeds.
- **Relative timestamps** (`2h ago`, `Yesterday`) computed from full ISO-8601 timestamps against `server_time`.

---

## Screenshots & 30-Second Screen Recording

Reference pixel-exact golden renders are committed under `test/goldens/baselines/`. Place final phone screenshots and the 30-second screen recording in `docs/media/`:
- `docs/media/01_loading_skeleton.png`
- `docs/media/02_notices_light_en.png`
- `docs/media/03_notices_expanded.png`
- `docs/media/04_save_failed_rollback.png`
- `docs/media/05_empty_no_notices.png`
- `docs/media/06_empty_all_caught_up.png`
- `docs/media/07_error_state.png`
- `docs/media/08_notices_dark_bn.png`
- `docs/media/demo_30s.mp4`
