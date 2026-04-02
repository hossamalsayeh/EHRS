import 'package:ehr_app/auth/base/register_base_page.dart';
import 'package:ehr_app/home/first_screen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';

class AdminRegisterPage extends StatefulWidget {
  const AdminRegisterPage({super.key});

  @override
  State<AdminRegisterPage> createState() => _AdminRegisterPageState();
}

class _AdminRegisterPageState extends State<AdminRegisterPage> {
  final TextEditingController controller = TextEditingController();

  final List<String> mockCodes = ['100', '101', '102'];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterBasePage(
      title: LocaleHelper.tr('registerAdminTitle'),
      extraFieldHint: LocaleHelper.tr('adminCode'),
      extraController: controller,
      extraLength: 3, // مؤقت علشان الكود يشتغل
      extraErrorKey: 'adminCodeInvalid', // مؤقت
      onSubmit: ({
        required name,
        required extra,
        required email,
        required password,
      }) async {
        if (!mockCodes.contains(extra)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(LocaleHelper.tr('adminCodeInvalid')),
            ),
          );
          return;
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(LocaleHelper.tr('accountCreated')),
            backgroundColor: Colors.green,
          ),
        );

        await Future.delayed(const Duration(seconds: 1));

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const FirstScreen()),
          (route) => false,
        );
      },
    );
  }
}