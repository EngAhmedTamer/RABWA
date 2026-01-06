import 'dart:convert';
import '../../domain/models/user.dart' as domain;

/// Data model for User
class UserEntity {
  final int? id;
  final String email;
  final String name;
  final String password;

  UserEntity({
    this.id,
    required this.email,
    required this.name,
    required this.password,
  });

  /// Convert domain model to entity
  factory UserEntity.fromDomain(domain.User user) {
    return UserEntity(
      id: user.id,
      name: user.name,
      email: user.email,
      password: user.password,
    );
  }

  /// Convert entity to domain model
  domain.User toDomain() {
    return domain.User(
      id: id,
      name: name,
      email: email,
      password: password,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'password': password,
    };
  }

  /// Create from JSON
  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] as int?,
      email: json['email'] as String,
      name: json['name'] as String,
      password: json['password'] as String,
    );
  }
}
