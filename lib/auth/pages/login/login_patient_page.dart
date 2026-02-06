
import 'package:ehr_app/auth/pages/register/patient_register_page.dart';
import 'package:ehr_app/home/patient/patient_main_screen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import '../../base/login_base_page.dart';


class LoginPatientPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LoginBasePage(
      title: LocaleHelper.tr('loginPatientTitle'),      icon: Icons.person,
      correctEmail: "patient@test.com",
      correctPassword: "123456",
      nextPage:PatientMainScreen() , 
      registernextpage: PatientRegisterPage(),
    );
  }
}

