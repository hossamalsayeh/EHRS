
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/home/doctor/pages/appointments/widgets/appointments_filter_tabs.dart';
import 'package:ehr_app/home/doctor/pages/appointments/widgets/doctor_appointment_card.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';

import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';

class DoctorAppointmentsPage extends StatefulWidget {
  final String doctorId;

  const DoctorAppointmentsPage({super.key, required this.doctorId});

  @override
  State<DoctorAppointmentsPage> createState() =>
      _DoctorAppointmentsPageState();
}

class _DoctorAppointmentsPageState
    extends State<DoctorAppointmentsPage>
    with AutomaticKeepAliveClientMixin {
  final _service = PatientAppointmentsService();

  List<AppointmentModel> _appointments = [];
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

    final data =
        await _service.getAppointmentsByDoctorId(widget.doctorId);

    setState(() {
      _appointments = data;
      _isLoading = false;
    });
  }

  void _markAppointmentCompleted(String id) {
    setState(() {
      final index =
          _appointments.indexWhere((a) => a.appointmentId == id);

      if (index != -1) {
        _appointments[index] = _appointments[index]
            .copyWith(status: AppointmentStatus.completed);
      }
    });
  }

  String localizedReason(String serverText) {
    final match = AppLookupTables.reasons.entries.firstWhere(
      (e) =>
          e.value['en'] == serverText ||
          e.value['ar'] == serverText,
      orElse: () => MapEntry(
        'unknown',
        {'en': serverText, 'ar': serverText},
      ),
    );

    return LocaleHelper.isRTL()
        ? match.value['ar']!
        : match.value['en']!;
  }

  List<AppointmentModel> get _filteredAppointments {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return _appointments.where((a) {
      final appointmentDate =
          DateTime(a.date.year, a.date.month, a.date.day);

      final isUpcoming = _selectedTab == 0
          ? !appointmentDate.isBefore(today)
          : appointmentDate.isBefore(today);

      if (!isUpcoming) return false;

      if (_searchQuery.isEmpty) return true;

      final PatientModel? patient =
          FakePatientsService.getPatientById(a.patientId);

      final patientName = patient?.name ?? '';
      final patientId = a.patientId;

      return patientName
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          patientId
              .toLowerCase()
              .contains(_searchQuery.toLowerCase());
    }).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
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
                    SizedBox(height: responsive.h(8)),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: responsive.w(16),
                      ),
                      child: AppointmentsFilterTabs(
                        selectedIndex: _selectedTab,
                        onChanged: (index) =>
                            setState(() => _selectedTab = index),
                        isCompact: true,
                      ),
                    ),

                    SizedBox(height: responsive.h(4)),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: responsive.w(16),
                        vertical: responsive.h(8),
                      ),
                      child: SizedBox(
                        height: responsive.h(42),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText:
                                LocaleHelper.tr("searchByNameOrId"),
                            prefixIcon: Icon(
                              Icons.search,
                              size: responsive.sp(20),
                            ),
                            filled: true,
                            fillColor: Colors.grey.shade200,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                responsive.w(12),
                              ),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal: responsive.w(12),
                            ),
                          ),
                          style: TextStyle(
                            fontSize: responsive.sp(14),
                          ),
                          onChanged: (value) =>
                              setState(() => _searchQuery = value),
                        ),
                      ),
                    ),

                    SizedBox(height: responsive.h(8)),

                    Expanded(
                      child: _filteredAppointments.isEmpty
                          ? Center(
                              child: Text(
                                LocaleHelper.tr(
                                    "noAppointmentsFound"),
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: responsive.sp(14),
                                ),
                              ),
                            )
                          : ListView.builder(
                              padding: EdgeInsets.symmetric(
                                horizontal: responsive.w(16),
                                vertical: responsive.h(8),
                              ),
                              itemCount:
                                  _filteredAppointments.length,
                              itemBuilder: (context, index) {
                                final appt =
                                    _filteredAppointments[index];

                                /// 🔥 أهم سطر (الترجمة رجعت)
                                final localizedAppt = appt.copyWith(
                                  reasonForVisit:
                                      localizedReason(
                                          appt.reasonForVisit),
                                );

                                return TweenAnimationBuilder<double>(
                                  tween:
                                      Tween(begin: 0, end: 1),
                                  duration: Duration(
                                    milliseconds:
                                        300 + index * 80,
                                  ),
                                  builder:
                                      (context, value, child) {
                                    return Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(
                                          0,
                                          responsive.h(20) *
                                              (1 - value),
                                        ),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: DoctorAppointmentCard(
                                    key: ValueKey(
                                      appt.appointmentId,
                                    ),
                                    appointment: localizedAppt,
                                    onStatusChanged: () =>
                                        _markAppointmentCompleted(
                                      appt.appointmentId,
                                    ),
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















