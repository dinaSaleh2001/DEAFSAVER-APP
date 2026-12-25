import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:grad/core/api/auth_interceptor.dart';

import '../utils/app_endpoints.dart';

const String _applicationJson = "application/json";
const String _contentType = "Content-Type";

class DioConsumer {
  late Dio dio;

  DioConsumer({required this.dio}) {
    Map<String, dynamic> headers = {
      _contentType: _applicationJson,
    };

    dio.options = BaseOptions(
      baseUrl: AppEndpoints.baseUrl,
      headers: headers,
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );

    final cookieJar = CookieJar(
      ignoreExpires: true,
    );
    dio.interceptors.add(CookieManager(cookieJar));
    dio.interceptors.add(AuthInterceptor());

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        if (options.uri.toString().contains("change-password") || options.uri.toString().contains("editprofile") ) {
          final cookie = options.headers["Cookie"];
          final csrfToken = cookie.toString().split(";")[0].split("=")[1];

          options.headers["X-CSRFToken"] = csrfToken;

          return handler.next(options);
        }

        return handler.next(options);
      },
    ));
  }

  Future<Response> get({
    required String endpoint,
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? data,
    dynamic formData,
  }) async {
    return await dio.get(
      endpoint,
      queryParameters: queryParams,
      data: formData ?? data,
    );
  }

  Future<Response> post({
    required String endpoint,
    Map<String, dynamic>? queries,
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
    FormData? formData,
  }) async {
    if (headers != null) {
      for (var header in headers.entries) {
        dio.options.headers[header.key] = header.value;
      }
    }

    return await dio.post(
      endpoint,
      queryParameters: queries,
      data: formData ?? data,
    );
  }

  Future<Response> patch({
    required String endpoint,
    Map<String, dynamic>? queries,
    Map<String, dynamic>? data,
    FormData? formData,
  }) async {
    return await dio.patch(
      endpoint,
      queryParameters: queries,
      data: formData ?? data,
    );
  }

  Future<Response> put({
    required String endpoint,
    Map<String, dynamic>? queries,
    Map<String, dynamic>? data,
    FormData? formData,
  }) async {
    return await dio.put(
      endpoint,
      queryParameters: queries,
      data: formData ?? data,
    );
  }

  Future<Response> delete({
    required String endpoint,
    Map<String, dynamic>? queries,
    Map<String, dynamic>? data,
  }) async {
    return await dio.delete(endpoint, queryParameters: queries, data: data);
  }
}
