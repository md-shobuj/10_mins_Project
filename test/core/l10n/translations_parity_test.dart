import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/l10n/locale_keys.dart';

void main() {
  group('Localization assets parity', () {
    test(
      'en.json and bn.json have identical non-empty key sets matching LocaleKeys',
      () {
        final enFile = File('assets/translations/en.json');
        final bnFile = File('assets/translations/bn.json');

        expect(enFile.existsSync(), isTrue);
        expect(bnFile.existsSync(), isTrue);

        final enMap =
            jsonDecode(enFile.readAsStringSync()) as Map<String, dynamic>;
        final bnMap =
            jsonDecode(bnFile.readAsStringSync()) as Map<String, dynamic>;

        final enKeys = enMap.keys.toSet();
        final bnKeys = bnMap.keys.toSet();

        expect(bnKeys, equals(enKeys));
        expect(LocaleKeys.allKeys, equals(enKeys));

        for (final entry in enMap.entries) {
          expect((entry.value as String).trim(), isNotEmpty, reason: entry.key);
        }
        for (final entry in bnMap.entries) {
          expect((entry.value as String).trim(), isNotEmpty, reason: entry.key);
        }
      },
    );
  });
}
