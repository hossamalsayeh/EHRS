
import 'dart:async';
import 'dart:math';
import 'package:ehr_app/core/models/appointment_model.dart';


class PatientAppointmentsService {
  static final List<AppointmentModel> _appointments = [];

  String generateShortAppointmentId() {
    final random = Random();
    return (1000 + random.nextInt(9000)).toString();
  }

  Future<List<AppointmentModel>> getAllAppointments() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_appointments);
  }

  Future<List<AppointmentModel>> getAppointmentsByPatientId(
      String patientId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    return _appointments
        .where((a) => a.patientId == patientId && !a.isCanceled)
        .toList();
  }

  Future<List<AppointmentModel>> getAppointmentsByDoctorId(
      String doctorId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    return _appointments.where((a) => a.doctorId == doctorId).toList();
  }

  Future<AppointmentModel?> getAppointmentById(String appointmentId) async {
    await Future.delayed(const Duration(milliseconds: 200));

    try {
      return _appointments.firstWhere(
        (a) => a.appointmentId == appointmentId,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> addAppointment({
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String reasonForVisit,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final newAppointment = AppointmentModel(
      appointmentId: generateShortAppointmentId(),
      patientId: patientId,
      doctorId: doctorId,
      date: appointmentDate,
      reasonForVisit: reasonForVisit,
      status: AppointmentStatus.pending,
      isCanceled: false,
      createdAt: DateTime.now(),
    );

    _appointments.add(newAppointment);
  }

  Future<void> deleteAppointment(String appointmentId) async {
    await Future.delayed(const Duration(milliseconds: 200));

    _appointments.removeWhere(
      (a) => a.appointmentId == appointmentId,
    );
  }

  Future<void> updateStatus(
      String appointmentId, AppointmentStatus newStatus) async {
    await Future.delayed(const Duration(milliseconds: 200));

    final index = _appointments.indexWhere(
      (a) => a.appointmentId == appointmentId,
    );

    if (index != -1) {
      _appointments[index] =
          _appointments[index].copyWith(status: newStatus);
    }
  }

  Future<void> cancelAppointment(String appointmentId) async {
    await Future.delayed(const Duration(milliseconds: 200));

    final index = _appointments.indexWhere(
      (a) => a.appointmentId == appointmentId,
    );

    if (index == -1) return;

    if (_appointments[index].status == AppointmentStatus.completed) return;

    _appointments[index] =
        _appointments[index].copyWith(isCanceled: true);
  }
}










// import 'dart:async';
// import 'dart:math';

// class PatientAppointmentsService {
//   static final List<Map<String, dynamic>> _appointments = [];

//   /// توليد ID قصير 4 أرقام فقط
//   String generateShortAppointmentId() {
//     final random = Random();
//     // رقم بين 1000 و 9999
//     return (1000 + random.nextInt(9000)).toString();
//   }

//   Future<List<Map<String, dynamic>>> getAllAppointments() async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return List<Map<String, dynamic>>.from(_appointments);
//   }

//   Future<List<Map<String, dynamic>>> getAppointmentsByPatientId(
//       String patientId) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     return _appointments
//         .where((a) => a['PatientId'] == patientId && a['IsCanceled'] == false)
//         .map((a) => Map<String, dynamic>.from(a))
//         .toList();
//   }

//   Future<List<Map<String, dynamic>>> getAppointmentsByDoctorId(
//       String doctorId) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     return _appointments
//         .where((a) => a['DoctorId'] == doctorId)
//         .map((a) => Map<String, dynamic>.from(a))
//         .toList();
//   }

//   Future<Map<String, dynamic>?> getAppointmentById(String appointmentId) async {
//     await Future.delayed(const Duration(milliseconds: 200));

//     try {
//       final appointment = _appointments.firstWhere(
//         (a) => a['AppointmentId'] == appointmentId,
//       );
//       return Map<String, dynamic>.from(appointment);
//     } catch (_) {
//       return null;
//     }
//   }

//   Future<void> addAppointment({
//     required String patientId,
//     required String doctorId,
//     required DateTime appointmentDate,
//     required String reasonForVisit,
//   }) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     final newAppointment = {
//       "AppointmentId": generateShortAppointmentId(), // ID قصير 4 أرقام
//       "PatientId": patientId,
//       "DoctorId": doctorId,
//       "AppointmentDate": appointmentDate.toIso8601String(),
//       "ReasonForVisit": reasonForVisit,
//       "Status": 0,
//       "IsCanceled": false,
//       "CreatedAt": DateTime.now().toIso8601String(),
//     };

//     _appointments.add(newAppointment);
//   }

//   Future<void> deleteAppointment(String appointmentId) async {
//     await Future.delayed(const Duration(milliseconds: 200));
//     _appointments.removeWhere((a) => a['AppointmentId'] == appointmentId);
//   }

//   Future<void> updateStatus(String appointmentId, int newStatus) async {
//     await Future.delayed(const Duration(milliseconds: 200));
//     final index = _appointments.indexWhere(
//       (a) => a['AppointmentId'] == appointmentId,
//     );
//     if (index != -1) {
//       _appointments[index]['Status'] = newStatus;
//     }
//   }

//   Future<void> cancelAppointment(String appointmentId) async {
//     await Future.delayed(const Duration(milliseconds: 200));
//     final index = _appointments.indexWhere(
//       (a) => a['AppointmentId'] == appointmentId,
//     );
//     if (index == -1) return;
//     if (_appointments[index]['Status'] == 1) return; // completed
//     _appointments[index]['IsCanceled'] = true;
//   }
// }












// import 'dart:async';
// import 'dart:math';
// class PatientAppointmentsService {
//   static final List<Map<String, dynamic>> _appointments = [];

//   /// توليد ID قصير وسهل
//   String generateShortAppointmentId() {
//     final now = DateTime.now().millisecondsSinceEpoch;
//     final random = Random().nextInt(900) + 100; // رقم بين 100 و 999
//     // ناخد آخر 6 أرقام من timestamp ونضيف الأرقام العشوائية
//     final shortId = '${now.toString().substring(now.toString().length - 6)}$random';
//     return shortId;
//   }

//   Future<List<Map<String, dynamic>>> getAllAppointments() async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return List<Map<String, dynamic>>.from(_appointments);
//   }

//   Future<List<Map<String, dynamic>>> getAppointmentsByPatientId(
//       String patientId) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     return _appointments
//         .where((a) => a['PatientId'] == patientId && a['IsCanceled'] == false)
//         .map((a) => Map<String, dynamic>.from(a))
//         .toList();
//   }

//   Future<List<Map<String, dynamic>>> getAppointmentsByDoctorId(
//       String doctorId) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     return _appointments
//         .where((a) => a['DoctorId'] == doctorId)
//         .map((a) => Map<String, dynamic>.from(a))
//         .toList();
//   }

//   /// مهم جدًا علشان نتحقق من الـ appointment في صفحة الريكورد
//   Future<Map<String, dynamic>?> getAppointmentById(String appointmentId) async {
//     await Future.delayed(const Duration(milliseconds: 200));

//     try {
//       final appointment = _appointments.firstWhere(
//         (a) => a['AppointmentId'] == appointmentId,
//       );
//       return Map<String, dynamic>.from(appointment);
//     } catch (_) {
//       return null;
//     }
//   }

//   Future<void> addAppointment({
//     required String patientId,
//     required String doctorId,
//     required DateTime appointmentDate,
//     required String reasonForVisit,
//   }) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     final newAppointment = {
//       "AppointmentId": generateShortAppointmentId(), // هنا ID قصير وسهل
//       "PatientId": patientId,
//       "DoctorId": doctorId,
//       "AppointmentDate": appointmentDate.toIso8601String(),
//       "ReasonForVisit": reasonForVisit,
//       "Status": 0, // 0 = Waiting
//       "IsCanceled": false,
//       "CreatedAt": DateTime.now().toIso8601String(),
//     };

//     _appointments.add(newAppointment);
//   }

//   Future<void> deleteAppointment(String appointmentId) async {
//     await Future.delayed(const Duration(milliseconds: 200));

//     _appointments.removeWhere((a) => a['AppointmentId'] == appointmentId);
//   }

//   Future<void> updateStatus(String appointmentId, int newStatus) async {
//     await Future.delayed(const Duration(milliseconds: 200));

//     final index = _appointments.indexWhere(
//       (a) => a['AppointmentId'] == appointmentId,
//     );

//     if (index != -1) {
//       _appointments[index]['Status'] = newStatus;
//     }
//   }

//   Future<void> cancelAppointment(String appointmentId) async {
//     await Future.delayed(const Duration(milliseconds: 200));

//     final index = _appointments.indexWhere(
//       (a) => a['AppointmentId'] == appointmentId,
//     );

//     if (index == -1) return;

//     if (_appointments[index]['Status'] == 1) {
//       // لو appointment completed ما ينفعش يتلغي
//       return;
//     }

//     _appointments[index]['IsCanceled'] = true;
//   }
// }















// import 'dart:async';

// class PatientAppointmentsService {
//   static final List<Map<String, dynamic>> _appointments = [];

//   Future<List<Map<String, dynamic>>> getAllAppointments() async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return List<Map<String, dynamic>>.from(_appointments);
//   }

//   Future<List<Map<String, dynamic>>> getAppointmentsByPatientId(
//       String patientId) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     return _appointments
//         .where((a) =>
//             a['PatientId'] == patientId &&
//             a['IsCanceled'] == false)
//         .map((a) => Map<String, dynamic>.from(a))
//         .toList();
//   }

//   Future<List<Map<String, dynamic>>> getAppointmentsByDoctorId(
//       String doctorId) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     return _appointments
//         .where((a) => a['DoctorId'] == doctorId)
//         .map((a) => Map<String, dynamic>.from(a))
//         .toList();
//   }

//   /// مهم جدًا علشان نتحقق من الـ appointment في صفحة الريكورد
//   Future<Map<String, dynamic>?> getAppointmentById(String appointmentId) async {
//     await Future.delayed(const Duration(milliseconds: 200));

//     try {
//       final appointment = _appointments.firstWhere(
//         (a) => a['AppointmentId'] == appointmentId,
//       );

//       return Map<String, dynamic>.from(appointment);
//     } catch (_) {
//       return null;
//     }
//   }

//   Future<void> addAppointment({
//     required String patientId,
//     required String doctorId,
//     required DateTime appointmentDate,
//     required String reasonForVisit,
//   }) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     final newAppointment = {
//       "AppointmentId": DateTime.now().millisecondsSinceEpoch.toString(),
//       "PatientId": patientId,
//       "DoctorId": doctorId,
//       "AppointmentDate": appointmentDate.toIso8601String(),
//       "ReasonForVisit": reasonForVisit,
//       "Status": 0, // 0 = Waiting
//       "IsCanceled": false,
//       "CreatedAt": DateTime.now().toIso8601String(),
//     };

//     _appointments.add(newAppointment);
//   }

//   Future<void> deleteAppointment(String appointmentId) async {
//     await Future.delayed(const Duration(milliseconds: 200));

//     _appointments.removeWhere(
//         (a) => a['AppointmentId'] == appointmentId);
//   }

//   Future<void> updateStatus(String appointmentId, int newStatus) async {
//     await Future.delayed(const Duration(milliseconds: 200));

//     final index = _appointments.indexWhere(
//       (a) => a['AppointmentId'] == appointmentId,
//     );

//     if (index != -1) {
//       _appointments[index]['Status'] = newStatus;
//     }
//   }

//   Future<void> cancelAppointment(String appointmentId) async {
//     await Future.delayed(const Duration(milliseconds: 200));

//     final index = _appointments.indexWhere(
//       (a) => a['AppointmentId'] == appointmentId,
//     );

//     if (index == -1) return;

//     if (_appointments[index]['Status'] == 1) {
//       // لو appointment completed ما ينفعش يتلغي
//       return;
//     }

//     _appointments[index]['IsCanceled'] = true;
//   }
// }















// import 'dart:async';

// class PatientAppointmentsService {
//   static final List<Map<String, dynamic>> _appointments = [];

//   Future<List<Map<String, dynamic>>> getAllAppointments() async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return List.from(_appointments);
//   }

//   Future<List<Map<String, dynamic>>> getAppointmentsByPatientId(
//       String patientId) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return _appointments
//         .where((a) =>
//             a['PatientId'] == patientId &&
//             a['IsCanceled'] == false)
//         .toList();
//   }

//   Future<List<Map<String, dynamic>>> getAppointmentsByDoctorId(
//       String doctorId) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return _appointments
//         .where((a) => a['DoctorId'] == doctorId)
//         .toList();
//   }

//   Future<void> addAppointment({
//     required String patientId,
//     required String doctorId,
//     required DateTime appointmentDate,
//     required String reasonForVisit,
//   }) async {
//     await Future.delayed(const Duration(milliseconds: 300));

//     _appointments.add({
//       "AppointmentId": DateTime.now().millisecondsSinceEpoch.toString(),
//       "PatientId": patientId,
//       "DoctorId": doctorId,
//       "AppointmentDate": appointmentDate.toIso8601String(),
//       "ReasonForVisit": reasonForVisit,
//       "Status": 0, // 0 = Waiting
//       "IsCanceled": false,
//       "CreatedAt": DateTime.now().toIso8601String(),
//     });
//   }

//   Future<void> deleteAppointment(String appointmentId) async {
//     _appointments
//         .removeWhere((a) => a['AppointmentId'] == appointmentId);
//   }

//   Future<void> updateStatus(String appointmentId, int newStatus) async {
//     final index = _appointments.indexWhere(
//         (a) => a['AppointmentId'] == appointmentId);

//     if (index != -1) {
//       _appointments[index]['Status'] = newStatus;
//     }
//   }

//   Future<void> cancelAppointment(String appointmentId) async {
//     final index = _appointments.indexWhere(
//         (a) => a['AppointmentId'] == appointmentId);

//     if (index == -1) return;

//     if (_appointments[index]['Status'] == 1) {
//       return;
//     }

//     _appointments[index]['IsCanceled'] = true;
//   }
// }












