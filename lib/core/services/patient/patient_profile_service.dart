import 'package:flutter/cupertino.dart';

class PatientSession {
  static ValueNotifier<String> patientIdNotifier = ValueNotifier("123456");
  static ValueNotifier<String> nationalIdNotifier = ValueNotifier(
    "30303062602055",
  );

  static ValueNotifier<String> nameNotifier = ValueNotifier("Hossam Alsayeh");
  static ValueNotifier<String> genderNotifier = ValueNotifier("male");
  static ValueNotifier<String> birthDateNotifier = ValueNotifier(
    "6 / 3 / 2003",
  );
  static ValueNotifier<String> ageNotifier = ValueNotifier("22");
  static ValueNotifier<String> emailNotifier = ValueNotifier(
    "patient@test.com",
  );
  static ValueNotifier<String> phoneNotifier = ValueNotifier("01095449469");
  static ValueNotifier<String> addressNotifier = ValueNotifier("سوهاج - مصر");

  static ValueNotifier<String> bloodTypeNotifier = ValueNotifier("O+");
  static ValueNotifier<String> heightNotifier = ValueNotifier("175");
  static ValueNotifier<String> weightNotifier = ValueNotifier("80");

  static ValueNotifier<String?> profileImagePathNotifier = ValueNotifier(null);
}
