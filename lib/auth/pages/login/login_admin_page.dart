
import 'package:ehr_app/auth/pages/register/admin_register_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import '../../base/login_base_page.dart';
import '../../../home/admin/admin_home_page.dart';

class LoginAdminPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LoginBasePage(
      title: LocaleHelper.tr('loginAdminTitle'),
      icon: Icons.grid_view,
      correctEmail: "admin@test.com",
      correctPassword: "123456",
      nextPage: AdminHomePage(),
      registernextpage: AdminRegisterPage(),
    );
  }
}

