import 'package:dio/dio.dart';
import 'package:study_vn/core/values/app.constants.dart';

class BaseApiService {
  final Dio _dio;

  BaseApiService({String? baseUrl})
      : _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl ?? AppConstant.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      responseType: ResponseType.json,
    ),
  ) {
    // Thêm Interceptor mặc định
    _dio.interceptors.addAll([
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
      ),
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // 🟢 Thêm token nếu có
          final token = await _getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          // 🔴 Nếu bị 401 thì refresh token
          if (e.response?.statusCode == 401) {
            final refreshed = await _refreshToken();
            if (refreshed) {
              final retryRequest = await _retry(e.requestOptions);
              return handler.resolve(retryRequest);
            }
          }
          return handler.next(e);
        },
      ),
    ]);
  }

  Dio get client => _dio;

  /// GET
  Future<Response<T>> get<T>(
      String path, {
        Map<String, dynamic>? query,
        Options? options,
      }) {
    return _dio.get(path, queryParameters: query, options: options);
  }

  /// POST
  Future<Response<T>> post<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? query,
        Options? options,
      }) {
    return _dio.post(path, data: data, queryParameters: query, options: options);
  }

  /// PUT
  Future<Response<T>> put<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? query,
        Options? options,
      }) {
    return _dio.put(path, data: data, queryParameters: query, options: options);
  }

  /// DELETE
  Future<Response<T>> delete<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? query,
        Options? options,
      }) {
    return _dio.delete(path, data: data, queryParameters: query, options: options);
  }

  /// --- Helper private ---
  Future<String?> _getAccessToken() async {
    // TODO: Lấy token từ storage (Hive, SharedPreferences…)
    return null;
  }

  Future<bool> _refreshToken() async {
    // TODO: Gọi API refresh token, lưu lại token mới
    return false;
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );
    return _dio.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }
}
