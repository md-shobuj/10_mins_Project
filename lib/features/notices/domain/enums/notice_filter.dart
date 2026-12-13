import 'package:notice_101/core/l10n/locale_keys.dart';

enum NoticeFilter {
  all(LocaleKeys.filterAll),
  unread(LocaleKeys.filterUnread);

  const NoticeFilter(this.labelKey);

  final String labelKey;
}
