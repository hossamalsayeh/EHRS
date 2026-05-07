

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';

part 'appointments_state.dart';

class AppointmentsCubit extends Cubit<AppointmentsState> {
  final PatientAppointmentsService _service;

  AppointmentsCubit(this._service) : super(AppointmentsInitial());

  bool _loading = false;

  Future<void> loadPatientAppointments(String patientId) async {
    if (_loading) return;
    _loading = true;
    emit(AppointmentsLoading());

    try {
      final list = await _service.getAppointmentsByPatientId(patientId);
      list.sort((a, b) => a.date.compareTo(b.date));

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final upcoming = list.where((a) {
        final d = DateTime(a.date.year, a.date.month, a.date.day);
        return !d.isBefore(today);
      }).toList();

      final past = list.where((a) {
        final d = DateTime(a.date.year, a.date.month, a.date.day);
        return d.isBefore(today);
      }).toList();

      emit(AppointmentsLoaded(upcoming: upcoming, past: past));
    } catch (e) {
      emit(AppointmentsError(e.toString()));
    }

    _loading = false;
  }

  Future<void> cancelAppointment({
    required String appointmentId,
    required String patientId,
  }) async {
    await _service.cancelAppointment(appointmentId);
    await loadPatientAppointments(patientId);
  }

  Future<void> loadDoctorAppointments(String doctorId) async {
    if (_loading) return;
    _loading = true;
    emit(AppointmentsLoading());

    try {
      final data = await _service.getAppointmentsByDoctorId(doctorId);

      final upcoming = data['upcoming']!;
      final past = data['past']!;

      upcoming.sort((a, b) => a.date.compareTo(b.date));
      past.sort((a, b) => b.date.compareTo(a.date));

      emit(AppointmentsLoaded(upcoming: upcoming, past: past));
    } catch (e) {
      emit(AppointmentsError(e.toString()));
    }

    _loading = false;
  }

  void syncStatusFromDashboard(List<AppointmentModel> dashboardAppointments) {
    final current = state;
    if (current is! AppointmentsLoaded) return;

    final statusMap = {
      for (final a in dashboardAppointments) a.appointmentId: a.status
    };

    final updatedUpcoming = current.upcoming.map((a) {
      final newStatus = statusMap[a.appointmentId];
      if (newStatus != null && newStatus != a.status) {
        return a.copyWith(
          status: newStatus,
          isCanceled: newStatus == AppointmentStatus.canceled,
        );
      }
      return a;
    }).toList();

    emit(AppointmentsLoaded(
      upcoming: updatedUpcoming,
      past: current.past,
    ));
  }

  Future<void> addAppointment({
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String reasonForVisit,
  }) async {
    await _service.addAppointment(
      patientId: patientId,
      doctorId: doctorId,
      appointmentDate: appointmentDate,
      reasonForVisit: reasonForVisit,
    );
    await loadPatientAppointments(patientId);
  }
}

