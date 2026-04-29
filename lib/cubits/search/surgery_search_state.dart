import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/models/surgery_model.dart';

abstract class SurgerySearchState {}

class SurgerySearchInitial extends SurgerySearchState {}

class SurgerySearchLoading extends SurgerySearchState {}

class SurgerySearchSuccess extends SurgerySearchState {
  final PatientModel patient;
  final List<SurgeryModel> surgeries;
  final List<String> chronicDiseases;
  final List<String> allergies;

  SurgerySearchSuccess({
    required this.patient,
    required this.surgeries,
    required this.chronicDiseases,
    required this.allergies,
  });
}

class SurgerySearchNotFound extends SurgerySearchState {}

class SurgerySearchError extends SurgerySearchState {
  final String message;
  SurgerySearchError(this.message);
}