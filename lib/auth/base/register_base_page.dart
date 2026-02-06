import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';

class RegisterBasePage extends StatefulWidget {
  final String title;
  final String extraFieldHint;
  final TextEditingController extraController;
  final void Function({
    required String name,
    required String extra,
    required String email,
    required String password,
  }) onSubmit;

  const RegisterBasePage({
    super.key,
    required this.title,
    required this.extraFieldHint,
    required this.extraController,
    required this.onSubmit,
  });

  @override
  State<RegisterBasePage> createState() => _RegisterBasePageState();
} 

class _RegisterBasePageState extends State<RegisterBasePage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  void handleSubmit() {
    if (nameController.text.trim().isEmpty ||
        widget.extraController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty ||
        confirmController.text.trim().isEmpty) {
        showMsg(LocaleHelper.tr('completeAllFields'),); 
        return;
    }

    if (passwordController.text != confirmController.text) {
      showMsg(LocaleHelper.tr('passwordMismatch'),); 
      return;
    }

    widget.onSubmit(
      name: nameController.text.trim(),
      extra: widget.extraController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );
  }

  void showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(25),
          child: Directionality(
            textDirection: LocaleHelper.currentLanguage == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: Column(
              children: [

                // SizedBox(height: 5),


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




                // Icon(Icons.person_add, size: 90, color: Colors.blue),
                SizedBox(height: 20),

                Text(
                  widget.title,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 20),

                buildField(nameController, LocaleHelper.tr('name'),),
                SizedBox(height: 15),

                buildField(widget.extraController, widget.extraFieldHint),
                SizedBox(height: 15),

                buildField(emailController,LocaleHelper.tr('email'), ),
                SizedBox(height: 15),

                // =========================
                // ويدجت الباسورد المشتركة
                // =========================
                PasswordConfirmFields(
                  passwordController: passwordController,
                  confirmController: confirmController,
                ),

                SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: handleSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Text(
                      LocaleHelper.tr('createAccount'),                    
                      style: TextStyle(fontSize: 18, color: Colors.white),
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

  Widget buildField(TextEditingController c, String hint) {
    return TextField(
      controller: c,
      textAlign: LocaleHelper.currentLanguage == 'ar'
          ? TextAlign.right
          : TextAlign.left,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }
}

