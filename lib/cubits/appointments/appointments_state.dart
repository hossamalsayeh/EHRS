part of 'appointments_cubit.dart';

abstract class AppointmentsState {}

class AppointmentsInitial extends AppointmentsState {}

class AppointmentsLoading extends AppointmentsState {}

class AppointmentsLoaded extends AppointmentsState {
  final List<AppointmentModel> upcoming;
  final List<AppointmentModel> past;

  AppointmentsLoaded({
    required this.upcoming,
    required this.past,
  });
}

class AppointmentsError extends AppointmentsState {
  final String message;
  AppointmentsError(this.message);
}

