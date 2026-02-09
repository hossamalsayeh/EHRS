import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'reset_password_page.dart';

class VerifyCodePage extends StatefulWidget {
  final String email;
  const VerifyCodePage({super.key, required this.email});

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
      // لو البريد مش موجود، نرجع الصفحة للصفحة السابقة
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
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(
            context,
          ).unfocus(); // يطلع الكيبورد من غير ما يمسح الكتابة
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

                // Icon(Icons.verified, size: 90, color: Colors.blue),
                SizedBox(height: 50),

                Text(
                  LocaleHelper.tr('verifyCode'),
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: codeController,
                  textAlign: LocaleHelper.currentLanguage == 'ar'
                      ? TextAlign.right
                      : TextAlign.left,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: LocaleHelper.tr('verifyCode'),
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
                      if (codeController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(LocaleHelper.tr('enterCode'))),
                        );
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ResetPasswordPage(
                            email: widget.email,
                            code: codeController.text.trim(),
                          ),
                        ),
                      );
                    },
                    child: Text(
                      LocaleHelper.tr('verify'),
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
