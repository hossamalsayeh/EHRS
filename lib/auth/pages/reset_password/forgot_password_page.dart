import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'verify_code_page.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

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
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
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
                      height: 70,
                    ),
                  ),
                ),

                // Icon(Icons.lock_reset, size: 90, color: Colors.blue),
                SizedBox(height: 50),

                Text(
                  LocaleHelper.tr('forgotPassword'),
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: emailController,
                  textAlign: LocaleHelper.currentLanguage == 'ar'
                      ? TextAlign.right
                      : TextAlign.left,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: LocaleHelper.tr('email'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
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
                    onPressed: () {
                      if (emailController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              LocaleHelper.tr('enterEmail'),
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => VerifyCodePage(
                            email: emailController.text.trim(),
                          ),
                        ),
                      );
                    },
                    child: Text(
                      LocaleHelper.tr('send'),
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
}
