class UserModel {
  String name;
  String phone;
  int age;
  String image;

  UserModel({
    required this.name,
    required this.phone,
    required this.age,
    required this.image,
  });

  // 🔥 Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "phone": phone,
      "age": age,
      "image": image,
    };
  }

  // 🔥 Convert from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json["name"],
      phone: json["phone"],
      age: json["age"],
      image: json["image"],
    );
  }
}