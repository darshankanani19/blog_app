import 'package:blog_app/core/provider/post_provider.dart';
import 'package:blog_app/utils/widget/post_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<PostProvider>().loadPosts();
        context.read<PostProvider>().loadFavorites();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Screen"),
        automaticallyImplyLeading: false,
      ),
      body: Consumer<PostProvider>(
        builder: (context, postProvider, child) {
          return postProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : postProvider.posts.isEmpty
              ? Center(
                  child: InkWell(
                    onTap: () {
                      postProvider.loadPosts();
                    },
                    child: Text("retry"),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    print("refreshing");
                    await Provider.of<PostProvider>(
                      context,
                      listen: false,
                    ).loadPosts();
                    print("refresh successfully");
                  },
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: (MediaQuery.of(context).size.width < 300
                          ? 1
                          : MediaQuery.of(context).size.width < 600
                          ? 2
                          : MediaQuery.of(context).size.width > 900
                          ? 5
                          : 3),
                    ),
                    itemCount: postProvider.posts.length,
                    itemBuilder: (context, index) {
                      return PostCard(post: postProvider.posts[index]);
                    },
                  ),
                );
        },
      ),
    );
  }
}
