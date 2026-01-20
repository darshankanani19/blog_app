import 'package:blog_app/core/model/postModel.dart';
import 'package:blog_app/core/provider/postProvider.dart';
import 'package:blog_app/module/homeScreen/widget/postCard.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<PostProvider>(context, listen: false).getFavorites();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Favorite Screen")),
      body: provider.favorites.isEmpty
          ? const Center(child: Text("No Favorite"))
          : ListView.builder(
              itemCount: provider.favorites.length,
              itemBuilder: (context, index) {
                return PostCard(post: provider.favorites[index]);
              },
            ),
    );
  }
}
