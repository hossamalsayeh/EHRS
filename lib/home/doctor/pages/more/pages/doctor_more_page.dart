
import 'dart:io';
import 'package:ehr_app/home/doctor/pages/profile/pages/doctor_profile_page.dart';
import 'package:ehr_app/home/change_password/change_password_page.dart';
import 'package:ehr_app/home/firstscreen.dart';
import 'package:flutter/material.dart';
import '../widgets/doctor_more_item.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/doctor/doctor_session.dart';

class DoctorMorePage extends StatefulWidget {
  const DoctorMorePage({super.key});

  @override
  State<DoctorMorePage> createState() => _DoctorMorePageState();
}

class _DoctorMorePageState extends State<DoctorMorePage> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, lang, _) {
        return Directionality(
          textDirection: LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: const Color(0xffF7F8FA),
            appBar: AppBar(
              title: Text(
                LocaleHelper.tr('more'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: Colors.white,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16, top: 20),
                child: Column(
                  children: [
                    /// ===== كارت البروفايل مع انيميشن =====
                    _PressableCard(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DoctorProfilePage(),
                          ),
                        );
                        setState(() {});
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            ValueListenableBuilder<String?>(
                              valueListenable: DoctorSession.profileImagePathNotifier,
                              builder: (context, path, _) {
                                return CircleAvatar(
                                  radius: 22,
                                  backgroundImage: path != null
                                      ? FileImage(File(path))
                                      : const AssetImage("images/patient.avif") as ImageProvider,
                                );
                              },
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ValueListenableBuilder<String>(
                                    valueListenable: DoctorSession.nameNotifier,
                                    builder: (_, value, __) => Text(
                                      value,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  ValueListenableBuilder<String>(
                                    valueListenable: DoctorSession.medicalLicenseNotifier,
                                    builder: (_, value, __) => Text(
                                      value,
                                      style: const TextStyle(color: Colors.grey),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 16),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// ===== تغيير اللغة =====
                    DoctorMoreItem(
                      icon: Icons.language,
                      title: LocaleHelper.tr('chooseLanguage'),
                      onTap: () {
                        _showLanguageDialog(context);
                      },
                    ),

                    /// ===== تغيير كلمة المرور =====
                    DoctorMoreItem(
                      icon: Icons.lock_outline,
                      title: LocaleHelper.tr('changePassword'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ChangePasswordPage()),
                        );
                      },
                    ),

                    /// ===== تسجيل الخروج =====
                    DoctorMoreItem(
                      icon: Icons.logout,
                      title: LocaleHelper.tr('logout'),
                      color: Colors.red,
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => HomePage()),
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

/// Pressable animation wrapper للكارت البروفايل
class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _PressableCard({required this.child, required this.onTap});

  @override
  State<_PressableCard> createState() => _PressableCardState();
}

class _PressableCardState extends State<_PressableCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 100));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}





















// import 'dart:io';
// import 'package:ehr_app/home/doctor/pages/profile/pages/doctor_profile_page.dart';
// import 'package:ehr_app/home/change_password/change_password_page.dart';
// import 'package:ehr_app/home/firstscreen.dart';
// import 'package:flutter/material.dart';
// import '../widgets/doctor_more_item.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/services/doctor/doctor_session.dart';

// class DoctorMorePage extends StatefulWidget {
//   const DoctorMorePage({super.key});

//   @override
//   State<DoctorMorePage> createState() => _DoctorMorePageState();
// }

// class _DoctorMorePageState extends State<DoctorMorePage> {
//   @override
//   Widget build(BuildContext context) {
//     return ValueListenableBuilder<String?>(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, lang, _) {
//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? TextDirection.rtl
//               : TextDirection.ltr,
//           child: Scaffold(
//             backgroundColor: const Color(0xffF7F8FA),
//             appBar: AppBar(
//               title: Text(
//                 LocaleHelper.tr('more'),
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               backgroundColor: Colors.white,
//             ),
//             body: SafeArea(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.only(
//                     bottom: 16, left: 16, right: 16, top: 20),
//                 child: Column(
//                   children: [
//                     /// ===== كارت البروفايل مع انيميشن =====
//                     _PressableCard(
//                       onTap: () async {
//                         await Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const DoctorProfilePage(),
//                           ),
//                         );
//                         setState(() {});
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Row(
//                           children: [
//                             ValueListenableBuilder<String?>(
//                               valueListenable:
//                                   DoctorSession.profileImagePathNotifier,
//                               builder: (context, path, _) {
//                                 return CircleAvatar(
//                                   radius: 22,
//                                   backgroundImage: path != null
//                                       ? FileImage(File(path))
//                                       : const AssetImage("images/patient.avif")
//                                           as ImageProvider,
//                                 );
//                               },
//                             ),
//                             const SizedBox(width: 16),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     DoctorSession.name,
//                                     style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     DoctorSession.medicalLicense,
//                                     style: const TextStyle(color: Colors.grey),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const Icon(Icons.arrow_forward_ios, size: 16),
//                           ],
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 24),

//                     /// ===== تغيير اللغة =====
//                     DoctorMoreItem(
//                       icon: Icons.language,
//                       title: LocaleHelper.tr('chooseLanguage'),
//                       onTap: () {
//                         _showLanguageDialog(context);
//                       },
//                     ),

//                     /// ===== تغيير كلمة المرور =====
//                     DoctorMoreItem(
//                       icon: Icons.lock_outline,
//                       title: LocaleHelper.tr('changePassword'),
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (_) => const ChangePasswordPage()),
//                         );
//                       },
//                     ),

//                     /// ===== تسجيل الخروج =====
//                     DoctorMoreItem(
//                       icon: Icons.logout,
//                       title: LocaleHelper.tr('logout'),
//                       color: Colors.red,
//                       onTap: () {
//                         Navigator.pushAndRemoveUntil(
//                           context,
//                           MaterialPageRoute(builder: (_) => HomePage()),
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

// /// Pressable animation wrapper للكارت البروفايل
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
//         transform:
//             _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }











// import 'dart:io';
// import 'package:ehr_app/home/doctor/pages/profile/pages/doctor_profile_page.dart';
// import 'package:ehr_app/home/change_password/change_password_page.dart';
// import 'package:ehr_app/home/firstscreen.dart';
// import 'package:flutter/material.dart';
// import '../widgets/doctor_more_item.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/services/doctor/doctor_profile_service.dart';

// class DoctorMorePage extends StatefulWidget {
//   const DoctorMorePage({super.key});

//   @override
//   State<DoctorMorePage> createState() => _DoctorMorePageState();
// }

// class _DoctorMorePageState extends State<DoctorMorePage> {
//   @override
//   Widget build(BuildContext context) {
//     return ValueListenableBuilder<String?>(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, lang, _) {
//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? TextDirection.rtl
//               : TextDirection.ltr,
//           child: Scaffold(
//             backgroundColor: const Color(0xffF7F8FA),
//             appBar: AppBar(
//               title: Text(
//                 LocaleHelper.tr('more'),
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               backgroundColor: Colors.white,
//             ),
//             body: SafeArea(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.only(
//                     bottom: 16, left: 16, right: 16, top: 20),
//                 child: Column(
//                   children: [
//                     /// ===== كارت البروفايل مع انيميشن =====
//                     /// 
//                     /// ===== كارت البروفايل مع انيميشن =====
// _PressableCard(
//   onTap: () async {
//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const DoctorProfilePage(), // هنا غيرنا الرابط
//       ),
//     );
//     setState(() {});
//   },
//   child: Container(
//     padding: const EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(16),
//     ),
//     child: Row(
//       children: [
//         ValueListenableBuilder<String?>(
//           valueListenable: DoctorSession.profileImagePathNotifier,
//           builder: (context, path, _) {
//             return CircleAvatar(
//               radius: 22,
//               backgroundImage: path != null
//                   ? FileImage(File(path))
//                   : const AssetImage("images/doctor.avif")
//                       as ImageProvider,
//             );
//           },
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 DoctorSession.name,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 DoctorSession.specialty, // استخدمنا specialty صح
//                 style: const TextStyle(color: Colors.grey),
//               ),
//             ],
//           ),
//         ),
//         const Icon(Icons.arrow_forward_ios, size: 16),
//       ],
//     ),
//   ),
// ),

//                     // _PressableCard(
//                     //   onTap: () async {
//                     //     await Navigator.push(
//                     //       context,
//                     //       MaterialPageRoute(
//                     //         builder: (_) => const DoctorProfilePage(),
//                     //       ),
//                     //     );
//                     //     setState(() {});
//                     //   },
//                     //   child: Container(
//                     //     padding: const EdgeInsets.all(16),
//                     //     decoration: BoxDecoration(
//                     //       color: Colors.white,
//                     //       borderRadius: BorderRadius.circular(16),
//                     //     ),
//                     //     child: Row(
//                     //       children: [
//                     //         ValueListenableBuilder<String?>(
//                     //           valueListenable:
//                     //               DoctorSession.profileImagePathNotifier,
//                     //           builder: (context, path, _) {
//                     //             return CircleAvatar(
//                     //               radius: 22,
//                     //               backgroundImage: path != null
//                     //                   ? FileImage(File(path))
//                     //                   : const AssetImage(
//                     //                           "images/doctor.avif")
//                     //                       as ImageProvider,
//                     //             );
//                     //           },
//                     //         ),
//                     //         const SizedBox(width: 16),
//                     //         Expanded(
//                     //           child: Column(
//                     //             crossAxisAlignment: CrossAxisAlignment.start,
//                     //             children: [
//                     //               Text(
//                     //                 DoctorSession.name,
//                     //                 style: const TextStyle(
//                     //                   fontSize: 16,
//                     //                   fontWeight: FontWeight.bold,
//                     //                 ),
//                     //               ),
//                     //               const SizedBox(height: 4),
//                     //               Text(
//                     //                 DoctorSession.specialty,
//                     //                 style: const TextStyle(color: Colors.grey),
//                     //               ),
//                     //             ],
//                     //           ),
//                     //         ),
//                     //         const Icon(Icons.arrow_forward_ios, size: 16),
//                     //       ],
//                     //     ),
//                     //   ),
//                     // ),

//                     const SizedBox(height: 24),

//                     /// ===== تغيير اللغة =====
//                     DoctorMoreItem(
//                       icon: Icons.language,
//                       title: LocaleHelper.tr('chooseLanguage'),
//                       onTap: () {
//                         _showLanguageDialog(context);
//                       },
//                     ),

//                     /// ===== تغيير كلمة المرور =====
//                     DoctorMoreItem(
//                       icon: Icons.lock_outline,
//                       title: LocaleHelper.tr('changePassword'),
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (_) => const ChangePasswordPage()),
//                         );
//                       },
//                     ),

//                     /// ===== تسجيل الخروج =====
//                     DoctorMoreItem(
//                       icon: Icons.logout,
//                       title: LocaleHelper.tr('logout'),
//                       color: Colors.red,
//                       onTap: () {
//                         Navigator.pushAndRemoveUntil(
//                           context,
//                           MaterialPageRoute(builder: (_) => HomePage()),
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

// /// Pressable animation wrapper للكارت البروفايل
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
//         transform:
//             _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }
