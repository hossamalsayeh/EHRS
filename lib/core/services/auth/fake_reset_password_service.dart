
import 'dart:math';

import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/session/auth_session.dart';

import 'package:ehr_app/core/models/doctor_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';

class FakeResetPasswordService {
  static final Map<String, String> _codes = {};
  // email -> code

  /// ================= SEND CODE =================
  static bool sendCode({
    required String email,
    required UserRole role,
  }) {
    bool exists = false;

    if (role == UserRole.patient) {
      final List<PatientModel> patients =
          FakePatientsService.getAllPatients();

      exists = patients.any((p) => p.email == email);
    }

    if (role == UserRole.doctor) {
      final List<DoctorModel> doctors =
          FakeDoctorsService.getAllDoctors();

      exists = doctors.any((d) => d.email == email);
    }

    if (!exists) return false;

    final code = (1000 + Random().nextInt(9000)).toString();
    _codes[email] = code;

    print("RESET CODE for $email => $code");
    return true;
  }

  /// ================= VERIFY CODE =================
  static bool verifyCode({
    required String email,
    required String code,
  }) {
    return _codes[email] == code;
  }

  /// ================= RESET PASSWORD =================
  static bool resetPassword({
    required String email,
    required String newPassword,
    required UserRole role,
  }) {
    if (!_codes.containsKey(email)) return false;

    if (role == UserRole.patient) {
      final List<PatientModel> patients =
          FakePatientsService.getAllPatients();

      final patient = patients.firstWhere((p) => p.email == email);

      FakePatientsService.updatePatient(
        patient.id,
        {'password': newPassword},
      );
    }

    if (role == UserRole.doctor) {
      final List<DoctorModel> doctors =
          FakeDoctorsService.getAllDoctors();

      final doctor = doctors.firstWhere((d) => d.email == email);

      FakeDoctorsService.updateDoctor(
        doctor.id,
        {'password': newPassword},
      );
    }

    _codes.remove(email);
    return true;
  }
}














// import 'dart:math';

// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';

// class FakeResetPasswordService {
//   static final Map<String, String> _codes = {}; 
//   // email -> code

//   static bool sendCode({
//     required String email,
//     required UserRole role,
//   }) {
//     bool exists = false;

//     if (role == UserRole.patient) {
//       exists = FakePatientsService.getAllPatients()
//           .any((p) => p['email'] == email);
//     }

//     if (role == UserRole.doctor) {
//       exists = FakeDoctorsService.getAllDoctors()
//           .any((d) => d['email'] == email);
//     }

//     if (!exists) return false;

//     final code = (1000 + Random().nextInt(9000)).toString();
//     _codes[email] = code;

//     print("RESET CODE for $email => $code"); // 👈 للمراجعة
//     return true;
//   }

//   static bool verifyCode({
//     required String email,
//     required String code,
//   }) {
//     return _codes[email] == code;
//   }

//   static bool resetPassword({
//     required String email,
//     required String newPassword,
//     required UserRole role,
//   }) {
//     if (!_codes.containsKey(email)) return false;

//     if (role == UserRole.patient) {
//       final patients = FakePatientsService.getAllPatients();
//       final patient = patients.firstWhere((p) => p['email'] == email);
//       FakePatientsService.updatePatient(
//         patient['id'],
//         {'password': newPassword},
//       );
//     }

//     if (role == UserRole.doctor) {
//       final doctors = FakeDoctorsService.getAllDoctors();
//       final doctor = doctors.firstWhere((d) => d['email'] == email);
//       FakeDoctorsService.updateDoctor(
//         doctor['id'],
//         {'password': newPassword},
//       );
//     }

//     _codes.remove(email);
//     return true;
//   }
// }