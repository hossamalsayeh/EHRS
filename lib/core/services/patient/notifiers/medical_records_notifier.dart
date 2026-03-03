import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';

class MedicalRecordsNotifier {
  static ValueNotifier<List<MedicalRecordModel>> records = ValueNotifier([]);
}

class MedicalRecordsRepository {
  static Future<void> loadRecords(String patientId) async {
    final recs = await MedicalRecordsService().getRecordsByPatientId(patientId);
    MedicalRecordsNotifier.records.value = recs;
  }
}     