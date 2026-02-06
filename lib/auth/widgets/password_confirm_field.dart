import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PasswordConfirmFields extends StatefulWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmController;

  const PasswordConfirmFields({
    super.key,
    required this.passwordController,
    required this.confirmController,
  });

  @override
  State<PasswordConfirmFields> createState() => _PasswordConfirmFieldsState();
}

class _PasswordConfirmFieldsState extends State<PasswordConfirmFields> {
  bool hidePassword = true;
  bool hideConfirm = true;

  @override
  Widget build(BuildContext context) {
    bool isArabic = LocaleHelper.currentLanguage == 'ar';

    return Column(
      children: [
        // =========================
        // كلمة السر
        // =========================
        TextField(
          controller: widget.passwordController,
          obscureText: hidePassword,
          textAlign: isArabic ? TextAlign.right : TextAlign.left,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: LocaleHelper.tr('password'),
            suffixIcon: IconButton(
              icon: Icon(
                hidePassword ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
              ),
              onPressed: () {
                setState(() {
                  hidePassword = !hidePassword;
                });
              },
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),

        SizedBox(height: 15),

        // =========================
        // تأكيد كلمة السر
        // =========================
        TextField(
          controller: widget.confirmController,
          obscureText: hideConfirm,
          textAlign: isArabic ? TextAlign.right : TextAlign.left,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: LocaleHelper.tr('confirmPassword'),
            suffixIcon: IconButton(
              icon: Icon(
                hideConfirm ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
              ),
              onPressed: () {
                setState(() {
                  hideConfirm = !hideConfirm;
                });
              },
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
      ],
    );
  }
}

