import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:notice_101/core/debug/mock_debug_controller.dart';
import 'package:notice_101/core/network/connectivity_service.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';

typedef MockJsonLoader = Future<String> Function();

/// Dio [HttpClientAdapter] implementing the Notice 101 mock REST contract:
/// - `GET /notices`
/// - `GET /notices?filter=unread`
/// - `POST /notices/{id}/read`
/// - `POST /notices/{id}/unread` (for bonus swipe-to-unread & undo)
/// - `POST /notices/read-all`
///
/// Maintains an in-memory copy of notice read flags hydrated from local storage
/// so subsequent GETs return updated read states and survive app restarts.
final class NoticeMockAdapter implements HttpClientAdapter {
  NoticeMockAdapter({
    required NoticeLocalStorage localStorage,
    required ConnectivityService connectivityService,
    required MockDebugController Function() readDebugController,
    MockJsonLoader? jsonLoader,
    Duration? fetchDelayOverride,
    Duration? mutationDelayOverride,
  }) : _localStorage = localStorage,
       _connectivityService = connectivityService,
       _readDebugController = readDebugController,
       _jsonLoader = jsonLoader ?? _defaultJsonLoader,
       _fetchDelayOverride = fetchDelayOverride,
       _mutationDelayOverride = mutationDelayOverride;

  static const String _mockAssetPath = 'assets/mock/notices.json';

  static Future<String> _defaultJsonLoader() =>
      rootBundle.loadString(_mockAssetPath);

  final NoticeLocalStorage _localStorage;
  final ConnectivityService _connectivityService;
  final MockDebugController Function() _readDebugController;
  final MockJsonLoader _jsonLoader;
  final Duration? _fetchDelayOverride;
  final Duration? _mutationDelayOverride;

  List<Map<String, dynamic>>? _inMemoryNotices;

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_inMemoryNotices != null) return _inMemoryNotices!;

    final raw = await _jsonLoader();
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final rawList = decoded['notices'] as List<dynamic>;
    final overrides = _localStorage.loadReadOverrides();

    _inMemoryNotices = rawList.map((item) {
      final map = Map<String, dynamic>.from(item as Map<String, dynamic>);
      final id = map['id'] as String;
      if (overrides.containsKey(id)) {
        map['is_read'] = overrides[id];
      }
      return map;
    }).toList();

    return _inMemoryNotices!;
  }

  Future<void> resetToInitialData() async {
    await _localStorage.clearOverrides();
    _inMemoryNotices = null;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final debugController = _readDebugController();
    final method = options.method.toUpperCase();
    final path = options.path;

    if (method == 'GET' && path == '/notices') {
      return _handleGetNotices(options, debugController);
    }

    if (method == 'POST' && path == '/notices/read-all') {
      return _handleMarkAllRead(options, debugController);
    }

    final singleReadMatch = RegExp(
      r'^/notices/([^/]+)/(read|unread)$',
    ).firstMatch(path);
    if (method == 'POST' && singleReadMatch != null) {
      final id = singleReadMatch.group(1)!;
      final isRead = singleReadMatch.group(2) == 'read';
      return _handleMarkSingle(options, debugController, id, isRead: isRead);
    }

    return _jsonResponse(
      statusCode: 404,
      body: <String, dynamic>{'error': 'Endpoint not found'},
    );
  }

  Future<ResponseBody> _handleGetNotices(
    RequestOptions options,
    MockDebugController debugController,
  ) async {
    final delay = _fetchDelayOverride ?? debugController.currentFetchDelay;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    final online = await _connectivityService.hasConnection();
    if (!online) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }

    if (debugController.consumeFailNextLoad()) {
      return _jsonResponse(
        statusCode: 503,
        body: <String, dynamic>{'error': 'Simulated load failure'},
      );
    }

    if (debugController.consumeForceEmpty()) {
      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': <Map<String, dynamic>>[],
        },
      );
    }

    final notices = await _ensureLoaded();
    final filter = options.queryParameters['filter'];
    final filtered = filter == 'unread'
        ? notices.where((n) => n['is_read'] == false).toList()
        : notices;

    return _jsonResponse(
      statusCode: 200,
      body: <String, dynamic>{
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': filtered.map(Map<String, dynamic>.from).toList(),
      },
    );
  }

  Future<ResponseBody> _handleMarkSingle(
    RequestOptions options,
    MockDebugController debugController,
    String id, {
    required bool isRead,
  }) async {
    final delay =
        _mutationDelayOverride ?? debugController.currentMutationDelay;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    final online = await _connectivityService.hasConnection();
    if (!online) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }

    if (debugController.consumeFailNextSave()) {
      return _jsonResponse(
        statusCode: 500,
        body: <String, dynamic>{'error': 'Simulated save failure'},
      );
    }

    final notices = await _ensureLoaded();
    final index = notices.indexWhere((n) => n['id'] == id);
    if (index == -1) {
      return _jsonResponse(
        statusCode: 404,
        body: <String, dynamic>{'error': 'Notice not found'},
      );
    }

    notices[index]['is_read'] = isRead;
    await _localStorage.saveReadFlag(id, isRead: isRead);

    return _jsonResponse(
      statusCode: 200,
      body: <String, dynamic>{'id': id, 'is_read': isRead},
    );
  }

  Future<ResponseBody> _handleMarkAllRead(
    RequestOptions options,
    MockDebugController debugController,
  ) async {
    final delay =
        _mutationDelayOverride ?? debugController.currentMutationDelay;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    final online = await _connectivityService.hasConnection();
    if (!online) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }

    if (debugController.consumeFailNextSave()) {
      return _jsonResponse(
        statusCode: 500,
        body: <String, dynamic>{'error': 'Simulated save failure'},
      );
    }

    final notices = await _ensureLoaded();
    var updated = 0;
    final overrides = <String, bool>{};

    for (final notice in notices) {
      if (notice['is_read'] == false) {
        notice['is_read'] = true;
        updated++;
      }
      overrides[notice['id'] as String] = true;
    }

    await _localStorage.saveReadFlags(overrides);

    return _jsonResponse(
      statusCode: 200,
      body: <String, dynamic>{'updated': updated},
    );
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, dynamic> body,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
