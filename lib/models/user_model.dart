class UserModel {
  final String email;
  final String name;

  UserModel({required this.email, required this.name});

  Map<String, dynamic> toMap() => {
        'email': email,
        'name': name,
      };

  factory UserModel.fromMap(Map map) =>
      UserModel(email: map['email'], name: map['name']);
}