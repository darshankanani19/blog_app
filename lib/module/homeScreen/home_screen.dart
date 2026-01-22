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
      Provider.of<PostProvider>(context, listen: false).loadPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen"),automaticallyImplyLeading: false,),
      body: provider.posts.isEmpty
          ? const Center(child: CircularProgressIndicator())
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
                  crossAxisCount: (
                    MediaQuery.of(context).size.width < 300
                      ? 1
                      :
                    MediaQuery.of(context).size.width < 600
                      ? 2
                      : MediaQuery.of(context).size.width > 900
                      ? 5
                      : 3),
                ),
                itemCount: provider.posts.length,
                itemBuilder: (context, index) {
                  return PostCard(post: provider.posts[index]);
                },
              ),
            ),
    );
  }
}
