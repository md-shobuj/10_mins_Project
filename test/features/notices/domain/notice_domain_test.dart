import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';
import 'package:notice_101/features/notices/domain/enums/notice_filter.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';

void main() {
  group('Notices domain layer', () {
    test(
      'NoticeCategory parses API values case-insensitively with safe fallback',
      () {
        expect(NoticeCategory.fromApiValue('exams'), NoticeCategory.exams);
        expect(
          NoticeCategory.fromApiValue(' CLASSES '),
          NoticeCategory.classes,
        );
        expect(NoticeCategory.fromApiValue('general'), NoticeCategory.general);
        expect(NoticeCategory.fromApiValue('unknown'), NoticeCategory.general);
        expect(NoticeFilter.values.length, 2);
      },
    );

    test(
      'Notice entity resolves bilingual copy and validates attachment URLs',
      () {
        const notice = Notice(
          id: 'n_1',
          category: NoticeCategory.exams,
          titleEn: 'Exam routine',
          titleBn: 'পরীক্ষার রুটিন',
          bodyEn: 'Download PDF',
          bodyBn: 'পিডিএফ ডাউনলোড করুন',
          publishedAt: '08:30:00',
          isRead: false,
          attachmentUrl: 'https://10minuteschool.com/',
          attachmentLabelEn: 'Routine PDF',
          attachmentLabelBn: 'রুটিন পিডিএফ',
        );

        expect(notice.localizedTitle('en'), 'Exam routine');
        expect(notice.localizedTitle('bn'), 'পরীক্ষার রুটিন');
        expect(notice.localizedBody('en'), 'Download PDF');
        expect(notice.localizedBody('bn'), 'পিডিএফ ডাউনলোড করুন');
        expect(notice.hasAttachment, isTrue);
        expect(notice.localizedAttachmentLabel('en'), 'Routine PDF');
        expect(notice.localizedAttachmentLabel('bn'), 'রুটিন পিডিএফ');

        final invalidAttachment = notice.copyWith(
          attachmentUrl: 'javascript:bad',
        );
        expect(invalidAttachment.hasAttachment, isFalse);
        expect(invalidAttachment.localizedAttachmentLabel('en'), isNull);

        final emptyHostAttachment = notice.copyWith(attachmentUrl: 'https://');
        expect(emptyHostAttachment.hasAttachment, isFalse);
        expect(emptyHostAttachment.localizedAttachmentLabel('en'), isNull);
      },
    );

    test(
      'NoticeFailure supports exhaustive Dart 3 sealed pattern matching',
      () {
        const failures = <NoticeFailure>[
          NoticeFailure.network(),
          NoticeFailure.saveFailed(),
          NoticeFailure.unexpected(),
        ];

        final labels = failures
            .map(
              (f) => switch (f) {
                NetworkNoticeFailure() => 'network',
                SaveFailedNoticeFailure() => 'save',
                UnexpectedNoticeFailure() => 'unexpected',
              },
            )
            .toList();

        expect(labels, equals(<String>['network', 'save', 'unexpected']));
      },
    );
  });
}
