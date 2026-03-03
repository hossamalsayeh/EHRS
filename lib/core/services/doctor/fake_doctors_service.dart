
class FakeDoctorsService {
  static final List<Map<String, dynamic>> _doctors = [
    {
      "id": "DOC-1",
      "name": "Dr. Khaled Zidan Mohamed",
      "specialty": "Cardiology",
      "medicalLicense": "123456789",
      "email": "k",
      "password": "k",
      "phone": "+20 109 544 9469",
      "hospital": "City General Hospital",
      "area": "sohag",
      "about":
          "Experienced cardiologist with over 10 years in patient care.",
      "image": "https://i.pravatar.cc/150?img=3",
    },
    {
      "id": "DOC-2",
      "name": "Dr. Sara Ali",
      "specialty": "Neurology",
      "medicalLicense": "987654321",
      "email": "s",
      "password": "s",
      "phone": "+20 101 111 2222",
      "hospital": "Cairo Medical Center",
      "area": "Cairo, Egypt",
      "about":
          "Neurologist specialized in brain disorders and stroke management.",
      "image": "https://i.pravatar.cc/150?img=5",
    },







  
  {"id":"CAIRO-CARDIO-1","name":"Dr. Ahmed Cardio","specialty":"Cardiology","medicalLicense":"C-1001","email":"ahmed","password":"123","phone":"+20 1000000001","hospital":"Cairo General Hospital","area":"Cairo","about":"Experienced cardiologist in Cairo.","image":"https://i.pravatar.cc/150?img=1"},
  {"id":"CAIRO-CARDIO-2","name":"Dr. Mona Cardio","specialty":"Cardiology","medicalLicense":"C-1002","email":"mona","password":"123","phone":"+20 1000000002","hospital":"Cairo Heart Center","area":"Cairo","about":"Specialist in cardiac care.","image":"https://i.pravatar.cc/150?img=2"},
  {"id":"CAIRO-CARDIO-3","name":"Dr. Tamer Cardio","specialty":"Cardiology","medicalLicense":"C-1003","email":"tamer","password":"123","phone":"+20 1000000003","hospital":"Cairo Heart Institute","area":"Cairo","about":"Cardiology expert with 15 years experience.","image":"https://i.pravatar.cc/150?img=3"},

  // Neurology
  {"id":"CAIRO-NEURO-1","name":"Dr. Sara Neuro","specialty":"Neurology","medicalLicense":"C-1101","email":"sara","password":"123","phone":"+20 1000000101","hospital":"Cairo Neuro Center","area":"Cairo","about":"Expert in brain and nervous system disorders.","image":"https://i.pravatar.cc/150?img=4"},
  {"id":"CAIRO-NEURO-2","name":"Dr. Hany Neuro","specialty":"Neurology","medicalLicense":"C-1102","email":"hany","password":"123","phone":"+20 1000000102","hospital":"Cairo Neuro Hospital","area":"Cairo","about":"Neurologist specialized in stroke management.","image":"https://i.pravatar.cc/150?img=5"},
  {"id":"CAIRO-NEURO-3","name":"Dr. Laila Neuro","specialty":"Neurology","medicalLicense":"C-1103","email":"laila","password":"123","phone":"+20 1000000103","hospital":"Cairo Brain Center","area":"Cairo","about":"Expert in epilepsy and migraines.","image":"https://i.pravatar.cc/150?img=6"},

  // Pediatrics
  {"id":"CAIRO-PEDIA-1","name":"Dr. Omar Pedia","specialty":"Pediatrics","medicalLicense":"C-1201","email":"omar","password":"123","phone":"+20 1000000201","hospital":"Cairo Children's Hospital","area":"Cairo","about":"Expert pediatrician with 10 years experience.","image":"https://i.pravatar.cc/150?img=7"},
  {"id":"CAIRO-PEDIA-2","name":"Dr. Dina Pedia","specialty":"Pediatrics","medicalLicense":"C-1202","email":"dina","password":"123","phone":"+20 1000000202","hospital":"Cairo Children's Hospital","area":"Cairo","about":"Specialist in child care and vaccinations.","image":"https://i.pravatar.cc/150?img=8"},
  {"id":"CAIRO-PEDIA-3","name":"Dr. Samir Pedia","specialty":"Pediatrics","medicalLicense":"C-1203","email":"samir","password":"123","phone":"+20 1000000203","hospital":"Cairo Pediatric Center","area":"Cairo","about":"Pediatrician expert in newborn care.","image":"https://i.pravatar.cc/150?img=9"},


  {"id":"CAIRO-CARDIO-1","name":"Dr. Ahmed Cardio","specialty":"Cardiology","medicalLicense":"C-1001","email":"ahmed","password":"123","phone":"+20 1000000001","hospital":"Cairo General Hospital","area":"Cairo","about":"Experienced cardiologist in Cairo.","image":"https://i.pravatar.cc/150?img=1"},
  {"id":"CAIRO-CARDIO-2","name":"Dr. Mona Cardio","specialty":"Cardiology","medicalLicense":"C-1002","email":"mona","password":"123","phone":"+20 1000000002","hospital":"Cairo Heart Center","area":"Cairo","about":"Specialist in cardiac care.","image":"https://i.pravatar.cc/150?img=2"},
  {"id":"CAIRO-CARDIO-3","name":"Dr. Tamer Cardio","specialty":"Cardiology","medicalLicense":"C-1003","email":"tamer","password":"123","phone":"+20 1000000003","hospital":"Cairo Heart Institute","area":"Cairo","about":"Cardiology expert with 15 years experience.","image":"https://i.pravatar.cc/150?img=3"},

  {"id":"CAIRO-NEURO-1","name":"Dr. Sara Neuro","specialty":"Neurology","medicalLicense":"C-1101","email":"sara","password":"123","phone":"+20 1000000101","hospital":"Cairo Neuro Center","area":"Cairo","about":"Expert in brain and nervous system disorders.","image":"https://i.pravatar.cc/150?img=4"},
  {"id":"CAIRO-NEURO-2","name":"Dr. Hany Neuro","specialty":"Neurology","medicalLicense":"C-1102","email":"hany","password":"123","phone":"+20 1000000102","hospital":"Cairo Neuro Hospital","area":"Cairo","about":"Neurologist specialized in stroke management.","image":"https://i.pravatar.cc/150?img=5"},
  {"id":"CAIRO-NEURO-3","name":"Dr. Laila Neuro","specialty":"Neurology","medicalLicense":"C-1103","email":"laila","password":"123","phone":"+20 1000000103","hospital":"Cairo Brain Center","area":"Cairo","about":"Expert in epilepsy and migraines.","image":"https://i.pravatar.cc/150?img=6"},

  {"id":"CAIRO-PEDIA-1","name":"Dr. Omar Pedia","specialty":"Pediatrics","medicalLicense":"C-1201","email":"omar","password":"123","phone":"+20 1000000201","hospital":"Cairo Children's Hospital","area":"Cairo","about":"Expert pediatrician with 10 years experience.","image":"https://i.pravatar.cc/150?img=7"},
  {"id":"CAIRO-PEDIA-2","name":"Dr. Dina Pedia","specialty":"Pediatrics","medicalLicense":"C-1202","email":"dina","password":"123","phone":"+20 1000000202","hospital":"Cairo Children's Hospital","area":"Cairo","about":"Specialist in child care and vaccinations.","image":"https://i.pravatar.cc/150?img=8"},
  {"id":"CAIRO-PEDIA-3","name":"Dr. Samir Pedia","specialty":"Pediatrics","medicalLicense":"C-1203","email":"samir","password":"123","phone":"+20 1000000203","hospital":"Cairo Pediatric Center","area":"Cairo","about":"Pediatrician expert in newborn care.","image":"https://i.pravatar.cc/150?img=9"},

  // ================= Giza =================
  {"id":"GIZA-CARDIO-1","name":"Dr. Khaled Cardio","specialty":"Cardiology","medicalLicense":"G-1001","email":"khaled","password":"123","phone":"+20 2000000001","hospital":"Giza Heart Center","area":"Giza","about":"Cardiologist in Giza.","image":"https://i.pravatar.cc/150?img=10"},
  {"id":"GIZA-CARDIO-2","name":"Dr. Salma Cardio","specialty":"Cardiology","medicalLicense":"G-1002","email":"salma","password":"123","phone":"+20 2000000002","hospital":"Giza Heart Hospital","area":"Giza","about":"Experienced cardiac specialist.","image":"https://i.pravatar.cc/150?img=11"},
  {"id":"GIZA-CARDIO-3","name":"Dr. Youssef Cardio","specialty":"Cardiology","medicalLicense":"G-1003","email":"youssef","password":"123","phone":"+20 2000000003","hospital":"Giza Cardio Institute","area":"Giza","about":"Cardiologist with 12 years experience.","image":"https://i.pravatar.cc/150?img=12"},

  {"id":"GIZA-NEURO-1","name":"Dr. Nour Neuro","specialty":"Neurology","medicalLicense":"G-1101","email":"nour","password":"123","phone":"+20 2000000101","hospital":"Giza Neuro Center","area":"Giza","about":"Neurology expert.","image":"https://i.pravatar.cc/150?img=13"},
  {"id":"GIZA-NEURO-2","name":"Dr. Hala Neuro","specialty":"Neurology","medicalLicense":"G-1102","email":"hala","password":"123","phone":"+20 2000000102","hospital":"Giza Neuro Hospital","area":"Giza","about":"Neurologist specialized in stroke management.","image":"https://i.pravatar.cc/150?img=14"},
  {"id":"GIZA-NEURO-3","name":"Dr. Ali Neuro","specialty":"Neurology","medicalLicense":"G-1103","email":"ali","password":"123","phone":"+20 2000000103","hospital":"Giza Brain Center","area":"Giza","about":"Expert in epilepsy and migraines.","image":"https://i.pravatar.cc/150?img=15"},

  // ================= Alex =================
  {"id":"ALEX-CARDIO-1","name":"Dr. Ahmed Cardio","specialty":"Cardiology","medicalLicense":"A-1001","email":"ahmeda","password":"123","phone":"+20 3000000001","hospital":"Alex Heart Center","area":"Alex","about":"Cardiologist in Alexandria.","image":"https://i.pravatar.cc/150?img=16"},
  {"id":"ALEX-CARDIO-2","name":"Dr. Sara Cardio","specialty":"Cardiology","medicalLicense":"A-1002","email":"saraa","password":"123","phone":"+20 3000000002","hospital":"Alex Heart Hospital","area":"Alex","about":"Experienced cardiac specialist.","image":"https://i.pravatar.cc/150?img=17"},
  {"id":"ALEX-CARDIO-3","name":"Dr. Omar Cardio","specialty":"Cardiology","medicalLicense":"A-1003","email":"omara","password":"123","phone":"+20 3000000003","hospital":"Alex Cardio Institute","area":"Alex","about":"Cardiologist with 12 years experience.","image":"https://i.pravatar.cc/150?img=18"},

  // Neurology
  {"id":"ALEX-NEURO-1","name":"Dr. Hany Neuro","specialty":"Neurology","medicalLicense":"A-1101","email":"hanya","password":"123","phone":"+20 3000000101","hospital":"Alex Neuro Center","area":"Alex","about":"Neurology expert.","image":"https://i.pravatar.cc/150?img=19"},
  {"id":"ALEX-NEURO-2","name":"Dr. Dina Neuro","specialty":"Neurology","medicalLicense":"A-1102","email":"dinaa","password":"123","phone":"+20 3000000102","hospital":"Alex Neuro Hospital","area":"Alex","about":"Neurologist specialized in stroke management.","image":"https://i.pravatar.cc/150?img=20"},
  {"id":"ALEX-NEURO-3","name":"Dr. Samir Neuro","specialty":"Neurology","medicalLicense":"A-1103","email":"samira","password":"123","phone":"+20 3000000103","hospital":"Alex Brain Center","area":"Alex","about":"Expert in epilepsy and migraines.","image":"https://i.pravatar.cc/150?img=21"},

  // ================= Aswan =================
  {"id":"ASWAN-CARDIO-1","name":"Dr. Hossam Cardio","specialty":"Cardiology","medicalLicense":"AS-1001","email":"hossam","password":"123","phone":"+20 4000000001","hospital":"Aswan Heart Center","area":"Aswan","about":"Cardiologist in Aswan.","image":"https://i.pravatar.cc/150?img=22"},
  {"id":"ASWAN-CARDIO-2","name":"Dr. Salma Cardio","specialty":"Cardiology","medicalLicense":"AS-1002","email":"salmaa","password":"123","phone":"+20 4000000002","hospital":"Aswan Heart Hospital","area":"Aswan","about":"Experienced cardiac specialist.","image":"https://i.pravatar.cc/150?img=23"},
  {"id":"ASWAN-CARDIO-3","name":"Dr. Omar Cardio","specialty":"Cardiology","medicalLicense":"AS-1003","email":"omara2","password":"123","phone":"+20 4000000003","hospital":"Aswan Cardio Institute","area":"Aswan","about":"Cardiologist with 12 years experience.","image":"https://i.pravatar.cc/150?img=24"},
  

  {
    "id": "CAIRO-CARDIO-1",
    "name": "Dr. Ahmed Cardio",
    "specialty": "Cardiology",
    "medicalLicense": "C-1001",
    "email": "ahmed.cardio",
    "password": "123",
    "phone": "+20 1000000001",
    "hospital": "Cairo General Hospital",
    "area": "Cairo",
    "about": "Experienced cardiologist in Cairo.",
    "image": "https://i.pravatar.cc/150?img=1",
  },
  {
    "id": "CAIRO-CARDIO-2",
    "name": "Dr. Mona Cardio",
    "specialty": "Cardiology",
    "medicalLicense": "C-1002",
    "email": "mona.cardio",
    "password": "123",
    "phone": "+20 1000000002",
    "hospital": "Cairo Heart Center",
    "area": "Cairo",
    "about": "Specialist in cardiac care.",
    "image": "https://i.pravatar.cc/150?img=2",
  },
  {
    "id": "CAIRO-CARDIO-3",
    "name": "Dr. Tamer Cardio",
    "specialty": "Cardiology",
    "medicalLicense": "C-1003",
    "email": "tamer.cardio",
    "password": "123",
    "phone": "+20 1000000003",
    "hospital": "Cairo Heart Institute",
    "area": "Cairo",
    "about": "Cardiology expert with 15 years experience.",
    "image": "https://i.pravatar.cc/150?img=3",
  },

  {
    "id": "CAIRO-NEURO-1",
    "name": "Dr. Sara Neuro",
    "specialty": "Neurology",
    "medicalLicense": "C-1101",
    "email": "sara.neuro",
    "password": "123",
    "phone": "+20 1000000101",
    "hospital": "Cairo Neuro Center",
    "area": "Cairo",
    "about": "Expert in brain and nervous system disorders.",
    "image": "https://i.pravatar.cc/150?img=4",
  },
  {
    "id": "CAIRO-NEURO-2",
    "name": "Dr. Hany Neuro",
    "specialty": "Neurology",
    "medicalLicense": "C-1102",
    "email": "hany.neuro",
    "password": "123",
    "phone": "+20 1000000102",
    "hospital": "Cairo Neuro Hospital",
    "area": "Cairo",
    "about": "Neurologist specialized in stroke management.",
    "image": "https://i.pravatar.cc/150?img=5",
  },
  {
    "id": "CAIRO-NEURO-3",
    "name": "Dr. Laila Neuro",
    "specialty": "Neurology",
    "medicalLicense": "C-1103",
    "email": "laila.neuro",
    "password": "123",
    "phone": "+20 1000000103",
    "hospital": "Cairo Brain Center",
    "area": "Cairo",
    "about": "Expert in epilepsy and migraines.",
    "image": "https://i.pravatar.cc/150?img=6",
  },

  {
    "id": "GIZA-CARDIO-1",
    "name": "Dr. Omar Cardio",
    "specialty": "Cardiology",
    "medicalLicense": "G-1001",
    "email": "omar.cardio",
    "password": "123",
    "phone": "+20 2000000001",
    "hospital": "Giza Heart Hospital",
    "area": "Giza",
    "about": "Experienced cardiologist in Giza.",
    "image": "https://i.pravatar.cc/150?img=7",
  },
  {
    "id": "GIZA-CARDIO-2",
    "name": "Dr. Dina Cardio",
    "specialty": "Cardiology",
    "medicalLicense": "G-1002",
    "email": "dina.cardio",
    "password": "123",
    "phone": "+20 2000000002",
    "hospital": "Giza Heart Center",
    "area": "Giza",
    "about": "Cardiology specialist with focus on heart failure.",
    "image": "https://i.pravatar.cc/150?img=8",
  },
  {
    "id": "GIZA-CARDIO-3",
    "name": "Dr. Samir Cardio",
    "specialty": "Cardiology",
    "medicalLicense": "G-1003",
    "email": "samir.cardio",
    "password": "123",
    "phone": "+20 2000000003",
    "hospital": "Giza Cardiac Institute",
    "area": "Giza",
    "about": "Expert in interventional cardiology.",
    "image": "https://i.pravatar.cc/150?img=9",
  },

  {
    "id": "ALEX-CARDIO-1",
    "name": "Dr. Khaled Cardio",
    "specialty": "Cardiology",
    "medicalLicense": "A-1001",
    "email": "khaled.cardio",
    "password": "123",
    "phone": "+20 3000000001",
    "hospital": "Alexandria Heart Hospital",
    "area": "Alexandria",
    "about": "Cardiologist with 12 years experience.",
    "image": "https://i.pravatar.cc/150?img=10",
  },





  ];


  static bool emailExists(String email) {
    return _doctors.any((d) => d["email"] == email);
  }

  static Map<String, dynamic>? validateLogin(
      String email, String password) {
    try {
      return _doctors.firstWhere(
        (d) => d["email"] == email && d["password"] == password,
      );
    } catch (_) {
      return null;
    }
  }


  static List<Map<String, dynamic>> getAllDoctors() {
    return _doctors;
  }

  static Map<String, dynamic>? getDoctorById(String id) {
    try {
      return _doctors.firstWhere((d) => d["id"] == id);
    } catch (_) {
      return null;
    }
  }

  static void addDoctor(Map<String, dynamic> doctor) {
    _doctors.add(doctor);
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


  static List<Map<String, dynamic>> searchDoctors(String query) {
    return _doctors.where((doctor) {
      return doctor["name"]
              .toString()
              .toLowerCase()
              .contains(query.toLowerCase()) ||
          doctor["specialty"]
              .toString()
              .toLowerCase()
              .contains(query.toLowerCase());
    }).toList();
  }


  static String generateId() {
    return "DOC-${DateTime.now().millisecondsSinceEpoch}";
  }
}







