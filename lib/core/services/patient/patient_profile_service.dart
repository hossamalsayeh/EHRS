import 'package:flutter/cupertino.dart';

class PatientSession {
  /// بيانات بتيجي من التسجيل
  static String patientId = "123456";
  static String nationalId = "30303062602055"; // SSN

  static String name = "Hossam Alsayeh";
  static String genderKey = "male"; // male / female
  static String birthDate = "6 / 3 / 2003";
  static String age = "22";
  static String email = "patient@test.com";
  static String phone = "01095449469";
  static String address = "سوهاج - مصر";

  /// بيانات بتتضاف من Edit Profile
  static String bloodType = "O+";
  static String height = "175"; // cm
  static String weight = "80"; // kg

  /// صورة البروفايل
  static ValueNotifier<String?> profileImagePathNotifier =
      ValueNotifier(null);

  static String? get profileImagePath => profileImagePathNotifier.value;
  static set profileImagePath(String? path) =>
      profileImagePathNotifier.value = path;
}







// import 'package:flutter/cupertino.dart';

// class PatientSession {
//   static String name = "Hossam Alsayeh";
//   static String nationalId = "30303062602055";

//   /// نخزن مفتاح الجنس بدل النص
//   /// male = ذكر, female = أنثى
//   static String genderKey = "male";

//   static String birthDate = "6 / 3 / 2003";
//   static String age = "22";
//   static String address = "سوهاج - مصر";
//   static String phone = "01095449469";
//   static String email = "patient@test.com";

//   /// مسار صورة البروفايل
//   static ValueNotifier<String?> profileImagePathNotifier = ValueNotifier(null);

//   /// Getter / Setter علشان نستخدم نفس الاسم القديم
//   static String? get profileImagePath => profileImagePathNotifier.value;
//   static set profileImagePath(String? path) =>
//       profileImagePathNotifier.value = path;
// }
