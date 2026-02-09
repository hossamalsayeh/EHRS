import 'package:ehr_app/auth/base/register_base_page.dart';
import 'package:ehr_app/home/firstscreen.dart';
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
      onSubmit:
          ({required name, required extra, required email, required password}) {
            if (!mockCodes.contains(extra)) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(LocaleHelper.tr('adminCodeInvalid'))),
              );
              return;
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(LocaleHelper.tr('accountCreated')),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );

            Future.delayed(Duration(seconds: 2), () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => HomePage()),
                (route) => false,
              );
            });
          },
    );
  }
}
