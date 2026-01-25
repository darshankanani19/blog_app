import 'package:blog_app/core/model/post_model.dart';
import 'package:blog_app/core/provider/post_provider.dart';
import 'package:blog_app/module/postDetailScreen/widgets/post_details_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostDetailsScreen extends StatelessWidget {
  final PostModel post;

  const PostDetailsScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Consumer<PostProvider>(
      builder: (context, postProvider, child) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          postProvider.getComments(post.id);
        });

        final comments = postProvider.comments;

        return Scaffold(
          appBar: AppBar(title: const Text("Post Details")),
          body: postProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.5,
                        child: Card(
                          child: PostDetailsCard(post: post),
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
                        child: comments.isEmpty
                            ? Center(
                                child: Text(
                                  'No comments',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 14,
                                  ),
                                ),
                              )
                            : ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: comments.length,
                              itemBuilder: (context, index) {
                                return SizedBox(
                                  width: 250,
                                  child: Card(
                                    margin: const EdgeInsets.symmetric(horizontal: 4),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'ID: ${comments[index].id}',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            comments[index].name,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 4),
                                          Expanded(
                                            child: Text(
                                              comments[index].body,
                                              style: const TextStyle(
                                                fontSize: 11,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 3,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                      ),
                    ],
                  ),
                ),
          );
      },
    );
  }
}
