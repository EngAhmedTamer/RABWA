/// Domain model representing an authenticated User
class User {
  final int? id;
  final String name;
  final String email;
  final String password; // In production, this should be hashed

  User({
    this.id,
    required this.name,
    required this.email,
    required this.password,
  });

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? password,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}

