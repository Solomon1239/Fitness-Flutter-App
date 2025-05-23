import 'package:dio/dio.dart';
import 'package:get/get.dart' show Get, Inst, GetLifeCycleBase;
import 'package:logger/logger.dart';

import 'package:ads_app_fitness_model/controllers/common/app_controller.dart';

extension ApiResponse<T> on Response<T> {
  bool get isOk => statusCode! >= 200 && statusCode! <= 299;
  T? get body => data;
  String? get statusText => statusMessage;
}

class AuthInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final appController = Get.find<AppController>();

    if (appController.aboutMe.isLogged) {
      options.headers['Authorization'] = 'Bearer ${appController.aboutMe.token}';
    }
    // if (appController.aboutMe.sessionId != null) {
    //   options.headers['X-Session'] = appController.aboutMe.sessionId;
    // }
    // if (appController.aboutMe.uuid != null) {
    //   options.headers['X-UUID'] = appController.aboutMe.uuid;
    // }

    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final appController = Get.find<AppController>();
    if (response.statusCode == 401 && appController.aboutMe.isLogged) {
      appController.logout();
    }
    // if (response.headers.value('X-Session') != null) {
    //   appController.setSessionId(response.headers.value('X-Session')!);
    // }
    // if (response.headers.value('X-UUID') != null) {
    //   appController.setSessionId(response.headers.value('X-UUID')!);
    // }
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    Logger().d('ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
    super.onError(err, handler);
  }
}

typedef Future<Response<T>> RetryRequest<T>();

class ApiProvider with GetLifeCycleBase {
  final String? host;
  late Dio _dio;

  ApiProvider({this.host}) {
    $configureLifeCycle();
  }
  @override
  void onInit() {
    _dio = Dio(BaseOptions(baseUrl: host ?? '', followRedirects: true, headers: {
      'Content-Type': 'application/json',
    }));
    _dio.interceptors.add(AuthInterceptors());

    super.onInit();
  }

  Future<Response> get(
    String url, {
    Map<String, dynamic>? query,
    Options? options,
    CancelToken? cancelToken,
    bool withCache = false,
    bool writeCache = false,
  }) async {
    try {
      Response? result;

      result = await _dio.get(url, queryParameters: query, options: options, cancelToken: cancelToken);

      return result;
    } on DioError catch (e) {
      return e.response!;
    }
  }

  Future<Response> post(
    String url,
    data, {
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    try {
      var result = await _dio.post(
        url,
        data: data,
        queryParameters: query,
        options: options,
      );
      Logger().d("Res232323 ${result.statusCode}");
      return result;
    } on DioError catch (e) {
      return e.response!;
    }
  }

  Future<Response> postWithProgress(
    String url,
    data, {
    Map<String, dynamic>? query,
    Options? options,
    ProgressCallback? onSendProgress,
  }) async {
    try {
      var result = await _dio.post(
        url,
        data: data,
        queryParameters: query,
        options: options,
        onSendProgress: onSendProgress,
      );
      return result;
    } on DioError catch (e) {
      return e.response!;
    }
  }

  Future<Response> patch(
    String url,
    data, {
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    try {
      var result = await _dio.patch(
        url,
        data: data,
        queryParameters: query,
        options: options,
      );
      return result;
    } on DioError catch (e) {
      return e.response!;
    }
  }

  Future<Response> put(
    String url,
    data, {
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    try {
      var result = await _dio.put(
        url,
        data: data,
        queryParameters: query,
        options: options,
      );
      return result;
    } on DioError catch (e) {
      Logger().d(e);
      return e.response!;
    }
  }

  Future<Response> delete(
    String url, {
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    try {
      var result = await _dio.delete(
        url,
        queryParameters: query,
        options: options,
      );
      return result;
    } on DioError catch (e) {
      return e.response!;
    }
  }
}
