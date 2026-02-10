class User {
  int id;
  String name;
  String email;
  int age;
  bool isActive;
  String profileImage;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
    required this.isActive,
    required this.profileImage,
  });

  factory User.fromJson(Map<String, dynamic> json) =>
      User(
        id: json['id'] ?? 0,
        name: json['name'] ?? '',
        email: json['email']?? '',
        age: json['age'] ?? 0,
        isActive: json['isActive'] ?? false,
        profileImage: json['profileImage'],
      );
}