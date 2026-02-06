import 'package:ehr_app/auth/pages/reset_password/forgot_password_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginBasePage extends StatefulWidget {
  final String title;
  final IconData icon;
  final String correctEmail;
  final String correctPassword;
  final Widget nextPage;
  final Widget registernextpage;

  const LoginBasePage({
    super.key,
    required this.title,
    required this.icon,
    required this.correctEmail,
    required this.correctPassword,
    required this.nextPage,
    required this.registernextpage,
  });

  @override
  State<LoginBasePage> createState() => _LoginBasePageState();
}

class _LoginBasePageState extends State<LoginBasePage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool rememberMe = false;
  bool isPasswordVisible = false;

  void login() {
    String email = emailController.text.trim();
    String pass = passwordController.text.trim();

    if (email.isEmpty || pass.isEmpty) {
      showMessage(LocaleHelper.tr('completeFields'));
      return;
    }

    if (email == widget.correctEmail && pass == widget.correctPassword) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => widget.nextPage),
        (route) => false,
      );
    } else {
      showMessage(LocaleHelper.tr('loginError'));
    }
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isArabic = LocaleHelper.currentLanguage == 'ar';

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(backgroundColor: Colors.grey[50], elevation: 0),
      body: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              children: [


                Container(
                width: double.infinity,
                margin: const EdgeInsets.only(right: 20 , left: 20,top: 20,bottom: 10 ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                  child: Image.asset(
                    'images/logo.jpeg',
                    fit: BoxFit.cover,
                    height: 140,// غير الارتفاع لو حابب
                  ),
                ),
              ),



                // Icon(widget.icon, size: 90, color: Colors.blue),
                // SizedBox(height: 15),
                // Text(
                //   widget.title,
                //   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                // ),
                // SizedBox(height: 20),



                buildField(
                  controller: emailController,
                  hint: LocaleHelper.tr('email'),
                ),
                SizedBox(height: 20),
                buildField(
                  controller: passwordController,
                  hint: LocaleHelper.tr('password'),
                  isPassword: true,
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
                    onPressed: login,
                    child: Text(
                      LocaleHelper.tr('login'),
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ForgotPasswordPage()),
                    );
                  },
                  child: Text(
                    LocaleHelper.tr('forgotPassword'),
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),
                ),
                SizedBox(height: 160),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  child: SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.blue),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        backgroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => widget.registernextpage,
                          ),
                        );
                      },
                      child: Text(
                        LocaleHelper.tr('createNewAccount'),
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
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

  Widget buildField({
    required TextEditingController controller,
    required String hint,
    bool isPassword = false,
  }) {
    bool isArabic = LocaleHelper.currentLanguage == 'ar';

    return TextField(
      controller: controller,
      cursorColor: Colors.black,
      cursorHeight: 20,
      textAlign: isArabic ? TextAlign.right : TextAlign.left,
      obscureText: isPassword ? !isPasswordVisible : false,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        prefixIcon: isPassword && isArabic
            ? null
            : null, // لا حاجة prefixIcon عشان العين تبقى عكس الكلام
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  isPasswordVisible
                      ? CupertinoIcons.eye
                      : CupertinoIcons.eye_slash,
                ),
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
              )
            : null,
      ),
    );
  }
}


