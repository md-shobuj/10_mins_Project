import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/debug/mock_debug_controller.dart';
import 'package:notice_101/core/storage/local_storage_provider.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/theme/theme_mode_provider.dart';
import 'package:notice_101/core/ui/app_toast.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('Core infrastructure', () {
    test(
      'AppThemeMode toggles and persists across ProviderContainer restarts',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final prefs = await SharedPreferences.getInstance();

        final container1 = ProviderContainer(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        );
        addTearDown(container1.dispose);

        expect(container1.read(appThemeModeProvider), ThemeMode.light);
        await container1.read(appThemeModeProvider.notifier).toggle();
        expect(container1.read(appThemeModeProvider), ThemeMode.dark);

        final container2 = ProviderContainer(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        );
        addTearDown(container2.dispose);

        expect(container2.read(appThemeModeProvider), ThemeMode.dark);
      },
    );

    test(
      'MockDebugController consumes one-shot flags atomically and toggles delay',
      () {
        final container = ProviderContainer();
        addTearDown(container.dispose);

        final notifier = container.read(mockDebugControllerProvider.notifier);
        expect(notifier.currentFetchDelay, const Duration(seconds: 5));
        expect(
          container.read(mockDebugControllerProvider).hasActiveOverride,
          isFalse,
        );

        notifier
          ..setFailNextLoadOnce(true)
          ..setFailNextSaveOnce(true)
          ..setForceEmptyOnce(true)
          ..setUseSpecFiveSecondDelay(false);

        expect(
          container.read(mockDebugControllerProvider).hasActiveOverride,
          isTrue,
        );
        expect(notifier.currentFetchDelay, const Duration(milliseconds: 500));

        expect(notifier.consumeFailNextLoad(), isTrue);
        expect(notifier.consumeFailNextLoad(), isFalse);

        expect(notifier.consumeFailNextSave(), isTrue);
        expect(notifier.consumeFailNextSave(), isFalse);

        expect(notifier.consumeForceEmpty(), isTrue);
        expect(notifier.consumeForceEmpty(), isFalse);
        expect(
          container.read(mockDebugControllerProvider).hasActiveOverride,
          isFalse,
        );
      },
    );

    testWidgets('AppToast renders typed message with working action button', (
      tester,
    ) async {
      var retried = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => AppToast.show(
                  context,
                  message: "Couldn't mark as read",
                  type: AppToastType.error,
                  actionLabel: 'RETRY',
                  onAction: () => retried = true,
                ),
                child: const Text('Trigger'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Trigger'));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't mark as read"), findsOneWidget);
      expect(find.text('RETRY'), findsOneWidget);

      await tester.tap(find.text('RETRY'));
      await tester.pumpAndSettle();
      expect(retried, isTrue);
    });
  });
}
