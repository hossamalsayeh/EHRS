import 'doctor_model.dart';
import 'radiology_model.dart';
import 'prescription_model.dart';

class MedicalRecordModel {
  final String id;
  final DateTime date;
  final DoctorModel doctor;
  final RadiologyModel? radiology;
  final PrescriptionModel? prescription;
  final String? diagnosis;
  final String? notes;

  MedicalRecordModel({
    required this.id,
    required this.date,
    required this.doctor,
    this.radiology,
    this.prescription,
    this.diagnosis,
    this.notes,
  });
}
