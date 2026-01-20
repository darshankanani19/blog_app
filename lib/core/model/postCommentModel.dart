class PostCommentModel {
  final int postId;
  final int id;
  final String name;
  final String email;
  final String body;
  PostCommentModel({
    required this.postId,
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });
  factory PostCommentModel.fromJson(Map<String, dynamic> json) =>
      PostCommentModel(
        postId: json["postId"],
        id: json["id"],
        name: json["name"],
        email: json["email"],
        body: json["body"],
      );
  Map<String, dynamic> toJson() => {
    'postId': postId,
    'id': id,
    'name': name,
    'email': email,
    'body': body,
  };
  PostCommentModel copyWith({
    int? postId,
    int? id,
    String? name,
    String? email,
    String? body,
  }) => PostCommentModel(
    postId: postId ?? this.postId,
    id: id ?? this.id,
    name: name ?? this.name,
    email: email ?? this.email,
    body: body ?? this.body,
  );
}
