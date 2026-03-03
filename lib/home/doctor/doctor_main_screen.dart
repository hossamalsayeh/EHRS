
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'pages/dashboard/pages/doctor_dashboard_page.dart';
import 'pages/appointments/pages/doctor_appointments_page.dart';
import 'pages/medical_records/pages/doctor_medical_records_page.dart';
import 'pages/more/pages/doctor_more_page.dart';
import 'widgets/doctor_bottom_nav.dart';

class DoctorMainScreen extends StatefulWidget {
  final String doctorId;

  const DoctorMainScreen({super.key, required this.doctorId});

  @override
  State<DoctorMainScreen> createState() => _DoctorMainScreenState();
}

class _DoctorMainScreenState extends State<DoctorMainScreen> {
  int _currentIndex = 0;

  late final Map<String, dynamic>? doctor;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    doctor = FakeDoctorsService.getDoctorById(widget.doctorId);

    _pages = [
      DoctorDashboardPage(doctorId: widget.doctorId),
      DoctorAppointmentsPage(doctorId: widget.doctorId),
      DoctorMedicalRecordsPage(doctorId: widget.doctorId),
      DoctorMorePage(doctorId: widget.doctorId),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: DoctorBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}





