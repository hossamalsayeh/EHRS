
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

  static List<PatientModel> getAllPatients() {
    return _patients.map((e) => PatientModel.fromMap(e)).toList();
  }

  /// 🔹 Add Patient
  static void addPatient(PatientModel patient) {
    _patients.add(patient.toMap());
  }

  static PatientModel getFirstPatient() {
    return PatientModel.fromMap(_patients.first);
  }

  static List<Map<String, dynamic>> getMedicalRecords(String patientId) {
    return _medicalRecords.where((r) => r['patientId'] == patientId).toList();
  }

  static List<Map<String, dynamic>> getAllMedicalRecords() =>
      _medicalRecords;

  static void updatePatient(String id, Map<String, dynamic> newData) {
    final index = _patients.indexWhere((p) => p["id"] == id);
    if (index != -1) {
      _patients[index] = {..._patients[index], ...newData};
    }
  }

  static getPatientsByDoctor(String doctorId) {}
}













