import 'package:dio/dio.dart';
import 'package:notice_101/core/debug/mock_debug_controller.dart';
import 'package:notice_101/core/network/connectivity_service.dart';
import 'package:notice_101/core/storage/local_storage_provider.dart';
import 'package:notice_101/features/notices/data/datasources/notice_dio_interceptor.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/datasources/notice_mock_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_data_providers.g.dart';

@Riverpod(keepAlive: true)
NoticeLocalStorage noticeLocalStorage(Ref ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return NoticeLocalStorage(prefs);
}

@Riverpod(keepAlive: true)
NoticeDioInterceptor noticeDioInterceptor(Ref ref) {
  return NoticeDioInterceptor(
    connectivityService: ref.watch(connectivityServiceProvider),
  );
}

@Riverpod(keepAlive: true)
NoticeMockAdapter noticeMockAdapter(Ref ref) {
  return NoticeMockAdapter(
    localStorage: ref.watch(noticeLocalStorageProvider),
    connectivityService: ref.watch(connectivityServiceProvider),
    readDebugController: () => ref.read(mockDebugControllerProvider.notifier),
  );
}

@Riverpod(keepAlive: true)
Dio noticeDio(Ref ref) {
  final dio =
      Dio(
          BaseOptions(
            baseUrl: 'https://mock.notice101.local',
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        )
        ..httpClientAdapter = ref.watch(noticeMockAdapterProvider)
        ..interceptors.add(ref.watch(noticeDioInterceptorProvider));
  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepositoryImpl(Ref ref) {
  return NoticeRepositoryImpl(
    dio: ref.watch(noticeDioProvider),
    mockAdapter: ref.watch(noticeMockAdapterProvider),
  );
}
