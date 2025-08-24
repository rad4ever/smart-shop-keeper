import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../constants/app_constants.dart';
import '../errors/exceptions.dart';

class ApiClient {
  late final Dio _dio;
  late final FlutterSecureStorage _secureStorage;
  late final Connectivity _connectivity;
  late final InternetConnectionChecker _internetChecker;

  ApiClient() {
    _secureStorage = const FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
    );
    _connectivity = Connectivity();
    _internetChecker = InternetConnectionChecker();
    _initializeDio();
  }

  void _initializeDio() {
    final baseUrl = dotenv.env['API_BASE_URL'] ?? 'https://api.smartshopkeeper.com/v1';
    
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(seconds: AppConstants.connectionTimeoutSeconds),
      receiveTimeout: Duration(seconds: AppConstants.receiveTimeoutSeconds),
      sendTimeout: Duration(seconds: AppConstants.apiTimeoutSeconds),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent': AppConstants.userAgent,
      },
    ));

    _setupInterceptors();
  }

  void _setupInterceptors() {
    // Request Interceptor
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Check internet connection
        final hasConnection = await _hasInternetConnection();
        if (!hasConnection) {
          handler.reject(DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
            message: 'No internet connection',
          ));
          return;
        }

        // Add authentication token
        final token = await _secureStorage.read(key: AppConstants.keyAuthToken);
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }

        // Add branch ID if available
        final branchId = await _secureStorage.read(key: AppConstants.keyBranchId);
        if (branchId != null) {
          options.headers['X-Branch-ID'] = branchId;
        }

        // Add request timestamp
        options.headers['X-Request-Timestamp'] = DateTime.now().millisecondsSinceEpoch.toString();

        handler.next(options);
      },
      onResponse: (response, handler) {
        _logResponse(response);
        handler.next(response);
      },
      onError: (error, handler) async {
        _logError(error);

        // Handle token refresh
        if (error.response?.statusCode == 401) {
          final refreshed = await _refreshToken();
          if (refreshed) {
            // Retry the request with new token
            final cloneReq = await _retryRequest(error.requestOptions);
            handler.resolve(cloneReq);
            return;
          }
        }

        handler.next(_handleDioError(error));
      },
    ));

    // Logging Interceptor (only in debug mode)
    if (dotenv.env['DEBUG_MODE'] == 'true') {
      _dio.interceptors.add(LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        logPrint: (obj) {
          // Custom logging implementation
          print('[API] $obj');
        },
      ));
    }
  }

  Future<bool> _hasInternetConnection() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }
    return await _internetChecker.hasConnection;
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await _secureStorage.read(key: AppConstants.keyRefreshToken);
      if (refreshToken == null) return false;

      final response = await _dio.post(
        '/auth/refresh',
        data: {'refresh_token': refreshToken},
        options: Options(
          headers: {'Authorization': null}, // Remove old token
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        await _secureStorage.write(key: AppConstants.keyAuthToken, value: data['access_token']);
        if (data['refresh_token'] != null) {
          await _secureStorage.write(key: AppConstants.keyRefreshToken, value: data['refresh_token']);
        }
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<Response> _retryRequest(RequestOptions requestOptions) async {
    final token = await _secureStorage.read(key: AppConstants.keyAuthToken);
    if (token != null) {
      requestOptions.headers['Authorization'] = 'Bearer $token';
    }
    return _dio.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: Options(
        method: requestOptions.method,
        headers: requestOptions.headers,
      ),
    );
  }

  DioException _handleDioError(DioException error) {
    String message;
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = 'Request timeout. Please try again.';
        break;
      case DioExceptionType.connectionError:
        message = 'Connection error. Please check your internet connection.';
        break;
      case DioExceptionType.badResponse:
        message = _getErrorMessageFromResponse(error.response);
        break;
      case DioExceptionType.cancel:
        message = 'Request was cancelled.';
        break;
      default:
        message = 'An unexpected error occurred.';
        break;
    }
    
    return DioException(
      requestOptions: error.requestOptions,
      type: error.type,
      message: message,
      response: error.response,
    );
  }

  String _getErrorMessageFromResponse(Response? response) {
    if (response?.data != null) {
      try {
        final data = response!.data;
        if (data is Map<String, dynamic>) {
          return data['message'] ?? data['error'] ?? 'Server error occurred.';
        }
      } catch (e) {
        // Ignore parsing errors
      }
    }
    
    switch (response?.statusCode) {
      case 400:
        return 'Bad request. Please check your input.';
      case 401:
        return 'Authentication failed. Please login again.';
      case 403:
        return 'Access denied. You don\'t have permission for this action.';
      case 404:
        return 'Resource not found.';
      case 422:
        return 'Validation error. Please check your input.';
      case 500:
        return 'Internal server error. Please try again later.';
      default:
        return 'Server error occurred.';
    }
  }

  void _logResponse(Response response) {
    // Custom response logging
    print('[API Response] ${response.requestOptions.method} ${response.requestOptions.path} -> ${response.statusCode}');
  }

  void _logError(DioException error) {
    // Custom error logging
    print('[API Error] ${error.requestOptions.method} ${error.requestOptions.path} -> ${error.message}');
  }

  // Generic HTTP methods
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _convertDioExceptionToAppException(e);
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _convertDioExceptionToAppException(e);
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _convertDioExceptionToAppException(e);
    }
  }

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _convertDioExceptionToAppException(e);
    }
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _convertDioExceptionToAppException(e);
    }
  }

  // File upload
  Future<Response<T>> upload<T>(
    String path,
    File file, {
    String fileKey = 'file',
    Map<String, dynamic>? fields,
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final formData = FormData();
      
      // Add file
      formData.files.add(MapEntry(
        fileKey,
        await MultipartFile.fromFile(file.path, filename: file.path.split('/').last),
      ));
      
      // Add other fields
      if (fields != null) {
        fields.forEach((key, value) {
          formData.fields.add(MapEntry(key, value.toString()));
        });
      }

      return await _dio.post<T>(
        path,
        data: formData,
        onSendProgress: onSendProgress,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _convertDioExceptionToAppException(e);
    }
  }

  // File download
  Future<Response> download(
    String path,
    String savePath, {
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await _dio.download(
        path,
        savePath,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    } on DioException catch (e) {
      throw _convertDioExceptionToAppException(e);
    }
  }

  AppException _convertDioExceptionToAppException(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException(
          message: 'Request timeout. Please try again.',
          code: 'TIMEOUT',
        );
      case DioExceptionType.connectionError:
        return const NetworkException(
          message: 'Connection error. Please check your internet connection.',
          code: 'CONNECTION_ERROR',
        );
      case DioExceptionType.badResponse:
        return _handleBadResponse(dioError.response);
      case DioExceptionType.cancel:
        return const AppException(
          message: 'Request was cancelled.',
          code: 'CANCELLED',
        );
      default:
        return const ServerException(
          message: 'An unexpected error occurred.',
          code: 'UNKNOWN',
        );
    }
  }

  AppException _handleBadResponse(Response? response) {
    final statusCode = response?.statusCode;
    final data = response?.data;
    
    String message = 'Server error occurred.';
    String? code;
    Map<String, List<String>>? fieldErrors;
    
    if (data is Map<String, dynamic>) {
      message = data['message'] ?? message;
      code = data['code'];
      
      // Handle validation errors
      if (data['errors'] is Map<String, dynamic>) {
        fieldErrors = Map<String, List<String>>.from(
          data['errors'].map((key, value) => MapEntry(
            key,
            (value as List).map((e) => e.toString()).toList(),
          )),
        );
      }
    }
    
    switch (statusCode) {
      case 400:
        return ValidationException(
          message: message,
          code: code ?? 'BAD_REQUEST',
          fieldErrors: fieldErrors,
          data: data,
        );
      case 401:
        return AuthenticationException(
          message: message,
          code: code ?? 'UNAUTHORIZED',
          data: data,
        );
      case 403:
        return AuthorizationException(
          message: message,
          code: code ?? 'FORBIDDEN',
          data: data,
        );
      case 404:
        return NotFoundException(
          message: message,
          code: code ?? 'NOT_FOUND',
          data: data,
        );
      case 422:
        return ValidationException(
          message: message,
          code: code ?? 'VALIDATION_ERROR',
          fieldErrors: fieldErrors,
          data: data,
        );
      default:
        return ServerException(
          message: message,
          code: code ?? 'SERVER_ERROR',
          data: data,
        );
    }
  }

  // Clear stored tokens (for logout)
  Future<void> clearTokens() async {
    await _secureStorage.delete(key: AppConstants.keyAuthToken);
    await _secureStorage.delete(key: AppConstants.keyRefreshToken);
  }

  // Update base URL (if needed)
  void updateBaseUrl(String newBaseUrl) {
    _dio.options.baseUrl = newBaseUrl;
  }

  void dispose() {
    _dio.close(force: true);
  }
}
