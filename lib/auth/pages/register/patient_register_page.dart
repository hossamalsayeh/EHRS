import 'package:ehr_app/auth/base/register_base_page.dart';
import 'package:ehr_app/home/firstscreen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';

class PatientRegisterPage extends StatefulWidget {
  const PatientRegisterPage({super.key});

  @override
  State<PatientRegisterPage> createState() => _PatientRegisterPageState();
}

class _PatientRegisterPageState extends State<PatientRegisterPage> {
  final TextEditingController controller = TextEditingController();
  final List<String> mockNationalIds = ['300', '301', '302'];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterBasePage(
      title: LocaleHelper.tr('registerPatientTitle'),
      extraFieldHint: LocaleHelper.tr('nationalId'),
      extraController: controller,
      onSubmit:
          ({required name, required extra, required email, required password}) {
            if (!mockNationalIds.contains(extra)) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(LocaleHelper.tr('nationalIdInvalid'))),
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
