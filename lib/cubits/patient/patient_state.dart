// patient_state.dart

part of 'patient_cubit.dart';

abstract class PatientState {}

class PatientInitial extends PatientState {}

class PatientLoading extends PatientState {}

class PatientLoaded extends PatientState {
  final PatientModel patient;

  PatientLoaded(this.patient);
}

class PatientError extends PatientState {
  final String message;

  PatientError(this.message);
}