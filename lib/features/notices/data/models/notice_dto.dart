import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    required String category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    @JsonKey(name: 'attachment_label_en') String? attachmentLabelEn,
    @JsonKey(name: 'attachment_label_bn') String? attachmentLabelBn,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toDomain() => Notice(
    id: id.trim(),
    category: NoticeCategory.fromApiValue(category),
    titleEn: titleEn.trim(),
    titleBn: titleBn.trim(),
    bodyEn: bodyEn.trim(),
    bodyBn: bodyBn.trim(),
    publishedAt: publishedAt.trim(),
    isRead: isRead,
    attachmentUrl: attachmentUrl?.trim(),
    attachmentLabelEn: attachmentLabelEn?.trim(),
    attachmentLabelBn: attachmentLabelBn?.trim(),
  );
}
