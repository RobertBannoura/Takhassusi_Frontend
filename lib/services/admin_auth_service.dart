import 'package:flutter/foundation.dart';

import '../models/admin_role.dart';
import '../models/admin_user.dart';

class AdminAuthService extends ChangeNotifier {
  static final AdminAuthService _instance = AdminAuthService._internal();

  factory AdminAuthService() => _instance;

  AdminAuthService._internal();

  final List<AdminUser> _admins = [
    AdminUser(
      id: 'admin_1',
      name: 'System Owner',
      email: 'admin@takhassusi.com',
      password: 'Admin@123',
      roleKey: AdminRole.superAdmin.key,
      createdBy: 'system',
      createdAt: DateTime.now(),
    ),
  ];

  AdminUser? _currentAdmin;

  List<AdminUser> get admins => List.unmodifiable(_admins);
  AdminUser? get currentAdmin => _currentAdmin;
  bool get isLoggedIn => _currentAdmin != null;

  bool login({required String email, required String password}) {
    try {
      final admin = _admins.firstWhere(
        (a) => a.email.toLowerCase() == email.toLowerCase() && a.password == password,
      );
      _currentAdmin = admin;
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  void logout() {
    _currentAdmin = null;
    notifyListeners();
  }

  bool can(AdminPermission permission) {
    final admin = _currentAdmin;
    if (admin == null) return false;
    return admin.role.hasPermission(permission);
  }

  String? createAdmin({
    required String name,
    required String email,
    required String password,
    required String roleKey,
  }) {
    if (!can(AdminPermission.manageAdmins)) {
      return 'You are not authorized to create admins.';
    }

    final emailTaken = _admins.any((a) => a.email.toLowerCase() == email.toLowerCase());
    if (emailTaken) {
      return 'An admin with this email already exists.';
    }

    _admins.add(
      AdminUser(
        id: 'admin_${_admins.length + 1}',
        name: name,
        email: email,
        password: password,
        roleKey: roleKey,
        createdBy: _currentAdmin!.id,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
    return null;
  }
}