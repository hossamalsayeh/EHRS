import 'package:flutter/material.dart';

import 'pages/dashboard/pages/doctor_dashboard_page.dart';
import 'pages/appointments/pages/doctor_appointments_page.dart';
import 'pages/medical_records/pages/doctor_medical_records_page.dart';
import 'pages/more/pages/doctor_more_page.dart';
import 'widgets/doctor_bottom_nav.dart';

class DoctorMainScreen extends StatefulWidget {
  const DoctorMainScreen({super.key});

  @override
  State<DoctorMainScreen> createState() => _DoctorMainScreenState();
}

class _DoctorMainScreenState extends State<DoctorMainScreen> {
  int _currentIndex = 0;

  // كل الصفحات تبقى جزء من البوتوم بار
  final List<Widget> _pages = const [
    DoctorDashboardPage(),
    DoctorAppointmentsPage(),
    DoctorMedicalRecordsPage(),
    DoctorMorePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: DoctorBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index); // كل الزرار يغير الصفحة عادي
        },
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// import 'pages/dashboard/pages/doctor_dashboard_page.dart';
// import 'pages/appointments/pages/doctor_appointments_page.dart';
// import 'pages/medical_records/pages/doctor_medical_records_page.dart';
// import 'pages/profile/pages/doctor_profile_page.dart';
// import 'pages/more/pages/doctor_more_page.dart';
// import 'widgets/doctor_bottom_nav.dart';

// class DoctorMainScreen extends StatefulWidget {
//   const DoctorMainScreen({super.key});

//   @override
//   State<DoctorMainScreen> createState() => _DoctorMainScreenState();
// }

// class _DoctorMainScreenState extends State<DoctorMainScreen> {
//   int _currentIndex = 0;

//   final List<Widget> _pages = const [
//     DoctorDashboardPage(),
//     DoctorAppointmentsPage(),
//     DoctorMedicalRecordsPage(),
//     DoctorProfilePage(),
//     DoctorMorePage(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_currentIndex],
//       bottomNavigationBar: DoctorBottomNav(
//         currentIndex: _currentIndex,
//         onTap: (index) {
//           setState(() => _currentIndex = index);
//         },
//       ),
//     );
//   }
// }
