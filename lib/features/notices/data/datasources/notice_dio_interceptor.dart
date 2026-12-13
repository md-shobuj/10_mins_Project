import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:notice_101/core/network/connectivity_service.dart';

/// Production Dio [Interceptor] that:
/// - Injects standard client headers & monotonic request IDs.
/// - Enforces live [ConnectivityService] online check before requests proceed.
/// - Emits structured debug-only logs without exposing PII.
final class NoticeDioInterceptor extends Interceptor {
  NoticeDioInterceptor({required ConnectivityService connectivityService})
    : _connectivityService = connectivityService;

  final ConnectivityService _connectivityService;
  int _requestSequence = 0;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final requestId = 'req_${++_requestSequence}';
    options.headers['Accept'] = Headers.jsonContentType;
    options.headers['X-Client-App'] = 'notice_101';
    options.headers['X-Request-Id'] = requestId;
    options.extra['started_at_ms'] = DateTime.now().millisecondsSinceEpoch;

    if (kDebugMode) {
      developer.log(
        '--> [$requestId] ${options.method} ${options.path}'
        '${options.queryParameters.isEmpty ? '' : ' ?${options.queryParameters}'}',
        name: 'NoticeDio',
      );
    }

    final online = await _connectivityService.hasConnection();
    if (!online) {
      handler.reject(
        DioException.connectionError(
          requestOptions: options,
          reason: 'Device is offline',
        ),
      );
      return;
    }

    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      final startedAt =
          response.requestOptions.extra['started_at_ms'] as int? ?? 0;
      final elapsedMs = startedAt > 0
          ? DateTime.now().millisecondsSinceEpoch - startedAt
          : 0;
      final requestId = response.requestOptions.headers['X-Request-Id'] ?? '-';
      developer.log(
        '<-- [$requestId] ${response.statusCode} '
        '${response.requestOptions.method} ${response.requestOptions.path} '
        '(${elapsedMs}ms)',
        name: 'NoticeDio',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      final requestId = err.requestOptions.headers['X-Request-Id'] ?? '-';
      developer.log(
        'xxx [$requestId] ${err.response?.statusCode ?? err.type.name} '
        '${err.requestOptions.method} ${err.requestOptions.path}',
        name: 'NoticeDio',
      );
    }
    handler.next(err);
  }
}
