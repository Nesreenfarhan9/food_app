
import 'package:dio/dio.dart';

import 'api_error_model.dart';

class ErrorHandler implements Exception {
  late ApiErrorModel apiErrorModel;

  ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      apiErrorModel = _handleDioError(error);
    } else {
      apiErrorModel = ApiErrorModel(
        message: 'Something went wrong',
      );
    }
  }
}

ApiErrorModel _handleDioError(DioException error) {
  final data = error.response?.data;

  if (data != null) {
    try {
      if (data is Map<String, dynamic>) {
        return ApiErrorModel.fromJson(data);
      }

      if (data is String) {
        return ApiErrorModel(
          message: data,
          errors: {
            'general': [data],
          },
        );
      }
    } catch (_) {}
  }

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return ApiErrorModel(
        message: 'Connection timeout',
      );

    case DioExceptionType.sendTimeout:
      return ApiErrorModel(
        message: 'Send timeout',
      );

    case DioExceptionType.receiveTimeout:
      return ApiErrorModel(
        message: 'Receive timeout',
      );

    case DioExceptionType.cancel:
      return ApiErrorModel(
        message: 'Request cancelled',
      );

    case DioExceptionType.connectionError:
      return ApiErrorModel(
        message: 'No internet connection',
      );

    default:
      return ApiErrorModel(
        message: 'Something went wrong',
      );
  }
}