import 'package:blog_app/core/provider/post_provider.dart';
import 'package:blog_app/utils/widget/post_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PostProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Favorite Screen"),
            actions: [
              Text("Total Posts : ${provider.favorites.length.toString()}"),
              const SizedBox(width: 8),
            ],
            automaticallyImplyLeading: false,
          ),
          body: provider.favorites.isEmpty
              ? const Center(child: Text("No Favorite"))
              : SizedBox(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount:
                                    (MediaQuery.of(context).size.width < 300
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
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
