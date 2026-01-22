import 'package:blog_app/core/config/dio_config.dart';
import 'package:blog_app/core/model/postCommentModel.dart';
import 'package:blog_app/core/model/postModel.dart';
import 'package:blog_app/core/storage/sqlLiteService.dart';
import 'package:dio/dio.dart';

class PostService {
  final Dio _dio = DioClient.getDio();

  Future<List<PostModel>> getAllPost() async {
    final response = await _dio.get("/posts");
    return (response.data as List).map((e) => PostModel.fromJson(e)).toList();
  }

  Future<PostModel> getPost(int id) async {
    final response = await _dio.get("/posts/$id");
    return PostModel.fromJson(response.data);
  }

  Future<List<PostCommentModel>> getComments(int postId) async {
    final response = await _dio.get("/posts/$postId/comments");
    return (response.data as List)
        .map((e) => PostCommentModel.fromJson(e))
        .toList();
  }
}
