import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/api_constants.dart';

class DioClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Accept'] = 'application/json';
          debugPrint(
            'apifootball REQUEST ${options.method} ${options.uri} | key=${ApiConstants.maskedApiKey}',
          );
          return handler.next(options);
        },
        onResponse: (response, handler) {
          final data = response.data;
          final count = data is List ? data.length : 'N/D';
          debugPrint(
            'apifootball RESPONSE ${response.statusCode} ${response.requestOptions.path} | items=$count',
          );
          return handler.next(response);
        },
        onError: (error, handler) {
          debugPrint(
            'apifootball ERROR ${error.response?.statusCode ?? error.type} ${error.requestOptions.path}: ${error.message}',
          );
          return handler.next(error);
        },
      ),
    );

    return dio;
  }
}
