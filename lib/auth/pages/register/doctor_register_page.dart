
import 'package:ehr_app/auth/base/register_base_page.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DoctorRegisterPage extends StatefulWidget {
  const DoctorRegisterPage({super.key});

  @override
  State<DoctorRegisterPage> createState() => _DoctorRegisterPageState();
}

class _DoctorRegisterPageState extends State<DoctorRegisterPage> {
  final TextEditingController licenseController = TextEditingController();
  final TextEditingController specialtyController = TextEditingController();

  Widget buildField(TextEditingController controller, String hint, Responsive responsive) {
    return TextField(
      controller: controller,
      textAlign: LocaleHelper.getTextAlign(),
      style: TextStyle(fontSize: responsive.sp(14)),
      decoration: InputDecoration(
        hintText: hint,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(
            horizontal: responsive.w(14), vertical: responsive.h(18)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(responsive.w(10)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return RegisterBasePage(
      title: LocaleHelper.tr('registerDoctorTitle'),
      extraFieldHint: LocaleHelper.tr('medicalLicense'),
      extraController: licenseController,
      extraSection: Column(
        children: [
          SizedBox(height: responsive.h(12)),
          buildField(specialtyController, LocaleHelper.tr('specialty'), responsive),
        ],
      ),
      onSubmit: ({
        required name,
        required extra,
        required email,
        required password,
      }) async {
        final exists =
            FakeDoctorsService.getAllDoctors().any((d) => d['email'] == email);

        if (exists) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(LocaleHelper.tr('emailExists'))),
          );
          return;
        }

        final newId = DateTime.now().millisecondsSinceEpoch.toString();

        FakeDoctorsService.addDoctor({
          "id": newId,
          "name": name,
          "medicalLicense": extra,
          "specialty": specialtyController.text.trim(),
          "email": email,
          "password": password,
          "image": null,
        });

        await AuthSession.login(
          userId: newId,
          role: UserRole.doctor,
          rememberMe: true,
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => DoctorMainScreen(doctorId: newId)),
          (route) => false,
        );
      },
    );
  }
}







