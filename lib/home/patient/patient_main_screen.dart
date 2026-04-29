
import 'package:ehr_app/core/services/patient/patient_dashboard_service.dart';
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
import 'package:ehr_app/cubits/medical_history/medical_history_cubit.dart';
import 'package:ehr_app/cubits/medical_records/medical_records_cubit.dart';
import 'package:ehr_app/cubits/patient/patient_dashboard_cubit.dart';
import 'package:ehr_app/cubits/surgeries/surgeries_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
import 'package:ehr_app/cubits/patient/patient_cubit.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_dashboard_page.dart';
import 'pages/appointments/pages/patient_appointments_page.dart';
import 'pages/medical/medical_home_page.dart';
import 'pages/more/pages/patient_more_page.dart';
import 'widgets/patient_bottom_nav.dart';

class PatientMainScreen extends StatefulWidget {
  final String patientId;
  const PatientMainScreen({super.key, required this.patientId});

  @override
  State<PatientMainScreen> createState() => _PatientMainScreenState();
}

class _PatientMainScreenState extends State<PatientMainScreen> {
  int _currentIndex = 0;

  late final AppointmentsCubit _appointmentsCubit;
  late final PatientCubit _patientCubit;
  late final MedicalRecordsCubit _medicalRecordsCubit;
  late final MedicalHistoryCubit _medicalHistoryCubit;
  late final SurgeriesCubit _surgeriesCubit;
  late final PatientDashboardCubit _dashboardCubit;

  @override
  void initState() {
    super.initState();
    _appointmentsCubit = AppointmentsCubit(PatientAppointmentsService())
      ..loadPatientAppointments(widget.patientId);
    _patientCubit = PatientCubit()..loadPatient(widget.patientId);
    _medicalRecordsCubit = MedicalRecordsCubit(MedicalRecordsService());
    _medicalHistoryCubit = MedicalHistoryCubit()..load();
    _surgeriesCubit = SurgeriesCubit()..loadForPatient();
    _dashboardCubit = PatientDashboardCubit(
      dashboardService: PatientDashboardService(),
      profileService: PatientProfileService(),
    )..load();
  }

  @override
  void dispose() {
    _appointmentsCubit.close();
    _patientCubit.close();
    _medicalRecordsCubit.close();
    _medicalHistoryCubit.close();
    _surgeriesCubit.close();
    _dashboardCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _appointmentsCubit),
        BlocProvider.value(value: _patientCubit),
        BlocProvider.value(value: _medicalRecordsCubit),
        BlocProvider.value(value: _medicalHistoryCubit),
        BlocProvider.value(value: _surgeriesCubit),
        BlocProvider.value(value: _dashboardCubit),
      ],
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: [
            PatientDashboardPage(patientId: widget.patientId),
            PatientAppointmentsPage(patientId: widget.patientId),
            MedicalHomePage(patientId: widget.patientId),
            PatientMorePage(patientId: widget.patientId),
          ],
        ),
        bottomNavigationBar: PatientBottomNav(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
        ),
      ),
    );
  }
}

