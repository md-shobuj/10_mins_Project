import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/l10n/locale_keys.dart';
import 'package:notice_101/core/router/app_router.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/theme/theme_mode_provider.dart';

class Notice101App extends ConsumerWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(appThemeModeProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (_) => LocaleKeys.appTitle.tr(),
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
