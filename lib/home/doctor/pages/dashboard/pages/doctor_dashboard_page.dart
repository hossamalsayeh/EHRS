
import 'package:ehr_app/cubits/dashboard/doctor_dashboard_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/cubits/doctor/doctor_cubit.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

import '../widgets/dashboard_search_bar.dart';
import '../widgets/dashboard_stats_card.dart';
import '../widgets/dashboard_today_list.dart';
import '../widgets/dashboard_doctor_card.dart';

class DoctorDashboardPage extends StatefulWidget {
  final String doctorId;
  const DoctorDashboardPage({super.key, required this.doctorId});

  @override
  State<DoctorDashboardPage> createState() => _DoctorDashboardPageState();
}

class _DoctorDashboardPageState extends State<DoctorDashboardPage> {
  String _searchQuery = '';

  List<AppointmentModel> _todayAppointments = [];
  int _waitingCount = 0;
  int _completedCount = 0;
  int _cancelledCount = 0;

  bool _firstLoad = true;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final doctorState = context.read<DoctorCubit>().state;

      if (doctorState is! DoctorLoaded) {
        context.read<DoctorCubit>().loadDoctor(widget.doctorId);
      }

      context.read<DoctorDashboardCubit>().loadTodayDashboard();
    });
  }

  List<AppointmentModel> _applySearch(List<AppointmentModel> list) {
    if (_searchQuery.isEmpty) return list;

    final q = _searchQuery.toLowerCase();

    return list.where((a) {
      return a.patientName.toLowerCase().contains(q) ||
          a.patientId.toLowerCase().contains(q);
    }).toList();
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
            LocaleHelper.tr('dashboard'),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: responsive.sp(22),
            ),
          ),
        ),

        // ─────────────────────────────────────────────
        body: BlocListener<DoctorDashboardCubit, DoctorDashboardState>(
          listener: (context, state) {
            if (state is DoctorDashboardLoaded) {
              setState(() {
                _todayAppointments = state.todayAppointments;
                _waitingCount = state.waitingCount;
                _completedCount = state.completedCount;
                _cancelledCount = state.cancelledCount;
                _firstLoad = false;
              });
            }

            if (state is DoctorDashboardError) {
              _firstLoad = false;
            }
          },

          child: Builder(
            builder: (context) {
              if (_firstLoad) {
                return const Center(child: CircularProgressIndicator());
              }

              final filtered = _applySearch(_todayAppointments);
              final total =
                  _waitingCount + _completedCount + _cancelledCount;

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<DoctorDashboardCubit>().loadTodayDashboard();
                  context.read<DoctorCubit>().loadDoctor(widget.doctorId);
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.only(bottom: responsive.h(16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DashboardDoctorCard(
                        doctorId: widget.doctorId,
                        responsive: responsive,
                      ),

                      DashboardStatsCard(
                        total: total,
                        completed: _completedCount,
                        waiting: _waitingCount,
                        responsive: responsive,
                      ),

                      SizedBox(height: responsive.h(8)),

                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: responsive.w(16),
                        ),
                        child: DashboardSearchBar(
                          onChanged: (v) =>
                              setState(() => _searchQuery = v),
                          responsive: responsive,
                        ),
                      ),

                      SizedBox(height: responsive.h(12)),

                      DashboardTodayList(
                        appointments: filtered,
                        responsive: responsive,
                        onAppointmentChanged: () {
                          context
                              .read<DoctorDashboardCubit>()
                              .loadTodayDashboard();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}


