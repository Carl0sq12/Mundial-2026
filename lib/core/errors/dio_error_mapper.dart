import 'package:dio/dio.dart';

import 'app_exception.dart';

AppException mapDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const AppException('La petición superó el tiempo de espera');
    case DioExceptionType.connectionError:
      return const AppException('No existe conexión con el servidor');
    case DioExceptionType.badResponse:
      return AppException(
        'La API respondió con error ${error.response?.statusCode}',
      );
    default:
      return const AppException('Error inesperado al consultar los partidos');
  }
}
