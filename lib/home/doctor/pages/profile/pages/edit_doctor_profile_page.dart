import 'package:ehr_app/core/services/doctor/doctor_session.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class EditDoctorProfilePage extends StatefulWidget {
  const EditDoctorProfilePage({super.key});

  @override
  State<EditDoctorProfilePage> createState() => _EditDoctorProfilePageState();
}

class _EditDoctorProfilePageState extends State<EditDoctorProfilePage> {
  late TextEditingController nameCtrl;
  late TextEditingController specialtyCtrl;
  late TextEditingController licenseCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController phoneCtrl;
  late TextEditingController hospitalCtrl;
  late TextEditingController areaCtrl;
  late TextEditingController aboutCtrl;

  @override
  void initState() {
    super.initState();
    licenseCtrl = TextEditingController(
      text: DoctorSession.medicalLicenseNotifier.value,
    );
    nameCtrl = TextEditingController(text: DoctorSession.nameNotifier.value);
    specialtyCtrl = TextEditingController(
      text: DoctorSession.specialtyNotifier.value,
    );
    emailCtrl = TextEditingController(text: DoctorSession.emailNotifier.value);
    phoneCtrl = TextEditingController(text: DoctorSession.phoneNotifier.value);
    hospitalCtrl = TextEditingController(
      text: DoctorSession.hospitalNotifier.value,
    );
    areaCtrl = TextEditingController(text: DoctorSession.areaNotifier.value);
    aboutCtrl = TextEditingController(text: DoctorSession.aboutNotifier.value);
  }

  void _save() {
    DoctorSession.nameNotifier.value = nameCtrl.text;
    DoctorSession.specialtyNotifier.value = specialtyCtrl.text;
    DoctorSession.emailNotifier.value = emailCtrl.text;
    DoctorSession.phoneNotifier.value = phoneCtrl.text;
    DoctorSession.hospitalNotifier.value = hospitalCtrl.text;
    DoctorSession.areaNotifier.value = areaCtrl.text;
    DoctorSession.aboutNotifier.value = aboutCtrl.text;

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// ===== APP BAR =====
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          LocaleHelper.tr('edit_profile'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        // centerTitle: true,
      ),

      /// ===== BODY =====
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ===== LICENSE FIRST =====
            _field(
              LocaleHelper.tr('medical_license'),
              licenseCtrl,
              readOnly: true,
              filledColor: Colors.grey.shade200,
            ),

            const SizedBox(height: 12),

            _field(LocaleHelper.tr('name'), nameCtrl),
            _field(LocaleHelper.tr('specialty'), specialtyCtrl),
            _field(LocaleHelper.tr('email'), emailCtrl),
            _field(LocaleHelper.tr('phone'), phoneCtrl),
            _field(LocaleHelper.tr('affiliatedhospital'), hospitalCtrl),
            _field(LocaleHelper.tr('area'), areaCtrl),
            _field(LocaleHelper.tr('about'), aboutCtrl, maxLines: 4),

            const SizedBox(height: 20),

            /// ===== SAVE BUTTON =====
            GestureDetector(
              onTap: _save,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    LocaleHelper.tr('save'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController ctrl, {
    int maxLines = 1,
    bool readOnly = false,
    Color? filledColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: ctrl,
        maxLines: maxLines,
        readOnly: readOnly,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: filledColor ?? Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}





















// import 'package:ehr_app/core/services/doctor/doctor_profile_service.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class EditDoctorProfilePage extends StatefulWidget {
//   const EditDoctorProfilePage({super.key});

//   @override
//   State<EditDoctorProfilePage> createState() =>
//       _EditDoctorProfilePageState();
// }

// class _EditDoctorProfilePageState extends State<EditDoctorProfilePage> {
//   late TextEditingController nameCtrl;
//   late TextEditingController specialtyCtrl;
//   late TextEditingController licenseCtrl;
//   late TextEditingController emailCtrl;
//   late TextEditingController phoneCtrl;
//   late TextEditingController hospitalCtrl;
//   late TextEditingController aboutCtrl;

//   @override
//   void initState() {
//     super.initState();
//     nameCtrl = TextEditingController(text: DoctorSession.name);
//     specialtyCtrl =
//         TextEditingController(text: DoctorSession.specialty);
//     licenseCtrl =
//         TextEditingController(text: DoctorSession.medicalLicense);
//     emailCtrl = TextEditingController(text: DoctorSession.email);
//     phoneCtrl = TextEditingController(text: DoctorSession.phone);
//     hospitalCtrl =
//         TextEditingController(text: DoctorSession.hospital);
//     aboutCtrl = TextEditingController(text: DoctorSession.about);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection:
//           LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xffF7F8FA),
//         appBar: AppBar(
//           elevation: 0,
//           title: Text(LocaleHelper.tr('editProfile'),
//               style: const TextStyle(color: Colors.black)),
//           backgroundColor: Colors.white,
//         ),
//         body: ListView(
//           padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
//           children: [
//             _field("full_name", nameCtrl),
//             _field("specialty", specialtyCtrl),
//             _field("medical_license", licenseCtrl),
//             _field("email", emailCtrl),
//             _field("phone", phoneCtrl),
//             _field("hospital", hospitalCtrl),
//             _field("about", aboutCtrl, maxLines: 3),
//             const SizedBox(height: 24),
//             _PressableCard(
//               onTap: _save,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 decoration: BoxDecoration(
//                   color: Colors.lightBlue,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Center(
//                   child: Text(
//                     LocaleHelper.tr('save'),
//                     style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _field(String key, TextEditingController ctrl,
//       {int maxLines = 1}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: TextField(
//         controller: ctrl,
//         maxLines: maxLines,
//         decoration: InputDecoration(
//           labelText: LocaleHelper.tr(key),
//           filled: true,
//           fillColor: Colors.white,
//           border:
//               OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       ),
//     );
//   }

//   void _save() {
//     DoctorSession.name = nameCtrl.text;
//     DoctorSession.specialty = specialtyCtrl.text;
//     DoctorSession.medicalLicense = licenseCtrl.text;
//     DoctorSession.email = emailCtrl.text;
//     DoctorSession.phone = phoneCtrl.text;
//     DoctorSession.hospital = hospitalCtrl.text;
//     DoctorSession.about = aboutCtrl.text;
//     Navigator.pop(context);
//   }
// }
