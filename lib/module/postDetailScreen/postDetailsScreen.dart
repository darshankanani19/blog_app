import 'package:blog_app/core/model/postModel.dart';
import 'package:blog_app/core/provider/postProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostDetailsScreen extends StatefulWidget {
  final PostModel post;

  const PostDetailsScreen({super.key, required this.post});

  @override
  State<PostDetailsScreen> createState() => _PostDetailsScreenState();
}

class _PostDetailsScreenState extends State<PostDetailsScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PostProvider>(
        context,
        listen: false,
      ).getComments(widget.post.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final postProvider = Provider.of<PostProvider>(context);
    final comments = postProvider.comments;

    return Scaffold(
      appBar: AppBar(title: const Text("Post Details")),
      body: postProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Card(
                  child: ListTile(
                    title: Text(widget.post.title),
                    subtitle: Text(widget.post.body),
                    leading: CircleAvatar(
                      child: Text(widget.post.id.toString()),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  "Comments",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: comments.length,
                    itemBuilder: (context, index) {
                      return SizedBox(
                        width: 250,
                        child: Card(
                          child: ListTile(
                            title: Text(comments[index].name),
                            subtitle: Text(
                              comments[index].body,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
