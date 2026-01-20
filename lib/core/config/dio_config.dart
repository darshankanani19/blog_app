import 'package:blog_app/core/config/dio_interceptor.dart';
import 'package:dio/dio.dart';

class DioClient {
  static getDio() {
    Dio dio = Dio(BaseOptions(baseUrl: "https://jsonplaceholder.typicode.com"));
    dio.interceptors.add(DioInterceptor());
    return dio;
  }
}
