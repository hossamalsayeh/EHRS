import 'dart:io';
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
import 'package:ehr_app/home/change_password/change_password_page.dart';
import 'package:ehr_app/home/firstscreen.dart';
import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
import 'package:flutter/material.dart';
import '../widgets/more_item.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PatientMorePage extends StatefulWidget {
  const PatientMorePage({super.key});

  @override
  State<PatientMorePage> createState() => _PatientMorePageState();
}

class _PatientMorePageState extends State<PatientMorePage> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, lang, _) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: const Color(0xffF7F8FA),
            appBar: AppBar(
              title: Text(
                LocaleHelper.tr('more'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              backgroundColor: Colors.white,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(
                  bottom: 16,
                  left: 16,
                  right: 16,
                  top: 20,
                ),
                child: Column(
                  children: [
                    /// ===== كارت البروفايل مع انيميشن =====
                    _PressableCard(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PatientProfilePage(),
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
                              valueListenable:
                                  PatientSession.profileImagePathNotifier,
                              builder: (context, path, _) {
                                return CircleAvatar(
                                  radius: 22,
                                  backgroundImage: path != null
                                      ? FileImage(File(path))
                                      : const AssetImage("images/patient.avif")
                                            as ImageProvider,
                                );
                              },
                            ),
                            const SizedBox(width: 16),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // الاسم
                                  ValueListenableBuilder<String>(
                                    valueListenable:
                                        PatientSession.nameNotifier,
                                    builder: (context, name, _) {
                                      return Text(
                                        name,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 4),
                                  // الرقم القومي
                                  ValueListenableBuilder<String>(
                                    valueListenable:
                                        PatientSession.nationalIdNotifier,
                                    builder: (context, id, _) {
                                      return Text(
                                        id,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                        ),
                                      );
                                    },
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
                    MoreItem(
                      icon: Icons.language,
                      title: LocaleHelper.tr('chooseLanguage'),
                      onTap: () {
                        _showLanguageDialog(context);
                      },
                    ),

                    /// ===== تغيير كلمة المرور =====
                    MoreItem(
                      icon: Icons.lock_outline,
                      title: LocaleHelper.tr('changePassword'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ChangePasswordPage(),
                          ),
                        );
                      },
                    ),

                    /// ===== تسجيل الخروج =====
                    MoreItem(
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
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}















// import 'dart:io';
// import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
// import 'package:ehr_app/home/change_password/change_password_page.dart';
// import 'package:ehr_app/home/firstscreen.dart';
// import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
// import 'package:flutter/material.dart';
// import 'widgets/more_item.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientMorePage extends StatefulWidget {
//   const PatientMorePage({super.key});

//   @override
//   State<PatientMorePage> createState() => _PatientMorePageState();
// }

// class _PatientMorePageState extends State<PatientMorePage> {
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
//           title: Text(
//             LocaleHelper.tr('more'),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//             ),
//             ),
//           backgroundColor:  Colors.white,
//            ),
//             body: SafeArea(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.only(
//                     bottom: 16, left: 16, right: 16, top: 20),
//                 child: Column(
//                   children: [
//                     /// ===== كارت البروفايل =====
//                     GestureDetector(
//                       onTap: () async {
//                         await Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const PatientProfilePage(),
//                           ),
//                         );
//                         setState(() {}); // للتحديث لو فيه تغييرات تانية
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Row(
//                           children: [
//                             /// ===== الصورة باستخدام ValueListenableBuilder مع الافتراضي =====
//                             ValueListenableBuilder<String?>(
//                               valueListenable:
//                                   PatientSession.profileImagePathNotifier,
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
//                                     PatientSession.name,
//                                     style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     PatientSession.nationalId,
//                                     style:
//                                         const TextStyle(color: Colors.grey),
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
//                     MoreItem(
//                       icon: Icons.language,
//                       title: LocaleHelper.tr('chooseLanguage'),
//                       onTap: () {
//                         _showLanguageDialog(context);
//                       },
//                     ),

//                     /// ===== تغيير كلمة المرور =====
//                     MoreItem(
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
//                     MoreItem(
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




















