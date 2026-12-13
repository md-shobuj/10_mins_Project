import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/models/notice_dto.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('NoticeDto', () {
    test(
      'deserializes all 12 mock JSON entries cleanly into domain entities',
      () {
        final raw = File('assets/mock/notices.json').readAsStringSync();
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        final list = decoded['notices'] as List<dynamic>;

        final domainNotices = list
            .map(
              (item) =>
                  NoticeDto.fromJson(item as Map<String, dynamic>).toDomain(),
            )
            .toList();

        expect(domainNotices.length, 12);
        final examRoutine = domainNotices.firstWhere(
          (notice) => notice.id == 'n_006',
        );
        expect(examRoutine.category, NoticeCategory.exams);
        expect(examRoutine.isRead, isFalse);
        expect(examRoutine.hasAttachment, isTrue);
        expect(examRoutine.localizedAttachmentLabel('en'), 'Exam Routine PDF');
      },
    );
  });

  group('NoticeLocalStorage', () {
    late SharedPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      prefs = await SharedPreferences.getInstance();
    });

    test(
      'persists bidirectional read/unread flags and clears cleanly',
      () async {
        final storage = NoticeLocalStorage(prefs);
        expect(storage.loadReadOverrides(), isEmpty);

        await storage.saveReadFlag('n_001', isRead: true);
        await storage.saveReadFlag('n_002', isRead: false);

        // Simulate restart with a brand-new storage wrapper on the same prefs.
        final restarted = NoticeLocalStorage(prefs);
        expect(
          restarted.loadReadOverrides(),
          equals(<String, bool>{'n_001': true, 'n_002': false}),
        );

        await restarted.saveReadFlags(const <String, bool>{
          'n_002': true,
          'n_003': true,
        });
        expect(
          restarted.loadReadOverrides(),
          equals(<String, bool>{'n_001': true, 'n_002': true, 'n_003': true}),
        );

        await restarted.clearOverrides();
        expect(restarted.loadReadOverrides(), isEmpty);
      },
    );

    test(
      'recovers gracefully from corrupted or invalid persisted JSON',
      () async {
        await prefs.setString(NoticeLocalStorage.storageKey, '{not-valid-json');
        final storage = NoticeLocalStorage(prefs);
        expect(storage.loadReadOverrides(), isEmpty);

        await prefs.setString(
          NoticeLocalStorage.storageKey,
          jsonEncode(<String, Object?>{
            'n_001': true,
            'bad': 'string',
            'num': 1,
          }),
        );
        expect(
          storage.loadReadOverrides(),
          equals(<String, bool>{'n_001': true}),
        );
      },
    );
  });
}
