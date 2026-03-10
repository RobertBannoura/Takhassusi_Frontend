/// Service for managing user session and login state
/// Persists login state locally so user doesn't need to login every time
class UserSession {
  final String email;
  final String name;
  final String? phone;
  final DateTime loginTime;

  UserSession({
    required this.email,
    required this.name,
    this.phone,
    DateTime? loginTime,
  }) : loginTime = loginTime ?? DateTime.now();

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'name': name,
      'phone': phone,
      'loginTime': loginTime.toIso8601String(),
    };
  }

  // Create from JSON
  factory UserSession.fromJson(Map<String, dynamic> json) {
    return UserSession(
      email: json['email'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String?,
      loginTime: DateTime.parse(json['loginTime'] as String),
    );
  }
}

class UserSessionService {
  static final UserSessionService _instance = UserSessionService._internal();

  factory UserSessionService() {
    return _instance;
  }

  UserSessionService._internal();

  UserSession? _currentSession;

  /// Login user - stores session locally
  void loginUser({
    required String email,
    required String name,
    String? phone,
  }) {
    _currentSession = UserSession(
      email: email,
      name: name,
      phone: phone,
    );
  }

  /// Logout user - clears session
  void logoutUser() {
    _currentSession = null;
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    return _currentSession != null;
  }

  /// Get current user session
  UserSession? getCurrentSession() {
    return _currentSession;
  }

  /// Set current session from stored data
  void setSession(UserSession session) {
    _currentSession = session;
  }

  /// Get user email
  String? getUserEmail() {
    return _currentSession?.email;
  }

  /// Get user name
  String? getUserName() {
    return _currentSession?.name;
  }

  /// Get user phone
  String? getUserPhone() {
    return _currentSession?.phone;
  }
}
