
// DoctorAppointmentsPage.dart (Fixed)
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/home/doctor/pages/appointments/widgets/appointments_filter_tabs.dart';
import 'package:ehr_app/home/doctor/pages/appointments/widgets/doctor_appointment_card.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class DoctorAppointmentsPage extends StatefulWidget {
  final String doctorId;

  const DoctorAppointmentsPage({super.key, required this.doctorId});

  @override
  State<DoctorAppointmentsPage> createState() => _DoctorAppointmentsPageState();
}

class _DoctorAppointmentsPageState extends State<DoctorAppointmentsPage>
    with AutomaticKeepAliveClientMixin {
  final _service = PatientAppointmentsService();

  List<Map<String, dynamic>> _appointments = [];
  bool _isLoading = true;
  int _selectedTab = 0; 
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadAppointments();
  }

  @override
  bool get wantKeepAlive => true;

  Future<void> _loadAppointments() async {
    setState(() => _isLoading = true);
    final data = await _service.getAppointmentsByDoctorId(widget.doctorId);

    setState(() {
      _appointments = data;
      _isLoading = false;
    });
  }

  void _markAppointmentCompleted(String id) {
    final index = _appointments.indexWhere((a) => a['AppointmentId'] == id);
    if (index != -1) {
      setState(() {
        _appointments[index]['Status'] = 1;
      });
    }
  }

  List<Map<String, dynamic>> get _filteredAppointments {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return _appointments.where((a) {
      final date = DateTime.tryParse(a['AppointmentDate'] ?? '');
      if (date == null) return false;

      final appointmentDate = DateTime(date.year, date.month, date.day);

      bool tabFilter = _selectedTab == 0
          ? appointmentDate.isAtSameMomentAs(today) || appointmentDate.isAfter(today)
          : appointmentDate.isBefore(today);

      if (!tabFilter) return false;

      if (_searchQuery.isEmpty) return true;

      final patient = FakePatientsService.getPatientById(a['PatientId']);
      final patientName = patient?['name'] ?? '';
      final patientId = a['PatientId'] ?? '';

      return patientName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          patientId.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList()
      ..sort((a, b) {
        final dateA = DateTime.tryParse(a['AppointmentDate'] ?? '') ?? DateTime.now();
        final dateB = DateTime.tryParse(b['AppointmentDate'] ?? '') ?? DateTime.now();
        return dateA.compareTo(dateB);
      });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final responsive = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            LocaleHelper.tr("appointmentsPageTitle"),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: responsive.sp(22),
            ),
          ),
        ),
        body: _isLoading
            ? Center(
                child: SizedBox(
                  width: responsive.w(30),
                  height: responsive.w(30),
                  child: const CircularProgressIndicator(),
                ),
              )
            : RefreshIndicator(
                onRefresh: _loadAppointments,
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: responsive.w(16), vertical: responsive.h(8)),
                      child: SizedBox(
                        height: responsive.h(42),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: LocaleHelper.tr("searchByNameOrId"),
                            prefixIcon: Icon(Icons.search, size: responsive.sp(20)),
                            filled: true,
                            fillColor: Colors.grey.shade200,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(responsive.w(12)),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 0, horizontal: responsive.w(12)),
                          ),
                          style: TextStyle(fontSize: responsive.sp(14)),
                          onChanged: (value) => setState(() => _searchQuery = value),
                        ),
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: responsive.w(16)),
                      child: AppointmentsFilterTabs(
                        selectedIndex: _selectedTab,
                        onChanged: (index) => setState(() => _selectedTab = index),
                        isCompact: true,
                      ),
                    ),

                    SizedBox(height: responsive.h(8)),

                    Expanded(
                      child: _filteredAppointments.isEmpty
                          ? Center(
                              child: Text(
                                LocaleHelper.tr("noAppointmentsFound"),
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: responsive.sp(14),
                                ),
                              ),
                            )
                          : ListView.builder(
                              padding: EdgeInsets.symmetric(
                                  horizontal: responsive.w(16),
                                  vertical: responsive.h(8)),
                              itemCount: _filteredAppointments.length,
                              itemBuilder: (context, index) {
                                final appt = _filteredAppointments[index];
                                return TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0, end: 1),
                                  duration: Duration(milliseconds: 300 + index * 80),
                                  builder: (context, value, child) {
                                    return Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(0, responsive.h(20) * (1 - value)),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: DoctorAppointmentCard(
                                    key: ValueKey(appt['AppointmentId']),
                                    appointment: appt,
                                    onStatusChanged: () =>
                                        _markAppointmentCompleted(appt['AppointmentId']),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}







