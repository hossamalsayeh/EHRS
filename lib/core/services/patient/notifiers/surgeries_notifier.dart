
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/services/patient/surgeries_service.dart';

class SurgeriesNotifier {
  static final ValueNotifier<List<SurgeryModel>> surgeries =
      ValueNotifier([]);

  static Future<void> loadAll() async {
    surgeries.value = await SurgeryService().getAll();
  }

  static Future<void> add(SurgeryModel s) async {
    await SurgeryService().add(s);
    await loadAll();
  }

  static Future<void> update(SurgeryModel s) async {
    await SurgeryService().update(s);
    await loadAll();
  }

  static Future<void> delete(String id) async {
    await SurgeryService().delete(id);
    await loadAll();
  }

  static List<SurgeryModel> forPatient(String patientId) {
    return surgeries.value
        .where((s) => s.patientId == patientId)
        .toList();
  }
}




