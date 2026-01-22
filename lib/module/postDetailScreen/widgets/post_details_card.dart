import 'package:blog_app/core/model/post_model.dart';
import 'package:blog_app/core/provider/post_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostDetailsCard extends StatefulWidget {
  final PostModel post;
  const PostDetailsCard({super.key, required this.post});

  @override
  State<PostDetailsCard> createState() => _PostDetailsCardState();
}

class _PostDetailsCardState extends State<PostDetailsCard> {
  bool isFav = false;
  bool isLoading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      
      child: SizedBox(
        height: MediaQuery.of(context).size.height*0.6,
        width: MediaQuery.of(context).size.width*0.95,
        child: Stack(
              alignment: AlignmentDirectional.topStart,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.post.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.normal,
                        color: Colors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    SizedBox(height: 8),
                    Center(child: FlutterLogo(size: MediaQuery.of(context).size.width*0.95,)),
                    SizedBox(height: 8),
                    Text(widget.post.body.toString(),
                        style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                        fontStyle: FontStyle.normal,
                        color: Colors.grey,
                        
                      ),
                      
                      ),
                  ],
                ),
              ),
            ),
               Padding(
                 padding: const EdgeInsets.only(top : 20,right:20),
                 child: Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle
                      ),
                      child: IconButton(
                        icon: Icon(
                          widget.post.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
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
               ),
              
            ],
        ),
      ),
    );
  }
}
