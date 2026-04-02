
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'reset_password_page.dart';
import 'package:ehr_app/core/services/auth/fake_reset_password_service.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class VerifyCodePage extends StatefulWidget {
  final String email;
  final UserRole role;

  const VerifyCodePage({super.key, required this.email, required this.role});

  @override
  State<VerifyCodePage> createState() => _VerifyCodePageState();
}

class _VerifyCodePageState extends State<VerifyCodePage> {
  late TextEditingController codeController;

  @override
  void initState() {
    super.initState();
    codeController = TextEditingController();
    if (widget.email.isEmpty) {
      Future.microtask(() => Navigator.pop(context));
    }
  }

  @override
  void dispose() {
    codeController.dispose();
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
                  LocaleHelper.tr('verifyCode'),
                  style: TextStyle(
                      fontSize: responsive.sp(18), fontWeight: FontWeight.bold),
                ),
                SizedBox(height: responsive.h(20)),
                TextField(
                  controller: codeController,
                  textAlign: LocaleHelper.currentLanguage == 'ar'
                      ? TextAlign.right
                      : TextAlign.left,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: LocaleHelper.tr('verifyCode'),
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
                      final code = codeController.text.trim();
                      if (code.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(LocaleHelper.tr('enterCode'))),
                        );
                        return;
                      }

                      final valid = FakeResetPasswordService.verifyCode(
                        email: widget.email,
                        code: code,
                      );

                      if (!valid) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(LocaleHelper.tr('invalidCode'))),
                        );
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ResetPasswordPage(
                            email: widget.email,
                            code: code,
                            role: widget.role,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      LocaleHelper.tr('verify'),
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




















