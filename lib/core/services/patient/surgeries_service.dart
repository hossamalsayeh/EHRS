
import 'package:ehr_app/core/models/surgery_model.dart';

class SurgeryService {
  static final List<SurgeryModel> _surgeries = [];

  // Get all (doctor view)
  Future<List<SurgeryModel>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _surgeries;
  }

  // Add (doctor)
  Future<void> add(SurgeryModel surgery) async {
    _surgeries.add(surgery);
  }

  // Update (doctor)
  Future<void> update(SurgeryModel updated) async {
    final index = _surgeries.indexWhere((s) => s.id == updated.id);
    if (index != -1) {
      _surgeries[index] = updated;
    }
  }

  // Delete (doctor)
  Future<void> delete(String id) async {
    _surgeries.removeWhere((s) => s.id == id);
  }

  // Patient filter
  List<SurgeryModel> getByPatient(String patientId) {
    return _surgeries.where((s) => s.patientId == patientId).toList();
  }
}












// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/core/services/patient/notifiers/surgeries_notifier.dart';

// class DoctorSurgeriesService {
//   static final List<SurgeryModel> _surgeries = [];

//   Future<List<SurgeryModel>> getAllSurgeries() async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return _surgeries;
//   }

//   Future<List<SurgeryModel>> getSurgeriesByDoctorId(String doctorId) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return _surgeries.where((s) => s.doctorId == doctorId).toList();
//   }

//   Future<void> addSurgery({
//     required String patientId,
//     required String doctorId,
//     required String surgeryType,
//     required String notes,
//     DateTime? date,
//   }) async {
//     final newSurgery = SurgeryModel(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       patientId: patientId,
//       doctorId: doctorId,
//       date: date ?? DateTime.now(),
//       surgeryType: surgeryType,
//       notes: notes,
//     );

//     _surgeries.add(newSurgery);

//     /// 🔥 تحديث مباشر للـ UI
//     SurgeriesNotifier.addSurgery(newSurgery);
//   }

//   Future<void> updateSurgery(SurgeryModel updatedSurgery) async {
//     final index = _surgeries.indexWhere((s) => s.id == updatedSurgery.id);

//     if (index != -1) {
//       _surgeries[index] = updatedSurgery;

//       /// 🔥 تحديث مباشر
//       SurgeriesNotifier.updateSurgery(updatedSurgery);
//     }
//   }

//   Future<void> deleteSurgery(String id) async {
//     _surgeries.removeWhere((s) => s.id == id);

//     /// 🔥 تحديث مباشر
//     SurgeriesNotifier.deleteSurgery(id);
//   }
// }














// import 'package:ehr_app/core/models/surgery_model.dart';

// class DoctorSurgeriesService {
//   static final List<SurgeryModel> _surgeries = [];

//   Future<List<SurgeryModel>> getAllSurgeries() async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return _surgeries;
//   }

//   Future<List<SurgeryModel>> getSurgeriesByDoctorId(String doctorId) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return _surgeries.where((s) => s.doctorId == doctorId).toList();
//   }

//   Future<void> addSurgery({
//     required String patientId,
//     required String doctorId,
//     required String surgeryType,
//     required String notes,
//     DateTime? date,
//   }) async {
//     final newSurgery = SurgeryModel(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       patientId: patientId,
//       doctorId: doctorId,
//       date: date ?? DateTime.now(),
//       surgeryType: surgeryType,
//       notes: notes,
//     );
//     _surgeries.add(newSurgery);
//   }

//   Future<void> updateSurgery(SurgeryModel updatedSurgery) async {
//     final index = _surgeries.indexWhere((s) => s.id == updatedSurgery.id);
//     if (index != -1) {
//       _surgeries[index] = updatedSurgery;
//     }
//   }

//   Future<void> deleteSurgery(String id) async {
//     _surgeries.removeWhere((s) => s.id == id);
//   }
// }












// import 'package:ehr_app/core/models/surgery_model.dart';

// class DoctorSurgeriesService {
//   static final List<SurgeryModel> _surgeries = [];

//   Future<List<SurgeryModel>> getAllSurgeries() async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return _surgeries;
//   }

//   Future<List<SurgeryModel>> getSurgeriesByDoctorId(String doctorId) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return _surgeries.where((s) => s.doctorId == doctorId).toList();
//   }

//   Future<void> addSurgery({
//     required String patientId,
//     required String doctorId,
//     required String surgeryType,
//     required String notes,
//     DateTime? date,
//   }) async {
//     final newSurgery = SurgeryModel(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       patientId: patientId,
//       doctorId: doctorId,
//       date: date ?? DateTime.now(),
//       surgeryType: surgeryType,
//       notes: notes,
//     );
//     _surgeries.add(newSurgery);
//   }

//   Future<void> deleteSurgery(String id) async {
//     _surgeries.removeWhere((s) => s.id == id);
//   }
// }
