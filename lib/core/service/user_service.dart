import 'package:blog_app/core/config/dio_config.dart';
import 'package:blog_app/core/model/userModel.dart';
import 'package:dio/dio.dart';

class UserService {
  final Dio _dio = DioClient.getDio();

  Future<List<UserModel>> getAllUser() async {
    Response response = await _dio.get("/users");
    return (response.data as List).map((e) => UserModel.fromJson(e)).toList();
  }

  Future<UserModel> getUser(int id) async {
    Response response = await _dio.get("/users/$id");
    return UserModel.fromJson(response.data);
  }
}
