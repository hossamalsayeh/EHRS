
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/admin/fake_admins_service.dart';
import 'package:ehr_app/core/session/auth_session.dart';

import 'package:ehr_app/core/models/doctor_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';

class AuthService {

  Future<dynamic> login({
    required String email,
    required String password,
    required UserRole role,
  }) async {

    await Future.delayed(const Duration(milliseconds: 400));

    /// ================= DOCTOR =================
    if (role == UserRole.doctor) {
      final List<DoctorModel> doctors =
          FakeDoctorsService.getAllDoctors();

      try {
        return doctors.firstWhere(
          (d) => d.email == email && d.password == password,
        );
      } catch (_) {
        return null;
      }
    }

    /// ================= PATIENT =================
    if (role == UserRole.patient) {
      final List<PatientModel> patients =
          FakePatientsService.getAllPatients();

      try {
        return patients.firstWhere(
          (p) => p.email == email && p.password == password,
        );
      } catch (_) {
        return null;
      }
    }

    /// ================= ADMIN (لسه Map) =================
    if (role == UserRole.admin) {
      final admin = FakeAdminsService.getFirstAdmin();

      if (admin['email'] == email && admin['password'] == password) {
        return admin;
      }
    }

    return null;
  }
}













// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/admin/fake_admins_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';

// class AuthService {

//   Future<Map<String, dynamic>?> login({
//     required String email,
//     required String password,
//     required UserRole role,
//   }) async {

//     await Future.delayed(const Duration(milliseconds: 400));

//     if (role == UserRole.doctor) {
//       final doctors = FakeDoctorsService.getAllDoctors();
//       try {
//         return doctors.firstWhere(
//           (d) => d['email'] == email && d['password'] == password,
//         );
//       } catch (_) {
//         return null;
//       }
//     }

//     if (role == UserRole.patient) {
//       final patients = FakePatientsService.getAllPatients();
//       try {
//         return patients.firstWhere(
//           (p) => p['email'] == email && p['password'] == password,
//         );
//       } catch (_) {
//         return null;
//       }
//     }

//     if (role == UserRole.admin) {
//       final admin = FakeAdminsService.getFirstAdmin();
//       if (admin['email'] == email && admin['password'] == password) {
//         return admin;
//       }
//     }

//     return null;
//   }
// }
