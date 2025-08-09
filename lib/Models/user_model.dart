class UserModel {
  final String uid;
  final String email;
  final String name;
  final bool isSeller;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.isSeller,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      isSeller: map['isSeller'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'isSeller': isSeller,
    };
  }
}
