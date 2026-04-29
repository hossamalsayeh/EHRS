
import 'package:ehr_app/cubits/search/medical_history_search_cubit.dart';
import 'package:ehr_app/cubits/search/search_ssn_cubit.dart';
import 'package:ehr_app/cubits/search/search_ssn_state.dart';
import 'package:ehr_app/cubits/search/surgery_search_cubit.dart';
import 'package:ehr_app/cubits/surgeries/surgeries_cubit.dart';
import 'package:ehr_app/cubits/medical_records/medical_records_cubit.dart';
import 'package:ehr_app/cubits/dashboard/doctor_dashboard_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';

import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
import 'package:ehr_app/cubits/doctor/doctor_cubit.dart';

import 'pages/dashboard/pages/doctor_dashboard_page.dart';
import 'pages/appointments/pages/doctor_appointments_page.dart';
import 'pages/medical_history/medical_history_home_page.dart';
import 'pages/search/pages/search/pages/patient_search_page.dart';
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

  late final AppointmentsCubit _appointmentsCubit;
  late final DoctorCubit _doctorCubit;
  late final SurgeriesCubit _surgeriesCubit;
  late final SearchSsnCubit _searchSsnCubit;
  late final MedicalHistorySearchCubit _medicalHistorySearchCubit;
  late final SurgerySearchCubit _surgerySearchCubit;
  late final MedicalRecordsCubit _medicalRecordsCubit;

  late final DoctorDashboardCubit _doctorDashboardCubit;

  @override
  void initState() {
    super.initState();

    _appointmentsCubit =
        AppointmentsCubit(PatientAppointmentsService());

    _doctorCubit = DoctorCubit()..loadDoctor(widget.doctorId);

    _surgeriesCubit = SurgeriesCubit();
    _searchSsnCubit = SearchSsnCubit();
    _medicalHistorySearchCubit = MedicalHistorySearchCubit();
    _surgerySearchCubit = SurgerySearchCubit();

    _medicalRecordsCubit =
        MedicalRecordsCubit(MedicalRecordsService())
          ..loadDoctorRecords(widget.doctorId);

    
    _doctorDashboardCubit =
        DoctorDashboardCubit(PatientAppointmentsService())
          ..loadTodayDashboard();

    _searchSsnCubit.loadSavedSsn().then((_) {
      final state = _searchSsnCubit.state;
      if (state is SearchSsnSet) {
        _medicalHistorySearchCubit.search(state.ssn);
        _surgerySearchCubit.search(state.ssn);
      }
    });
  }

  @override
  void dispose() {
    _appointmentsCubit.close();
    _doctorCubit.close();
    _surgeriesCubit.close();
    _searchSsnCubit.close();
    _medicalHistorySearchCubit.close();
    _surgerySearchCubit.close();
    _medicalRecordsCubit.close();

    _doctorDashboardCubit.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _appointmentsCubit),
        BlocProvider.value(value: _doctorCubit),
        BlocProvider.value(value: _surgeriesCubit),
        BlocProvider.value(value: _searchSsnCubit),
        BlocProvider.value(value: _medicalHistorySearchCubit),
        BlocProvider.value(value: _surgerySearchCubit),
        BlocProvider.value(value: _medicalRecordsCubit),

        BlocProvider.value(value: _doctorDashboardCubit),
      ],
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: [
            DoctorDashboardPage(doctorId: widget.doctorId),
            DoctorAppointmentsPage(doctorId: widget.doctorId),
            const PatientSearchPage(),
            MedicalHistoryHomePage(doctorId: widget.doctorId),
            DoctorMorePage(doctorId: widget.doctorId),
          ],
        ),
        bottomNavigationBar: DoctorBottomNav(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
        ),
      ),
    );
  }
}

