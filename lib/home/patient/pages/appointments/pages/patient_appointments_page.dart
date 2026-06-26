import 'dart:ui' as ui;
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/cubits/patient/patient_dashboard_cubit.dart';
import 'package:ehr_app/home/patient/pages/appointments/pages/doctor_public_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/home/patient/pages/appointments/widgets/appointment_card.dart';
import 'patient_booking_page.dart';

class PatientAppointmentsPage extends StatefulWidget {
  final String patientId;
  const PatientAppointmentsPage({super.key, required this.patientId});

  @override
  State<PatientAppointmentsPage> createState() =>
      _PatientAppointmentsPageState();
}

class _PatientAppointmentsPageState extends State<PatientAppointmentsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _buttonController;
  late Animation<double> _buttonScale;

  @override
  void initState() {
    super.initState();

    context.read<AppointmentsCubit>().loadPatientAppointments(widget.patientId);

    _buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.9,
      upperBound: 1.0,
      value: 1.0,
    );

    _buttonScale = CurvedAnimation(
      parent: _buttonController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _buttonController.dispose();
    super.dispose();
  }

  String _localizedReason(String serverText) {
    final entry = AppLookupTables.reasons.entries.firstWhere(
      (e) => e.value['en'] == serverText || e.value['ar'] == serverText,
      orElse: () => MapEntry('', {'en': serverText, 'ar': serverText}),
    );
    return LocaleHelper.isRTL() ? entry.value['ar']! : entry.value['en']!;
  }

  void _openDoctorProfile(AppointmentModel item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DoctorPublicProfilePage(
          doctor: item.toDoctorProfileMap(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final buttonSize = r.sp(60);

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              elevation: 0,
              title: Text(
                LocaleHelper.tr('appointments'),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: r.sp(22),
                ),
              ),
              iconTheme: IconThemeData(color: Colors.black, size: r.sp(24)),
            ),
            floatingActionButton: ScaleTransition(
              scale: _buttonScale,
              child: _buildAddButton(r, buttonSize),
            ),
            body: Padding(
              padding: EdgeInsets.all(r.w(16)),
              child: BlocBuilder<AppointmentsCubit, AppointmentsState>(
                builder: (context, state) {
                  if (state is AppointmentsLoading) {
                    return Center(
                      child: CircularProgressIndicator(strokeWidth: r.w(2.5)),
                    );
                  }

                  if (state is AppointmentsError) {
                    return Center(child: Text(state.message));
                  }

                  if (state is AppointmentsLoaded) {
                    final upcoming = state.upcoming;
                    final past = state.past;

                    if (upcoming.isEmpty && past.isEmpty) {
                      return Center(
                        child: Text(
                          LocaleHelper.tr('no_appointments'),
                          style: TextStyle(
                            fontSize: r.sp(16),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }

                    return ListView(
                      children: [
                        ...upcoming.map((item) {
                          final canCancel =
                              item.status == AppointmentStatus.pending;
                          return AppointmentCard(
                            doctorId: item.doctorId,
                            doctorName: item.doctorName,
                            doctorProfilePicture: item.doctorProfilePicture,
                            hospital: null,
                            specialty: null,
                            date: item.date,
                            reason: _localizedReason(item.reasonForVisit),
                            canCancel: canCancel,
                            onDoctorTap: () => _openDoctorProfile(item),
                            onCancel: canCancel
                                ? () => context
                                    .read<AppointmentsCubit>()
                                    .cancelAppointment(
                                      appointmentId: item.appointmentId,
                                      patientId: widget.patientId,
                                    )
                                : null,
                          );
                        }),
                        if (upcoming.isNotEmpty && past.isNotEmpty)
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: r.h(20)),
                            child: Divider(
                              thickness: r.w(1.2),
                              color: Colors.grey.shade300,
                            ),
                          ),
                        ...past.map(
                          (item) => AppointmentCard(
                            doctorId: item.doctorId,
                            doctorName: item.doctorName,
                            doctorProfilePicture: item.doctorProfilePicture,
                            hospital: null,
                            specialty: null,
                            date: item.date,
                            reason: _localizedReason(item.reasonForVisit),
                            canCancel: false,
                            onDoctorTap: () => _openDoctorProfile(item),
                            onCancel: null,
                          ),
                        ),
                      ],
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAddButton(Responsive r, double size) {
    return GestureDetector(
      onTapDown: (_) => _buttonController.reverse(),
      onTapUp: (_) async {
        _buttonController.forward();

        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MultiBlocProvider(
              providers: [
                BlocProvider.value(value: context.read<AppointmentsCubit>()),
                BlocProvider.value(
                  value: context.read<PatientDashboardCubit>(),
                ),
              ],
              child: PatientBookingPage(patientId: widget.patientId),
            ),
          ),
        );

        if (mounted) {
          context.read<PatientDashboardCubit>().load();
        }
      },
      onTapCancel: () => _buttonController.forward(),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.35),
              blurRadius: r.w(12),
              offset: Offset(0, r.h(5)),
            ),
          ],
        ),
        child: Center(
          child: Icon(Icons.add, color: Colors.white, size: r.sp(30)),
        ),
      ),
    );
  }
}
