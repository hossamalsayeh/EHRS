
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  String? _userId;
  UserRole? _role;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final memoryUserId = AuthSession.memoryUserId;
    final memoryUserRole = AuthSession.memoryUserRole;

    if (memoryUserId != null && memoryUserRole != null) {
      setState(() {
        _userId = memoryUserId;
        _role = memoryUserRole;
      });
      return;
    }

    final savedUser = await AuthSession.getSavedUser();
    if (savedUser != null) {
      setState(() {
        _userId = savedUser['id'];
        _role = UserRole.values.firstWhere((r) => r.name == savedUser['role']);
      });
    }
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      backgroundColor: Colors.grey[50],
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(responsive.w(25)),
          child: Directionality(
            textDirection: LocaleHelper.currentLanguage == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: Column(
              children: [
                SizedBox(height: responsive.h(5)),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: responsive.w(80)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(responsive.w(25)),
                      topRight: Radius.circular(responsive.w(25)),
                    ),
                    child: Image.asset(
                      'images/logo.jpeg',
                      fit: BoxFit.cover,
                      height: responsive.h(70),
                    ),
                  ),
                ),
                SizedBox(height: responsive.h(50)),
                Text(
                  LocaleHelper.tr('changePassword'),
                  style: TextStyle(
                    fontSize: responsive.sp(18),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: responsive.h(20)),
                PasswordConfirmFields(
                  passwordController: passwordController,
                  confirmController: confirmController,
                  responsive: responsive,
                ),
                SizedBox(height: responsive.h(20)),
                SizedBox(
                  width: double.infinity,
                  height: responsive.h(50),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(responsive.w(25)),
                      ),
                    ),
                    onPressed: _changePassword,
                    child: Text(
                      LocaleHelper.tr('changePassword'),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: responsive.sp(14),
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

  void _changePassword() {
    if (_userId == null || _role == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr('error'))),
      );
      return;
    }

    if (passwordController.text.trim().isEmpty ||
        confirmController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr('completeFields'))),
      );
      return;
    }

    if (passwordController.text.trim() != confirmController.text.trim()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr('passwordMismatch'))),
      );
      return;
    }

    if (_role == UserRole.patient) {
      FakePatientsService.updatePatient(
        _userId!,
        {'password': passwordController.text.trim()},
      );
    } else if (_role == UserRole.doctor) {
      FakeDoctorsService.updateDoctor(
        _userId!,
        {'password': passwordController.text.trim()},
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(LocaleHelper.tr('passwordChanged'))),
    );
    Navigator.pop(context);
  }
}
























// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class ChangePasswordPage extends StatefulWidget {
//   const ChangePasswordPage({super.key});

//   @override
//   State<ChangePasswordPage> createState() => _ChangePasswordPageState();
// }

// class _ChangePasswordPageState extends State<ChangePasswordPage> {
//   TextEditingController passwordController = TextEditingController();
//   TextEditingController confirmController = TextEditingController();

//   String? _userId;
//   UserRole? _role;

//   @override
//   void initState() {
//     super.initState();
//     _loadSession();
//   }

//   Future<void> _loadSession() async {
//     final savedUser = await AuthSession.getSavedUser();
//     if (savedUser != null) {
//       setState(() {
//         _userId = savedUser['id'];
//         _role = UserRole.values.firstWhere((r) => r.name == savedUser['role']);
//       });
//     }
//   }

//   @override
//   void dispose() {
//     passwordController.dispose();
//     confirmController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return Scaffold(
//       appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
//       backgroundColor: Colors.grey[50],
//       body: GestureDetector(
//         onTap: () => FocusScope.of(context).unfocus(),
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(responsive.w(25)),
//           child: Directionality(
//             textDirection: LocaleHelper.currentLanguage == 'ar'
//                 ? TextDirection.rtl
//                 : TextDirection.ltr,
//             child: Column(
//               children: [
//                 SizedBox(height: responsive.h(5)),
//                 Container(
//                   width: double.infinity,
//                   margin: EdgeInsets.symmetric(horizontal: responsive.w(80)),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(responsive.w(25)),
//                       topRight: Radius.circular(responsive.w(25)),
//                     ),
//                     child: Image.asset(
//                       'images/logo.jpeg',
//                       fit: BoxFit.cover,
//                       height: responsive.h(70),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: responsive.h(50)),
//                 Text(
//                   LocaleHelper.tr('changePassword'),
//                   style: TextStyle(
//                     fontSize: responsive.sp(18),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: responsive.h(20)),
//                 PasswordConfirmFields(
//                   passwordController: passwordController,
//                   confirmController: confirmController,
//                   responsive: responsive,
//                 ),
//                 SizedBox(height: responsive.h(20)),
//                 SizedBox(
//                   width: double.infinity,
//                   height: responsive.h(50),
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(responsive.w(25)),
//                       ),
//                     ),
//                     onPressed: _changePassword,
//                     child: Text(
//                       LocaleHelper.tr('changePassword'),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: responsive.sp(14),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _changePassword() {
//     if (_userId == null || _role == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('error'))),
//       );
//       return;
//     }

//     if (passwordController.text.trim().isEmpty ||
//         confirmController.text.trim().isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('completeFields'))),
//       );
//       return;
//     }

//     if (passwordController.text.trim() != confirmController.text.trim()) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('passwordMismatch'))),
//       );
//       return;
//     }

//     if (_role == UserRole.patient) {
//       FakePatientsService.updatePatient(
//         _userId!,
//         {'password': passwordController.text.trim()},
//       );
//     } else if (_role == UserRole.doctor) {
//       FakeDoctorsService.updateDoctor(
//         _userId!,
//         {'password': passwordController.text.trim()},
//       );
//     }

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(LocaleHelper.tr('passwordChanged'))),
//     );
//     Navigator.pop(context);
//   }
// }




