import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/auth/widgets/password_confirm_field.dart';

class ResetPasswordPage extends StatefulWidget {
  final String email;
  final String code;

  const ResetPasswordPage({super.key, required this.email, required this.code});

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

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      backgroundColor: Colors.grey[50],
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus(); // يطلع الكيبورد بدون مسح الكتابة
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(25),
          child: Directionality(
            textDirection: LocaleHelper.currentLanguage == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: Column(
              children: [
                SizedBox(height: 5),
                Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 80),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                  child: Image.asset(
                    'images/logo.jpeg',
                    fit: BoxFit.cover,
                    height: 70, // غير الارتفاع لو حابب
                  ),
                ),
              ),


                // Icon(Icons.lock, size: 90, color: Colors.blue),
                SizedBox(height: 50),



                Text(
                 LocaleHelper.tr('resetPassword'),
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                PasswordConfirmFields(
                  passwordController: passwordController,
                  confirmController: confirmController,
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    onPressed: resetPassword,
                    child: Text(
                      LocaleHelper.tr('changePassword'),
                      style: TextStyle(color: Colors.white, fontSize: 18),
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
        SnackBar(content: Text(LocaleHelper.tr('completeFields'),)),
      );
      return;
    }

    if (passwordController.text.trim() != confirmController.text.trim()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr('passwordMismatch'),)),
      );
      return;
    }

    Navigator.popUntil(context, (route) => route.isFirst);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(LocaleHelper.tr('passwordChanged'),)),
    );
  }
}

