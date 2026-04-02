
import 'package:ehr_app/auth/base/register_base_page.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/patient/patient_main_screen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';

class PatientRegisterPage extends StatefulWidget {
  const PatientRegisterPage({super.key});

  @override
  State<PatientRegisterPage> createState() => _PatientRegisterPageState();
}

class _PatientRegisterPageState extends State<PatientRegisterPage> {
  final TextEditingController nationalIdController = TextEditingController();

  String gender = "male";
  DateTime? birthDate;
  int? age;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return RegisterBasePage(
      title: LocaleHelper.tr('registerPatientTitle'),
      extraFieldHint: LocaleHelper.tr('nationalId'),
      extraController: nationalIdController,
      extraLength: 14,
      extraErrorKey: 'nationalIdMustBe14Digits',

      extraSection: Column(
        children: [
          SizedBox(height: responsive.h(12)),

          /// Gender
          DropdownButtonFormField<String>(
            value: gender,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: responsive.w(14),
                vertical: responsive.h(18),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(responsive.w(10)),
              ),
            ),
            items: [
              DropdownMenuItem(
                value: "male",
                child: Text(LocaleHelper.tr('male')),
              ),
              DropdownMenuItem(
                value: "female",
                child: Text(LocaleHelper.tr('female')),
              ),
            ],
            onChanged: (v) => setState(() => gender = v!),
          ),

          SizedBox(height: responsive.h(15)),

          /// Birth Date Picker
          GestureDetector(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime(2000),
                firstDate: DateTime(1950),
                lastDate: DateTime.now(),
                locale: Locale(LocaleHelper.currentLanguage),
              );

              if (picked != null) {
                setState(() {
                  birthDate = picked;

                  final today = DateTime.now();
                  age = today.year - picked.year;

                  if (today.month < picked.month ||
                      (today.month == picked.month &&
                          today.day < picked.day)) {
                    age = age! - 1;
                  }
                });
              }
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: responsive.w(14),
                vertical: responsive.h(18),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(responsive.w(10)),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    birthDate == null
                        ? LocaleHelper.tr('selectBirthDate')
                        : birthDate!.toString().split(" ")[0],
                  ),
                  const Icon(Icons.calendar_today),
                ],
              ),
            ),
          ),
        ],
      ),

      /// ✅ FIXED (MODEL BASED)
      onSubmit: ({
        required name,
        required extra,
        required email,
        required password,
      }) async {
        if (birthDate == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(LocaleHelper.tr('selectBirthDate'))),
          );
          return;
        }

        /// check email (MODEL)
        final emailExists = FakePatientsService.getAllPatients()
            .any((p) => p.email == email);

        if (emailExists) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(LocaleHelper.tr('emailExists'))),
          );
          return;
        }

        /// check national id (ssn)
        final nationalIdExists = FakePatientsService.getAllPatients()
            .any((p) => p.ssn == extra);

        if (nationalIdExists) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(LocaleHelper.tr('nationalIdExists'))),
          );
          return;
        }

        final newId = DateTime.now().millisecondsSinceEpoch.toString();

        final patient = PatientModel(
          id: newId,
          name: name,
          gender: gender,
          age: age?.toString() ?? "",
          birthDate: birthDate!.toIso8601String().split("T")[0],
          bloodType: "",
          email: email,
          password: password,
          phone: "",
          address: "",
          height: "",
          weight: "",
          ssn: extra,
          image: null,
        );

        FakePatientsService.addPatient(patient);

        await AuthSession.login(
          userId: newId,
          role: UserRole.patient,
          rememberMe: true,
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => PatientMainScreen(patientId: newId),
          ),
          (route) => false,
        );
      },
    );
  }
}





















// import 'package:ehr_app/auth/base/register_base_page.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/patient/patient_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class PatientRegisterPage extends StatefulWidget {
//   const PatientRegisterPage({super.key});

//   @override
//   State<PatientRegisterPage> createState() => _PatientRegisterPageState();
// }

// class _PatientRegisterPageState extends State<PatientRegisterPage> {
//   final TextEditingController nationalIdController = TextEditingController();

//   String gender = "male";
//   DateTime? birthDate;
//   int? age;

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return RegisterBasePage(
//       title: LocaleHelper.tr('registerPatientTitle'),
//       extraFieldHint: LocaleHelper.tr('nationalId'),
//       extraController: nationalIdController,
//       extraLength: 14,
//       extraErrorKey: 'nationalIdMustBe14Digits',

//       extraSection: Column(
//         children: [
//           SizedBox(height: responsive.h(12)),
//           DropdownButtonFormField<String>(
//             value: gender,
//             decoration: InputDecoration(
//               isDense: true,
//               contentPadding: EdgeInsets.symmetric(
//                   horizontal: responsive.w(14), vertical: responsive.h(18)),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(responsive.w(10)),
//               ),
//             ),
//             items: [
//               DropdownMenuItem(
//                 value: "male",
//                 child: Text(
//                   LocaleHelper.tr('male'),
//                   style: TextStyle(fontSize: responsive.sp(14)),
//                 ),
//               ),
//               DropdownMenuItem(
//                 value: "female",
//                 child: Text(
//                   LocaleHelper.tr('female'),
//                   style: TextStyle(fontSize: responsive.sp(14)),
//                 ),
//               ),
//             ],
//             onChanged: (v) => setState(() => gender = v!),
//           ),
//           SizedBox(height: responsive.h(15)),

//           /// Birth Date Picker
//           GestureDetector(
//             onTap: () async {
//               final picked = await showDatePicker(
//                 context: context,
//                 initialDate: DateTime(2000),
//                 firstDate: DateTime(1950),
//                 lastDate: DateTime.now(),
//                 locale: Locale(LocaleHelper.currentLanguage),
//               );

//               if (picked != null) {
//                 setState(() {
//                   birthDate = picked;
//                   final today = DateTime.now();
//                   age = today.year - picked.year;
//                   if (today.month < picked.month ||
//                       (today.month == picked.month &&
//                           today.day < picked.day)) {
//                     age = age! - 1;
//                   }
//                 });
//               }
//             },
//             child: Container(
//               width: double.infinity,
//               padding: EdgeInsets.symmetric(
//                   horizontal: responsive.w(14), vertical: responsive.h(18)),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(responsive.w(10)),
//                 border: Border.all(color: Colors.grey.shade400),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     birthDate == null
//                         ? LocaleHelper.tr('selectBirthDate')
//                         : birthDate!.toString().split(" ")[0],
//                     style: TextStyle(fontSize: responsive.sp(14)),
//                   ),
//                   Icon(Icons.calendar_today, size: responsive.sp(18)),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),





//       onSubmit: ({
//   required name,
//   required extra,
//   required email,
//   required password,
// }) async {

//   if (birthDate == null) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(LocaleHelper.tr('selectBirthDate'))),
//     );
//     return;
//   }

//   /// check email
//   final emailExists =
//       FakePatientsService.getAllPatients().any((p) => p['email'] == email);

//   if (emailExists) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(LocaleHelper.tr('emailExists'))),
//     );
//     return;
//   }

//   /// check national id
//   final nationalIdExists =
//       FakePatientsService.getAllPatients().any((p) => p['ssn'] == extra);

//   if (nationalIdExists) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(LocaleHelper.tr('nationalIdExists'))),
//     );
//     return;
//   }

//   final newId = DateTime.now().millisecondsSinceEpoch.toString();

//   FakePatientsService.addPatient({
//     "id": newId,
//     "name": name,
//     "gender": gender,
//     "birth_date": birthDate!.toIso8601String().split("T")[0],
//     "age": age.toString(),
//     "email": email,
//     "password": password,
//     "ssn": extra,
//     "image": null,
//   });

//   await AuthSession.login(
//     userId: newId,
//     role: UserRole.patient,
//     rememberMe: true,
//   );

//   Navigator.pushAndRemoveUntil(
//     context,
//     MaterialPageRoute(builder: (_) => PatientMainScreen(patientId: newId)),
//     (route) => false,
//   );
// }












      // onSubmit: ({
      //   required name,
      //   required extra,
      //   required email,
      //   required password,
      // }) async {
      //   if (birthDate == null) {
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(content: Text(LocaleHelper.tr('selectBirthDate'))),
      //     );
      //     return;
      //   }

      //   final exists =
      //       FakePatientsService.getAllPatients().any((p) => p['email'] == email);

      //   if (exists) {
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(content: Text(LocaleHelper.tr('emailExists'))),
      //     );
      //     return;
      //   }

      //   final newId = DateTime.now().millisecondsSinceEpoch.toString();

      //   FakePatientsService.addPatient({
      //     "id": newId,
      //     "name": name,
      //     "gender": gender,
      //     "birth_date": birthDate!.toIso8601String().split("T")[0],
      //     "age": age.toString(),
      //     "email": email,
      //     "password": password,
      //     "ssn": extra,
      //     "image": null,
      //   });

      //   await AuthSession.login(
      //     userId: newId,
      //     role: UserRole.patient,
      //     rememberMe: true,
      //   );

      //   Navigator.pushAndRemoveUntil(
      //     context,
      //     MaterialPageRoute(builder: (_) => PatientMainScreen(patientId: newId)),
      //     (route) => false,
      //   );
      // },
//     );
//   }
// }


















// import 'package:ehr_app/auth/base/register_base_page.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/patient/patient_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class PatientRegisterPage extends StatefulWidget {
//   const PatientRegisterPage({super.key});

//   @override
//   State<PatientRegisterPage> createState() => _PatientRegisterPageState();
// }

// class _PatientRegisterPageState extends State<PatientRegisterPage> {
//   final TextEditingController nationalIdController = TextEditingController();

//   String gender = "male";
//   DateTime? birthDate;
//   int? age; 

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return RegisterBasePage(
//       title: LocaleHelper.tr('registerPatientTitle'),
//       extraFieldHint: LocaleHelper.tr('nationalId'),
//       extraController: nationalIdController,
//       extraSection: Column(
//         children: [
//           SizedBox(height: responsive.h(12)),

//           DropdownButtonFormField<String>(
//             value: gender,
//             decoration: InputDecoration(
//               isDense: true,
//               contentPadding: EdgeInsets.symmetric(
//                   horizontal: responsive.w(14), vertical: responsive.h(18)),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(responsive.w(10)),
//               ),
//             ),
//             items: [
//               DropdownMenuItem(
//                 value: "male",
//                 child: Text(
//                   LocaleHelper.tr('male'),
//                   style: TextStyle(fontSize: responsive.sp(14)),
//                 ),
//               ),
//               DropdownMenuItem(
//                 value: "female",
//                 child: Text(
//                   LocaleHelper.tr('female'),
//                   style: TextStyle(fontSize: responsive.sp(14)),
//                 ),
//               ),
//             ],
//             onChanged: (v) => setState(() => gender = v!),
//           ),

//           SizedBox(height: responsive.h(15)),

//           /// Birth Date
//           GestureDetector(
//             onTap: () async {
//               final picked = await showDatePicker(
//                 context: context,
//                 initialDate: DateTime(2000),
//                 firstDate: DateTime(1950),
//                 lastDate: DateTime.now(),
//                 locale: Locale(LocaleHelper.currentLanguage),
//               );

//               if (picked != null) {
//                 setState(() {
//                   birthDate = picked;

//                   final today = DateTime.now();
//                   age = today.year - picked.year;
//                   if (today.month < picked.month ||
//                       (today.month == picked.month && today.day < picked.day)) {
//                     age = age! - 1;
//                   }
//                 });
//               }
//             },
//             child: Container(
//               width: double.infinity,
//               padding: EdgeInsets.symmetric(
//                   horizontal: responsive.w(14), vertical: responsive.h(18)),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(responsive.w(10)),
//                 border: Border.all(color: Colors.grey.shade400),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     birthDate == null
//                         ? LocaleHelper.tr('selectBirthDate')
//                         : birthDate!.toString().split(" ")[0],
//                     style: TextStyle(fontSize: responsive.sp(14)),
//                   ),
//                   Icon(Icons.calendar_today, size: responsive.sp(18)),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       onSubmit: ({
//         required name,
//         required extra,
//         required email,
//         required password,
//       }) async {
//         if (birthDate == null) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(LocaleHelper.tr('selectBirthDate'))),
//           );
//           return;
//         }

//         final exists =
//             FakePatientsService.getAllPatients().any((p) => p['email'] == email);

//         if (exists) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(LocaleHelper.tr('emailExists'))),
//           );
//           return;
//         }

//         final newId = DateTime.now().millisecondsSinceEpoch.toString();

//         FakePatientsService.addPatient({
//           "id": newId,
//           "name": name,
//           "gender": gender,
//           "birth_date": birthDate!.toIso8601String().split("T")[0],
//           "age": age.toString(), 
//           "email": email,
//           "password": password,
//           "ssn": extra,
//           "image": null,
//         });

//         await AuthSession.login(
//           userId: newId,
//           role: UserRole.patient,
//           rememberMe: true,
//         );

//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (_) => PatientMainScreen(patientId: newId)),
//           (route) => false,
//         );
//       },
//     );
//   }
// }



























