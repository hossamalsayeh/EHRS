
import 'package:ehr_app/core/models/surgery_model.dart';

class SurgeryService {
  static final List<SurgeryModel> _surgeries = [];

  Future<List<SurgeryModel>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _surgeries;
  }

  Future<void> add(SurgeryModel surgery) async {
    _surgeries.add(surgery);
  }

  Future<void> update(SurgeryModel updated) async {
    final index = _surgeries.indexWhere((s) => s.id == updated.id);
    if (index != -1) {
      _surgeries[index] = updated;
    }
  }

  Future<void> delete(String id) async {
    _surgeries.removeWhere((s) => s.id == id);
  }

  List<SurgeryModel> getByPatient(String patientId) {
    return _surgeries.where((s) => s.patientId == patientId).toList();
  }
}










