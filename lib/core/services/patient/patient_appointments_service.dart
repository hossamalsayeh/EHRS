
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




