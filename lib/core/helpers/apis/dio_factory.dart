import 'dart:io';

import 'package:app_food/core/helpers/apis/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioFactory {
  DioFactory._();

  static Dio? dio;

  static Future<Dio> getDio() async {
    const Duration timeOut = Duration(seconds: 60);

    if (dio == null) {
      dio = Dio();

      dio!
        ..options.baseUrl = ApiConstants.baseUrl
        ..options.connectTimeout = timeOut
        ..options.receiveTimeout = timeOut
        ..options.sendTimeout = timeOut
        ..options.headers = {
          'Accept': 'application/json',
        };

      final ioAdapter = IOHttpClientAdapter();

      ioAdapter.createHttpClient = () {
        final client = HttpClient();

        client.connectionTimeout = const Duration(seconds: 30);

        if (kDebugMode) {
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
        }

        return client;
      };

      dio!.httpClientAdapter = ioAdapter;

      addDioInterceptor();
    }

    return dio!;
  }

  static void setTokenIntoHeaderAfterLogin(String token) {
    dio?.options.headers['Authorization'] = 'Bearer $token';
  }

  static void addDioInterceptor() {
    if (kDebugMode && !kIsWeb) {
      dio?.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
          responseBody: true,
          error: true,
          compact: true,
        ),
      );
    }
  }

  static void resetDio() {
    dio = null;
  }
}