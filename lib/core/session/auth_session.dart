
import 'package:shared_preferences/shared_preferences.dart';

enum UserRole { doctor, patient } // ✅ شيلنا admin

class AuthSession {
  static const String _userIdKey = 'userId';
  static const String _roleKey = 'userRole';
  static const String _tokenKey = 'jwt_token';

  static String? _memoryUserId;
  static UserRole? _memoryUserRole;
  static String? _memoryToken;

  static String? get memoryUserId => _memoryUserId;
  static UserRole? get memoryUserRole => _memoryUserRole;

  static Future<void> login({
    required String userId,
    required UserRole role,
    required String token,
    bool rememberMe = false,
  }) async {
    _memoryUserId = userId;
    _memoryUserRole = role;
    _memoryToken = token;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);

    if (rememberMe) {
      await prefs.setString(_userIdKey, userId);
      await prefs.setString(_roleKey, role.name);
    }
  }

  static Future<String?> getToken() async {
    if (_memoryToken != null) return _memoryToken;
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<String?> getCurrentUserId() async {
    if (_memoryUserId != null) return _memoryUserId;
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_userIdKey);
    if (userId != null) {
      _memoryUserId = userId;
      final roleName = prefs.getString(_roleKey);
      if (roleName != null) {
        _memoryUserRole =
            UserRole.values.firstWhere((e) => e.name == roleName);
      }
    }
    return _memoryUserId;
  }

  static Future<UserRole?> getCurrentUserRole() async {
    if (_memoryUserRole != null) return _memoryUserRole;
    final prefs = await SharedPreferences.getInstance();
    final roleName = prefs.getString(_roleKey);
    if (roleName != null) {
      _memoryUserRole =
          UserRole.values.firstWhere((e) => e.name == roleName);
    }
    return _memoryUserRole;
  }

  static Future<Map<String, String>?> getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_userIdKey);
    final roleName = prefs.getString(_roleKey);
    if (userId != null && roleName != null) {
      return {'id': userId, 'role': roleName};
    }
    return null;
  }

  static Future<void> logout() async {
    _memoryUserId = null;
    _memoryUserRole = null;
    _memoryToken = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userIdKey);
    await prefs.remove(_roleKey);
    await prefs.remove(_tokenKey);
  }
}








// import 'package:shared_preferences/shared_preferences.dart';

// enum UserRole { admin, doctor, patient }

// class AuthSession {
//   static const String _userIdKey = 'userId';
//   static const String _roleKey = 'userRole';
//   static const String _tokenKey = 'jwt_token';

//   static String? _memoryUserId;
//   static UserRole? _memoryUserRole;
//   static String? _memoryToken;

//   static String? get memoryUserId => _memoryUserId;
//   static UserRole? get memoryUserRole => _memoryUserRole;

//   static Future<void> login({
//     required String userId,
//     required UserRole role,
//     required String token,
//     bool rememberMe = false,
//   }) async {
//     _memoryUserId = userId;
//     _memoryUserRole = role;
//     _memoryToken = token;

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString(_tokenKey, token);

//     if (rememberMe) {
//       await prefs.setString(_userIdKey, userId);
//       await prefs.setString(_roleKey, role.name);
//     }
//   }

//   static Future<String?> getToken() async {
//     if (_memoryToken != null) return _memoryToken;
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString(_tokenKey);
//   }

//   static Future<String?> getCurrentUserId() async {
//     if (_memoryUserId != null) return _memoryUserId;
//     final prefs = await SharedPreferences.getInstance();
//     final userId = prefs.getString(_userIdKey);
//     if (userId != null) {
//       _memoryUserId = userId;
//       final roleName = prefs.getString(_roleKey);
//       if (roleName != null) {
//         _memoryUserRole =
//             UserRole.values.firstWhere((e) => e.name == roleName);
//       }
//     }
//     return _memoryUserId;
//   }

//   static Future<UserRole?> getCurrentUserRole() async {
//     if (_memoryUserRole != null) return _memoryUserRole;
//     final prefs = await SharedPreferences.getInstance();
//     final roleName = prefs.getString(_roleKey);
//     if (roleName != null) {
//       _memoryUserRole =
//           UserRole.values.firstWhere((e) => e.name == roleName);
//     }
//     return _memoryUserRole;
//   }

//   static Future<Map<String, String>?> getSavedUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     final userId = prefs.getString(_userIdKey);
//     final roleName = prefs.getString(_roleKey);
//     if (userId != null && roleName != null) {
//       return {'id': userId, 'role': roleName};
//     }
//     return null;
//   }

//   static Future<void> logout() async {
//     _memoryUserId = null;
//     _memoryUserRole = null;
//     _memoryToken = null;

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove(_userIdKey);
//     await prefs.remove(_roleKey);
//     await prefs.remove(_tokenKey);
//   }
// }

