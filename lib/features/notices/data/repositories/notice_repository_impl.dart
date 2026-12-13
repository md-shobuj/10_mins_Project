import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/datasources/notice_mock_adapter.dart';
import 'package:notice_101/features/notices/data/models/notice_dto.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

final class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required Dio dio,
    required NoticeMockAdapter mockAdapter,
  }) : _dio = dio,
       _mockAdapter = mockAdapter;

  final Dio _dio;
  final NoticeMockAdapter _mockAdapter;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly
            ? const <String, dynamic>{'filter': 'unread'}
            : null,
      );
      final data = response.data;
      if (data == null || data['notices'] is! List<dynamic>) {
        throw const NoticeFailure.unexpected();
      }
      final rawNotices = data['notices'] as List<dynamic>;
      return rawNotices
          .map(
            (item) =>
                NoticeDto.fromJson(item as Map<String, dynamic>).toDomain(),
          )
          .toList();
    } on NoticeFailure {
      rethrow;
    } on DioException {
      throw const NoticeFailure.network();
    } catch (_) {
      throw const NoticeFailure.unexpected();
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/$id/read',
      );
      final data = response.data;
      if (data == null || data['is_read'] != true) {
        throw const NoticeFailure.saveFailed();
      }
    } on NoticeFailure {
      rethrow;
    } on DioException {
      throw const NoticeFailure.saveFailed();
    } catch (_) {
      throw const NoticeFailure.saveFailed();
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/$id/unread',
      );
      final data = response.data;
      if (data == null || data['is_read'] != false) {
        throw const NoticeFailure.saveFailed();
      }
    } on NoticeFailure {
      rethrow;
    } on DioException {
      throw const NoticeFailure.saveFailed();
    } catch (_) {
      throw const NoticeFailure.saveFailed();
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      final data = response.data;
      if (data == null || data['updated'] is! int) {
        throw const NoticeFailure.saveFailed();
      }
      return data['updated'] as int;
    } on NoticeFailure {
      rethrow;
    } on DioException {
      throw const NoticeFailure.saveFailed();
    } catch (_) {
      throw const NoticeFailure.saveFailed();
    }
  }

  @override
  Future<void> resetPersistedReadStates() => _mockAdapter.resetToInitialData();
}
