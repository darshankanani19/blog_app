import 'package:blog_app/core/Service/postService.dart';
import 'package:blog_app/core/model/postCommentModel.dart';
import 'package:blog_app/core/storage/sqlLiteService.dart';
import 'package:flutter/material.dart';
import 'package:blog_app/core/model/postModel.dart';

class PostProvider extends ChangeNotifier {
  List<PostModel> _favorites = [];
  List<PostCommentModel> _comments = [];

  List<PostCommentModel> get comments => _comments;

  final PostService _service = PostService();

  List<PostModel> _posts = [];
  List<int> _favoriteIds = [];

  List<PostModel> get posts => _posts;
  List<PostModel> get favorites => _posts.where((p) => p.isFavorite).toList();

  bool isLoading = false;
  bool _loaded = false;

  /// Load once only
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

  /// Toggle favorite globally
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

    notifyListeners(); // 🔥 updates all screens
  }

  Future<void> getComments(int postId) async {
    isLoading = true;
    notifyListeners();

    _comments = await PostService().getComments(postId);

    isLoading = false;
    notifyListeners();
  }
}
