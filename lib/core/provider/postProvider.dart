import 'package:blog_app/core/Service/postService.dart';
import 'package:blog_app/core/model/postCommentModel.dart';
import 'package:blog_app/core/storage/sqlLiteService.dart';
import 'package:flutter/material.dart';
import 'package:blog_app/core/model/postModel.dart';

class PostProvider extends ChangeNotifier {
  List<PostModel> _posts = [];
  List<PostModel> _favorites = [];
  List<int> _favoriteIds = [];
  List<PostCommentModel> _comments = [];

  List<int> get favoriteIds => _favoriteIds;
  List<PostModel> get favorites => _favorites;
  List<PostModel> get posts => _posts;
  List<PostCommentModel> get comments => _comments;

  bool isLoading = false;

  Future<void> getAllPost() async {
    _posts = await PostService().getAllPost();
    await loadFavorites();

    for (var post in _posts) {
      post.isFavorite = _favoriteIds.contains(post.id);
    }

    notifyListeners();
  }

  Future<PostModel> getPost(int id) async {
    PostService _postService = PostService();

    return await _postService.getPost(id);
  }

  Future<List<PostModel>> getUsersPost(int userId) async {
    PostService _postService = PostService();
    return await _postService.getUsersPost(userId);
  }

  Future<void> getComments(int postId) async {
    isLoading = true;
    notifyListeners();

    _comments = await PostService().getComments(postId);

    isLoading = false;
    notifyListeners();
  }

  Future<void> addFavorite(int postId) async {
    await PostService().addFavorite(postId);
    _favoriteIds.add(postId);
    notifyListeners();
  }

  Future<void> removeFavorite(int postId) async {
    await PostService().removeFavorite(postId);
    _favoriteIds.remove(postId);
    notifyListeners();
  }

  Future<List<PostModel>> getFavorites() async {
    _favorites = await PostService().getFavorites();
    print(_favorites.first.id);
    return _favorites;
  }

  Future<void> loadFavorites() async {
    _favoriteIds = await PostService().getFavoriteIds();
    notifyListeners();
  }

  Future<bool> isFavorite(int postId) async {
    return await PostService().isFavorite(postId);
  }
}
