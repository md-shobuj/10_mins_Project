import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_failure.freezed.dart';

/// Typed domain failures mapped to localized user-friendly copy in presentation.
/// Raw exception details are never leaked to the UI.
@freezed
sealed class NoticeFailure with _$NoticeFailure implements Exception {
  const factory NoticeFailure.network() = NetworkNoticeFailure;
  const factory NoticeFailure.saveFailed() = SaveFailedNoticeFailure;
  const factory NoticeFailure.unexpected() = UnexpectedNoticeFailure;
}
