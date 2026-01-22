class PostModel {
  final int UserId;
  final int id;
  final String title;
  final String body;
  bool isFavorite = false;

  PostModel({
    required this.UserId,
    required this.id,
    required this.title,
    required this.body,
    this.isFavorite = false,
  });
  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
    UserId: json["userId"],
    id: json["id"],
    title: json["title"],
    body: json["body"],
  );

  Map<String, dynamic> toJson() => {
    'userId': UserId,
    'id': id,
    'title': title,
    'body': body,
  };

  PostModel copyWith({int? UserId, int? id, String? title, String? body}) =>
      PostModel(
        UserId: UserId ?? this.UserId,
        id: id ?? this.id,
        title: title ?? this.title,
        body: body ?? this.body,
      );
}
