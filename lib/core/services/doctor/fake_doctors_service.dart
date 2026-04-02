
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

  /// 🔹 Get Doctor By ID
  static DoctorModel? getDoctorById(String id) {
    try {
      final map = _doctors.firstWhere((d) => d["id"] == id);
      return DoctorModel.fromMap(map);
    } catch (_) {
      return null;
    }
  }

  /// 🔹 Get All Doctors
  static List<DoctorModel> getAllDoctors() {
    return _doctors.map((e) => DoctorModel.fromMap(e)).toList();
  }

  /// 🔹 Search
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

  /// 🔹 Add
  static void addDoctor(DoctorModel doctor) {
    _doctors.add(doctor.toMap());
  }

  /// 🔹 Update
  static void updateDoctor(String id, Map<String, dynamic> newData) {
    final index = _doctors.indexWhere((d) => d["id"] == id);
    if (index != -1) {
      _doctors[index] = {..._doctors[index], ...newData};
    }
  }

  /// 🔹 Delete
  static void deleteDoctor(String id) {
    _doctors.removeWhere((d) => d["id"] == id);
  }

  /// 🔹 Login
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














// // import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class FakeDoctorsService {

//   /// =================== LICENSES REGISTERED IN SYSTEM ===================
//   static final List<String> registeredLicenses = [
//     "90000001",
//     "90000002",
//     "90000003",
//     "90000004",
//     "90000005",
//     "90000006",
//     "90000007",
//     "90000008",
//     "90000009",
//   ];

//   static final List<Map<String, dynamic>> _doctors = [
//     {
//       "id": "DOC-1",
//       "name": "Dr. Khaled Zidan Mohamed",
//       "specialty": "Cardiology Specialist",
//       "medicalLicense": "12345678",
//       "email": "k",
//       "password": "k",
//       "phone": "+20 109 544 9469",
//       "hospital": "City General Hospital",
//       "area": "Sohag",
//       "about": "Experienced cardiologist with over 10 years in patient care.",
//       "image": null,
//     },
//     {
//       "id": "DOC-2",
//       "name": "Dr. Sara Ali",
//       "specialty":"طبيب أسنان",
//       "medicalLicense": "87654321",
//       "email": "s",
//       "password": "s",
//       "phone": "+20 101 111 2222",
//       "hospital": "Cairo Medical Center",
//       "area": "سوهاج",
//       "about":
//           "Neurologist specialized in brain disorders and stroke management.",
//       "image": null,
//     },
//     {
//       "id": "CAIRO-CARDIO-1",
//       "name": "Dr. Ahmed Cardio",
//       "specialty": "Obstetrics and Gynecology Specialist",
//       "medicalLicense": "11112222",
//       "email": "ahmed",
//       "password": "123",
//       "phone": "+20 1000000001",
//       "hospital": "Cairo General Hospital",
//       "area":  "سوهاج",
//       "about": "Experienced cardiologist in Cairo.",
//       "image":  null,
//     },
//     {
//       "id": "CAIRO-NEURO-1",
//       "name": "Dr. Sara Neuro",
//       "specialty": "Neurology Specialist",
//       "medicalLicense": "44445555",
//       "email": "sara.neuro",
//       "password": "123",
//       "phone": "+20 1000000101",
//       "hospital": "Cairo Neuro Center",
//       "area": "Cairo",
//       "about": "Expert in brain and nervous system disorders.",
//       "image": null,
//     },
//     {
//       "id": "GIZA-CARDIO-1",
//       "name": "Dr. Omar Cardio",
//       "specialty": "Cardiology Specialist",
//       "medicalLicense": "77778888",
//       "email": "omar.cardio",
//       "password": "123",
//       "phone": "+20 2000000001",
//       "hospital": "Giza Heart Hospital",
//       "area": "Giza",
//       "about": "Experienced cardiologist in Giza.",
//       "image": null,
//     },
//     {
//       "id": "ALEX-CARDIO-1",
//       "name": "Dr. Khaled Cardio",
//       "specialty": "Cardiology Specialist",
//       "medicalLicense": "10101010",
//       "email": "khaled.cardio",
//       "password": "123",
//       "phone": "+20 3000000001",
//       "hospital": "Alexandria Heart Hospital",
//       "area": "Alexandria",
//       "about": "Cardiologist with 12 years experience.",
//       "image": null,
//     },
//   ];

//   static bool emailExists(String email) {
//     return _doctors.any((d) => d["email"] == email);
//   }

//   static Map<String, dynamic>? validateLogin(String email, String password) {
//     try {
//       return _doctors.firstWhere(
//         (d) => d["email"] == email && d["password"] == password,
//       );
//     } catch (_) {
//       return null;
//     }
//   }

//   static List<Map<String, dynamic>> getAllDoctors() {
//     return _doctors;
//   }

//   static Map<String, dynamic>? getDoctorById(String id) {
//     try {
//       return _doctors.firstWhere((d) => d["id"] == id);
//     } catch (_) {
//       return null;
//     }
//   }

//   static void addDoctor(Map<String, dynamic> doctor) {
//     _doctors.add(doctor);
//   }

//   static void updateDoctor(String id, Map<String, dynamic> newData) {
//     final index = _doctors.indexWhere((d) => d["id"] == id);
//     if (index != -1) {
//       _doctors[index] = {..._doctors[index], ...newData};
//     }
//   }

//   static void deleteDoctor(String id) {
//     _doctors.removeWhere((d) => d["id"] == id);
//   }

//   static List<Map<String, dynamic>> searchDoctors(String query) {
//     return _doctors.where((doctor) {
//       final specialtyName = doctor["specialty"];
//       return doctor["name"]
//               .toString()
//               .toLowerCase()
//               .contains(query.toLowerCase()) ||
//           specialtyName.toString().toLowerCase().contains(query.toLowerCase());
//     }).toList();
//   }

//   static String generateId() {
//     return "DOC-${DateTime.now().millisecondsSinceEpoch}";
//   }

//   /// =================== CHECK LICENSE ===================
//   static bool isLicenseRegistered(String license) {
//     return registeredLicenses.contains(license);
//   }
// }















// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class FakeDoctorsService {
//   static final List<Map<String, dynamic>> _doctors = [
//     {
//       "id": "DOC-1",
//       "name": "Dr. Khaled Zidan Mohamed",
//       "specialty": "Cardiology Specialist", // نص مباشر
//       "medicalLicense": "12345678",
//       "email": "k",
//       "password": "k",
//       "phone": "+20 109 544 9469",
//       "hospital": "City General Hospital",
//       "area": "Sohag", // نص مباشر
//       "about": "Experienced cardiologist with over 10 years in patient care.",
//       "image": "https://i.pravatar.cc/150?img=3",
//     },
//     {
//       "id": "DOC-2",
//       "name": "Dr. Sara Ali",
//       "specialty": "Neurology Specialist",
//       "medicalLicense": "87654321",
//       "email": "s",
//       "password": "s",
//       "phone": "+20 101 111 2222",
//       "hospital": "Cairo Medical Center",
//       "area": "Cairo",
//       "about":
//           "Neurologist specialized in brain disorders and stroke management.",
//       "image": "https://i.pravatar.cc/150?img=5",
//     },
//     {
//       "id": "CAIRO-CARDIO-1",
//       "name": "Dr. Ahmed Cardio",
//       "specialty": "Cardiology Specialist",
//       "medicalLicense": "11112222",
//       "email": "ahmed.cardio",
//       "password": "123",
//       "phone": "+20 1000000001",
//       "hospital": "Cairo General Hospital",
//       "area": "Cairo",
//       "about": "Experienced cardiologist in Cairo.",
//       "image": "https://i.pravatar.cc/150?img=1",
//     },
//     {
//       "id": "CAIRO-NEURO-1",
//       "name": "Dr. Sara Neuro",
//       "specialty": "Neurology Specialist",
//       "medicalLicense": "44445555",
//       "email": "sara.neuro",
//       "password": "123",
//       "phone": "+20 1000000101",
//       "hospital": "Cairo Neuro Center",
//       "area": "Cairo",
//       "about": "Expert in brain and nervous system disorders.",
//       "image": "https://i.pravatar.cc/150?img=4",
//     },
//     {
//       "id": "GIZA-CARDIO-1",
//       "name": "Dr. Omar Cardio",
//       "specialty": "Cardiology Specialist",
//       "medicalLicense": "77778888",
//       "email": "omar.cardio",
//       "password": "123",
//       "phone": "+20 2000000001",
//       "hospital": "Giza Heart Hospital",
//       "area": "Giza",
//       "about": "Experienced cardiologist in Giza.",
//       "image": "https://i.pravatar.cc/150?img=7",
//     },
//     {
//       "id": "ALEX-CARDIO-1",
//       "name": "Dr. Khaled Cardio",
//       "specialty": "Cardiology Specialist",
//       "medicalLicense": "10101010",
//       "email": "khaled.cardio",
//       "password": "123",
//       "phone": "+20 3000000001",
//       "hospital": "Alexandria Heart Hospital",
//       "area": "Alexandria",
//       "about": "Cardiologist with 12 years experience.",
//       "image": "https://i.pravatar.cc/150?img=10",
//     },
//   ];

//   static bool emailExists(String email) {
//     return _doctors.any((d) => d["email"] == email);
//   }

//   static Map<String, dynamic>? validateLogin(String email, String password) {
//     try {
//       return _doctors.firstWhere(
//         (d) => d["email"] == email && d["password"] == password,
//       );
//     } catch (_) {
//       return null;
//     }
//   }

//   static List<Map<String, dynamic>> getAllDoctors() {
//     return _doctors;
//   }

//   static Map<String, dynamic>? getDoctorById(String id) {
//     try {
//       return _doctors.firstWhere((d) => d["id"] == id);
//     } catch (_) {
//       return null;
//     }
//   }

//   static void addDoctor(Map<String, dynamic> doctor) {
//     _doctors.add(doctor);
//   }

//   static void updateDoctor(String id, Map<String, dynamic> newData) {
//     final index = _doctors.indexWhere((d) => d["id"] == id);
//     if (index != -1) {
//       _doctors[index] = {..._doctors[index], ...newData};
//     }
//   }

//   static void deleteDoctor(String id) {
//     _doctors.removeWhere((d) => d["id"] == id);
//   }

//   static List<Map<String, dynamic>> searchDoctors(String query) {
//     return _doctors.where((doctor) {
//       final specialtyName = doctor["specialty"];
//       return doctor["name"].toString().toLowerCase().contains(query.toLowerCase()) ||
//           specialtyName.toString().toLowerCase().contains(query.toLowerCase());
//     }).toList();
//   }

//   static String generateId() {
//     return "DOC-${DateTime.now().millisecondsSinceEpoch}";
//   }

//   static bool isLicenseRegistered(String license) {
//     return _doctors.any((doctor) => doctor["medicalLicense"] == license);
//   }
// }
















// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class FakeDoctorsService {
//   static final List<Map<String, dynamic>> _doctors = [
//     {
//       "id": "DOC-1",
//       "name": "Dr. Khaled Zidan Mohamed",
//       "specialty": AppLookupTables.specialties.keys.firstWhere(
//         (k) => k.contains("Cardiology"),
//         orElse: () => "Cardiology Specialist",
//       ),
//       "medicalLicense": "12345678",
//       "email": "k",
//       "password": "k",
//       "phone": "+20 109 544 9469",
//       "hospital": "City General Hospital",
//       "area": AppLookupTables.areas.keys.firstWhere(
//         (k) => k.toLowerCase() == "sohag",
//         orElse: () => "Sohag",
//       ),
//       "about": "Experienced cardiologist with over 10 years in patient care.",
//       "image": "https://i.pravatar.cc/150?img=3",
//     },
//     {
//       "id": "DOC-2",
//       "name": "Dr. Sara Ali",
//       "specialty": AppLookupTables.specialties.keys.firstWhere(
//         (k) => k.contains("Neurology"),
//         orElse: () => "Neurology Specialist",
//       ),
//       "medicalLicense": "87654321",
//       "email": "s",
//       "password": "s",
//       "phone": "+20 101 111 2222",
//       "hospital": "Cairo Medical Center",
//       "area": AppLookupTables.areas.keys.firstWhere(
//         (k) => k.toLowerCase() == "cairo",
//         orElse: () => "Cairo",
//       ),
//       "about":
//           "Neurologist specialized in brain disorders and stroke management.",
//       "image": "https://i.pravatar.cc/150?img=5",
//     },
//     {
//       "id": "CAIRO-CARDIO-1",
//       "name": "Dr. Ahmed Cardio",
//       "specialty": AppLookupTables.specialties.keys.firstWhere(
//         (k) => k.contains("Cardiology"),
//         orElse: () => "Cardiology Specialist",
//       ),
//       "medicalLicense": "11112222",
//       "email": "ahmed.cardio",
//       "password": "123",
//       "phone": "+20 1000000001",
//       "hospital": "Cairo General Hospital",
//       "area": "Cairo",
//       "about": "Experienced cardiologist in Cairo.",
//       "image": "https://i.pravatar.cc/150?img=1",
//     },
//     {
//       "id": "CAIRO-NEURO-1",
//       "name": "Dr. Sara Neuro",
//       "specialty": AppLookupTables.specialties.keys.firstWhere(
//         (k) => k.contains("Neurology"),
//         orElse: () => "Neurology Specialist",
//       ),
//       "medicalLicense": "44445555",
//       "email": "sara.neuro",
//       "password": "123",
//       "phone": "+20 1000000101",
//       "hospital": "Cairo Neuro Center",
//       "area": "Cairo",
//       "about": "Expert in brain and nervous system disorders.",
//       "image": "https://i.pravatar.cc/150?img=4",
//     },
//     {
//       "id": "GIZA-CARDIO-1",
//       "name": "Dr. Omar Cardio",
//       "specialty": AppLookupTables.specialties.keys.firstWhere(
//         (k) => k.contains("Cardiology"),
//         orElse: () => "Cardiology Specialist",
//       ),
//       "medicalLicense": "77778888",
//       "email": "omar.cardio",
//       "password": "123",
//       "phone": "+20 2000000001",
//       "hospital": "Giza Heart Hospital",
//       "area": "Giza",
//       "about": "Experienced cardiologist in Giza.",
//       "image": "https://i.pravatar.cc/150?img=7",
//     },
//     {
//       "id": "ALEX-CARDIO-1",
//       "name": "Dr. Khaled Cardio",
//       "specialty": AppLookupTables.specialties.keys.firstWhere(
//         (k) => k.contains("Cardiology"),
//         orElse: () => "Cardiology Specialist",
//       ),
//       "medicalLicense": "10101010",
//       "email": "khaled.cardio",
//       "password": "123",
//       "phone": "+20 3000000001",
//       "hospital": "Alexandria Heart Hospital",
//       "area": "Alexandria",
//       "about": "Cardiologist with 12 years experience.",
//       "image": "https://i.pravatar.cc/150?img=10",
//     },
//   ];

//   static bool emailExists(String email) {
//     return _doctors.any((d) => d["email"] == email);
//   }

//   static Map<String, dynamic>? validateLogin(String email, String password) {
//     try {
//       return _doctors.firstWhere(
//         (d) => d["email"] == email && d["password"] == password,
//       );
//     } catch (_) {
//       return null;
//     }
//   }

//   static List<Map<String, dynamic>> getAllDoctors() {
//     return _doctors;
//   }

//   static Map<String, dynamic>? getDoctorById(String id) {
//     try {
//       return _doctors.firstWhere((d) => d["id"] == id);
//     } catch (_) {
//       return null;
//     }
//   }

//   static void addDoctor(Map<String, dynamic> doctor) {
//     _doctors.add(doctor);
//   }

//   static void updateDoctor(String id, Map<String, dynamic> newData) {
//     final index = _doctors.indexWhere((d) => d["id"] == id);
//     if (index != -1) {
//       _doctors[index] = {..._doctors[index], ...newData};
//     }
//   }

//   static void deleteDoctor(String id) {
//     _doctors.removeWhere((d) => d["id"] == id);
//   }

//   static List<Map<String, dynamic>> searchDoctors(String query) {
//     return _doctors.where((doctor) {
//       final specialtyName = AppLookupTables.specialties[doctor["specialty"]] ??
//           doctor["specialty"];
//       return doctor["name"].toString().toLowerCase().contains(query.toLowerCase()) ||
//           specialtyName.toString().toLowerCase().contains(query.toLowerCase());
//     }).toList();
//   }

//   static String generateId() {
//     return "DOC-${DateTime.now().millisecondsSinceEpoch}";
//   }

//   static bool isLicenseRegistered(String license) {
//     return _doctors.any((doctor) => doctor["medicalLicense"] == license);
//   }
// }

















// class FakeDoctorsService {
//   static final List<Map<String, dynamic>> _doctors = [
//     {
//       "id": "DOC-1",
//       "name": "Dr. Khaled Zidan Mohamed",
//       "specialty": "Cardiology",
//       "medicalLicense": "12345678",
//       "email": "k",
//       "password": "k",
//       "phone": "+20 109 544 9469",
//       "hospital": "City General Hospital",
//       "area": "sohag",
//       "about":
//           "Experienced cardiologist with over 10 years in patient care.",
//       "image": "https://i.pravatar.cc/150?img=3",
//     },
//     {
//       "id": "DOC-2",
//       "name": "Dr. Sara Ali",
//       "specialty": "Neurology",
//       "medicalLicense": "87654321",
//       "email": "s",
//       "password": "s",
//       "phone": "+20 101 111 2222",
//       "hospital": "Cairo Medical Center",
//       "area": "Cairo, Egypt",
//       "about":
//           "Neurologist specialized in brain disorders and stroke management.",
//       "image": "https://i.pravatar.cc/150?img=5",
//     },

//     {
//       "id": "CAIRO-CARDIO-1",
//       "name": "Dr. Ahmed Cardio",
//       "specialty": "Cardiology",
//       "medicalLicense": "11112222",
//       "email": "ahmed.cardio",
//       "password": "123",
//       "phone": "+20 1000000001",
//       "hospital": "Cairo General Hospital",
//       "area": "Cairo",
//       "about": "Experienced cardiologist in Cairo.",
//       "image": "https://i.pravatar.cc/150?img=1",
//     },
//     {
//       "id": "CAIRO-CARDIO-2",
//       "name": "Dr. Mona Cardio",
//       "specialty": "Cardiology",
//       "medicalLicense": "22223333",
//       "email": "mona.cardio",
//       "password": "123",
//       "phone": "+20 1000000002",
//       "hospital": "Cairo Heart Center",
//       "area": "Cairo",
//       "about": "Specialist in cardiac care.",
//       "image": "https://i.pravatar.cc/150?img=2",
//     },
//     {
//       "id": "CAIRO-CARDIO-3",
//       "name": "Dr. Tamer Cardio",
//       "specialty": "Cardiology",
//       "medicalLicense": "33334444",
//       "email": "tamer.cardio",
//       "password": "123",
//       "phone": "+20 1000000003",
//       "hospital": "Cairo Heart Institute",
//       "area": "Cairo",
//       "about": "Cardiology expert with 15 years experience.",
//       "image": "https://i.pravatar.cc/150?img=3",
//     },

//     {
//       "id": "CAIRO-NEURO-1",
//       "name": "Dr. Sara Neuro",
//       "specialty": "Neurology",
//       "medicalLicense": "44445555",
//       "email": "sara.neuro",
//       "password": "123",
//       "phone": "+20 1000000101",
//       "hospital": "Cairo Neuro Center",
//       "area": "Cairo",
//       "about": "Expert in brain and nervous system disorders.",
//       "image": "https://i.pravatar.cc/150?img=4",
//     },
//     {
//       "id": "CAIRO-NEURO-2",
//       "name": "Dr. Hany Neuro",
//       "specialty": "Neurology",
//       "medicalLicense": "55556666",
//       "email": "hany.neuro",
//       "password": "123",
//       "phone": "+20 1000000102",
//       "hospital": "Cairo Neuro Hospital",
//       "area": "Cairo",
//       "about": "Neurologist specialized in stroke management.",
//       "image": "https://i.pravatar.cc/150?img=5",
//     },
//     {
//       "id": "CAIRO-NEURO-3",
//       "name": "Dr. Laila Neuro",
//       "specialty": "Neurology",
//       "medicalLicense": "66667777",
//       "email": "laila.neuro",
//       "password": "123",
//       "phone": "+20 1000000103",
//       "hospital": "Cairo Brain Center",
//       "area": "Cairo",
//       "about": "Expert in epilepsy and migraines.",
//       "image": "https://i.pravatar.cc/150?img=6",
//     },

//     {
//       "id": "GIZA-CARDIO-1",
//       "name": "Dr. Omar Cardio",
//       "specialty": "Cardiology",
//       "medicalLicense": "77778888",
//       "email": "omar.cardio",
//       "password": "123",
//       "phone": "+20 2000000001",
//       "hospital": "Giza Heart Hospital",
//       "area": "Giza",
//       "about": "Experienced cardiologist in Giza.",
//       "image": "https://i.pravatar.cc/150?img=7",
//     },
//     {
//       "id": "GIZA-CARDIO-2",
//       "name": "Dr. Dina Cardio",
//       "specialty": "Cardiology",
//       "medicalLicense": "88889999",
//       "email": "dina.cardio",
//       "password": "123",
//       "phone": "+20 2000000002",
//       "hospital": "Giza Heart Center",
//       "area": "Giza",
//       "about": "Cardiology specialist with focus on heart failure.",
//       "image": "https://i.pravatar.cc/150?img=8",
//     },
//     {
//       "id": "GIZA-CARDIO-3",
//       "name": "Dr. Samir Cardio",
//       "specialty": "Cardiology",
//       "medicalLicense": "99990000",
//       "email": "samir.cardio",
//       "password": "123",
//       "phone": "+20 2000000003",
//       "hospital": "Giza Cardiac Institute",
//       "area": "Giza",
//       "about": "Expert in interventional cardiology.",
//       "image": "https://i.pravatar.cc/150?img=9",
//     },

//     {
//       "id": "ALEX-CARDIO-1",
//       "name": "Dr. Khaled Cardio",
//       "specialty": "Cardiology",
//       "medicalLicense": "10101010",
//       "email": "khaled.cardio",
//       "password": "123",
//       "phone": "+20 3000000001",
//       "hospital": "Alexandria Heart Hospital",
//       "area": "Alexandria",
//       "about": "Cardiologist with 12 years experience.",
//       "image": "https://i.pravatar.cc/150?img=10",
//     },
//   ];

//   static bool emailExists(String email) {
//     return _doctors.any((d) => d["email"] == email);
//   }

//   static Map<String, dynamic>? validateLogin(String email, String password) {
//     try {
//       return _doctors.firstWhere(
//         (d) => d["email"] == email && d["password"] == password,
//       );
//     } catch (_) {
//       return null;
//     }
//   }

//   static List<Map<String, dynamic>> getAllDoctors() {
//     return _doctors;
//   }

//   static Map<String, dynamic>? getDoctorById(String id) {
//     try {
//       return _doctors.firstWhere((d) => d["id"] == id);
//     } catch (_) {
//       return null;
//     }
//   }

//   static void addDoctor(Map<String, dynamic> doctor) {
//     _doctors.add(doctor);
//   }

//   static void updateDoctor(String id, Map<String, dynamic> newData) {
//     final index = _doctors.indexWhere((d) => d["id"] == id);
//     if (index != -1) {
//       _doctors[index] = {..._doctors[index], ...newData};
//     }
//   }

//   static void deleteDoctor(String id) {
//     _doctors.removeWhere((d) => d["id"] == id);
//   }

//   static List<Map<String, dynamic>> searchDoctors(String query) {
//     return _doctors.where((doctor) {
//       return doctor["name"]
//               .toString()
//               .toLowerCase()
//               .contains(query.toLowerCase()) ||
//           doctor["specialty"]
//               .toString()
//               .toLowerCase()
//               .contains(query.toLowerCase());
//     }).toList();
//   }

//   static String generateId() {
//     return "DOC-${DateTime.now().millisecondsSinceEpoch}";
//   }

//   /// 👇 دي الفنكشن الجديدة للتحقق من الرخصة
//   static bool isLicenseRegistered(String license) {
//     return _doctors.any((doctor) => doctor["medicalLicense"] == license);
//   }
// }


















// class FakeDoctorsService {
//   static final List<Map<String, dynamic>> _doctors = [
//     {
//       "id": "DOC-1",
//       "name": "Dr. Khaled Zidan Mohamed",
//       "specialty": "Cardiology",
//       "medicalLicense": "123456789",
//       "email": "k",
//       "password": "k",
//       "phone": "+20 109 544 9469",
//       "hospital": "City General Hospital",
//       "area": "sohag",
//       "about":
//           "Experienced cardiologist with over 10 years in patient care.",
//       "image": "https://i.pravatar.cc/150?img=3",
//     },
//     {
//       "id": "DOC-2",
//       "name": "Dr. Sara Ali",
//       "specialty": "Neurology",
//       "medicalLicense": "987654321",
//       "email": "s",
//       "password": "s",
//       "phone": "+20 101 111 2222",
//       "hospital": "Cairo Medical Center",
//       "area": "Cairo, Egypt",
//       "about":
//           "Neurologist specialized in brain disorders and stroke management.",
//       "image": "https://i.pravatar.cc/150?img=5",
//     },







//   {
//     "id": "CAIRO-CARDIO-1",
//     "name": "Dr. Ahmed Cardio",
//     "specialty": "Cardiology",
//     "medicalLicense": "C-1001",
//     "email": "ahmed.cardio",
//     "password": "123",
//     "phone": "+20 1000000001",
//     "hospital": "Cairo General Hospital",
//     "area": "Cairo",
//     "about": "Experienced cardiologist in Cairo.",
//     "image": "https://i.pravatar.cc/150?img=1",
//   },
//   {
//     "id": "CAIRO-CARDIO-2",
//     "name": "Dr. Mona Cardio",
//     "specialty": "Cardiology",
//     "medicalLicense": "C-1002",
//     "email": "mona.cardio",
//     "password": "123",
//     "phone": "+20 1000000002",
//     "hospital": "Cairo Heart Center",
//     "area": "Cairo",
//     "about": "Specialist in cardiac care.",
//     "image": "https://i.pravatar.cc/150?img=2",
//   },
//   {
//     "id": "CAIRO-CARDIO-3",
//     "name": "Dr. Tamer Cardio",
//     "specialty": "Cardiology",
//     "medicalLicense": "C-1003",
//     "email": "tamer.cardio",
//     "password": "123",
//     "phone": "+20 1000000003",
//     "hospital": "Cairo Heart Institute",
//     "area": "Cairo",
//     "about": "Cardiology expert with 15 years experience.",
//     "image": "https://i.pravatar.cc/150?img=3",
//   },

//   {
//     "id": "CAIRO-NEURO-1",
//     "name": "Dr. Sara Neuro",
//     "specialty": "Neurology",
//     "medicalLicense": "C-1101",
//     "email": "sara.neuro",
//     "password": "123",
//     "phone": "+20 1000000101",
//     "hospital": "Cairo Neuro Center",
//     "area": "Cairo",
//     "about": "Expert in brain and nervous system disorders.",
//     "image": "https://i.pravatar.cc/150?img=4",
//   },
//   {
//     "id": "CAIRO-NEURO-2",
//     "name": "Dr. Hany Neuro",
//     "specialty": "Neurology",
//     "medicalLicense": "C-1102",
//     "email": "hany.neuro",
//     "password": "123",
//     "phone": "+20 1000000102",
//     "hospital": "Cairo Neuro Hospital",
//     "area": "Cairo",
//     "about": "Neurologist specialized in stroke management.",
//     "image": "https://i.pravatar.cc/150?img=5",
//   },
//   {
//     "id": "CAIRO-NEURO-3",
//     "name": "Dr. Laila Neuro",
//     "specialty": "Neurology",
//     "medicalLicense": "C-1103",
//     "email": "laila.neuro",
//     "password": "123",
//     "phone": "+20 1000000103",
//     "hospital": "Cairo Brain Center",
//     "area": "Cairo",
//     "about": "Expert in epilepsy and migraines.",
//     "image": "https://i.pravatar.cc/150?img=6",
//   },

//   {
//     "id": "GIZA-CARDIO-1",
//     "name": "Dr. Omar Cardio",
//     "specialty": "Cardiology",
//     "medicalLicense": "G-1001",
//     "email": "omar.cardio",
//     "password": "123",
//     "phone": "+20 2000000001",
//     "hospital": "Giza Heart Hospital",
//     "area": "Giza",
//     "about": "Experienced cardiologist in Giza.",
//     "image": "https://i.pravatar.cc/150?img=7",
//   },
//   {
//     "id": "GIZA-CARDIO-2",
//     "name": "Dr. Dina Cardio",
//     "specialty": "Cardiology",
//     "medicalLicense": "G-1002",
//     "email": "dina.cardio",
//     "password": "123",
//     "phone": "+20 2000000002",
//     "hospital": "Giza Heart Center",
//     "area": "Giza",
//     "about": "Cardiology specialist with focus on heart failure.",
//     "image": "https://i.pravatar.cc/150?img=8",
//   },
//   {
//     "id": "GIZA-CARDIO-3",
//     "name": "Dr. Samir Cardio",
//     "specialty": "Cardiology",
//     "medicalLicense": "G-1003",
//     "email": "samir.cardio",
//     "password": "123",
//     "phone": "+20 2000000003",
//     "hospital": "Giza Cardiac Institute",
//     "area": "Giza",
//     "about": "Expert in interventional cardiology.",
//     "image": "https://i.pravatar.cc/150?img=9",
//   },

//   {
//     "id": "ALEX-CARDIO-1",
//     "name": "Dr. Khaled Cardio",
//     "specialty": "Cardiology",
//     "medicalLicense": "A-1001",
//     "email": "khaled.cardio",
//     "password": "123",
//     "phone": "+20 3000000001",
//     "hospital": "Alexandria Heart Hospital",
//     "area": "Alexandria",
//     "about": "Cardiologist with 12 years experience.",
//     "image": "https://i.pravatar.cc/150?img=10",
//   },





//   ];


//   static bool emailExists(String email) {
//     return _doctors.any((d) => d["email"] == email);
//   }

//   static Map<String, dynamic>? validateLogin(
//       String email, String password) {
//     try {
//       return _doctors.firstWhere(
//         (d) => d["email"] == email && d["password"] == password,
//       );
//     } catch (_) {
//       return null;
//     }
//   }


//   static List<Map<String, dynamic>> getAllDoctors() {
//     return _doctors;
//   }

//   static Map<String, dynamic>? getDoctorById(String id) {
//     try {
//       return _doctors.firstWhere((d) => d["id"] == id);
//     } catch (_) {
//       return null;
//     }
//   }

//   static void addDoctor(Map<String, dynamic> doctor) {
//     _doctors.add(doctor);
//   }

//   static void updateDoctor(String id, Map<String, dynamic> newData) {
//     final index = _doctors.indexWhere((d) => d["id"] == id);
//     if (index != -1) {
//       _doctors[index] = {..._doctors[index], ...newData};
//     }
//   }

//   static void deleteDoctor(String id) {
//     _doctors.removeWhere((d) => d["id"] == id);
//   }


//   static List<Map<String, dynamic>> searchDoctors(String query) {
//     return _doctors.where((doctor) {
//       return doctor["name"]
//               .toString()
//               .toLowerCase()
//               .contains(query.toLowerCase()) ||
//           doctor["specialty"]
//               .toString()
//               .toLowerCase()
//               .contains(query.toLowerCase());
//     }).toList();
//   }


//   static String generateId() {
//     return "DOC-${DateTime.now().millisecondsSinceEpoch}";
//   }
// }







