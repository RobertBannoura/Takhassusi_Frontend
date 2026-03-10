import 'admin_role.dart';

class AdminUser {
  final String id;
  final String name;
  final String email;
  final String password;
  final String roleKey;
  final String createdBy;
  final DateTime createdAt;

  const AdminUser({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.roleKey,
    required this.createdBy,
    required this.createdAt,
  });

  AdminRole get role => AdminRole.fromKey(roleKey);

  AdminUser copyWith({
    String? id,
    String? name,
    String? email,
    String? password,
    String? roleKey,
    String? createdBy,
    DateTime? createdAt,
  }) {
    return AdminUser(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      roleKey: roleKey ?? this.roleKey,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}