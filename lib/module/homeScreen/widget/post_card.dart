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
          trailing: IconButton(
            icon: Icon(
              widget.post.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: widget.post.isFavorite ? Colors.red : null,
            ),
            onPressed: () {
              Provider.of<PostProvider>(
                context,
                listen: false,
              ).toggleFavorite(widget.post.id);
            },
          ),
        ),
      ),
    );
  }
}
