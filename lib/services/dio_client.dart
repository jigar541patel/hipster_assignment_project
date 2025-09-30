import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import 'api_constants.dart';

class DioClient {
  final Dio _dio;

  DioClient({String? token})
      : _dio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
            contentType: 'application/json',
            headers: {"x-api-key": "reqres-free-v1"},
            validateStatus: (status) => status != null && status < 500,
          ),
        ) {
    _dio.interceptors.addAll([
      AuthorizationInterceptor(token),
      LoggerInterceptor(),
    ]);
  }

  // ✅ Public POST method
  Future<Response> post(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.post(
      endpoint,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response> delete(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.delete(
      endpoint,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  // ✅ Public GET method
  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.get(
      endpoint,
      queryParameters: queryParameters,
      options: options,
    );
  }

  // Optional getter if you want to expose raw Dio (not required in clean arch)
  Dio get client => _dio;
}

class AuthorizationInterceptor extends Interceptor {
  final String? token;

  AuthorizationInterceptor(this.token);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }
}

class LoggerInterceptor extends Interceptor {
  final Logger _logger = Logger(
    printer: PrettyPrinter(methodCount: 0),
  );

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _logger.i('${options.method} ${options.uri}');
    _logger.d('Headers: ${options.headers}');
    _logger.d('Body: ${options.data}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _logger.d('Response [${response.statusCode}]: ${response.data}');
    super.onResponse(response, handler);
  }

  // @override
  // void onError(DioException err, ErrorInterceptorHandler handler) {
  //   _logger.e('Error: ${err.message}');
  //   super.onError(err, handler);
  // }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final response = err.response;
    if (response != null) {
      _logger.e('Error [${response.statusCode}]: ${response.data}');
    } else {
      _logger.e('Error: ${err.message}');
    }
    super.onError(err, handler);
  }
}
