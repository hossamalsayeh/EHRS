
import 'package:ehr_app/core/models/patient_model.dart';

class FakePatientsService {
  static final List<Map<String, dynamic>> _patients = [
    {
      "id": "111",
      "name": "Hossam Alsayeh",
      "gender": "male",
      "age": "23",
      "birth_date": "2003-03-06",
      "bloodType": "A+",
      "email": "s",
      "password": "s",
      "phone": "01095449469",
      "address": "Sohag - Egypt",
      "height": "173",
      "weight": "69",
      "ssn": "30303062602055",
      "image": null,
    },
    {
      "id": "222",
      "name": "khaled zidan",
      "gender": "male",
      "age": "30",
      "birth_date": "2000-01-15",
      "bloodType": "O+",
      "email": "k",
      "password": "k",
      "phone": "01019191919",
      "address": "Cairo - Egypt",
      "height": "180",
      "weight": "80",
      "ssn": "30303062602066",
      "image": null,
    },
    {
      "id": "333",
      "name": "hamdalah mohamed",
      "gender": "male",
      "age": "19",
      "birth_date": "1996-09-10",
      "bloodType": "B+",
      "email": "h",
      "password": "h",
      "phone": "01132323232",
      "address": "Cairo - Egypt",
      "height": "170",
      "weight": "75",
      "ssn": "30303062602077",
      "image": null,
    },
  ];

  static final List<Map<String, dynamic>> _medicalRecords = [];

  // / 🔹 Get Patient By ID (Model)
  static PatientModel? getPatientById(String id) {
    try {
      final map = _patients.firstWhere((p) => p["id"] == id);
      return PatientModel.fromMap(map);
    } catch (_) {
      return null;
    }
  }

  static PatientModel? getPatientBySsn(String ssn) {
  try {
    final map = _patients.firstWhere((p) => p["ssn"] == ssn);
    return PatientModel.fromMap(map);
  } catch (_) {
    return null;
  }
}




  /// 🔹 Search Patients (Model List)
  static List<PatientModel> searchPatients(String query) {
    return _patients
        .where((patient) {
          return patient["name"]
                  .toString()
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              patient["id"].toString().contains(query);
        })
        .map((e) => PatientModel.fromMap(e))
        .toList();
  }

  /// 🔹 Get All Patients
  static List<PatientModel> getAllPatients() {
    return _patients.map((e) => PatientModel.fromMap(e)).toList();
  }

  /// 🔹 Add Patient
  static void addPatient(PatientModel patient) {
    _patients.add(patient.toMap());
  }

  /// 🔹 Get First Patient
  static PatientModel getFirstPatient() {
    return PatientModel.fromMap(_patients.first);
  }

  /// 🔹 Medical Records (لسه Map عادي)
  static List<Map<String, dynamic>> getMedicalRecords(String patientId) {
    return _medicalRecords.where((r) => r['patientId'] == patientId).toList();
  }

  static List<Map<String, dynamic>> getAllMedicalRecords() =>
      _medicalRecords;

  /// 🔹 Update Patient
  static void updatePatient(String id, Map<String, dynamic> newData) {
    final index = _patients.indexWhere((p) => p["id"] == id);
    if (index != -1) {
      _patients[index] = {..._patients[index], ...newData};
    }
  }

  static getPatientsByDoctor(String doctorId) {}
}
















// class FakePatientsService {
//   static final List<Map<String, dynamic>> _patients = [
//     {
//       "id": "111",
//       "name": "Hossam Alsayeh",
//       "gender": "male",
//       "age": "23",
//       "birth_date": "2003-03-06",
//       "bloodType": "A+",
//       "email": "s",
//       "password": "s",
//       "phone": "01095449469",
//       "address": "Sohag - Egypt",
//       "height": "173",
//       "weight": "69",
//       "ssn": "30303062602055",
//       "image": null,
//     },
//     {
//       "id": "222",
//       "name": "khaled zidan",
//       "gender": "male",
//       "age": "30",
//       "birth_date": "2000-01-15",
//       "bloodType": "O+",
//       "email": "k",
//       "password": "k",
//       "phone": "01019191919",
//       "address": "Cairo - Egypt",
//       "height": "180",
//       "weight": "80",
//       "ssn": "987-65-4321",
//       "image": null,
//     },
//     {
//       "id": "333",
//       "name": "hamdalah mohamed",
//       "gender": "male",
//       "age": "19",
//       "birth_date": "1996-09-10",
//       "bloodType": "B+",
//       "email": "h",
//       "password": "h",
//       "phone": "01132323232",
//       "address": "Cairo - Egypt",
//       "height": "170",
//       "weight": "75",
//       "ssn": "987-65-4321",
//       "image": null,
//     },
//   ];

//   static final List<Map<String, dynamic>> _medicalRecords = [];

//   static Map<String, dynamic>? getPatientById(String id) {
//     try {
//       return _patients.firstWhere((p) => p["id"] == id);
//     } catch (_) {
//       return null;
//     }
//   }

//   static List<Map<String, dynamic>> searchPatients(String query) {
//     return _patients.where((patient) {
//       return patient["name"].toString().toLowerCase().contains(
//             query.toLowerCase(),
//           ) ||
//           patient["id"].toString().contains(query);
//     }).toList();
//   }

//   static List<Map<String, dynamic>> getAllPatients() => _patients;

//   static void addPatient(Map<String, dynamic> patient) {
//     _patients.add(patient);
//   }

//   static Map<String, dynamic> getFirstPatient() => _patients.first;

//   static List<Map<String, dynamic>> getMedicalRecords(String patientId) {
//     return _medicalRecords.where((r) => r['patientId'] == patientId).toList();
//   }

//   static List<Map<String, dynamic>> getAllMedicalRecords() => _medicalRecords;

//   static void updatePatient(String id, Map<String, dynamic> newData) {
//     final index = _patients.indexWhere((p) => p["id"] == id);
//     if (index != -1) {
//       _patients[index] = {..._patients[index], ...newData};
//     }
//   }

//   static getPatientsByDoctor(String doctorId) {}
// }


























// import 'package:ehr_app/core/models/surgery_model.dart';

// class FakePatientsService {
//   static final List<Map<String, dynamic>> _patients = [
//     {
//       "id": "111",
//       "name": "Hossam Alsayeh",
//       "gender": "male",
//       "age": "23",
//       "birth_date": "2003-03-06",
//       "bloodType": "A+",
//       "email": "s",
//       "password": "s",
//       "phone": "01095449469",
//       "address": "Sohag - Egypt",
//       "height": "173",
//       "weight": "69",
//       "ssn": "30303062602055",
//       "image": null,
//     },
//     {
//       "id": "222",
//       "name": "khaled zidan",
//       "gender": "male",
//       "age": "30",
//       "birth_date": "2000-01-15",
//       "bloodType": "O+",
//       "email": "k",
//       "password": "k",
//       "phone": "01019191919",
//       "address": "Cairo - Egypt",
//       "height": "180",
//       "weight": "80",
//       "ssn": "987-65-4321",
//       "image": null,
//     },
//     {
//       "id": "333",
//       "name": "hamdalah mohamed",
//       "gender": "male",
//       "age": "19",
//       "birth_date": "1996-09-10",
//       "bloodType": "B+",
//       "email": "h",
//       "password": "h",
//       "phone": "01132323232",
//       "address": "Cairo - Egypt",
//       "height": "170",
//       "weight": "75",
//       "ssn": "987-65-4321",
//       "image": null,
//     },
//   ];

//   static final List<Map<String, dynamic>> _medicalRecords = [];

//   static Map<String, dynamic>? getPatientById(String id) {
//     try {
//       return _patients.firstWhere((p) => p["id"] == id);
//     } catch (_) {
//       return null;
//     }
//   }

//   static List<Map<String, dynamic>> searchPatients(String query) {
//     return _patients.where((patient) {
//       return patient["name"].toString().toLowerCase().contains(
//             query.toLowerCase(),
//           ) ||
//           patient["id"].toString().contains(query);
//     }).toList();
//   }

//   static List<Map<String, dynamic>> getAllPatients() => _patients;

//   static void addPatient(Map<String, dynamic> patient) {
//     _patients.add(patient);
//   }

//   static Map<String, dynamic> getFirstPatient() => _patients.first;

//   static List<Map<String, dynamic>> getMedicalRecords(String patientId) {
//     return _medicalRecords.where((r) => r['patientId'] == patientId).toList();
//   }

//   static List<Map<String, dynamic>> getAllMedicalRecords() => _medicalRecords;

//   static void updatePatient(String id, Map<String, dynamic> newData) {
//     final index = _patients.indexWhere((p) => p["id"] == id);
//     if (index != -1) {
//       _patients[index] = {..._patients[index], ...newData};
//     }
//   }

//   static final Map<String, List<String>> _chronicDiseases = {};
//   static final Map<String, List<String>> _allergies = {};
//   static final Map<String, List<SurgeryModel>> _surgeries = {};

//   static List<String> getChronicDiseases(String patientId) =>
//       _chronicDiseases[patientId] ?? [];

//   static void setChronicDiseases(String patientId, List<String> list) {
//     _chronicDiseases[patientId] = list;
//   }

//   static void addChronicDisease(String patientId, String value) {
//     _chronicDiseases.putIfAbsent(patientId, () => []);
//     _chronicDiseases[patientId]!.add(value);
//   }

//   static void updateChronicDisease(String patientId, int index, String value) {
//     _chronicDiseases[patientId]![index] = value;
//   }

//   static void removeChronicDisease(String patientId, int index) {
//     _chronicDiseases[patientId]!.removeAt(index);
//   }

//   static List<String> getAllergies(String patientId) =>
//       _allergies[patientId] ?? [];

//   static void setAllergies(String patientId, List<String> list) {
//     _allergies[patientId] = list;
//   }

//   static void addAllergy(String patientId, String value) {
//     _allergies.putIfAbsent(patientId, () => []);
//     _allergies[patientId]!.add(value);
//   }

//   static void updateAllergy(String patientId, int index, String value) {
//     _allergies[patientId]![index] = value;
//   }

//   static void removeAllergy(String patientId, int index) {
//     _allergies[patientId]!.removeAt(index);
//   }

//   static List<SurgeryModel> getSurgeries(String patientId) =>
//       _surgeries[patientId] ?? [];

//   static void addSurgery(String patientId, SurgeryModel surgery) {
//     _surgeries.putIfAbsent(patientId, () => []);
//     _surgeries[patientId]!.add(surgery);
//   }

//   static void updateSurgery(String patientId, int index, SurgeryModel surgery) {
//     _surgeries[patientId]![index] = surgery;
//   }

//   static void removeSurgery(String patientId, int index) {
//     _surgeries[patientId]!.removeAt(index);
//   }
// }
























// import 'package:ehr_app/core/models/surgery_model.dart';
// class FakePatientsService {
//   static final List<Map<String, dynamic>> _patients = [
//     {
//       "id": "111",
//       "name": "Hossam Alsayeh",
//       "gender": "male",
//       "age": "23",
//       "birth_date": "2003-03-06",
//       "bloodType": "A+",
//       "email": "s",
//       "password": "s",
//       "phone": "01095449469",
//       "address": "Sohag - Egypt",
//       "height": "173",
//       "weight": "69",
//       "ssn": "30303062602055",
//       "image": null,
//     },
//     {
//       "id": "222",
//       "name": "khaled zidan",
//       "gender": "male",
//       "age": "30",
//       "birth_date": "2000-01-15",
//       "bloodType": "O+",
//       "email": "k",
//       "password": "k",
//       "phone": "01019191919",
//       "address": "Cairo - Egypt",
//       "height": "180",
//       "weight": "80",
//       "ssn": "987-65-4321",
//       "image": null,
//     },
//     {
//       "id": "333",
//       "name": "hamdalah mohamed",
//       "gender": "male",
//       "age": "19",
//       "birth_date": "1996-09-10",
//       "bloodType": "B+",
//       "email": "h",
//       "password": "h",
//       "phone": "01132323232",
//       "address": "Cairo - Egypt",
//       "height": "170",
//       "weight": "75",
//       "ssn": "987-65-4321",
//       "image": null,
//     },
//   ];

//   static final List<Map<String, dynamic>> _medicalRecords = [
//     {
//       "patientId": "123456",
//       "date": DateTime.now(),
//       "diagnosis": "Flu",
//       "clinicalNotes": "Take rest for 3 days",
//       "treatment": "Paracetamol",
//     },
//   ];

//   static Map<String, dynamic>? getPatientById(String id) {
//     try {
//       return _patients.firstWhere((p) => p["id"] == id);
//     } catch (_) {
//       return null;
//     }
//   }

//   static List<Map<String, dynamic>> searchPatients(String query) {
//     return _patients.where((patient) {
//       return patient["name"].toString().toLowerCase().contains(
//             query.toLowerCase(),
//           ) ||
//           patient["id"].toString().contains(query);
//     }).toList();
//   }

//   static List<Map<String, dynamic>> getAllPatients() => _patients;

//   static void addPatient(Map<String, dynamic> patient) {
//     _patients.add(patient);
//   }

//   static Map<String, dynamic> getFirstPatient() => _patients.first;

//   static List<Map<String, dynamic>> getMedicalRecords(String patientId) {
//     return _medicalRecords.where((r) => r['patientId'] == patientId).toList();
//   }

//   static List<Map<String, dynamic>> getAllMedicalRecords() => _medicalRecords;

//   static void updatePatient(String id, Map<String, dynamic> newData) {
//     final index = _patients.indexWhere((p) => p["id"] == id);
//     if (index != -1) {
//       _patients[index] = {..._patients[index], ...newData};
//     }
//   }

//   static final Map<String, List<String>> _chronicDiseases = {};
//   static final Map<String, List<String>> _allergies = {};
//   static final Map<String, List<SurgeryModel>> _surgeries = {};

//   static List<String> getChronicDiseases(String patientId) =>
//       _chronicDiseases[patientId] ?? [];

//   static void setChronicDiseases(String patientId, List<String> list) {
//     _chronicDiseases[patientId] = list;
//   }

//   static void addChronicDisease(String patientId, String value) {
//     _chronicDiseases.putIfAbsent(patientId, () => []);
//     _chronicDiseases[patientId]!.add(value);
//   }

//   static void updateChronicDisease(String patientId, int index, String value) {
//     _chronicDiseases[patientId]![index] = value;
//   }

//   static void removeChronicDisease(String patientId, int index) {
//     _chronicDiseases[patientId]!.removeAt(index);
//   }

//   static List<String> getAllergies(String patientId) =>
//       _allergies[patientId] ?? [];

//   static void setAllergies(String patientId, List<String> list) {
//     _allergies[patientId] = list;
//   }

//   static void addAllergy(String patientId, String value) {
//     _allergies.putIfAbsent(patientId, () => []);
//     _allergies[patientId]!.add(value);
//   }

//   static void updateAllergy(String patientId, int index, String value) {
//     _allergies[patientId]![index] = value;
//   }

//   static void removeAllergy(String patientId, int index) {
//     _allergies[patientId]!.removeAt(index);
//   }

//   static List<SurgeryModel> getSurgeries(String patientId) =>
//       _surgeries[patientId] ?? [];

//   static void addSurgery(String patientId, SurgeryModel surgery) {
//     _surgeries.putIfAbsent(patientId, () => []);
//     _surgeries[patientId]!.add(surgery);
//   }

//   static void updateSurgery(String patientId, int index, SurgeryModel surgery) {
//     _surgeries[patientId]![index] = surgery;
//   }

//   static void removeSurgery(String patientId, int index) {
//     _surgeries[patientId]!.removeAt(index);
//   }
// }



















