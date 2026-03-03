
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/models/prescription_model.dart';
import 'package:ehr_app/core/models/radiology_model.dart';


class MedicalRecordsService {
  static final List<MedicalRecordModel> _records = [];

  Future<List<MedicalRecordModel>> getAllRecords() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _records;
  }

  Future<List<MedicalRecordModel>> getRecordsByPatientId(String patientId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _records.where((record) => record.patientId == patientId).toList();
  }

  Future<void> addRecord({
    required String patientId,
required String doctorId,
    String? appointmentId,
    required String chiefComplaint,
    required String diagnosis,
    required String clinicalNotes,
    String? treatment,
    RadiologyModel? radiology,
    PrescriptionModel? prescription,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final newRecord = MedicalRecordModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      patientId: patientId,
      date: DateTime.now(),
      doctorId: doctorId,
      appointmentId: appointmentId,
      chiefComplaint: chiefComplaint,
      diagnosis: diagnosis,
      clinicalNotes: clinicalNotes,
      treatment: treatment,
      radiology: radiology,
      prescription: prescription,
    );

    _records.add(newRecord);
  }

  Future<void> deleteRecord(String id) async {
    _records.removeWhere((r) => r.id == id);
  }
}



















