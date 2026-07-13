import 'package:dio/dio.dart';
import 'api_config.dart';
import 'api_exception.dart';

/// Wraps Dio with the API base URL, bearer-token auth, and translation of
/// Dio errors into [ApiException]. The token is set by the auth layer once
/// login succeeds (or once a persisted token is restored on app start).
///
/// Response shapes are NOT normalized here: auth endpoints (signup/login/
/// profile) wrap their payload as `{ data: {...} }` via the backend's
/// `serialize()` helper, while the domain CRUD endpoints (vehicles,
/// customers, etc.) return raw JSON directly. Callers know which shape to
/// expect for the endpoint they're hitting.
class ApiClient {
  ApiClient() : dio = Dio(BaseOptions(baseUrl: apiBaseUrl)) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (_token != null) {
            options.headers['Authorization'] = 'Bearer $_token';
          }
          handler.next(options);
        },
      ),
    );
  }

  final Dio dio;
  String? _token;

  void setToken(String? token) => _token = token;

  Future<dynamic> get(String path, {Map<String, dynamic>? query}) async {
    final response = await _run(() => dio.get(path, queryParameters: query));
    return response.data;
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    final response = await _run(() => dio.post(path, data: body));
    return response.data;
  }

  Future<dynamic> put(String path, Map<String, dynamic> body) async {
    final response = await _run(() => dio.put(path, data: body));
    return response.data;
  }

  Future<Response<dynamic>> _run(Future<Response<dynamic>> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
