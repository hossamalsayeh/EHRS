
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/services/admin/fake_admins_service.dart';

import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/models/doctor_model.dart';

enum UserRole { admin, doctor, patient }

class AuthSession {
  static const String _userIdKey = "userId";
  static const String _roleKey = "userRole";

  static String? _memoryUserId;
  static UserRole? _memoryUserRole;

  static String? get memoryUserId => _memoryUserId;
  static UserRole? get memoryUserRole => _memoryUserRole;

  /// ================= LOGIN SESSION =================
  static Future<void> login({
    required String userId,
    required UserRole role,
    bool rememberMe = false,
  }) async {
    _memoryUserId = userId;
    _memoryUserRole = role;

    if (rememberMe) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userIdKey, userId);
      await prefs.setString(_roleKey, role.name);
    }
  }

  /// ================= GET CURRENT USER ID =================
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

      return _memoryUserId;
    }

    return null;
  }

  /// ================= GET CURRENT ROLE =================
  static Future<UserRole?> getCurrentUserRole() async {
    if (_memoryUserRole != null) return _memoryUserRole;

    final prefs = await SharedPreferences.getInstance();
    final roleName = prefs.getString(_roleKey);

    if (roleName != null) {
      _memoryUserRole =
          UserRole.values.firstWhere((e) => e.name == roleName);
      return _memoryUserRole;
    }

    return null;
  }

  /// ================= SAVED USER =================
  static Future<Map<String, String>?> getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_userIdKey);
    final roleName = prefs.getString(_roleKey);

    if (userId != null && roleName != null) {
      return {"id": userId, "role": roleName};
    }

    return null;
  }

  /// ================= VALIDATE USER (MODEL BASED) =================
  static Future<String?> validateUser(
    String email,
    String password,
    UserRole role,
  ) async {
    switch (role) {
      case UserRole.patient:
        final List<PatientModel> patients =
            FakePatientsService.getAllPatients();

        final patient = patients.firstWhere(
          (p) => p.email == email && p.password == password,
          orElse: () => PatientModel(
            id: '',
            name: '',
            gender: '',
            age: '',
            birthDate: '',
            bloodType: '',
            email: '',
            password: '',
            phone: '',
            address: '',
            height: '',
            weight: '',
            ssn: '',
          ),
        );

        if (patient.id.isNotEmpty) {
          return patient.id;
        }
        break;

      case UserRole.doctor:
        final List<DoctorModel> doctors =
            FakeDoctorsService.getAllDoctors();

        final doctor = doctors.firstWhere(
          (d) => d.email == email && d.password == password,
          orElse: () => DoctorModel(
            id: '',
            name: '',
            specialty: '',
            medicalLicense: '',
            email: '',
            password: '',
            phone: '',
            hospital: '',
            area: '',
            about: '',
          ),
        );

        if (doctor.id.isNotEmpty) {
          return doctor.id;
        }
        break;

      case UserRole.admin:
        final admins = FakeAdminsService.getAllAdmins();

        final admin = admins.firstWhere(
          (a) => a['email'] == email && a['password'] == password,
          orElse: () => {},
        );

        if (admin.isNotEmpty) {
          return admin['id'].toString();
        }
        break;
    }

    return null;
  }

  /// ================= LOGOUT =================
  static Future<void> logout() async {
    _memoryUserId = null;
    _memoryUserRole = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userIdKey);
    await prefs.remove(_roleKey);
  }
}














// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/admin/fake_admins_service.dart';

// enum UserRole { admin, doctor, patient }

// class AuthSession {
//   static const String _userIdKey = "userId";
//   static const String _roleKey = "userRole";

//   static String? _memoryUserId;
//   static UserRole? _memoryUserRole;

// static String? get memoryUserId => _memoryUserId;
//   static UserRole? get memoryUserRole => _memoryUserRole;

//   static Future<void> login({
//     required String userId,
//     required UserRole role,
//     bool rememberMe = false,
//   }) async {
//     _memoryUserId = userId;
//     _memoryUserRole = role;

//     if (rememberMe) {
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString(_userIdKey, userId);
//       await prefs.setString(_roleKey, role.name);
//     }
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

//       return _memoryUserId;
//     }

//     return null;
//   }

//   static Future<UserRole?> getCurrentUserRole() async {
//     if (_memoryUserRole != null) return _memoryUserRole;

//     final prefs = await SharedPreferences.getInstance();
//     final roleName = prefs.getString(_roleKey);

//     if (roleName != null) {
//       _memoryUserRole =
//           UserRole.values.firstWhere((e) => e.name == roleName);
//       return _memoryUserRole;
//     }

//     return null;
//   }

//   /// 👈 Get the saved user ONLY if rememberMe was used
//   static Future<Map<String, String>?> getSavedUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     final userId = prefs.getString(_userIdKey);
//     final roleName = prefs.getString(_roleKey);

//     if (userId != null && roleName != null) {
//       return {"id": userId, "role": roleName};
//     }

//     return null;
//   }

//   static Future<Map<String, String>?> validateUser(
//       String email, String password, UserRole role) async {
//     Map<String, dynamic>? user;

//     switch (role) {
//       case UserRole.patient:
//         user = FakePatientsService.getAllPatients().firstWhere(
//           (u) => u['email'] == email && u['password'] == password,
//           orElse: () => {},
//         );
//         break;

//       case UserRole.doctor:
//         user = FakeDoctorsService.getAllDoctors().firstWhere(
//           (u) => u['email'] == email && u['password'] == password,
//           orElse: () => {},
//         );
//         break;

//       case UserRole.admin:
//         user = FakeAdminsService.getAllAdmins().firstWhere(
//           (u) => u['email'] == email && u['password'] == password,
//           orElse: () => {},
//         );
//         break;
//     }

//     if (user.isNotEmpty) {
//       return {"id": user['id'].toString()};
//     }

//     return null;
//   }

//   static Future<void> logout() async {
//     _memoryUserId = null;
//     _memoryUserRole = null;

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove(_userIdKey);
//     await prefs.remove(_roleKey);
//   }
// }









