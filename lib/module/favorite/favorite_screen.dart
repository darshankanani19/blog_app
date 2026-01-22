import 'package:blog_app/core/provider/post_provider.dart';
import 'package:blog_app/utils/widget/post_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Screen"),
        automaticallyImplyLeading: false,
      ),
      body: provider.favorites.isEmpty
          ? const Center(child: Text("No Favorite"))
          : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: (MediaQuery.of(context).size.width < 300
                    ? 1
                    : MediaQuery.of(context).size.width < 600
                    ? 2
                    : MediaQuery.of(context).size.width > 900
                    ? 5
                    : 3),
              ),

              itemCount: provider.favorites.length,
              itemBuilder: (context, index) {
                return PostCard(post: provider.favorites[index]);
              },
            ),
    );
  }
}
