import 'package:blog_app/core/model/postModel.dart';
import 'package:blog_app/core/model/userModel.dart';
import 'package:blog_app/core/provider/postProvider.dart';
import 'package:blog_app/utils/string/routeName.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostCard extends StatefulWidget {
  final PostModel post;
  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isFav = false;
  bool isLoading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    loadFavoriteStatus();
  }

  Future<void> loadFavoriteStatus() async {
    final fav = await Provider.of<PostProvider>(
      context,
      listen: false,
    ).isFavorite(widget.post.id);

    if (mounted) {
      setState(() {
        isFav = fav;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          RouteName.postDetails,
          arguments: widget.post,
        );
      },
      child: Card(
        child: ListTile(
          title: Text(widget.post.title),
          subtitle: Text(widget.post.body),
          trailing: isLoading
              ? const CircularProgressIndicator(strokeWidth: 2)
              : IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : null,
                  ),
                  onPressed: () async {
                    if (isFav) {
                      await Provider.of<PostProvider>(
                        context,
                        listen: false,
                      ).removeFavorite(widget.post.id);
                    } else {
                      await Provider.of<PostProvider>(
                        context,
                        listen: false,
                      ).addFavorite(widget.post.id);
                    }

                    await loadFavoriteStatus();
                  },
                ),
        ),
      ),
    );
  }
}
