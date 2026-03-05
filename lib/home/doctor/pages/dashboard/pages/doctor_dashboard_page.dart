
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import '../widgets/dashboard_search_bar.dart';
import '../widgets/dashboard_stats_card.dart';
import '../widgets/dashboard_today_list.dart';
import '../widgets/dashboard_doctor_card.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DoctorDashboardPage extends StatefulWidget {
  final String doctorId;

  const DoctorDashboardPage({super.key, required this.doctorId});

  @override
  State<DoctorDashboardPage> createState() => _DoctorDashboardPageState();
}

class _DoctorDashboardPageState extends State<DoctorDashboardPage> {
  final _service = PatientAppointmentsService();
  List<Map<String, dynamic>> _todayAppointments = [];
  bool _isLoading = true;
  String _searchQuery = '';
  late Map<String, dynamic> _doctorData;

  @override
  void initState() {
    super.initState();
    _loadDoctorData();
    _loadTodayAppointments();
  }

  void _loadDoctorData() {
    _doctorData = FakeDoctorsService.getDoctorById(widget.doctorId)!;
  }

  Future<void> _loadTodayAppointments() async {
    setState(() => _isLoading = true);

    final data = await _service.getAppointmentsByDoctorId(widget.doctorId);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final filtered = data.where((a) {
      final date = DateTime.tryParse(a['AppointmentDate'] ?? '');
      if (date == null) return false;
      final appointmentDate = DateTime(date.year, date.month, date.day);
      return appointmentDate.isAtSameMomentAs(today);
    }).toList();

    if (!mounted) return;

    setState(() {
      _todayAppointments = filtered;
      _isLoading = false;
    });
  }

  List<Map<String, dynamic>> get _activeAppointments =>
      _todayAppointments.where((a) => a['IsCanceled'] != true).toList();

  List<Map<String, dynamic>> get _filteredAppointments {
    if (_searchQuery.isEmpty) return _todayAppointments;

    return _todayAppointments.where((a) {
      final patient = FakePatientsService.getPatientById(a['PatientId']);
      final name = patient?['name'] ?? '';
      final id = a['PatientId'] ?? '';
      return name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          id.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  int get completedCount =>
      _activeAppointments.where((e) => e['Status'] == 1).length;

  int get waitingCount =>
      _activeAppointments.where((e) => e['Status'] == 0).length;

  void _refreshTodayAppointments() {
    _loadTodayAppointments();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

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
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.only(bottom: responsive.h(16)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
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
                              padding: EdgeInsets.symmetric(horizontal: responsive.w(16)),
                              child: DashboardSearchBar(
                                onChanged: (value) {
                                  setState(() => _searchQuery = value);
                                },
                                responsive: responsive,
                              ),
                            ),
                            SizedBox(height: responsive.h(12)),
                            DashboardTodayList(
                              appointments: _filteredAppointments,
                              responsive: responsive,
                              onAppointmentChanged: _refreshTodayAppointments,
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


















