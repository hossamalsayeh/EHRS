
import 'package:ehr_app/core/models/medical_record_model.dart';

abstract class MedicalRecordsState {}

class MedicalRecordsInitial extends MedicalRecordsState {}

class MedicalRecordsLoading extends MedicalRecordsState {}

class MedicalRecordsLoaded extends MedicalRecordsState {
  final List<MedicalRecordModel> records;
  MedicalRecordsLoaded(this.records);
}

class MedicalRecordsError extends MedicalRecordsState {
  final String message;
  MedicalRecordsError(this.message);
}

class MedicalRecordAddSuccess extends MedicalRecordsState {
  final List<MedicalRecordModel> records;
  MedicalRecordAddSuccess(this.records);
}

class MedicalRecordAddFailure extends MedicalRecordsState {
  final String reason;
  MedicalRecordAddFailure(this.reason);
}


