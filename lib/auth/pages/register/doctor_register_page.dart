import 'package:ehr_app/auth/base/register_base_page.dart';
import 'package:ehr_app/home/firstscreen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';

class DoctorRegisterPage extends StatefulWidget {
  const DoctorRegisterPage({super.key});

  @override
  State<DoctorRegisterPage> createState() => _DoctorRegisterPageState();
}

class _DoctorRegisterPageState extends State<DoctorRegisterPage> {
  final TextEditingController controller = TextEditingController();
  final List<String> mockDoctorIds = ['200', '201', '202'];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterBasePage(
      title: LocaleHelper.tr('registerDoctorTitle'),
      extraFieldHint: LocaleHelper.tr('doctorId'),
      extraController: controller,
      onSubmit:
          ({required name, required extra, required email, required password}) {
            if (!mockDoctorIds.contains(extra)) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(LocaleHelper.tr('doctorIdInvalid'))),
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
