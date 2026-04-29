import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/patient_vitals_model.dart';

abstract class PatientDashboardState {}

class PatientDashboardInitial extends PatientDashboardState {}

class PatientDashboardLoading extends PatientDashboardState {}

class PatientDashboardLoaded extends PatientDashboardState {
  final PatientModel patient;
  final PatientVitalsModel? vitals;
  final AppointmentModel? upcomingAppointment;
  final List<Map<String, dynamic>> recentVisits;

  PatientDashboardLoaded({
    required this.patient,
    this.vitals,
    this.upcomingAppointment,
    required this.recentVisits,
  });
}

class PatientDashboardError extends PatientDashboardState {
  final String message;
  PatientDashboardError(this.message);
}