import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/inactive_user_dialog.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/features/authentication/presentation/bloc/authentication_bloc.dart';
import 'package:ichargeon/features/network/domain/entities/enum.dart';
import 'package:ichargeon/features/network/presentation/cubit/network_cubit.dart';
import 'package:ichargeon/features/network/presentation/cubit/network_state.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ApiClient {
  final Dio _dio;
  final NetworkCubit _networkCubit = AppRouter.networkCubit;
  final talker = AppLogger();
  static const Duration _defaultTimeout = Duration(seconds: 35);
  static final localStorage = GlobalLocalStorage();
  late final StreamSubscription<NetworkState> _networkSubscription;
  final Map<String, PendingRequest> _pendingRequests = {};
  static String _baseUrl = ApiConfig.BASE_URL;
  Map<String, String> _headers = {};
  static bool _isLoggingOut = false;
  static bool _isInactiveDialogShown = false;

  ApiClient({String? customBaseUrl})
      : _dio = Dio(BaseOptions(
          baseUrl: customBaseUrl ?? _baseUrl,
          connectTimeout: _defaultTimeout,
          receiveTimeout: _defaultTimeout,
        )) {
    if (customBaseUrl != null) {
      _baseUrl = customBaseUrl;
    }
    _dio.transformer = BackgroundTransformer()..jsonDecodeCallback = parseJson;
    _initializeInterceptors();
    _listenToNetworkChanges();
  }

  void updateBaseUrl(String newBaseUrl) {
    _baseUrl = newBaseUrl;
    _dio.options.baseUrl = newBaseUrl;
  }

  void updateHeaders(Map<String, String> newHeaders) {
    _headers = newHeaders;
  }

  void _initializeInterceptors() {
    _dio.interceptors.add(RetryInterceptor(
      dio: _dio,
      logPrint: AppLogger.logError,
      retries: 3,
      retryDelays: const [
        Duration(seconds: 1),
        Duration(seconds: 3),
        Duration(seconds: 6),
      ],
      retryEvaluator: (error, attempt) {
        return error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.sendTimeout ||
            error.type == DioExceptionType.receiveTimeout ||
            error.type == DioExceptionType.connectionError;
      },
    ));

    _dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 90,
      enabled: kDebugMode,
    ));
    AppLogger.logInfo(_getAuthToken());
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        if (_headers.isEmpty) {
          options.headers.addAll({
            'Authorization': 'Bearer ${_getAuthToken()}',
          });
        } else {
          options.headers.addAll(_headers);
        }
        return handler.next(options);
      },
      onError: (DioException e, ErrorInterceptorHandler handler) async {
        final status = e.response?.statusCode;
        final message = _extractMessage(e.response?.data).toLowerCase();
        if (_isInactiveUser(status, message)) {
          _showInactiveDialog(isBlocked: message.contains('blocked'));
        } else if (status == 401 ||
            status == 422 ||
            message.contains('user not found')) {
          logout();
        }

        if (_isNetworkError(e) &&
            _networkCubit.state.status == NetworkConnectionStatus.offline) {
          _storeRequestForLaterRetry(e.requestOptions);
          return handler.reject(e);
        }
        return handler.next(e);
      },
    ));
  }

  String _extractMessage(dynamic data) {
    if (data is Map) {
      final m = data['message'] ?? data['error'] ?? data['msg'];
      return m?.toString() ?? '';
    }
    return data is String ? data : '';
  }

  // Server (422): "User is blocked" / "User is inactive".
  bool _isInactiveUser(int? status, String message) {
    return status == 422 &&
        (message.contains('user is blocked') ||
            message.contains('user is inactive'));
  }

  void _showInactiveDialog({required bool isBlocked}) {
    if (_isInactiveDialogShown) return;
    if (localStorage.getString(GlobalLocalStorageKeys.AUTH_TOKEN) == null) {
      return;
    }
    _isInactiveDialogShown = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final overlayContext = navigatorKey.currentState?.overlay?.context;
      if (overlayContext == null) {
        _isInactiveDialogShown = false;
        return;
      }
      showDialog(
        context: overlayContext,
        barrierDismissible: false,
        builder: (dialogContext) => InactiveUserDialog(
          isBlocked: isBlocked,
          onOk: () {
            Navigator.of(dialogContext).pop();
            _isInactiveDialogShown = false;
            logout();
          },
        ),
      );
    });
  }

  bool _isNetworkError(DioException e) {
    return e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout;
  }

  void _listenToNetworkChanges() {
    _networkSubscription = _networkCubit.stream.listen((state) {
      if (state.status == NetworkConnectionStatus.online) {
        Future.delayed(
            const Duration(milliseconds: 500), _retryPendingRequests);
      }
    });
  }

  void _storeRequestForLaterRetry(RequestOptions options) {
    final requestId =
        '${DateTime.now().millisecondsSinceEpoch}-${options.path}';
    final pendingRequest = PendingRequest(
      id: requestId,
      method: options.method,
      endpoint: options.path,
      data: options.data,
      queryParameters: options.queryParameters,
      headers: Map<String, dynamic>.from(options.headers),
      completer: Completer<Response>(),
    );

    _pendingRequests[requestId] = pendingRequest;
    AppLogger.logError(
        'Network unavailable. Request saved for later retry: ${options.method} ${options.path}');
  }

  Future<void> _retryPendingRequests() async {
    if (_pendingRequests.isEmpty) return;

    AppLogger.logError(
        'Internet connection restored. Retrying ${_pendingRequests.length} pending requests');

    final requestsToRetry = Map<String, PendingRequest>.from(_pendingRequests);
    _pendingRequests.clear();

    final sortedRequests = requestsToRetry.values.toList()
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

    for (final request in sortedRequests) {
      try {
        final options = RequestOptions(
          path: request.endpoint,
          method: request.method,
          data: request.data,
          queryParameters: request.queryParameters,
          headers: request.headers,
          baseUrl: _dio.options.baseUrl,
        );

        final response = await _dio.fetch(options);
        request.completer.complete(response);
        AppLogger.logError(
            'Successfully retried request: ${request.method} ${request.endpoint}');
      } catch (e) {
        AppLogger.logError(
            'Failed to retry request: ${request.method} ${request.endpoint} — $e');
        if (e is DioException) {
          request.completer.completeError(e);
        } else {
          request.completer.completeError(DioException(
            requestOptions: RequestOptions(path: request.endpoint),
            error: e,
          ));
        }
      }
    }
  }

  void dispose() {
    try {
      _networkSubscription.cancel();
    } catch (_) {
      AppLogger.logError("Dispose failed: network subscription already closed");
    }
  }

  String _getAuthToken() {
    return localStorage.getString(GlobalLocalStorageKeys.AUTH_TOKEN) ?? '';
  }

  Future<Response> _handleTimeout(
    Future<Response> Function() apiCall, {
    Duration? timeout,
    bool navigateOnTimeout = true,
    VoidCallback? onTimeoutCancel,
  }) async {
    try {
      return await apiCall().timeout(
        timeout ?? _defaultTimeout,
        onTimeout: () {
          onTimeoutCancel?.call();
          throw TimeoutException('API Request Timed Out');
        },
      );
    } on TimeoutException {
      if (navigateOnTimeout) _navigateToTimeoutErrorScreen();
      rethrow;
    } on DioException catch (e) {
      if (navigateOnTimeout &&
          (e.type == DioExceptionType.connectionTimeout ||
              e.type == DioExceptionType.sendTimeout ||
              e.type == DioExceptionType.receiveTimeout)) {
        _navigateToTimeoutErrorScreen();
      }
      rethrow;
    }
  }

  void _navigateToTimeoutErrorScreen() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_networkCubit.state.status == NetworkConnectionStatus.offline) {
        GoRouter.of(navigatorKey.currentContext!).go(Routes.NOT_INTERNET);
      } else {
        GoRouter.of(navigatorKey.currentContext!).go(Routes.API_TIMEOUT_ERROR);
      }
    });
  }

  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
    Duration? timeout,
    CancelToken? cancelToken,
    bool navigateOnTimeout = true,
    bool retry = true,
  }) async {
    try {
      // Cancel the underlying request when our own timeout fires, so Dio
      // doesn't keep the call (and its retries) alive in the background.
      final token = cancelToken ?? CancelToken();
      return await _handleTimeout(
        () => _dio.get(
          endpoint,
          queryParameters: queryParams,
          options: Options(
            headers: _headers,
            extra: {'ro_disable_retry': !retry},
            receiveTimeout: timeout,
          ),
          cancelToken: token,
        ),
        onTimeoutCancel: () => token.cancel('timeout'),
        timeout: timeout ?? _defaultTimeout,
        navigateOnTimeout: navigateOnTimeout,
      );
    } on DioException catch (e) {
      if (_isNetworkError(e) &&
          _networkCubit.state.status == NetworkConnectionStatus.offline) {
        return _queueOfflineRequest('GET', endpoint, queryParams: queryParams);
      }
      AppLogger.logError(
          'Method:GET \n Request:$endpoint\n Error Response:${e.response?.data}\n Error Message:${e.message}');
      rethrow;
    }
  }

  Future<Response> post(
    String endpoint, {
    Object? data,
    Duration? timeout,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _handleTimeout(
        () => _dio.post(
          endpoint,
          data: data,
          options: Options(headers: _headers),
          cancelToken: cancelToken,
        ),
        timeout: timeout ?? _defaultTimeout,
      );
    } on DioException catch (e) {
      if (_networkCubit.state.status == NetworkConnectionStatus.offline) {
        return _queueOfflineRequest('POST', endpoint, data: data);
      }
      AppLogger.logError(
          'Method:POST \n Request:$endpoint\n Error Response:${e.response?.data}\n Error Message:${e.message}');
      rethrow;
    }
  }

  Future<Response> put(
    String endpoint, {
    Object? data,
    Duration? timeout,
  }) async {
    try {
      return await _handleTimeout(
        () => _dio.put(
          endpoint,
          data: data,
          options: Options(headers: _headers),
        ),
        timeout: timeout ?? _defaultTimeout,
      );
    } on DioException catch (e) {
      if (_networkCubit.state.status == NetworkConnectionStatus.offline) {
        return _queueOfflineRequest('PUT', endpoint, data: data);
      }

      AppLogger.logError(
          'Method:PUT \n Request:$endpoint\n Error Response:${e.response?.data}\n Error Message:${e.message}');
      rethrow;
    }
  }

  Future<Response> patch(
    String endpoint, {
    Object? data,
    Duration? timeout,
  }) async {
    try {
      return await _handleTimeout(
        () => _dio.patch(
          endpoint,
          data: data,
          options: Options(headers: _headers),
        ),
        timeout: timeout ?? _defaultTimeout,
      );
    } on DioException catch (e) {
      if (_networkCubit.state.status == NetworkConnectionStatus.offline) {
        return _queueOfflineRequest('PATCH', endpoint, data: data);
      }
      AppLogger.logError(
          'Method:PATCH \n Request:$endpoint\n Error Response:${e.response?.data}\n Error Message:${e.message}');
      rethrow;
    }
  }

  Future<Response> delete(
    String endpoint, {
    Object? data,
    Duration? timeout,
  }) async {
    try {
      return await _handleTimeout(
        () => _dio.delete(
          endpoint,
          data: data,
          options: Options(headers: _headers),
        ),
        timeout: timeout ?? _defaultTimeout,
      );
    } on DioException catch (e) {
      if (_networkCubit.state.status == NetworkConnectionStatus.offline) {
        return _queueOfflineRequest('DELETE', endpoint, data: data);
      }
      AppLogger.logError(
          'Method:DELETE \n Request:$endpoint\n Error Response:${e.response?.data}\n Error Message:${e.message}');
      rethrow;
    }
  }

  Future<Response> _queueOfflineRequest(String method, String endpoint,
      {Object? data, Map<String, dynamic>? queryParams}) {
    final requestId = '${DateTime.now().millisecondsSinceEpoch}-$endpoint';
    final completer = Completer<Response>();

    final pendingRequest = PendingRequest(
      id: requestId,
      method: method,
      endpoint: endpoint,
      data: data,
      queryParameters: queryParams,
      headers: {'Authorization': 'Bearer ${_getAuthToken()}'},
      completer: completer,
    );

    _pendingRequests[requestId] = pendingRequest;
    AppLogger.logError('Network offline. Request queued: $method $endpoint');

    return completer.future;
  }

  Future<void> logout() async {
    if (_isLoggingOut) return;
    String? token = localStorage.getString(GlobalLocalStorageKeys.AUTH_TOKEN);
    if (token != null) {
      _isLoggingOut = true;
      final context = navigatorKey.currentContext;
      if (context != null && context.mounted) {
        context.read<AuthenticationBloc>().add(AuthenticationEvent.logout());
      } else {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final safeContext = navigatorKey.currentContext;
          if (safeContext != null && safeContext.mounted) {
            safeContext
                .read<AuthenticationBloc>()
                .add(AuthenticationEvent.logout());
          }
        });
      }
    }
  }

  static void resetLogoutGuard() {
    _isLoggingOut = false;
  }
}

class PendingRequest {
  final String id;
  final String method;
  final String endpoint;
  final dynamic data;
  final Map<String, dynamic>? queryParameters;
  final Map<String, dynamic> headers;
  final Completer<Response> completer;
  final DateTime timestamp;

  PendingRequest({
    required this.id,
    required this.method,
    required this.endpoint,
    this.data,
    this.queryParameters,
    required this.headers,
    required this.completer,
  }) : timestamp = DateTime.now();
}

Future<dynamic> parseJson(String text) {
  return compute(jsonDecode, text);
}
