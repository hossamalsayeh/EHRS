part of 'doctor_dashboard_cubit.dart';

abstract class DoctorDashboardState {}

class DoctorDashboardInitial extends DoctorDashboardState {}

class DoctorDashboardLoading extends DoctorDashboardState {}

class DoctorDashboardLoaded extends DoctorDashboardState {
  final List<AppointmentModel> todayAppointments;
  final int waitingCount;
  final int completedCount;
  final int cancelledCount;

  DoctorDashboardLoaded({
    required this.todayAppointments,
    required this.waitingCount,
    required this.completedCount,
    required this.cancelledCount,
  });
}

class DoctorDashboardError extends DoctorDashboardState {
  final String message;
  DoctorDashboardError(this.message);
}