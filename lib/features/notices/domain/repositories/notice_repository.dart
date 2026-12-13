import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_repository.g.dart';

/// Pure domain repository contract. Concrete implementation is bound in the
/// composition root (`main.dart`) so presentation and domain never import data.
abstract interface class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});
  Future<void> markAsRead(String id);
  Future<void> markAsUnread(String id);
  Future<int> markAllAsRead();
  Future<void> resetPersistedReadStates();
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden in ProviderScope.',
  );
}
