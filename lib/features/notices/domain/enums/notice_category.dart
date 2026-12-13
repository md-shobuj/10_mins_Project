import 'package:notice_101/core/l10n/locale_keys.dart';

enum NoticeCategory {
  exams('exams', LocaleKeys.categoryExams),
  classes('classes', LocaleKeys.categoryClasses),
  general('general', LocaleKeys.categoryGeneral);

  const NoticeCategory(this.apiValue, this.labelKey);

  final String apiValue;
  final String labelKey;

  static NoticeCategory fromApiValue(String value) {
    final normalized = value.trim().toLowerCase();
    for (final category in NoticeCategory.values) {
      if (category.apiValue == normalized) return category;
    }
    return NoticeCategory.general;
  }
}
