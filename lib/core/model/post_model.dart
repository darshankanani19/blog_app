class PostModel {
  final int userId;
  final int id;
  final String title;
  final String body;
  bool isFavorite = false;

  PostModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
    this.isFavorite = false,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
    userId: json["userId"] ?? 0,
    id: json["id"] ?? 0,
    title: json["title"] ?? '',
    body: json["body"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'id': id,
    'title': title,
    'body': body,
  };

  PostModel copyWith({int? userId, int? id, String? title, String? body}) =>
      PostModel(
        userId: userId ?? this.userId,
        id: id ?? this.id,
        title: title ?? this.title,
        body: body ?? this.body,
      );
}
