
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/cubits/patient/patient_dashboard_cubit.dart';
import 'package:ehr_app/cubits/patient/patient_dashboard_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/dashboard_header.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_signs_grid.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/upcoming_appointment_card.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/recent_visits_section.dart';
import '../../appointments/pages/patient_appointments_page.dart';

class PatientDashboardPage extends StatelessWidget {
  final String patientId;
  const PatientDashboardPage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return BlocBuilder<PatientDashboardCubit, PatientDashboardState>(
      builder: (context, state) {
        if (state is PatientDashboardLoading ||
            state is PatientDashboardInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is PatientDashboardError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () =>
                      context.read<PatientDashboardCubit>().load(),
                  child: Text(LocaleHelper.tr('retry')),
                ),
              ],
            ),
          );
        }

        if (state is! PatientDashboardLoaded) return const SizedBox();

        final patient = state.patient;
        final vitals = state.vitals;
        final upcoming = state.upcomingAppointment;
        final recentVisits = state.recentVisits;

        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                LocaleHelper.tr('dashboard'),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: responsive.sp(22),
                ),
              ),
            ),
            body: RefreshIndicator(
              onRefresh: () =>
                  context.read<PatientDashboardCubit>().load(),
              child: SafeArea(
                child: ListView(
                  padding: EdgeInsets.all(responsive.w(16)),
                  children: [
                    DashboardHeader(patient: patient),
                    SizedBox(height: responsive.h(16)),

                    VitalSignsGrid(
                      patientId: patientId,
                      vitals: vitals,
                      heightCm: patient.heightCm,
                      weightKg: patient.weightKg,
                      bloodType: patient.bloodType,
                    ),
                    SizedBox(height: responsive.h(12)),

                    Text(
                      LocaleHelper.tr('upcoming_appointment'),
                      style: TextStyle(
                        fontSize: responsive.sp(13),
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: responsive.h(8)),

                    upcoming != null
                        ? UpcomingAppointmentCard(
                            doctorName: upcoming.doctorName,
                            date: upcoming.date,
                            onViewAll: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => MultiBlocProvider(
                                    providers: [
                                      BlocProvider.value(
                                        value: context.read<AppointmentsCubit>(),
                                      ),
                                      BlocProvider.value(
                                        value: context.read<PatientDashboardCubit>(),
                                      ),
                                    ],
                                    child: PatientAppointmentsPage(
                                        patientId: patientId),
                                  ),
                                ),
                              );
                            },
                          )
                        : _emptyCard(
                            icon: Icons.event_busy,
                            text: LocaleHelper.tr(
                                'no_upcoming_appointments'),
                            responsive: responsive,
                          ),

                    SizedBox(height: responsive.h(12)),

                    Text(
                      LocaleHelper.tr('recent_visits'),
                      style: TextStyle(
                        fontSize: responsive.sp(13),
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: responsive.h(10)),

                    RecentVisitsSection(recentVisits: recentVisits),
                    SizedBox(height: responsive.h(20)),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _emptyCard({
    required IconData icon,
    required String text,
    required Responsive responsive,
  }) {
    return Container(
      padding: EdgeInsets.all(responsive.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(responsive.w(16)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: responsive.w(24)),
          SizedBox(width: responsive.w(10)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                  color: Colors.grey, fontSize: responsive.sp(14)),
            ),
          ),
        ],
      ),
    );
  }
}










