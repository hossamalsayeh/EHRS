
import 'package:flutter/cupertino.dart';

class DoctorSession {
  /// بيانات أساسية
  static String doctorId = "DOC-001";

  static ValueNotifier<String> nameNotifier = ValueNotifier("Dr. khaled zidan mohamed");
  static ValueNotifier<String> specialtyNotifier = ValueNotifier("Cardiology");
  static ValueNotifier<String> medicalLicenseNotifier = ValueNotifier("123456789");
  static ValueNotifier<String> emailNotifier = ValueNotifier("johndoe@example.com");
  static ValueNotifier<String> phoneNotifier = ValueNotifier("+20 109 544 9469");
  static ValueNotifier<String> hospitalNotifier = ValueNotifier("City General Hospital");
  static ValueNotifier<String> areaNotifier = ValueNotifier("sohage, Egypt");
  static ValueNotifier<String> aboutNotifier = ValueNotifier(
      "Experienced cardiologist with over 10 years in patient care."
  );

  /// صورة البروفايل
  static ValueNotifier<String?> profileImagePathNotifier = ValueNotifier(null);
}










// import 'package:flutter/material.dart';

// class DoctorSession {
//   static String doctorId = "DOC-001";
//   static String name = "Dr. John Doe";
//   static String specialty = "Cardiology";
//   static String medicalLicense = "123456789";
//   static String email = "johndoe@example.com";
//   static String phone = "+20 100 123 4567";
//   static String hospital = "City General Hospital";
//   static String area = "Cairo, Egypt"; // ✅ الجديد
//   static String about =
//       "Experienced cardiologist with over 10 years in patient care.";

//   static ValueNotifier<String?> profileImagePathNotifier =
//       ValueNotifier(null);

//   static String? get profileImagePath =>
//       profileImagePathNotifier.value;

//   static set profileImagePath(String? path) =>
//       profileImagePathNotifier.value = path;
// }










// import 'package:flutter/cupertino.dart';

// class DoctorSession {
//   static String doctorId = "DOC-001";
//   static String name = "Dr. John Doe";
//   static String specialty = "Cardiology";
//   static String medicalLicense = "123456789";
//   static String email = "johndoe@example.com";
//   static String phone = "01000000000";
//   static String hospital = "City General Hospital";
//   static String about =
//       "Experienced cardiologist with over 10 years in patient care.";

//   static ValueNotifier<String?> profileImagePathNotifier =
//       ValueNotifier(null);

//   static String? get profileImagePath =>
//       profileImagePathNotifier.value;

//   static set profileImagePath(String? path) =>
//       profileImagePathNotifier.value = path;
// }
