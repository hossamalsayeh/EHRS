
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'verify_code_page.dart';
import 'package:ehr_app/core/services/auth/fake_reset_password_service.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class ForgotPasswordPage extends StatefulWidget {
  final UserRole role;

  const ForgotPasswordPage({super.key, required this.role});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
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
                  LocaleHelper.tr('forgotPassword'),
                  style: TextStyle(
                      fontSize: responsive.sp(18), fontWeight: FontWeight.bold),
                ),
                SizedBox(height: responsive.h(20)),
                TextField(
                  controller: emailController,
                  textAlign: LocaleHelper.currentLanguage == 'ar'
                      ? TextAlign.right
                      : TextAlign.left,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: LocaleHelper.tr('email'),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: responsive.w(14),
                        vertical: responsive.h(18)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(responsive.w(15))),
                  ),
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
                    onPressed: () {
                      final email = emailController.text.trim();
                      if (email.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              LocaleHelper.tr('enterEmail'),
                              style: TextStyle(
                                fontSize: responsive.sp(15),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                        return;
                      }

                      final success = FakeResetPasswordService.sendCode(
                        email: email,
                        role: widget.role,
                      );

                      if (!success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                                  Text(LocaleHelper.tr('emailNotFound'))),
                        );
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => VerifyCodePage(
                            email: email,
                            role: widget.role,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      LocaleHelper.tr('send'),
                      style: TextStyle(
                          color: Colors.white, fontSize: responsive.sp(18)),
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
}














