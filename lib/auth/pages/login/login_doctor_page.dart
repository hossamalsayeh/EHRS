
import 'package:ehr_app/auth/pages/register/doctor_register_page.dart';
import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import '../../base/login_base_page.dart';

class LoginDoctorPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LoginBasePage(
      title: LocaleHelper.tr('loginDoctorTitle'),      icon: Icons.medical_services_outlined,
      correctEmail: "doctor@test.com",
      correctPassword: "123456",
      nextPage: const DoctorMainScreen(),
      registernextpage: DoctorRegisterPage(),
    );
  }
}

