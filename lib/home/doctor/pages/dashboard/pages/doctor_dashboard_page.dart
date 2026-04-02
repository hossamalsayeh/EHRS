
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/doctor_model.dart';
import '../widgets/dashboard_search_bar.dart';
import '../widgets/dashboard_stats_card.dart';
import '../widgets/dashboard_today_list.dart';
import '../widgets/dashboard_doctor_card.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DoctorDashboardPage extends StatefulWidget {
  final String doctorId;

  const DoctorDashboardPage({super.key, required this.doctorId});

  @override
  State<DoctorDashboardPage> createState() =>
      _DoctorDashboardPageState();
}

class _DoctorDashboardPageState extends State<DoctorDashboardPage> {
  final _service = PatientAppointmentsService();

  List<AppointmentModel> _todayAppointments = [];
  bool _isLoading = true;

  String _searchQuery = '';

  DoctorModel? _doctorData;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadDoctorData();
      _loadTodayAppointments();
    });
  }

  void _loadDoctorData() {
    final doctor =
        FakeDoctorsService.getDoctorById(widget.doctorId);

    if (!mounted) return;

    setState(() {
      _doctorData = doctor;
    });
  }

  Future<void> _loadTodayAppointments() async {
    setState(() => _isLoading = true);

    final data =
        await _service.getAppointmentsByDoctorId(widget.doctorId);

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final filtered = data.where((a) {
      final appointmentDate =
          DateTime(a.date.year, a.date.month, a.date.day);

      return appointmentDate.isAtSameMomentAs(today);
    }).toList();

    if (!mounted) return;

    setState(() {
      _todayAppointments = filtered;
      _isLoading = false;
    });
  }

  List<AppointmentModel> get _activeAppointments =>
      _todayAppointments.where((a) => !a.isCanceled).toList();

  List<AppointmentModel> get _filteredAppointments {
    if (_searchQuery.isEmpty) return _todayAppointments;

    return _todayAppointments.where((a) {
      final patient =
          FakePatientsService.getPatientById(a.patientId);

      final name = patient?.name ?? '';
      final id = a.patientId;

      return name
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          id.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  int get completedCount =>
      _activeAppointments
          .where((e) =>
              e.status == AppointmentStatus.completed)
          .length;

  int get waitingCount =>
      _activeAppointments
          .where((e) =>
              e.status == AppointmentStatus.pending)
          .length;

  void _refreshTodayAppointments() {
    _loadTodayAppointments();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    final doctor = _doctorData ??
        FakeDoctorsService.getDoctorById(widget.doctorId);

    if (doctor == null) {
      return Scaffold(
        body: Center(
          child: Text(
            LocaleHelper.tr("doctor_not_found"),
            style: TextStyle(
              fontSize: responsive.sp(16),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: Text(
            LocaleHelper.tr("dashboard"),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: responsive.sp(22),
            ),
          ),
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: _loadTodayAppointments,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        physics:
                            const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.only(
                          bottom: responsive.h(16),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.stretch,
                          children: [
                            DashboardDoctorCard(
                              doctorId: widget.doctorId,
                              onDataChanged: _loadDoctorData,
                              responsive: responsive,
                            ),

                            DashboardStatsCard(
                              total: _todayAppointments.length,
                              completed: completedCount,
                              waiting: waitingCount,
                              responsive: responsive,
                            ),

                            SizedBox(height: responsive.h(8)),

                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: responsive.w(16),
                              ),
                              child: DashboardSearchBar(
                                onChanged: (value) {
                                  setState(() {
                                    _searchQuery = value;
                                  });
                                },
                                responsive: responsive,
                              ),
                            ),

                            SizedBox(height: responsive.h(12)),

                            DashboardTodayList(
                              appointments: _filteredAppointments,
                              responsive: responsive,
                              onAppointmentChanged:
                                  _refreshTodayAppointments,
                            ),
                          ],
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





















