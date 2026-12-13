import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_101/main.dart' as app;
import 'package:shared_preferences/shared_preferences.dart';

/// Device / emulator integration test verifying the real app entrypoint,
/// 5-second skeleton loading state, optimistic read, rollback, language & theme
/// switching, and empty states on a live Flutter runtime.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Notice 101 full device integration flow', (tester) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    await app.main();
    await tester.pump();

    // 1. Verify skeleton loading remains visible during the 5-second delay.
    expect(find.byType(NoticeSkeletonList), findsOneWidget);
    await Future<void>.delayed(const Duration(seconds: 2));
    await tester.pump();
    expect(find.byType(NoticeSkeletonList), findsOneWidget);

    // Poll cleanly on real wall-clock devices until the 5-second mock fetch finishes.
    final deadline = DateTime.now().add(const Duration(seconds: 10));
    while (find.byType(NoticeSkeletonList).evaluate().isNotEmpty &&
        DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.byType(NoticeSkeletonList), findsNothing);
    expect(find.text('Exam routine published'), findsOneWidget);

    // 2. Tap unread notice -> expands inline and marks read.
    await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_006')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey<String>('attachment_chip_n_006')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey<String>('new_badge_n_006')), findsNothing);

    // 3. Trigger Fail Next Save via Debug Sheet -> verify Rollback + Retry.
    await tester.tap(
      find.byKey(const ValueKey<String>('debug_controls_button')),
    );
    await tester.pumpAndSettle();
    final failSaveSwitch = find.byKey(
      const ValueKey<String>('debug_switch_fail_save'),
    );
    await tester.ensureVisible(failSaveSwitch);
    await tester.tap(failSaveSwitch);
    await tester.pumpAndSettle();
    final doneBtn = find.text('Done');
    await tester.ensureVisible(doneBtn);
    await tester.tap(doneBtn);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_001')));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't mark as read"), findsOneWidget);
    expect(find.text('RETRY'), findsOneWidget);

    await tester.tap(find.text('RETRY'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('new_badge_n_001')), findsNothing);

    // 4. Toggle Bangla & Dark Mode via Preferences & Test Controls sheet.
    await tester.tap(
      find.byKey(const ValueKey<String>('debug_controls_button')),
    );
    await tester.pumpAndSettle();
    final langBtn = find.byKey(
      const ValueKey<String>('language_toggle_button'),
    );
    await tester.ensureVisible(langBtn);
    await tester.tap(langBtn);
    await tester.pumpAndSettle();
    final themeBtn = find.byKey(const ValueKey<String>('theme_toggle_button'));
    await tester.ensureVisible(themeBtn);
    await tester.tap(themeBtn);
    await tester.pumpAndSettle();
    final doneBnBtn = find.text('সম্পন্ন');
    await tester.ensureVisible(doneBnBtn);
    await tester.tap(doneBnBtn);
    await tester.pumpAndSettle();
    expect(find.text('নোটিশ'), findsOneWidget);

    // 5. Mark all read -> switch to Unread filter -> caught-up empty view.
    await tester.tap(
      find.byKey(const ValueKey<String>('mark_all_read_button')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('filter_chip_unread')));
    await tester.pumpAndSettle();
    expect(find.text('সব নোটিশ পড়া হয়ে গেছে'), findsOneWidget);
  });
}
