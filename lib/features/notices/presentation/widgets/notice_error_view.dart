import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/l10n/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme.dart';

/// Friendly Error State matching the wireframe with a clear Retry action.
/// Scroll-safe under landscape and large accessibility text scales.
class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xxl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: spacing.statusIllustrationSize,
                      height: spacing.statusIllustrationSize,
                      decoration: BoxDecoration(
                        color: colors.dangerSoft,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.warning_amber_rounded,
                        size: 38,
                        color: colors.danger,
                      ),
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      LocaleKeys.errorTitle.tr(),
                      style: textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: spacing.xs),
                    Text(
                      LocaleKeys.errorSubtitle.tr(),
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: spacing.lg),
                    FilledButton(
                      key: const ValueKey<String>('error_retry_button'),
                      onPressed: onRetry,
                      child: Text(LocaleKeys.actionRetry.tr()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
