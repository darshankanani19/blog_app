class UsersModel {
  final String name;
  final String email;
  final String phone;
  final String password;

  UsersModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });
  factory UsersModel.fromJson(Map<String, dynamic> json) => UsersModel(
    name: json["name"],
    email: json["email"],
    phone: json["phone"],
    password: json["password"],
  );
  Map<String, dynamic> toJson() => {
    "name": name,
    "email": email,
    "phone": phone,
    "password": password,
  };
  UsersModel copyWith({String? name, String? email, String? phone, String? password}) =>
      UsersModel(
        name: name ?? this.name,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        password: password ?? this.password,
      );
}
