
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/auth/base/login_base_page.dart';
import 'package:ehr_app/auth/pages/register/doctor_register_page.dart';
import 'package:ehr_app/auth/pages/register/patient_register_page.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/admin/admin_home_page.dart';
import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
import 'package:ehr_app/home/patient/patient_main_screen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _checkSavedSession();
  }

  Future<void> _checkSavedSession() async {
    final savedUser = await AuthSession.getSavedUser();
    if (savedUser == null) return;

    final role = UserRole.values.firstWhere(
      (e) => e.name == savedUser['role'],
    );
    final userId = savedUser['id']!;

    Widget page;
    switch (role) {
      case UserRole.patient:
        page = PatientMainScreen(patientId: userId);
        break;
      case UserRole.doctor:
        page = DoctorMainScreen(doctorId: userId);
        break;
      case UserRole.admin:
        page = AdminHomePage();
        break;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => page),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isArabic = LocaleHelper.currentLanguage == 'ar';
    final responsive = Responsive(context);

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.grey[50],

        body: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: responsive.w(12),
                        vertical: responsive.h(12)),
                    child: Align(
                      alignment: isArabic
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          LocaleHelper.toggleLanguage();
                          setState(() {});
                        },
                        child: Text(
                          isArabic ? 'English' : 'العربية',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: responsive.sp(14),
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: responsive.h(0)),

                  Image.asset(
                    "images/logow.jpeg",
                    height: responsive.h(120),
                  ),

                  SizedBox(height: responsive.h(20)),

                  Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: responsive.w(30)),
                    padding: EdgeInsets.all(responsive.w(4)),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey[50],
                      borderRadius:
                          BorderRadius.circular(responsive.w(40)),
                    ),
                    child: Row(
                      children: [
                        _buildTabButton(
                          index: 0,
                          title: LocaleHelper.tr('doctor'),
                          icon: FontAwesomeIcons.userDoctor,
                          responsive: responsive,
                        ),
                        _buildTabButton(
                          index: 1,
                          title: LocaleHelper.tr('patient'),
                          icon: Icons.person,
                          responsive: responsive,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: responsive.h(12)),

                  Text(
                    selectedIndex == 0
                        ? LocaleHelper.tr('signingDoctor')
                        : LocaleHelper.tr('signingPatient'),
                    style: TextStyle(
                      fontSize: responsive.sp(14),
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),

                  SizedBox(height: responsive.h(12)),

                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: selectedIndex == 0
                        ? LoginBasePage(
                            key: const ValueKey(0),
                            title: LocaleHelper.tr('doctor'),
                            icon: Icons.medical_services,
                            role: UserRole.doctor,
                            registernextpage: DoctorRegisterPage(),
                            hideAppBar: true,
                          )
                        : LoginBasePage(
                            key: const ValueKey(1),
                            title: LocaleHelper.tr('patient'),
                            icon: Icons.person,
                            role: UserRole.patient,
                            registernextpage: PatientRegisterPage(),
                            hideAppBar: true,
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton({
    required int index,
    required String title,
    required IconData icon,
    required Responsive responsive,
  }) {
    bool isSelected = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: EdgeInsets.symmetric(vertical: responsive.h(8)),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
                    colors: [Color(0xff2F80ED), Color(0xff56CCF2)],
                  )
                : null,
            borderRadius:
                BorderRadius.circular(responsive.w(40)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: responsive.sp(18),
                color: isSelected ? Colors.white : Colors.black54,
              ),
              SizedBox(width: responsive.w(8)),
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: responsive.sp(14),
                    fontWeight: FontWeight.bold,
                    color:
                        isSelected ? Colors.white : Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
















// import 'package:ehr_app/core/design_system/app_theme.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/auth/base/login_base_page.dart';
// import 'package:ehr_app/auth/pages/register/doctor_register_page.dart';
// import 'package:ehr_app/auth/pages/register/patient_register_page.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/admin/admin_home_page.dart';
// import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
// import 'package:ehr_app/home/patient/patient_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// class FirstScreen extends StatefulWidget {
//   const FirstScreen({super.key});

//   @override
//   State<FirstScreen> createState() => _FirstScreenState();
// }

// class _FirstScreenState extends State<FirstScreen> {
//   int selectedIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     _checkSavedSession();
//   }

//   Future<void> _checkSavedSession() async {
//     final savedUser = await AuthSession.getSavedUser();
//     if (savedUser == null) return;

//     final role = UserRole.values.firstWhere(
//       (e) => e.name == savedUser['role'],
//     );
//     final userId = savedUser['id']!;

//     Widget page;
//     switch (role) {
//       case UserRole.patient:
//         page = PatientMainScreen(patientId: userId);
//         break;
//       case UserRole.doctor:
//         page = DoctorMainScreen(doctorId: userId);
//         break;
//       case UserRole.admin:
//         page = AdminHomePage();
//         break;
//     }

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => page),
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';
//     final responsive = Responsive(context);

//     return Directionality(
//       textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         body: SafeArea(
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.symmetric(
//                       horizontal: responsive.w(12),
//                       vertical: responsive.h(12)),
//                   child: Align(
//                     alignment:
//                         isArabic ? Alignment.centerLeft : Alignment.centerRight,
//                     child: GestureDetector(
//                       onTap: () {
//                         LocaleHelper.toggleLanguage();
//                         setState(() {});
//                       },
//                       child: Text(
//                         isArabic ? 'English' : 'العربية',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: responsive.sp(14),
//                           color: AppTheme.primaryColor,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: responsive.h(0)),

//                 Image.asset(
//                   "images/logow.jpeg",
//                   height: responsive.h(120),
//                 ),

//                 SizedBox(height: responsive.h(20)),

//                 Container(
//                   margin:
//                       EdgeInsets.symmetric(horizontal: responsive.w(30)),
//                   padding: EdgeInsets.all(responsive.w(4)),
//                   decoration: BoxDecoration(
//                     color: Colors.blueGrey[50],
//                     borderRadius:
//                         BorderRadius.circular(responsive.w(40)),
//                   ),
//                   child: Row(
//                     children: [
//                       _buildTabButton(
//                         index: 0,
//                         title: LocaleHelper.tr('doctor'),
//                         icon: FontAwesomeIcons.userDoctor,
//                         responsive: responsive,
//                       ),
//                       _buildTabButton(
//                         index: 1,
//                         title: LocaleHelper.tr('patient'),
//                         icon: Icons.person,
//                         responsive: responsive,
//                       ),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 Text(
//                   selectedIndex == 0
//                       ? LocaleHelper.tr('signingDoctor')
//                       : LocaleHelper.tr('signingPatient'),
//                   style: TextStyle(
//                     fontSize: responsive.sp(14),
//                     fontWeight: FontWeight.w500,
//                     color: Colors.black54,
//                   ),
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 AnimatedSwitcher(
//                   duration: const Duration(milliseconds: 300),
//                   child: selectedIndex == 0
//                       ? LoginBasePage(
//                           key: const ValueKey(0),
//                           title: LocaleHelper.tr('doctor'),
//                           icon: Icons.medical_services,
//                           role: UserRole.doctor,
//                           registernextpage: DoctorRegisterPage(),
//                           hideAppBar: true,
//                         )
//                       : LoginBasePage(
//                           key: const ValueKey(1),
//                           title: LocaleHelper.tr('patient'),
//                           icon: Icons.person,
//                           role: UserRole.patient,
//                           registernextpage: PatientRegisterPage(),
//                           hideAppBar: true,
//                         ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTabButton({
//     required int index,
//     required String title,
//     required IconData icon,
//     required Responsive responsive,
//   }) {
//     bool isSelected = selectedIndex == index;

//     return Expanded(
//       child: GestureDetector(
//         onTap: () => setState(() => selectedIndex = index),
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           padding: EdgeInsets.symmetric(vertical: responsive.h(8)),
//           decoration: BoxDecoration(
//             gradient: isSelected
//                 ? const LinearGradient(
//                     colors: [Color(0xff2F80ED), Color(0xff56CCF2)],
//                   )
//                 : null,
//             borderRadius:
//                 BorderRadius.circular(responsive.w(40)),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 icon,
//                 size: responsive.sp(18),
//                 color: isSelected ? Colors.white : Colors.black54,
//               ),
//               SizedBox(width: responsive.w(8)),
//               Flexible(
//                 child: Text(
//                   title,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: responsive.sp(14),
//                     fontWeight: FontWeight.bold,
//                     color:
//                         isSelected ? Colors.white : Colors.black54,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }




















// import 'package:ehr_app/core/design_system/app_theme.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/auth/base/login_base_page.dart';
// import 'package:ehr_app/auth/pages/register/doctor_register_page.dart';
// import 'package:ehr_app/auth/pages/register/patient_register_page.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/admin/admin_home_page.dart';
// import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
// import 'package:ehr_app/home/patient/patient_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// class FirstScreen extends StatefulWidget {
//   const FirstScreen({super.key});

//   @override
//   State<FirstScreen> createState() => _FirstScreenState();
// }

// class _FirstScreenState extends State<FirstScreen> {
//   int selectedIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     _checkSavedSession();
//   }

//   Future<void> _checkSavedSession() async {
//     final savedUser = await AuthSession.getSavedUser();
//     if (savedUser == null) return;

//     final role = UserRole.values.firstWhere(
//       (e) => e.name == savedUser['role'],
//     );
//     final userId = savedUser['id']!;

//     Widget page;
//     switch (role) {
//       case UserRole.patient:
//         page = PatientMainScreen(patientId: userId);
//         break;
//       case UserRole.doctor:
//         page = DoctorMainScreen(doctorId: userId);
//         break;
//       case UserRole.admin:
//         page = AdminHomePage();
//         break;
//     }

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => page),
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';
//     final responsive = Responsive(context);

//     return Directionality(
//       textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         body: SafeArea(
//           child: SingleChildScrollView(
//             reverse: true,
//             child: Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.symmetric(
//                       horizontal: responsive.w(12),
//                       vertical: responsive.h(12)),
//                   child: Align(
//                     alignment:
//                         isArabic ? Alignment.centerLeft : Alignment.centerRight,
//                     child: GestureDetector(
//                       onTap: () {
//                         LocaleHelper.toggleLanguage();
//                         setState(() {});
//                       },
//                       child: Text(
//                         isArabic ? 'English' : 'العربية',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: responsive.sp(14),
//                           color: AppTheme.primaryColor,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: responsive.h(0)),

//                 Image.asset(
//                   "images/logow.jpeg",
//                   height: responsive.h(120),
//                 ),

//                 SizedBox(height: responsive.h(20)),

//                 Container(
//                   margin:
//                       EdgeInsets.symmetric(horizontal: responsive.w(30)),
//                   padding: EdgeInsets.all(responsive.w(4)),
//                   decoration: BoxDecoration(
//                     color: Colors.blueGrey[50],
//                     borderRadius:
//                         BorderRadius.circular(responsive.w(40)),
//                   ),
//                   child: Row(
//                     children: [
//                       _buildTabButton(
//                         index: 0,
//                         title: LocaleHelper.tr('doctor'),
//                         icon: FontAwesomeIcons.userDoctor,
//                         responsive: responsive,
//                       ),
//                       _buildTabButton(
//                         index: 1,
//                         title: LocaleHelper.tr('patient'),
//                         icon: Icons.person,
//                         responsive: responsive,
//                       ),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 Text(
//                   selectedIndex == 0
//                       ? LocaleHelper.tr('signingDoctor')
//                       : LocaleHelper.tr('signingPatient'),
//                   style: TextStyle(
//                     fontSize: responsive.sp(14),
//                     fontWeight: FontWeight.w500,
//                     color: Colors.black54,
//                   ),
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 AnimatedSwitcher(
//                   duration: const Duration(milliseconds: 300),
//                   child: selectedIndex == 0
//                       ? LoginBasePage(
//                           key: const ValueKey(0),
//                           title: LocaleHelper.tr('doctor'),
//                           icon: Icons.medical_services,
//                           role: UserRole.doctor,
//                           registernextpage: DoctorRegisterPage(),
//                           hideAppBar: true,
//                         )
//                       : LoginBasePage(
//                           key: const ValueKey(1),
//                           title: LocaleHelper.tr('patient'),
//                           icon: Icons.person,
//                           role: UserRole.patient,
//                           registernextpage: PatientRegisterPage(),
//                           hideAppBar: true,
//                         ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTabButton({
//     required int index,
//     required String title,
//     required IconData icon,
//     required Responsive responsive,
//   }) {
//     bool isSelected = selectedIndex == index;

//     return Expanded(
//       child: GestureDetector(
//         onTap: () => setState(() => selectedIndex = index),
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           padding: EdgeInsets.symmetric(vertical: responsive.h(8)),
//           decoration: BoxDecoration(
//             gradient: isSelected
//                 ? const LinearGradient(
//                     colors: [Color(0xff2F80ED), Color(0xff56CCF2)],
//                   )
//                 : null,
//             borderRadius:
//                 BorderRadius.circular(responsive.w(40)),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 icon,
//                 size: responsive.sp(18),
//                 color: isSelected ? Colors.white : Colors.black54,
//               ),
//               SizedBox(width: responsive.w(8)),
//               Flexible(
//                 child: Text(
//                   title,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: responsive.sp(14),
//                     fontWeight: FontWeight.bold,
//                     color:
//                         isSelected ? Colors.white : Colors.black54,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

















// import 'package:ehr_app/core/design_system/app_theme.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/auth/base/login_base_page.dart';
// import 'package:ehr_app/auth/pages/register/doctor_register_page.dart';
// import 'package:ehr_app/auth/pages/register/patient_register_page.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/admin/admin_home_page.dart';
// import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
// import 'package:ehr_app/home/patient/patient_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// class FirstScreen extends StatefulWidget {
//   const FirstScreen({super.key});

//   @override
//   State<FirstScreen> createState() => _FirstScreenState();
// }

// class _FirstScreenState extends State<FirstScreen> {
//   int selectedIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     _checkSavedSession();
//   }

//   Future<void> _checkSavedSession() async {
//     final savedUser = await AuthSession.getSavedUser();
//     if (savedUser == null) return;

//     final role = UserRole.values.firstWhere(
//       (e) => e.name == savedUser['role'],
//     );
//     final userId = savedUser['id']!;

//     Widget page;
//     switch (role) {
//       case UserRole.patient:
//         page = PatientMainScreen(patientId: userId);
//         break;
//       case UserRole.doctor:
//         page = DoctorMainScreen(doctorId: userId);
//         break;
//       case UserRole.admin:
//         page = AdminHomePage();
//         break;
//     }

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => page),
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';
//     final responsive = Responsive(context);

//     return Directionality(
//       textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         body: SafeArea(
//           child: LayoutBuilder(
//             builder: (context, constraints) => SingleChildScrollView(
//               reverse: true,
//               padding: EdgeInsets.zero,
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(minHeight: constraints.maxHeight),
//                 child: IntrinsicHeight(
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.symmetric(
//                             horizontal: responsive.w(12), vertical: responsive.h(12)),
//                         child: Align(
//                           alignment:
//                               isArabic ? Alignment.centerLeft : Alignment.centerRight,
//                           child: GestureDetector(
//                             onTap: () {
//                               LocaleHelper.toggleLanguage();
//                               setState(() {});
//                             },
//                             child: Text(
//                               isArabic ? 'English' : 'العربية',
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: responsive.sp(14),
//                                 color: AppTheme.primaryColor,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),

//                       SizedBox(height: responsive.h(0)),
//                       Image.asset(
//                         "images/logow.jpeg",
//                         height: responsive.h(100),
//                       ),
//                       SizedBox(height: responsive.h(15)),
//                       Container(
//                         margin: EdgeInsets.symmetric(horizontal: responsive.w(30)),
//                         padding: EdgeInsets.all(responsive.w(4)),
//                         decoration: BoxDecoration(
//                           color: Colors.blueGrey[50],
//                           borderRadius: BorderRadius.circular(responsive.w(40)),
//                         ),
//                         child: Row(
//                           children: [
//                             _buildTabButton(
//                               index: 0,
//                               title: LocaleHelper.tr('doctor'),
//                               icon: FontAwesomeIcons.userDoctor,
//                               responsive: responsive,
//                             ),
//                             _buildTabButton(
//                               index: 1,
//                               title: LocaleHelper.tr('patient'),
//                               icon: Icons.person,
//                               responsive: responsive,
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: responsive.h(12)),
//                       Text(
//                         selectedIndex == 0
//                             ? LocaleHelper.tr('signingDoctor')
//                             : LocaleHelper.tr('signingPatient'),
//                         style: TextStyle(
//                           fontSize: responsive.sp(14),
//                           fontWeight: FontWeight.w500,
//                           color: Colors.black54,
//                         ),
//                       ),
//                       SizedBox(height: responsive.h(12)),

//                       Expanded(
//                         child: AnimatedSwitcher(
//                           duration: const Duration(milliseconds: 300),
//                           child: selectedIndex == 0
//                               ? LoginBasePage(
//                                   key: const ValueKey(0),
//                                   title: LocaleHelper.tr('doctor'),
//                                   icon: Icons.medical_services,
//                                   role: UserRole.doctor,
//                                   registernextpage: DoctorRegisterPage(),
//                                   hideAppBar: true,
//                                 )
//                               : LoginBasePage(
//                                   key: const ValueKey(1),
//                                   title: LocaleHelper.tr('patient'),
//                                   icon: Icons.person,
//                                   role: UserRole.patient,
//                                   registernextpage: PatientRegisterPage(),
//                                   hideAppBar: true,
//                                 ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTabButton({
//     required int index,
//     required String title,
//     required IconData icon,
//     required Responsive responsive,
//   }) {
//     bool isSelected = selectedIndex == index;
//     return Expanded(
//       child: GestureDetector(
//         onTap: () => setState(() => selectedIndex = index),
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           padding: EdgeInsets.symmetric(vertical: responsive.h(8)),
//           decoration: BoxDecoration(
//             gradient: isSelected
//                 ? const LinearGradient(
//                     colors: [Color(0xff2F80ED), Color(0xff56CCF2)],
//                   )
//                 : null,
//             borderRadius: BorderRadius.circular(responsive.w(40)),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 icon,
//                 size: responsive.sp(18),
//                 color: isSelected ? Colors.white : Colors.black54,
//               ),
//               SizedBox(width: responsive.w(8)),
//               Flexible(
//                 child: Text(
//                   title,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: responsive.sp(14),
//                     fontWeight: FontWeight.bold,
//                     color: isSelected ? Colors.white : Colors.black54,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }




