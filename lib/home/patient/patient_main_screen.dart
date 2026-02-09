import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_dashboard_page.dart';
import 'package:flutter/material.dart';
import 'pages/appointments/pages/patient_appointments_page.dart';
import 'pages/medical/medical_home_page.dart';
import 'pages/more/pages/patient_more_page.dart';
import 'widgets/patient_bottom_nav.dart';

class PatientMainScreen extends StatefulWidget {
  const PatientMainScreen({super.key});

  @override
  State<PatientMainScreen> createState() => _PatientMainScreenState();
}

class _PatientMainScreenState extends State<PatientMainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    PatientDashboardPage(),
    const PatientAppointmentsPage(),
    const MedicalHomePage(),
    const PatientMorePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: PatientBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}











