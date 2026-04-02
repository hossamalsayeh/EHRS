
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
import 'package:ehr_app/core/services/auth/fake_reset_password_service.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class ResetPasswordPage extends StatefulWidget {
  final String email;
  final String code;
  final UserRole role;

  const ResetPasswordPage(
      {super.key, required this.email, required this.code, required this.role});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.email.isEmpty || widget.code.isEmpty) {
      Future.microtask(() => Navigator.pop(context));
    }

    final responsive = Responsive(context);

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      backgroundColor: Colors.grey[50],
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(responsive.w(25)),
          child: Directionality(
            textDirection: LocaleHelper.currentLanguage == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: Column(
              children: [
                SizedBox(height: responsive.h(5)),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: responsive.w(80)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(responsive.w(25)),
                      topRight: Radius.circular(responsive.w(25)),
                    ),
                    child: Image.asset(
                      'images/logo.jpeg',
                      fit: BoxFit.cover,
                      height: responsive.sp(90),
                    ),
                  ),
                ),
                SizedBox(height: responsive.sp(30)),
                Text(
                  LocaleHelper.tr('resetPassword'),
                  style: TextStyle(
                    fontSize: responsive.sp(18),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: responsive.h(20)),
                PasswordConfirmFields(
                  passwordController: passwordController,
                  confirmController: confirmController,
                  responsive: responsive,
                ),
                SizedBox(height: responsive.h(20)),
                SizedBox(
                  width: double.infinity,
                  height: responsive.sp(45),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(responsive.w(25)),
                      ),
                    ),
                    onPressed: resetPassword,
                    child: Text(
                      LocaleHelper.tr('changePassword'),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: responsive.sp(18),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void resetPassword() {
    if (passwordController.text.trim().isEmpty ||
        confirmController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocaleHelper.tr('completeFields')),
        ),
      );
      return;
    }

    if (passwordController.text.trim() != confirmController.text.trim()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocaleHelper.tr('passwordMismatch')),
        ),
      );
      return;
    }

    final success = FakeResetPasswordService.resetPassword(
      email: widget.email,
      newPassword: passwordController.text.trim(),
      role: widget.role,
    );

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocaleHelper.tr('error')),
        ),
      );
      return;
    }

    Navigator.popUntil(context, (route) => route.isFirst);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(LocaleHelper.tr('passwordChanged')),
      ),
    );
  }
}






