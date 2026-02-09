import 'package:flutter/cupertino.dart';

class DoctorSession {
  /// بيانات أساسية
  static String doctorId = "DOC-001";
  static String name = "Dr.  khaled zidan mohamed";
  static String specialty = "Cardiology";
  static String medicalLicense = "123456789";
  static String email = "johndoe@example.com";
  static String phone = "+20 10 9544 9469";
  static String hospital = "City General Hospital";
  static String area = "sohag, Egypt"; 
  static String about =
      "Experienced cardiologist with over 10 years in patient care.";

  /// صورة البروفايل
  static ValueNotifier<String?> profileImagePathNotifier =
      ValueNotifier(null);

  static String? get profileImagePath => profileImagePathNotifier.value;
  static set profileImagePath(String? path) =>
      profileImagePathNotifier.value = path;
}
