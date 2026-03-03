
import 'dart:async';

class PatientAppointmentsService {
  static final List<Map<String, dynamic>> _appointments = [];

  Future<List<Map<String, dynamic>>> getAllAppointments() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_appointments);
  }

  Future<List<Map<String, dynamic>>> getAppointmentsByPatientId(
      String patientId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _appointments
        .where((a) =>
            a['PatientId'] == patientId &&
            a['IsCanceled'] == false)
        .toList();
  }

  Future<List<Map<String, dynamic>>> getAppointmentsByDoctorId(
      String doctorId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _appointments
        .where((a) => a['DoctorId'] == doctorId)
        .toList();
  }

  Future<void> addAppointment({
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String reasonForVisit,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    _appointments.add({
      "AppointmentId": DateTime.now().millisecondsSinceEpoch.toString(),
      "PatientId": patientId,
      "DoctorId": doctorId,
      "AppointmentDate": appointmentDate.toIso8601String(),
      "ReasonForVisit": reasonForVisit,
      "Status": 0, // 0 = Waiting
      "IsCanceled": false,
      "CreatedAt": DateTime.now().toIso8601String(),
    });
  }

  Future<void> deleteAppointment(String appointmentId) async {
    _appointments
        .removeWhere((a) => a['AppointmentId'] == appointmentId);
  }

  Future<void> updateStatus(String appointmentId, int newStatus) async {
    final index = _appointments.indexWhere(
        (a) => a['AppointmentId'] == appointmentId);

    if (index != -1) {
      _appointments[index]['Status'] = newStatus;
    }
  }

  Future<void> cancelAppointment(String appointmentId) async {
    final index = _appointments.indexWhere(
        (a) => a['AppointmentId'] == appointmentId);

    if (index == -1) return;

    if (_appointments[index]['Status'] == 1) {
      return;
    }

    _appointments[index]['IsCanceled'] = true;
  }
}












