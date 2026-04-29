import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';

abstract class MedicalHistorySearchState {}

class MedicalHistorySearchInitial extends MedicalHistorySearchState {}

class MedicalHistorySearchLoading extends MedicalHistorySearchState {}

class MedicalHistorySearchSuccess extends MedicalHistorySearchState {
  final PatientModel patient;
  final List<MedicalRecordModel> records;
  final List<String> chronicDiseases;
  final List<String> allergies;

  MedicalHistorySearchSuccess({
    required this.patient,
    required this.records,
    required this.chronicDiseases,
    required this.allergies,
  });
}

class MedicalHistorySearchNotFound extends MedicalHistorySearchState {}

class MedicalHistorySearchError extends MedicalHistorySearchState {
  final String message;
  MedicalHistorySearchError(this.message);
}