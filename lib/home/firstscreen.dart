
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ehr_app/auth/pages/login/login_admin_page.dart';
import 'package:ehr_app/auth/pages/login/login_doctor_page.dart';
import 'package:ehr_app/auth/pages/login/login_patient_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    bool isArabic = LocaleHelper.currentLanguage == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          backgroundColor: Colors.grey[50],
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.language, color: Colors.blue),
              onPressed: () {
                _showLanguageDialog();
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                  child: Image.asset(
                    'images/back.jpeg',
                    fit: BoxFit.cover,
                    height: 250,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                margin: const EdgeInsets.symmetric(horizontal: 80),
                child: Center(
                  child: Text(
                    LocaleHelper.tr('chooseUserType'),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.all(1.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _PressableCard(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LoginAdminPage()),
                            );
                          },
                          child: userButtonContent(
                            icon: FontAwesomeIcons.userGear,
                            title: LocaleHelper.tr('systemAdmin'),
                            subtitle: LocaleHelper.tr('adminDescription'),
                          ),
                        ),
                      ),
                      Expanded(
                        child: _PressableCard(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LoginPatientPage()),
                            );
                          },
                          child: userButtonContent(
                            icon: FontAwesomeIcons.user,
                            title: LocaleHelper.tr('patient'),
                            subtitle: LocaleHelper.tr('patientDescription'),
                          ),
                        ),
                      ),
                      Expanded(
                        child: _PressableCard(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LoginDoctorPage()),
                            );
                          },
                          child: userButtonContent(
                            icon: FontAwesomeIcons.userDoctor,
                            title: LocaleHelper.tr('doctor'),
                            subtitle: LocaleHelper.tr('doctorDescription'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  /// ===== محتوى الزر (من غير أي منطق) =====
  Widget userButtonContent({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60),
      margin: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon.fontFamily == 'FontAwesomeSolid'
              ? FaIcon(icon, size: 45, color: Colors.blue)
              : Icon(icon, size: 45, color: Colors.blue),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ================= LANGUAGE DIALOG =================
  void _showLanguageDialog() {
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
                setState(() {
                  LocaleHelper.changeLanguage('ar');
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              title: const Text('English 🇺🇸'),
              onTap: () {
                setState(() {
                  LocaleHelper.changeLanguage('en');
                  Navigator.pop(context);
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// ===== Pressable Animation (نفس More بالظبط) =====
class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _PressableCard({
    required this.child,
    required this.onTap,
  });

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
        await Future.delayed(const Duration(milliseconds: 120));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform:
            _pressed ? (Matrix4.identity()..scale(0.96)) : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}


















// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:ehr_app/auth/pages/login/login_admin_page.dart';
// import 'package:ehr_app/auth/pages/login/login_doctor_page.dart';
// import 'package:ehr_app/auth/pages/login/login_patient_page.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';

// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';

//     return Directionality(
//       textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         appBar: AppBar(
//           backgroundColor: Colors.grey[50],
//           elevation: 0,
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.language, color: Colors.blue),
//               onPressed: () {
//                 _showLanguageDialog();
//               },
//             ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               const SizedBox(height: 0),

//               // ===== IMAGE =====
//               Container(
//                 width: double.infinity,
//                 margin: const EdgeInsets.symmetric(horizontal: 20),
//                 child: ClipRRect(
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(25),
//                     topRight: Radius.circular(25),
//                   ),
//                   child: Image.asset(
//                     'images/back.jpeg',
//                     fit: BoxFit.cover,
//                     height: 220,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 0),

//               // ===== TITLE =====
//               // Container(
//               //   padding: const EdgeInsets.symmetric(vertical: 12),
//               //   decoration: BoxDecoration(
//               //     color: Colors.white,
//               //     borderRadius: BorderRadius.circular(20),
//               //   ),
//               //   margin: const EdgeInsets.symmetric(horizontal: 80),
//               //   child: Center(
//               //     child: Text(
//               //       LocaleHelper.tr('chooseUserType'),
//               //       style: const TextStyle(
//               //         color: Colors.black,
//               //         fontSize: 14,
//               //         fontWeight: FontWeight.bold,
//               //       ),
//               //       textAlign: TextAlign.center,
//               //     ),
//               //   ),
//               // ),
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
//                 child: Text(
//                   LocaleHelper.tr('chooseUserType'),
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.grey[800],
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//               ),

//               //               Padding(
//               //   padding: const EdgeInsets.symmetric(horizontal: 20),
//               //   child: Row(
//               //     children: [
//               //       Container(
//               //         width: 4,
//               //         height: 24,
//               //         decoration: BoxDecoration(
//               //           color: Colors.blue,
//               //           borderRadius: BorderRadius.circular(4),
//               //         ),
//               //       ),
//               //       const SizedBox(width: 10),
//               //       Text(
//               //         LocaleHelper.tr('chooseUserType'),
//               //         style: const TextStyle(
//               //           fontSize: 18,
//               //           fontWeight: FontWeight.bold,
//               //         ),
//               //       ),
//               //     ],
//               //   ),
//               // ),
//               const SizedBox(height: 20),

//               // ===== USER BUTTONS =====
//               Column(
//                 children: [
//                   userButton(
//                     icon: FontAwesomeIcons.user,
//                     title: LocaleHelper.tr('patient'),
//                     subtitle: LocaleHelper.tr('patientDescription'),
//                     page: LoginPatientPage(),
//                   ),
//                   userButton(
//                     icon: FontAwesomeIcons.userDoctor,
//                     title: LocaleHelper.tr('doctor'),
//                     subtitle: LocaleHelper.tr('doctorDescription'),
//                     page: LoginDoctorPage(),
//                   ),
//                   userButton(
//                     icon: FontAwesomeIcons.userGear,
//                     title: LocaleHelper.tr('systemAdmin'),
//                     subtitle: LocaleHelper.tr('adminDescription'),
//                     page: LoginAdminPage(),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 40),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ================= USER BUTTON =================
//   Widget userButton({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Widget page,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//       child: Material(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         elevation: 2,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(18),
//           splashColor: Colors.blue.withOpacity(0.15),
//           highlightColor: Colors.blue.withOpacity(0.05),
//           onTap: () {
//             Navigator.push(context, MaterialPageRoute(builder: (_) => page));
//           },
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 200),
//             padding: const EdgeInsets.all(18),
//             child: Row(
//               children: [
//                 // ICON
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.blue.withOpacity(0.1),
//                     shape: BoxShape.circle,
//                   ),
//                   child: FaIcon(icon, color: Colors.blue, size: 24),
//                 ),

//                 const SizedBox(width: 15),

//                 // TEXT
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         subtitle,
//                         style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // ARROW
//                 const Icon(
//                   Icons.arrow_forward_ios,
//                   size: 16,
//                   color: Colors.blue,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ================= LANGUAGE DIALOG =================
//   void _showLanguageDialog() {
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
//                 setState(() {
//                   LocaleHelper.changeLanguage('ar');
//                   Navigator.pop(context);
//                 });
//               },
//             ),
//             ListTile(
//               title: const Text('English 🇺🇸'),
//               onTap: () {
//                 setState(() {
//                   LocaleHelper.changeLanguage('en');
//                   Navigator.pop(context);
//                 });
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
































// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:ehr_app/auth/pages/login/login_admin_page.dart';
// import 'package:ehr_app/auth/pages/login/login_doctor_page.dart';
// import 'package:ehr_app/auth/pages/login/login_patient_page.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';

// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';

//     return Directionality(
//       textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         appBar: AppBar(
//           backgroundColor: Colors.grey[50],
//           elevation: 0,
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.language, color: Colors.blue),
//               onPressed: () {
//                 _showLanguageDialog();
//               },
//             ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               const SizedBox(height: 25),

//               Container(
//                 width: double.infinity,
//                 margin: const EdgeInsets.symmetric(horizontal: 20),
//                 child: ClipRRect(
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(25),
//                     topRight: Radius.circular(25),
//                   ),
//                   child: Image.asset(
//                     'images/back.jpeg',
//                     fit: BoxFit.cover,
//                     height: 250,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               Container(
//                 padding: const EdgeInsets.symmetric(vertical: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 margin: const EdgeInsets.symmetric(horizontal: 80),
//                 child: Center(
//                   child: Text(
//                     LocaleHelper.tr('chooseUserType'),
//                     style: const TextStyle(color: Colors.black, fontSize: 14 ,fontWeight: FontWeight.bold),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 25),

//               IntrinsicHeight(
//                 child: Padding(
//                   padding: const EdgeInsets.all(1.0),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       Expanded(
//                         child: userButton(
//                           icon: FontAwesomeIcons.userGear, // Admin
//                           title: LocaleHelper.tr('systemAdmin'),
//                           subtitle: LocaleHelper.tr('adminDescription'),
//                           page: LoginAdminPage(),
//                         ),
//                       ),
//                       Expanded(
//                         child: userButton(
//                           icon: FontAwesomeIcons.user, // Patient
//                           title: LocaleHelper.tr('patient'),
//                           subtitle: LocaleHelper.tr('patientDescription'),
//                           page: LoginPatientPage(),
//                         ),
//                       ),
//                       Expanded(
//                         child: userButton(
//                           icon: FontAwesomeIcons.userDoctor, // Doctor
//                           title: LocaleHelper.tr('doctor'),
//                           subtitle: LocaleHelper.tr('doctorDescription'),
//                           page: LoginDoctorPage(),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 50),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ================= USER BUTTON =================
//   Widget userButton({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Widget page,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(context, MaterialPageRoute(builder: (_) => page));
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 60),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         margin: const EdgeInsets.symmetric(horizontal: 3),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // دعم Material + FontAwesome
//             icon.fontFamily == 'FontAwesomeSolid'
//                 ? FaIcon(icon, size: 45, color: Colors.blue)
//                 : Icon(icon, size: 45, color: Colors.blue),

//             const SizedBox(height: 10),

//             Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//               textAlign: TextAlign.center,
//             ),

//             const SizedBox(height: 5),

//             Text(
//               subtitle,
//               style: const TextStyle(fontSize: 12),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ================= LANGUAGE DIALOG =================
//   void _showLanguageDialog() {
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
//                 setState(() {
//                   LocaleHelper.changeLanguage('ar');
//                   Navigator.pop(context);
//                 });
//               },
//             ),
//             ListTile(
//               title: const Text('English 🇺🇸'),
//               onTap: () {
//                 setState(() {
//                   LocaleHelper.changeLanguage('en');
//                   Navigator.pop(context);
//                 });
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }






















// import 'package:ehr_app/auth/pages/login/login_admin_page.dart';
// import 'package:ehr_app/auth/pages/login/login_doctor_page.dart';
// import 'package:ehr_app/auth/pages/login/login_patient_page.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';

// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';

//     return Directionality(
//       textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         appBar: AppBar(
//           backgroundColor: Colors.grey[50],
//           elevation: 0,
//           actions: [
//             IconButton(
//               icon: Icon(Icons.language, color: Colors.blue),
//               onPressed: () {
//                 _showLanguageDialog();
//               },
//             ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               const SizedBox(height: 0),

//               Container(
//                 width: double.infinity,
//                 margin: const EdgeInsets.symmetric(horizontal: 20),
//                 child: ClipRRect(
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(25),
//                     topRight: Radius.circular(25),
//                   ),
//                   child: Image.asset(
//                     'images/back.jpeg',
//                     fit: BoxFit.cover,
//                     height: 220, // غير الارتفاع لو حابب
//                   ),
//                 ),
//               ),

//               // Container(
//               //   width: double.infinity,
//               //   padding: const EdgeInsets.symmetric(vertical: 40),
//               //   margin: const EdgeInsets.symmetric(horizontal: 20),
//               //   decoration: BoxDecoration(
//               //     color: Colors.grey[100],
//               //     borderRadius: BorderRadius.only(
//               //       topLeft: Radius.circular(25),
//               //       topRight: Radius.circular(25),
//               //     ),
//               //   ),
//               //   child: Column(
//               //     crossAxisAlignment: CrossAxisAlignment.center,
//               //     children: [
//               //       Icon(Icons.favorite, size: 60, color: Colors.red),
//               //       SizedBox(height: 5),
//               //       Text(
//               //         LocaleHelper.tr('electronicHealthRecords'),
//               //         style: TextStyle(
//               //           color: Colors.blue,
//               //           fontSize: 22,
//               //           fontWeight: FontWeight.bold,
//               //         ),
//               //         textAlign: TextAlign.center,
//               //       ),
//               //       Text(
//               //         "(EHR)",
//               //         style: TextStyle(
//               //           color: Colors.blue,
//               //           fontSize: 22,
//               //           fontWeight: FontWeight.bold,
//               //         ),
//               //         textAlign: TextAlign.center,
//               //       ),
//               //       const SizedBox(height: 10),
//               //       Text(
//               //         LocaleHelper.tr('digitalHealthcare'),
//               //         style: TextStyle(color: Colors.black, fontSize: 15),
//               //         textAlign: TextAlign.center,
//               //       ),
//               //       SizedBox(height: 15),
//               //     ],
//               //   ),
//               // ),


//               const SizedBox(height: 1),
//               Container(
//                 padding: const EdgeInsets.symmetric(vertical: 10),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 margin: const EdgeInsets.symmetric(horizontal: 80),
//                 child: Center(
//                   child: Text(
//                     LocaleHelper.tr('chooseUserType'),
//                     style: TextStyle(color: Colors.black, fontSize: 18),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 25),
//               IntrinsicHeight(
//                 child: Padding(
//                   padding: const EdgeInsets.all(12.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       Expanded(
//                         child: userButton(
//                           icon: Icons.admin_panel_settings,
//                           title: LocaleHelper.tr('systemAdmin'),
//                           subtitle: LocaleHelper.tr('adminDescription'),
//                           page: LoginAdminPage(),
//                         ),
//                       ),
//                       SizedBox(height: 20,),
//                       Expanded(
//                         child: userButton(
//                           icon: Icons.person,
//                           title: LocaleHelper.tr('patient'),
//                           subtitle: LocaleHelper.tr('patientDescription'),
//                           page: LoginPatientPage(),
//                         ),
//                       ),
//                       SizedBox(height: 20,),
//                       Expanded(
//                         child: userButton(
//                           icon: Icons.medical_services_outlined,
//                           title: LocaleHelper.tr('doctor'),
//                           subtitle: LocaleHelper.tr('doctorDescription'),
//                           page: LoginDoctorPage(),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 50),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget userButton({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Widget page,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(context, MaterialPageRoute(builder: (_) => page));
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 30),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         margin: const EdgeInsets.symmetric(horizontal: 3),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 45, color: Colors.blue),
//             const SizedBox(height: 10),
//             Text(
//               title,
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 5),
//             Text(
//               subtitle,
//               style: const TextStyle(fontSize: 12),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showLanguageDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(LocaleHelper.tr('chooseLanguage')),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               title: Text('🇪🇬 العربية'),
//               onTap: () {
//                 setState(() {
//                   LocaleHelper.changeLanguage('ar');
//                   Navigator.pop(context);
//                 });
//               },
//             ),
//             ListTile(
//               title: Text('English 🇺🇸'),
//               onTap: () {
//                 setState(() {
//                   LocaleHelper.changeLanguage('en');
//                   Navigator.pop(context);
//                 });
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
