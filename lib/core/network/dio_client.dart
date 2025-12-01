import 'package:dio/dio.dart';

import '../logger.dart';

class DioClient {
  final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: "https://jsonplaceholder.typicode.com/",
            connectTimeout: Duration(seconds: 10),
            receiveTimeout: Duration(seconds: 10),
            headers: {'Content-Type': 'application/json'},
          ),
        )
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              logger.i("REQUEST => ${options.method} ${options.uri}");
              return handler.next(options);
            },
            onResponse: (response, handler) {
              logger.i("RESPONSE => ${response.data}");
              return handler.next(response);
            },
            onError: (error, handler) {
              logger.e("ERROR => ${error.message}");
              return handler.next(error);
            },
          ),
        );
}
