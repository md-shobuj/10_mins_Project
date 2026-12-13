/// Formats mock `HH:mm:ss` timestamps into calm, human-friendly 12-hour strings
/// in English and Bangla without throwing on malformed input.
abstract final class NoticeTimeFormatter {
  static const Map<String, String> _bnDigits = <String, String>{
    '0': '০',
    '1': '১',
    '2': '২',
    '3': '৩',
    '4': '৪',
    '5': '৫',
    '6': '৬',
    '7': '৭',
    '8': '৮',
    '9': '৯',
  };

  static String localizeNumber(int value, String languageCode) {
    final text = value.toString();
    return languageCode == 'bn' ? _toBanglaDigits(text) : text;
  }

  static String formatPublishedTime(String raw, String languageCode) {
    final parts = raw.split(':');
    if (parts.length < 2) return raw;

    final hour24 = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour24 == null ||
        minute == null ||
        hour24 < 0 ||
        hour24 > 23 ||
        minute < 0 ||
        minute > 59) {
      return raw;
    }

    final minutePadded = minute.toString().padLeft(2, '0');
    final isPm = hour24 >= 12;
    final hour12 = switch (hour24 % 12) {
      0 => 12,
      final h => h,
    };

    if (languageCode == 'bn') {
      final period = switch (hour24) {
        >= 5 && < 12 => 'সকাল',
        >= 12 && < 16 => 'দুপুর',
        >= 16 && < 19 => 'বিকাল',
        _ => 'রাত',
      };
      return '$period ${_toBanglaDigits('$hour12:$minutePadded')}';
    }

    return '$hour12:$minutePadded ${isPm ? 'PM' : 'AM'}';
  }

  static String _toBanglaDigits(String input) {
    final buffer = StringBuffer();
    for (final codeUnit in input.runes) {
      final char = String.fromCharCode(codeUnit);
      buffer.write(_bnDigits[char] ?? char);
    }
    return buffer.toString();
  }
}
