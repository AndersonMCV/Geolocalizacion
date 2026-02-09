import 'dart:math';
import 'package:dio/dio.dart';

class DioClient {
  static Dio createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://jsonplaceholder.typicode.com',
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // 🔹 Delay aleatorio entre 1 y 4 segundos
          final delay = Random().nextInt(4) + 1;
          await Future.delayed(Duration(seconds: delay));

          // 🔹 20% de probabilidad de error forzado
          final randomFail = Random().nextInt(100);
          if (randomFail < 20) {
            final errorCode = Random().nextBool() ? 500 : 401; // Fixed: Random().bool() -> Random().nextBool()
            return handler.reject(
              DioException(
                requestOptions: options,
                response: Response(
                  requestOptions: options,
                  statusCode: errorCode,
                ),
                type: DioExceptionType.badResponse,
                error: 'Simulated Network Failure: $errorCode',
              ),
            );
          }

          return handler.next(options);
        },
      ),
    );

    return dio;
  }
}
