import 'package:blog_app/core/provider/postProvider.dart';
import 'package:blog_app/module/homeScreen/widget/postCard.dart';
import 'package:blog_app/utils/string/routeName.dart';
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
      appBar: AppBar(
        title: const Text("Home Screen"),
        leading: IconButton(
          icon: const Icon(Icons.favorite),
          onPressed: () {
            Navigator.pushNamed(context, RouteName.favorite);
          },
        ),
      ),
      body: provider.posts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.posts.length,
              itemBuilder: (context, index) {
                return PostCard(post: provider.posts[index]);
              },
            ),
    );
  }
}
