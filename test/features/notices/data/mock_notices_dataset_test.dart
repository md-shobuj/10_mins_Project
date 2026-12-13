import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';

void main() {
  group('Mock notices JSON dataset', () {
    test(
      'contains 12 valid bilingual notices preserving all 5 starter items',
      () {
        final file = File('assets/mock/notices.json');
        expect(file.existsSync(), isTrue);

        final decoded =
            jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
        final rawList = decoded['notices'] as List<dynamic>;
        expect(rawList.length, 12);

        final ids = <String>{};
        final timePattern = RegExp(r'^\d{2}:\d{2}:\d{2}$');
        var readCount = 0;
        var unreadCount = 0;
        var attachmentCount = 0;

        for (final rawItem in rawList) {
          final item = rawItem as Map<String, dynamic>;
          final id = item['id'] as String;
          expect(ids.add(id), isTrue, reason: 'Duplicate notice id: $id');

          final category = item['category'] as String;
          expect(
            NoticeCategory.values.map((c) => c.apiValue),
            contains(category),
            reason: 'Unexpected category on $id',
          );

          expect((item['title_en'] as String).trim(), isNotEmpty);
          expect((item['title_bn'] as String).trim(), isNotEmpty);
          expect((item['body_en'] as String).trim(), isNotEmpty);
          expect((item['body_bn'] as String).trim(), isNotEmpty);
          expect(timePattern.hasMatch(item['published_at'] as String), isTrue);

          if (item['is_read'] as bool) {
            readCount++;
          } else {
            unreadCount++;
          }

          final url = item['attachment_url'] as String?;
          if (url != null) {
            attachmentCount++;
            expect(Uri.tryParse(url)?.scheme, 'https');
            expect((item['attachment_label_en'] as String).trim(), isNotEmpty);
            expect((item['attachment_label_bn'] as String).trim(), isNotEmpty);
          }
        }

        expect(
          ids,
          containsAll(<String>['n_001', 'n_002', 'n_003', 'n_004', 'n_005']),
        );
        expect(unreadCount, greaterThanOrEqualTo(4));
        expect(readCount, greaterThanOrEqualTo(4));
        expect(attachmentCount, greaterThanOrEqualTo(3));
      },
    );
  });
}
