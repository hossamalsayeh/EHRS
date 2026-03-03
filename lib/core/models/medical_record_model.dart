import 'radiology_model.dart';
import 'prescription_model.dart';
class MedicalRecordModel {
  final String id;
  final String patientId;
  final String doctorId;
  final DateTime date;
  final String? appointmentId;
  final String chiefComplaint;
  final String diagnosis;
  final String clinicalNotes;
  final String? treatment;
  final RadiologyModel? radiology;
  final PrescriptionModel? prescription;

  MedicalRecordModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.date,
    this.appointmentId,
    required this.chiefComplaint,
    required this.diagnosis,
    required this.clinicalNotes,
    this.treatment,
    this.radiology,
    this.prescription,
  });
}












