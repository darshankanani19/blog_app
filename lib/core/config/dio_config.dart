import 'package:blog_app/core/config/dio_interceptor.dart';
import 'package:dio/dio.dart';

class DioClient {
  static Dio getDio() {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: "https://jsonplaceholder.typicode.com",
        headers: {
          'User-Agent':
              'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
          'Accept': 'application/json',
        },
      ),
    );
    dio.interceptors.add(DioInterceptor());
    return dio;
  }
}
