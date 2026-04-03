
import 'package:ehr_app/core/models/doctor_model.dart';

class FakeDoctorsService {
  static final List<String> registeredLicenses = [
    "90000001",
    "90000002",
    "90000003",
    "90000004",
    "90000005",
    "90000006",
    "90000007",
    "90000008",
    "90000009",
  ];

  static final List<Map<String, dynamic>> _doctors = [
    {
      "id": "DOC-1",
      "name": "Dr. Khaled Zidan Mohamed",
      "specialty": "Cardiology Specialist",
      "medicalLicense": "12345678",
      "email": "k",
      "password": "k",
      "phone": "+20 109 544 9469",
      "hospital": "City General Hospital",
      "area": "Sohag",
      "about": "Experienced cardiologist with over 10 years in patient care.",
      "image": null,
    },
    {
      "id": "DOC-2",
      "name": "Dr. Sara Ali",
      "specialty": "طبيب أسنان",
      "medicalLicense": "87654321",
      "email": "s",
      "password": "s",
      "phone": "+20 101 111 2222",
      "hospital": "Cairo Medical Center",
      "area": "سوهاج",
      "about":
          "Neurologist specialized in brain disorders and stroke management.",
      "image": null,
    },
    {
      "id": "CAIRO-CARDIO-1",
      "name": "Dr. Ahmed Cardio",
      "specialty": "Obstetrics and Gynecology Specialist",
      "medicalLicense": "11112222",
      "email": "ahmed",
      "password": "123",
      "phone": "+20 1000000001",
      "hospital": "Cairo General Hospital",
      "area": "سوهاج",
      "about": "Experienced cardiologist in Cairo.",
      "image": null,
    },
    {
      "id": "CAIRO-NEURO-1",
      "name": "Dr. Sara Neuro",
      "specialty": "Neurology Specialist",
      "medicalLicense": "44445555",
      "email": "sara.neuro",
      "password": "123",
      "phone": "+20 1000000101",
      "hospital": "Cairo Neuro Center",
      "area": "Cairo",
      "about": "Expert in brain and nervous system disorders.",
      "image": null,
    },
    {
      "id": "GIZA-CARDIO-1",
      "name": "Dr. Omar Cardio",
      "specialty": "Cardiology Specialist",
      "medicalLicense": "77778888",
      "email": "omar.cardio",
      "password": "123",
      "phone": "+20 2000000001",
      "hospital": "Giza Heart Hospital",
      "area": "Giza",
      "about": "Experienced cardiologist in Giza.",
      "image": null,
    },
    {
      "id": "ALEX-CARDIO-1",
      "name": "Dr. Khaled Cardio",
      "specialty": "Cardiology Specialist",
      "medicalLicense": "10101010",
      "email": "khaled.cardio",
      "password": "123",
      "phone": "+20 3000000001",
      "hospital": "Alexandria Heart Hospital",
      "area": "Alexandria",
      "about": "Cardiologist with 12 years experience.",
      "image": null,
    },
  ];

  static DoctorModel? getDoctorById(String id) {
    try {
      final map = _doctors.firstWhere((d) => d["id"] == id);
      return DoctorModel.fromMap(map);
    } catch (_) {
      return null;
    }
  }

  static List<DoctorModel> getAllDoctors() {
    return _doctors.map((e) => DoctorModel.fromMap(e)).toList();
  }

  static List<DoctorModel> searchDoctors(String query) {
    return _doctors
        .where((doctor) {
          return doctor["name"]
                  .toString()
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              doctor["specialty"]
                  .toString()
                  .toLowerCase()
                  .contains(query.toLowerCase());
        })
        .map((e) => DoctorModel.fromMap(e))
        .toList();
  }

  static void addDoctor(DoctorModel doctor) {
    _doctors.add(doctor.toMap());
  }

  static void updateDoctor(String id, Map<String, dynamic> newData) {
    final index = _doctors.indexWhere((d) => d["id"] == id);
    if (index != -1) {
      _doctors[index] = {..._doctors[index], ...newData};
    }
  }

  static void deleteDoctor(String id) {
    _doctors.removeWhere((d) => d["id"] == id);
  }

  static DoctorModel? validateLogin(String email, String password) {
    try {
      final map = _doctors.firstWhere(
        (d) => d["email"] == email && d["password"] == password,
      );
      return DoctorModel.fromMap(map);
    } catch (_) {
      return null;
    }
  }

  static bool emailExists(String email) {
    return _doctors.any((d) => d["email"] == email);
  }

  static String generateId() {
    return "DOC-${DateTime.now().millisecondsSinceEpoch}";
  }

  static bool isLicenseRegistered(String license) {
    return registeredLicenses.contains(license);
  }
}








