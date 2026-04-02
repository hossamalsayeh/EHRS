
import 'dart:io';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:flutter/material.dart';

import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/change_password/change_password_page.dart';
import 'package:ehr_app/home/first_screen.dart';
import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
import '../widgets/more_item.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PatientMorePage extends StatefulWidget {
  final String patientId;

  const PatientMorePage({
    super.key,
    required this.patientId,
  });

  @override
  State<PatientMorePage> createState() => _PatientMorePageState();
}

class _PatientMorePageState extends State<PatientMorePage> {
  PatientModel? patient;

  @override
  void initState() {
    super.initState();

    final data =
        FakePatientsService.getPatientById(widget.patientId);

    patient = data; // ✅ بدون crash
  }

  void _reload() {
    final data =
        FakePatientsService.getPatientById(widget.patientId);

    if (data != null) {
      setState(() {
        patient = data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return ValueListenableBuilder<String?>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, lang, _) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              title: Text(LocaleHelper.tr('more')),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(r.w(16)),
                child: Column(
                  children: [

                    /// 🔥 الكارت يظهر بس لو فيه patient
                    if (patient != null)
                      _PressableCard(
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PatientProfilePage(
                                patientId: widget.patientId,
                              ),
                            ),
                          );

                          _reload();
                        },
                        child: Container(
                          padding: EdgeInsets.all(r.w(16)),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(r.w(16)),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: r.w(18),
                                backgroundImage:
                                    patient!.image != null
                                        ? FileImage(
                                            File(patient!.image!),
                                          )
                                        : const AssetImage(
                                                "images/patient.avif")
                                            as ImageProvider,
                              ),
                              SizedBox(width: r.w(16)),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      patient!.name,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: r.sp(14),
                                      ),
                                    ),
                                    SizedBox(height: r.h(4)),
                                    Text(
                                      patient!.id,
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: r.sp(12),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios,
                                  size: r.w(16)),
                            ],
                          ),
                        ),
                      ),

                    SizedBox(height: r.h(24)),

                    MoreItem(
                      icon: Icons.language,
                      title: LocaleHelper.tr('chooseLanguage'),
                      scale: r.scaleWidth,
                      onTap: () {
                        _showLanguageDialog(context);
                      },
                    ),

                    MoreItem(
                      icon: Icons.lock_outline,
                      title: LocaleHelper.tr('changePassword'),
                      scale: r.scaleWidth,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const ChangePasswordPage(),
                          ),
                        );
                      },
                    ),

                    MoreItem(
                      icon: Icons.logout,
                      title: LocaleHelper.tr('logout'),
                      color: Colors.red,
                      scale: r.scaleWidth,
                      onTap: () async {
                        await AuthSession.logout();

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FirstScreen(),
                          ),
                          (route) => false,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(LocaleHelper.tr('chooseLanguage')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('🇪🇬 العربية'),
              onTap: () {
                LocaleHelper.changeLanguage('ar');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('English 🇺🇸'),
              onTap: () {
                LocaleHelper.changeLanguage('en');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _PressableCard({
    required this.child,
    required this.onTap,
  });

  @override
  State<_PressableCard> createState() =>
      _PressableCardState();
}

class _PressableCardState extends State<_PressableCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(
          const Duration(milliseconds: 100),
        );
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () =>
          setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}










// import 'dart:io';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:flutter/material.dart';

// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/change_password/change_password_page.dart';
// import 'package:ehr_app/home/first_screen.dart';
// import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
// import '../widgets/more_item.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientMorePage extends StatefulWidget {
//   final String patientId;

//   const PatientMorePage({
//     super.key,
//     required this.patientId,
//   });

//   @override
//   State<PatientMorePage> createState() => _PatientMorePageState();
// }

// class _PatientMorePageState extends State<PatientMorePage> {
//   late PatientModel patient;

//   @override
//   void initState() {
//     super.initState();

//     final data =
//         FakePatientsService.getPatientById(widget.patientId);

//     if (data == null) {
//       throw Exception("Patient not found");
//     }

//     patient = data;
//   }

//   void _reload() {
//     final data =
//         FakePatientsService.getPatientById(widget.patientId);

//     if (data != null) {
//       setState(() {
//         patient = data;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return ValueListenableBuilder<String?>(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, lang, _) {
//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? TextDirection.rtl
//               : TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               title: Text(LocaleHelper.tr('more')),
//             ),
//             body: SafeArea(
//               child: SingleChildScrollView(
//                 padding: EdgeInsets.all(r.w(16)),
//                 child: Column(
//                   children: [
//                     _PressableCard(
//                       onTap: () async {
//                         await Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => PatientProfilePage(
//                               patientId: widget.patientId,
//                             ),
//                           ),
//                         );

//                         _reload();
//                       },
//                       child: Container(
//                         padding: EdgeInsets.all(r.w(16)),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius:
//                               BorderRadius.circular(r.w(16)),
//                         ),
//                         child: Row(
//                           children: [
//                             CircleAvatar(
//                               radius: r.w(18),
//                               backgroundImage: patient.image != null
//                                   ? FileImage(
//                                       File(patient.image!),
//                                     )
//                                   : const AssetImage(
//                                           "images/patient.avif")
//                                       as ImageProvider,
//                             ),
//                             SizedBox(width: r.w(16)),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment:
//                                     CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     patient.name,
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: r.sp(14),
//                                     ),
//                                   ),
//                                   SizedBox(height: r.h(4)),
//                                   Text(
//                                     patient.id,
//                                     style: TextStyle(
//                                       color: Colors.grey,
//                                       fontSize: r.sp(12),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Icon(Icons.arrow_forward_ios,
//                                 size: r.w(16)),
//                           ],
//                         ),
//                       ),
//                     ),

//                     SizedBox(height: r.h(24)),

//                     MoreItem(
//                       icon: Icons.language,
//                       title: LocaleHelper.tr('chooseLanguage'),
//                       scale: r.scaleWidth,
//                       onTap: () {
//                         _showLanguageDialog(context);
//                       },
//                     ),

//                     MoreItem(
//                       icon: Icons.lock_outline,
//                       title: LocaleHelper.tr('changePassword'),
//                       scale: r.scaleWidth,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) =>
//                                 const ChangePasswordPage(),
//                           ),
//                         );
//                       },
//                     ),

//                     MoreItem(
//                       icon: Icons.logout,
//                       title: LocaleHelper.tr('logout'),
//                       color: Colors.red,
//                       scale: r.scaleWidth,
//                       onTap: () async {
//                         await AuthSession.logout();

//                         Navigator.pushAndRemoveUntil(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const FirstScreen(),
//                           ),
//                           (route) => false,
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _showLanguageDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(LocaleHelper.tr('chooseLanguage')),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               title: const Text('🇪🇬 العربية'),
//               onTap: () {
//                 LocaleHelper.changeLanguage('ar');
//                 Navigator.pop(context);
//               },
//             ),
//             ListTile(
//               title: const Text('English 🇺🇸'),
//               onTap: () {
//                 LocaleHelper.changeLanguage('en');
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableCard({
//     required this.child,
//     required this.onTap,
//   });

//   @override
//   State<_PressableCard> createState() =>
//       _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(
//           const Duration(milliseconds: 100),
//         );
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () =>
//           setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 100),
//         curve: Curves.easeOut,
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }




















// import 'dart:io';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/change_password/change_password_page.dart';
// import 'package:ehr_app/home/first_screen.dart';
// import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
// import 'package:flutter/material.dart';
// import '../widgets/more_item.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientMorePage extends StatefulWidget {
//   final String patientId;
//   const PatientMorePage({super.key, required this.patientId});

//   @override
//   State<PatientMorePage> createState() => _PatientMorePageState();
// }

// class _PatientMorePageState extends State<PatientMorePage> {
//   late final Map<String, dynamic> patient;

//   @override
//   void initState() {
//     super.initState();
//     patient = FakePatientsService.getPatientById(widget.patientId) ?? {};
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return ValueListenableBuilder<String?>(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, lang, _) {
//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? TextDirection.rtl
//               : TextDirection.ltr,
//           child: Scaffold(
//             // backgroundColor: const Color(0xffF7F8FA),
//             appBar: AppBar(
//               title: Text(
//                 LocaleHelper.tr('more'),
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: r.sp(22),
//                 ),
//               ),
//             ),
//             body: SafeArea(
//               child: SingleChildScrollView(
//                 padding: EdgeInsets.only(
//                   bottom: r.h(16),
//                   left: r.w(16),
//                   right: r.w(16),
//                   top: r.h(20),
//                 ),
//                 child: Column(
//                   children: [
//                     _PressableCard(
//                       onTap: () async {
//                         await Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => PatientProfilePage(
//                               patientId: widget.patientId,
//                               isReadOnly: false,
//                             ),
//                           ),
//                         );
//                         setState(() {});
//                       },
//                       child: Container(
//                         padding: EdgeInsets.all(r.w(16)),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(r.w(16)),
//                         ),
//                         child: Row(
//                           children: [
//                             CircleAvatar(
//                               radius: r.w(18),
//                               backgroundImage: patient['image'] != null
//                                   ? FileImage(File(patient['image']))
//                                   : const AssetImage("images/patient.avif")
//                                         as ImageProvider,
//                             ),
//                             SizedBox(width: r.w(16)),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     patient['name'] ?? '',
//                                     style: TextStyle(
//                                       fontSize: r.sp(14),
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   SizedBox(height: r.h(4)),
//                                   Text(
//                                     patient['id'] ?? '',
//                                     style: TextStyle(
//                                       fontSize: r.sp(12),
//                                       color: Colors.grey,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Icon(Icons.arrow_forward_ios, size: r.w(16)),
//                           ],
//                         ),
//                       ),
//                     ),

//                     SizedBox(height: r.h(24)),

//                     MoreItem(
//                       icon: Icons.language,
//                       title: LocaleHelper.tr('chooseLanguage'),
//                       scale: r.scaleWidth,
//                       onTap: () {
//                         _showLanguageDialog(context);
//                       },
//                     ),

//                     MoreItem(
//                       icon: Icons.lock_outline,
//                       title: LocaleHelper.tr('changePassword'),
//                       scale: r.scaleWidth,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const ChangePasswordPage(),
//                           ),
//                         );
//                       },
//                     ),

//                     MoreItem(
//                       icon: Icons.logout,
//                       title: LocaleHelper.tr('logout'),
//                       color: Colors.red,
//                       scale: r.scaleWidth,
//                       onTap: () async {
//                         await AuthSession.logout();
//                         Navigator.pushAndRemoveUntil(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const FirstScreen(),
//                           ),
//                           (route) => false,
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _showLanguageDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(LocaleHelper.tr('chooseLanguage')),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               title: const Text('🇪🇬 العربية'),
//               onTap: () {
//                 LocaleHelper.changeLanguage('ar');
//                 Navigator.pop(context);
//               },
//             ),
//             ListTile(
//               title: const Text('English 🇺🇸'),
//               onTap: () {
//                 LocaleHelper.changeLanguage('en');
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableCard({required this.child, required this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 100));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 100),
//         curve: Curves.easeOut,
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }
