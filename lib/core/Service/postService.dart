import 'package:blog_app/core/config/dio_config.dart';
import 'package:blog_app/core/model/postCommentModel.dart';
import 'package:blog_app/core/model/postModel.dart';
import 'package:blog_app/core/storage/sqlLiteService.dart';
import 'package:dio/dio.dart';

class PostService {
  final Dio _dio = DioClient.getDio();

  Future<List<PostModel>> getAllPost() async {
    Response response = await _dio.get("/posts");
    return (response.data as List).map((e) => PostModel.fromJson(e)).toList();
  }

  Future<PostModel> getPost(int id) async {
    Response response = await _dio.get("/posts/$id");
    return PostModel.fromJson(response.data);
  }

  Future<List<PostModel>> getUsersPost(int userId) async {
    Response response = await _dio.get("/posts?userId=$userId");
    return (response.data as List).map((e) => PostModel.fromJson(e)).toList();
  }

  Future<List<PostCommentModel>> getComments(int postId) async {
    Response response = await _dio.get("/posts/$postId/comments");
    return (response.data as List)
        .map((e) => PostCommentModel.fromJson(e))
        .toList();
  }

  Future<bool> addFavorite(int postId) async {
    try {
      await DatabaseHelper.insertFavorite(postId);
      print("added sql");
      PostModel post = await getPost(postId);
      post.isFavorite = true;
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> removeFavorite(int postId) async {
    try {
      await DatabaseHelper.deleteFavorite(postId);
      print("removed sql");
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<PostModel>> getFavorites() async {
    List<int> indexes = await DatabaseHelper.getFavorites();
    List<PostModel> favorites = [];
    for (int index in indexes) {
      favorites.add(await getPost(index));
    }
    return favorites;
  }

  Future<List<int>> getFavoriteIds() async {
    return await DatabaseHelper.getFavorites();
  }

  Future<bool> isFavorite(int postId) async {
    return await DatabaseHelper.getFavorites().then(
      (value) => value.contains(postId),
    );
  }
}
