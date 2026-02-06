
class PatientDoctorsService {
  final areas = [




    "cairo",
  "giza",
  "alexandria",
  "dakahlia",
  "sharqia",
  "gharbia",
  "menoufia",
  "beheira",
  "kafr_el_sheikh",
   "damietta",
   "port_said",
   "ismailia",
   "suez",
 "fayoum",
  "beni_suef",
   "minya",
   "assiut",
  "sohag",
   "qena",
   "luxor",
   "aswan",







    // 'cairo',
    // 'giza',
    // 'alexandria',
    // 'sohag',
    // 'assiut',
    // 'minya',

  ];

  final specialties = [
    'cardiology',
    'dermatology',
    'neurology',
    'orthopedic',
    'pediatrics',
    'dentistry',
    'psychiatry',
    'ent',
  ];

  Future<List<Map<String, String>>> getDoctorsBySpecialty(
      String specialty) async {
    final all = await getDoctors();
    return all.where((d) => d['specialty'] == specialty).toList();
  }

  Future<List<Map<String, String>>> getDoctors() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      _doctor('1', 'Dr. Ahmed Hassan', 'cardiology', 10),
      _doctor('2', 'Dr. Mohamed Ali', 'dermatology', 11),
      _doctor('3', 'Dr. Youssef Adel', 'neurology', 12),
      _doctor('4', 'Dr. Omar Salah', 'orthopedic', 13),
      _doctor('1', 'Dr. Ahmed Hassan', 'cardiology', 10),
_doctor('2', 'Dr. Mohamed Ali', 'cardiology', 11),
_doctor('3', 'Dr. Karim Fathy', 'cardiology', 12),
_doctor('4', 'Dr. Sherif Kamal', 'cardiology', 13),
_doctor('5', 'Dr. Amr Saeed', 'cardiology', 14),
_doctor('6', 'Dr. Hany Nabil', 'cardiology', 15),
_doctor('7', 'Dr. Tarek Soliman', 'cardiology', 16),
_doctor('8', 'Dr. Islam Magdy', 'cardiology', 17),
_doctor('9', 'Dr. Yasser Mostafa', 'cardiology', 18),
_doctor('10', 'Dr. Wael Refaat', 'cardiology', 19),
_doctor('11', 'Dr. Sara Mahmoud', 'dermatology', 20),
_doctor('12', 'Dr. Nour Ahmed', 'dermatology', 21),
_doctor('13', 'Dr. Dina Hassan', 'dermatology', 22),
_doctor('14', 'Dr. Mai Adel', 'dermatology', 23),
_doctor('15', 'Dr. Reem Khaled', 'dermatology', 24),
_doctor('16', 'Dr. Hala Youssef', 'dermatology', 25),
_doctor('17', 'Dr. Rana Samir', 'dermatology', 26),
_doctor('18', 'Dr. Salma Fathy', 'dermatology', 27),
_doctor('19', 'Dr. Yasmin Atef', 'dermatology', 28),
_doctor('20', 'Dr. Laila Magdy', 'dermatology', 29),
_doctor('21', 'Dr. Youssef Adel', 'neurology', 30),
_doctor('22', 'Dr. Ahmed Zaki', 'neurology', 31),
_doctor('23', 'Dr. Omar Hassan', 'neurology', 32),
_doctor('24', 'Dr. Bassem Fathy', 'neurology', 33),
_doctor('25', 'Dr. Khaled Samir', 'neurology', 34),
_doctor('26', 'Dr. Amgad Lotfy', 'neurology', 35),
_doctor('27', 'Dr. Mostafa Nabil', 'neurology', 36),
_doctor('28', 'Dr. Hossam Saad', 'neurology', 37),
_doctor('29', 'Dr. Ayman Refaat', 'neurology', 38),
_doctor('30', 'Dr. Tamer Salah', 'neurology', 39),
_doctor('31', 'Dr. Omar Salah', 'orthopedic', 40),
_doctor('32', 'Dr. Mohamed Fawzy', 'orthopedic', 41),
_doctor('33', 'Dr. Ahmed Metwally', 'orthopedic', 42),
_doctor('34', 'Dr. Islam Ashraf', 'orthopedic', 43),
_doctor('35', 'Dr. Sherif Eid', 'orthopedic', 44),
_doctor('36', 'Dr. Hatem Saqr', 'orthopedic', 45),
_doctor('37', 'Dr. Wael Emad', 'orthopedic', 46),
_doctor('38', 'Dr. Karim Mostafa', 'orthopedic', 47),
_doctor('39', 'Dr. Ramy Abdelrahman', 'orthopedic', 48),
_doctor('40', 'Dr. Fady George', 'orthopedic', 49),
_doctor('41', 'Dr. Mona Hassan', 'pediatrics', 50),
_doctor('42', 'Dr. Heba Mahmoud', 'pediatrics', 51),
_doctor('43', 'Dr. Rasha Adel', 'pediatrics', 52),
_doctor('44', 'Dr. Dina Samir', 'pediatrics', 53),
_doctor('45', 'Dr. Nehal Fathy', 'pediatrics', 54),
_doctor('46', 'Dr. Aya Khaled', 'pediatrics', 55),
_doctor('47', 'Dr. Marwa Ahmed', 'pediatrics', 56),
_doctor('48', 'Dr. Nada Magdy', 'pediatrics', 57),
_doctor('49', 'Dr. Salwa Mostafa', 'pediatrics', 58),
_doctor('50', 'Dr. Iman Refaat', 'pediatrics', 59),
_doctor('51', 'Dr. Mahmoud Adel', 'dentistry', 60),
_doctor('52', 'Dr. Ahmed Dental', 'dentistry', 61),
_doctor('53', 'Dr. Karim Youssef', 'dentistry', 62),
_doctor('54', 'Dr. Hossam Ashraf', 'dentistry', 63),
_doctor('55', 'Dr. Tamer Salah', 'dentistry', 64),
_doctor('56', 'Dr. Mostafa Eid', 'dentistry', 65),
_doctor('57', 'Dr. Islam Fathy', 'dentistry', 66),
_doctor('58', 'Dr. Wael Hassan', 'dentistry', 67),
_doctor('59', 'Dr. Amr Kamal', 'dentistry', 68),
_doctor('60', 'Dr. Bassem Lotfy', 'dentistry', 69),
_doctor('61', 'Dr. Mohamed Samir', 'psychiatry', 70),
_doctor('62', 'Dr. Ahmed Refaat', 'psychiatry', 71),
_doctor('63', 'Dr. Karim Hassan', 'psychiatry', 72),
_doctor('64', 'Dr. Tarek Magdy', 'psychiatry', 73),
_doctor('65', 'Dr. Hany Mostafa', 'psychiatry', 74),
_doctor('66', 'Dr. Amr Zaki', 'psychiatry', 75),
_doctor('67', 'Dr. Sherif Ashraf', 'psychiatry', 76),
_doctor('68', 'Dr. Yasser Fathy', 'psychiatry', 77),
_doctor('69', 'Dr. Wael Saad', 'psychiatry', 78),
_doctor('70', 'Dr. Bassem Eid', 'psychiatry', 79),
_doctor('71', 'Dr. Ahmed ENT', 'ent', 80),
_doctor('72', 'Dr. Mohamed Saeed', 'ent', 81),
_doctor('73', 'Dr. Karim Adel', 'ent', 82),
_doctor('74', 'Dr. Islam Youssef', 'ent', 83),
_doctor('75', 'Dr. Hossam Kamal', 'ent', 84),
_doctor('76', 'Dr. Tamer Fathy', 'ent', 85),
_doctor('77', 'Dr. Amr Mostafa', 'ent', 86),
_doctor('78', 'Dr. Sherif Nabil', 'ent', 87),
_doctor('79', 'Dr. Wael Samir', 'ent', 88),
_doctor('80', 'Dr. Bassem Khaled', 'ent', 89),

    ];
  }

  Map<String, String> _doctor(
      String id, String name, String specialty, int img) {
    return {
      'id': id,
      'name': name,
      'specialty': specialty,
      'image': 'https://randomuser.me/api/portraits/men/$img.jpg',
    };
  }
}





















// class PatientDoctorsService{
//   final areas=['cairo','giza','alexandria','sohag','assiut','minya'];
//   final specialties=['cardiology','dermatology','neurology','orthopedic','pediatrics','dentistry','psychiatry','ent'];

//   Future<List<Map<String,String>>> getDoctorsBySpecialty(String specialty) async{
//     final all=await getDoctors();
//     return all.where((d)=>d['specialty']==specialty).toList();
//   }

//   Future<List<Map<String,String>>> getDoctors() async{
//     await Future.delayed(const Duration(milliseconds:300));
//     return [
//       _doctor('1','Dr. Ahmed Hassan','cardiology','cairo',10),
//       _doctor('2','Dr. Mohamed Ali','dermatology','giza',11),
//       _doctor('3','Dr. Youssef Adel','neurology','alexandria',12),
//       _doctor('4','Dr. Omar Salah','orthopedic','sohag',13),
//       _doctor('5','Dr. Salma Farouk','pediatrics','assiut',14),
//       _doctor('6','Dr. Dina Mostafa','dentistry','minya',15),
//       _doctor('7','Dr. Sara Mahmoud','psychiatry','cairo',16),
//       _doctor('8','Dr. Karim Fathy','ent','giza',17),
//     ];
//   }

//   Map<String,String> _doctor(String id,String name,String specialty,String area,int img){
//     return {
//       'id':id,
//       'name':name,
//       'specialty':specialty,
//       'area':area,
//       'image':'https://randomuser.me/api/portraits/men/$img.jpg',
//     };
//   }
// }





















// class PatientDoctorsService {
//   final areas = [
//     'cairo',
//     'giza',
//     'alexandria',
//     'sohag',
//     'assiut',
//     'minya',
//   ];

//   final specialties = [
//     'cardiology',
//     'dermatology',
//     'neurology',
//     'orthopedic',
//     'pediatrics',
//     'dentistry',
//     'psychiatry',
//     'ent',
//   ];

//   Future<List<Map<String, String>>> getDoctorsBySpecialty(
//       String specialty) async {
//     final all = await getDoctors();
//     return all.where((d) => d['specialty'] == specialty).toList();
//   }

//   Future<List<Map<String, String>>> getDoctors() async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return [
//       _doctor('1', 'Dr. Ahmed Hassan', 'cardiology', 10),
//       _doctor('2', 'Dr. Mohamed Ali', 'dermatology', 11),
//       _doctor('3', 'Dr. Youssef Adel', 'neurology', 12),
//       _doctor('4', 'Dr. Omar Salah', 'orthopedic', 13),
//     ];
//   }

//   Map<String, String> _doctor(
//       String id, String name, String specialty, int img) {
//     return {
//       'id': id,
//       'name': name,
//       'specialty': specialty,
//       'image': 'https://randomuser.me/api/portraits/men/$img.jpg',
//     };
//   }
// }














// class PatientDoctorsService {
//   Future<List<Map<String, String>>> getDoctors() async {
//     await Future.delayed(const Duration(milliseconds: 400));

//     /// ليست مفتوحة - تقدر تزود قد ما تحب
//     return [
//       _doctor('1', 'Dr. Ahmed Hassan', 'Cardiologist', 10),
//       _doctor('2', 'Dr. Mohamed Ali', 'Dermatologist', 11),
//       _doctor('3', 'Dr. Youssef Adel', 'Neurologist', 12),
//       _doctor('4', 'Dr. Omar Salah', 'Orthopedic', 13),
//       _doctor('5', 'Dr. Karim Nasser', 'Pediatrician', 14),
//       _doctor('6', 'Dr. Tamer Fathy', 'ENT', 15),
//       _doctor('7', 'Dr. Hany Saeed', 'Cardiologist', 16),
//       _doctor('8', 'Dr. Amr Sherif', 'Dentist', 17),
//       _doctor('9', 'Dr. Islam Magdy', 'Psychiatrist', 18),
//       _doctor('10', 'Dr. Bassem Khaled', 'Dermatologist', 19),

//       _doctor('11', 'Dr. Sameh Lotfy', 'Cardiologist', 20),
//       _doctor('12', 'Dr. Wael Tarek', 'Neurologist', 21),
//       _doctor('13', 'Dr. Khaled Mahmoud', 'ENT', 22),
//       _doctor('14', 'Dr. Mostafa Adel', 'Orthopedic', 23),
//       _doctor('15', 'Dr. Ayman Refaat', 'Dentist', 24),
//       _doctor('16', 'Dr. Sherif Fawzy', 'Pediatrician', 25),
//       _doctor('17', 'Dr. Mahmoud Eid', 'Cardiologist', 26),
//       _doctor('18', 'Dr. Ahmed Samir', 'Psychiatrist', 27),
//       _doctor('19', 'Dr. Mohamed Fathy', 'Dermatologist', 28),
//       _doctor('20', 'Dr. Islam Saad', 'ENT', 29),

//       _doctor('21', 'Dr. Yasser Kamal', 'Neurologist', 30),
//       _doctor('22', 'Dr. Adel Gomaa', 'Orthopedic', 31),
//       _doctor('23', 'Dr. Hassan Amin', 'Dentist', 32),
//       _doctor('24', 'Dr. Rami Ashraf', 'Cardiologist', 33),
//       _doctor('25', 'Dr. Fares Nabil', 'Pediatrician', 34),
//     ];
//   }

//   Map<String, String> _doctor(
//       String id, String name, String specialty, int imageIndex) {
//     return {
//       'id': id,
//       'name': name,
//       'specialty': specialty,
//       'image': 'https://randomuser.me/api/portraits/men/$imageIndex.jpg',
//     };
//   }
// }
