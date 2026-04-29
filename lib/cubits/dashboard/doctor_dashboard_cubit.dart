import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';

part 'doctor_dashboard_state.dart';

class DoctorDashboardCubit extends Cubit<DoctorDashboardState> {
  final PatientAppointmentsService _service;

  DoctorDashboardCubit(this._service)
      : super(DoctorDashboardInitial());

  bool _loading = false;

  Future<void> loadTodayDashboard() async {
    if (_loading) return;
    _loading = true;

    emit(DoctorDashboardLoading());

    try {
      final data = await _service.getDashboardToday();

      emit(DoctorDashboardLoaded(
        todayAppointments: data['appointments'] as List<AppointmentModel>,
        waitingCount: data['waitingCount'] as int,
        completedCount: data['completedCount'] as int,
        cancelledCount: data['cancelledCount'] as int,
      ));
    } catch (e) {
      emit(DoctorDashboardError(e.toString()));
    }

    _loading = false;
  }
}