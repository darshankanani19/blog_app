import 'package:blog_app/core/Service/post_service.dart';
import 'package:blog_app/core/model/post_comment_model.dart';
import 'package:blog_app/core/storage/sql_lite_service.dart';
import 'package:flutter/material.dart';
import 'package:blog_app/core/model/post_model.dart';

class PostProvider extends ChangeNotifier {
  List<PostCommentModel> _comments = [];

  List<PostCommentModel> get comments => _comments;

  final PostService _service = PostService();

  List<PostModel> _posts = [];
  List<int> _favoriteIds = [];

  List<PostModel> get posts => _posts;
  List<PostModel> get favorites => _posts.where((p) => p.isFavorite).toList();

  bool isLoading = false;
  bool _loaded = false;

 Future<void> loadFavorites() async {
    _favoriteIds = await DatabaseHelper.getFavorites();
    for (var post in _posts) {
      post.isFavorite = _favoriteIds.contains(post.id);
    }
    notifyListeners();
  }

  Future<void> loadPosts() async {
    if (_loaded) return;
    isLoading = true;
    notifyListeners();
    _posts = await _service.getAllPost();
    _favoriteIds = await DatabaseHelper.getFavorites();
    for (var post in _posts) {
      post.isFavorite = _favoriteIds.contains(post.id);
    }
    _loaded = true;
    isLoading = false;
    notifyListeners();
  }

  Future<void> toggleFavorite(int postId) async {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    final post = _posts[index];

    if (post.isFavorite) {
      await DatabaseHelper.deleteFavorite(postId);
      post.isFavorite = false;
    } else {
      await DatabaseHelper.insertFavorite(postId);
      post.isFavorite = true;
    }

    notifyListeners();
  }

  Future<void> getComments(int postId) async {
    isLoading = true;
    notifyListeners();

    _comments = await PostService().getComments(postId);

    isLoading = false;
    notifyListeners();
  }

  void clearData() {
    _posts.clear();
    _favoriteIds.clear();
    _comments.clear();
    _loaded = false;  // Reset the loaded flag so next login will reload posts
    notifyListeners();
  }
}
