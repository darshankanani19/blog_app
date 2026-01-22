import 'package:blog_app/core/config/dio_config.dart';
import 'package:blog_app/core/model/post_comment_model.dart';
import 'package:blog_app/core/model/post_model.dart';
import 'package:blog_app/core/storage/sql_lite_service.dart';
import 'package:dio/dio.dart';

class PostService {
  final Dio _dio = DioClient.getDio();

  Future<List<PostModel>> getAllPost() async {
    try {
      final response = await _dio.get("/posts");
      if (response.statusCode == 403) {
        throw Exception("UnAuthorized User server error");
      }
      DatabaseHelper.deleteAllPosts();

      var posts = (response.data as List)
          .map((e) => PostModel.fromJson(e))
          .toList();

      for (var post in posts) {
        await DatabaseHelper.insertPost(post);
      }
      print("Printing From Server");
      return posts;
    } catch (e) {
      print(e);
      print("Printing from databse");
      return await DatabaseHelper.getPosts();
    }
  }

  Future<PostModel> getPost(int id) async {
    try {
      final response = await _dio.get("/posts/$id");

      var post = PostModel.fromJson(response.data);

      await DatabaseHelper.insertPost(post);

      return post;
    } catch (e) {
      return await DatabaseHelper.getPost(id);
    }
  }

  Future<List<PostCommentModel>> getComments(int postId) async {
    try {
      final response = await _dio.get("/posts/$postId/comments");

      var comments = (response.data as List)
          .map((e) => PostCommentModel.fromJson(e))
          .toList();

      for (var comment in comments) {
        await DatabaseHelper.insertComment(comment);
      }

      return comments;
    } catch (e) {
      return await DatabaseHelper.getComments(postId);
    }
  }
}
