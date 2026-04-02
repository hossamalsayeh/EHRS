
class FakeMedicalHistoryService {
  static final Map<String, String> _chronicDiseases = {};
  static final Map<String, String> _allergies = {};

  static String getChronicDiseases(String patientId) =>
      _chronicDiseases[patientId] ?? "";

  static void setChronicDiseases(String patientId, String value) {
    _chronicDiseases[patientId] = value;
  }

  static String getAllergies(String patientId) =>
      _allergies[patientId] ?? "";

  static void setAllergies(String patientId, String value) {
    _allergies[patientId] = value;
  }
}












// class FakeMedicalHistoryService {
//   static final Map<String, String> _chronicDiseases = {};
//   static final Map<String, String> _allergies = {};

//   static String getChronicDiseases(String patientId) =>
//       _chronicDiseases[patientId] ?? "";

//   static void setChronicDiseases(String patientId, String value) {
//     _chronicDiseases[patientId] = value;
//   }

//   static String getAllergies(String patientId) =>
//       _allergies[patientId] ?? "";

//   static void setAllergies(String patientId, String value) {
//     _allergies[patientId] = value;
//   }
// }









// import 'package:ehr_app/core/models/surgery_model.dart';

// class FakeMedicalHistoryService {
//   // ✅ Chronic Diseases (String)
//   static final Map<String, String> _chronicDiseases = {
//     // "111": "Diabetes, Hypertension",
//   };

//   static String getChronicDiseases(String patientId) {
//     return _chronicDiseases[patientId] ?? "";
//   }

//   static void setChronicDiseases(String patientId, String value) {
//     _chronicDiseases[patientId] = value;
//   }

//   // ✅ Allergies (String)
//   static final Map<String, String> _allergies = {
//     // "111": "Penicillin Allergy, Peanut Allergy",
//   };

//   static String getAllergies(String patientId) {
//     return _allergies[patientId] ?? "";
//   }

//   static void setAllergies(String patientId, String value) {
//     _allergies[patientId] = value;
//   }

//   // ✅ Surgeries (زي ما هي)
//   static final Map<String, List<SurgeryModel>> _surgeries = {};

//   static List<SurgeryModel> getSurgeries(String patientId) =>
//       _surgeries[patientId] ?? [];

//   static void addSurgery(String patientId, SurgeryModel surgery) {
//     _surgeries.putIfAbsent(patientId, () => []);
//     _surgeries[patientId]!.add(surgery);
//   }

//   static void updateSurgery(String patientId, int index, SurgeryModel surgery) {
//     if (_surgeries.containsKey(patientId) &&
//         index >= 0 &&
//         index < _surgeries[patientId]!.length) {
//       _surgeries[patientId]![index] = surgery;
//     }
//   }

//   static void removeSurgery(String patientId, int index) {
//     if (_surgeries.containsKey(patientId) &&
//         index >= 0 &&
//         index < _surgeries[patientId]!.length) {
//       _surgeries[patientId]!.removeAt(index);
//       if (_surgeries[patientId]!.isEmpty) {
//         _surgeries.remove(patientId);
//       }
//     }
//   }
// }
















// import 'package:ehr_app/core/models/surgery_model.dart';

// class FakeMedicalHistoryService {
//   // Chronic Diseases - List CRUD + Backend string
//   static final Map<String, List<String>> _chronicDiseases = {
//     "111": ["Diabetes", "Hypertension", "Asthma"],
//   };

//   static List<String> getChronicDiseases(String patientId) {
//     return List<String>.from(_chronicDiseases[patientId] ?? []);
//   }

//   static String getChronicDiseasesString(String patientId) {
//     return getChronicDiseases(patientId).join(', ');
//   }

//   static void setChronicDiseases(String patientId, List<String> list) {
//     _chronicDiseases[patientId] = list;
//   }

//   static void addChronicDisease(String patientId, String value) {
//     _chronicDiseases.putIfAbsent(patientId, () => []);
//     if (!_chronicDiseases[patientId]!.contains(value.trim())) {
//       _chronicDiseases[patientId]!.add(value.trim());
//     }
//   }

//   static void updateChronicDisease(String patientId, int index, String value) {
//     final list = _chronicDiseases[patientId];
//     if (list != null && index >= 0 && index < list.length) {
//       list[index] = value.trim();
//     }
//   }

//   static void removeChronicDisease(String patientId, int index) {
//     final list = _chronicDiseases[patientId];
//     if (list != null && index >= 0 && index < list.length) {
//       list.removeAt(index);
//       if (list.isEmpty) _chronicDiseases.remove(patientId);
//     }
//   }

//   // Allergies - List CRUD + Backend string
//   static final Map<String, List<String>> _allergies = {
//     "111": ["Penicillin Allergy", "Peanut Allergy"],
//   };

//   static List<String> getAllergies(String patientId) {
//     return List<String>.from(_allergies[patientId] ?? []);
//   }

//   static String getAllergiesString(String patientId) {
//     return getAllergies(patientId).join(', ');
//   }

//   static void setAllergies(String patientId, List<String> list) {
//     _allergies[patientId] = list;
//   }

//   static void addAllergy(String patientId, String value) {
//     _allergies.putIfAbsent(patientId, () => []);
//     if (!_allergies[patientId]!.contains(value.trim())) {
//       _allergies[patientId]!.add(value.trim());
//     }
//   }

//   static void updateAllergy(String patientId, int index, String value) {
//     final list = _allergies[patientId];
//     if (list != null && index >= 0 && index < list.length) {
//       list[index] = value.trim();
//     }
//   }

//   static void removeAllergy(String patientId, int index) {
//     final list = _allergies[patientId];
//     if (list != null && index >= 0 && index < list.length) {
//       list.removeAt(index);
//       if (list.isEmpty) _allergies.remove(patientId);
//     }
//   }

//   // Surgeries - List
//   static final Map<String, List<SurgeryModel>> _surgeries = {};

//   static List<SurgeryModel> getSurgeries(String patientId) =>
//       _surgeries[patientId] ?? [];

//   static void addSurgery(String patientId, SurgeryModel surgery) {
//     _surgeries.putIfAbsent(patientId, () => []);
//     _surgeries[patientId]!.add(surgery);
//   }

//   static void updateSurgery(String patientId, int index, SurgeryModel surgery) {
//     if (_surgeries.containsKey(patientId) &&
//         index >= 0 &&
//         index < _surgeries[patientId]!.length) {
//       _surgeries[patientId]![index] = surgery;
//     }
//   }

//   static void removeSurgery(String patientId, int index) {
//     if (_surgeries.containsKey(patientId) &&
//         index >= 0 &&
//         index < _surgeries[patientId]!.length) {
//       _surgeries[patientId]!.removeAt(index);
//       if (_surgeries[patientId]!.isEmpty) _surgeries.remove(patientId);
//     }
//   }
// }
