
import 'package:ehr_app/cubits/dashboard/doctor_dashboard_cubit.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/medical_records/pages/add_record_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/home/doctor/pages/appointments/widgets/appointments_filter_tabs.dart';
import 'package:ehr_app/home/doctor/pages/appointments/widgets/doctor_appointment_card.dart';
import 'package:ehr_app/cubits/medical_records/medical_records_cubit.dart';

class DoctorAppointmentsPage extends StatefulWidget {
  final String doctorId;
  const DoctorAppointmentsPage({super.key, required this.doctorId});

  @override
  State<DoctorAppointmentsPage> createState() =>
      _DoctorAppointmentsPageState();
}

class _DoctorAppointmentsPageState extends State<DoctorAppointmentsPage>
    with AutomaticKeepAliveClientMixin {
  int _selectedTab = 0;
  String _searchQuery = '';

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<AppointmentsCubit>()
          .loadDoctorAppointments(widget.doctorId);
    });
  }

  String _localizedReason(String serverText) {
    if (serverText.isEmpty) return serverText;
    try {
      final match = AppLookupTables.reasons.entries.firstWhere(
        (e) => e.value['en'] == serverText || e.value['ar'] == serverText,
        orElse: () =>
            MapEntry('unknown', {'en': serverText, 'ar': serverText}),
      );
      return LocaleHelper.isRTL()
          ? match.value['ar']!
          : match.value['en']!;
    } catch (_) {
      return serverText;
    }
  }

  List<AppointmentModel> _applySearch(List<AppointmentModel> list) {
    if (_searchQuery.isEmpty) return list;
    final q = _searchQuery.toLowerCase();
    return list.where((a) {
      return a.patientName.toLowerCase().contains(q);
    }).toList();
  }






  void _openAddRecord(AppointmentModel appt) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: context.read<MedicalRecordsCubit>()),
          BlocProvider.value(value: context.read<AppointmentsCubit>()),
          BlocProvider.value(value: context.read<DoctorDashboardCubit>()),
        ],
        child: AddRecordPage(
          doctorId: widget.doctorId,
          prefillPatientId: appt.patientId,
          prefillAppointmentId: appt.appointmentId,
        ),
      ),
    ),
  );
}










  // void _openAddRecord(AppointmentModel appt) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (_) => BlocProvider.value(
  //         value: context.read<MedicalRecordsCubit>(),
  //         child: AddRecordPage(
  //           doctorId: widget.doctorId,
  //           prefillPatientId: appt.patientId,
  //           prefillAppointmentId: appt.appointmentId,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final r = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            LocaleHelper.tr('appointmentsPageTitle'),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: r.sp(22),
            ),
          ),
        ),
        body: BlocBuilder<AppointmentsCubit, AppointmentsState>(
          buildWhen: (previous, current) {
            return current is AppointmentsLoading ||
                current is AppointmentsLoaded ||
                current is AppointmentsError;
          },
          builder: (context, state) {
            if (state is AppointmentsLoading) {
              return Center(
                child: SizedBox(
                  width: r.w(30),
                  height: r.w(30),
                  child: const CircularProgressIndicator(),
                ),
              );
            }

            if (state is AppointmentsError) {
              return Center(child: Text(state.message));
            }

            if (state is AppointmentsLoaded) {
              final list = _selectedTab == 0
                  ? state.upcoming
                  : state.past;

              final filtered = _applySearch(list);

              return RefreshIndicator(
                onRefresh: () async {
                  await context
                      .read<AppointmentsCubit>()
                      .loadDoctorAppointments(widget.doctorId);
                },
                child: Column(
                  children: [
                    SizedBox(height: r.h(8)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: r.w(16)),
                      child: AppointmentsFilterTabs(
                        selectedIndex: _selectedTab,
                        onChanged: (i) =>
                            setState(() => _selectedTab = i),
                        isCompact: true,
                      ),
                    ),
                    SizedBox(height: r.h(4)),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: r.w(16),
                        vertical: r.h(8),
                      ),
                      child: SizedBox(
                        height: r.h(42),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: LocaleHelper.tr('searchByName'),
                            prefixIcon:
                                Icon(Icons.search, size: r.sp(20)),
                            filled: true,
                            fillColor: Colors.grey.shade200,
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(r.w(12)),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal: r.w(12),
                            ),
                          ),
                          style: TextStyle(fontSize: r.sp(14)),
                          onChanged: (v) =>
                              setState(() => _searchQuery = v),
                        ),
                      ),
                    ),
                    SizedBox(height: r.h(8)),
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(
                              child: Text(
                                LocaleHelper.tr('noAppointmentsFound'),
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: r.sp(14),
                                ),
                              ),
                            )
                          : ListView.builder(
                              padding: EdgeInsets.symmetric(
                                horizontal: r.w(16),
                                vertical: r.h(8),
                              ),
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final appt = filtered[index];

                                final localizedAppt = appt.copyWith(
                                  reasonForVisit:
                                      _localizedReason(appt.reasonForVisit),
                                );

                                final showAddRecord = _selectedTab == 0 &&
                                appt.status == AppointmentStatus.pending;

                                return DoctorAppointmentCard(
                                  key: ValueKey(appt.appointmentId),
                                  appointment: localizedAppt,
                                  doctorId: widget.doctorId,
                                  onAddRecord: showAddRecord
                                      ? () => _openAddRecord(appt)
                                      : null,
                                );
                              },
                            ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}




















// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/appointment_model.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/home/doctor/pages/appointments/widgets/appointments_filter_tabs.dart';
// import 'package:ehr_app/home/doctor/pages/appointments/widgets/doctor_appointment_card.dart';

// class DoctorAppointmentsPage extends StatefulWidget {
//   final String doctorId;
//   const DoctorAppointmentsPage({super.key, required this.doctorId});

//   @override
//   State<DoctorAppointmentsPage> createState() =>
//       _DoctorAppointmentsPageState();
// }

// class _DoctorAppointmentsPageState extends State<DoctorAppointmentsPage>
//     with AutomaticKeepAliveClientMixin {
//   int _selectedTab = 0;
//   String _searchQuery = '';

//   @override
//   bool get wantKeepAlive => true;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context
//           .read<AppointmentsCubit>()
//           .loadDoctorAppointments(widget.doctorId);
//     });
//   }

//   String _localizedReason(String serverText) {
//     if (serverText.isEmpty) return serverText;

//     try {
//       final match = AppLookupTables.reasons.entries.firstWhere(
//         (e) => e.value['en'] == serverText || e.value['ar'] == serverText,
//         orElse: () =>
//             MapEntry('unknown', {'en': serverText, 'ar': serverText}),
//       );

//       return LocaleHelper.isRTL()
//           ? match.value['ar']!
//           : match.value['en']!;
//     } catch (_) {
//       return serverText;
//     }
//   }

//   List<AppointmentModel> _applySearch(List<AppointmentModel> list) {
//     if (_searchQuery.isEmpty) return list;
//     final q = _searchQuery.toLowerCase();
//     return list.where((a) {
//       return a.patientName.toLowerCase().contains(q);
//     }).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(
//             LocaleHelper.tr('appointmentsPageTitle'),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: r.sp(22),
//             ),
//           ),
//         ),
//         body: BlocBuilder<AppointmentsCubit, AppointmentsState>(
//           buildWhen: (previous, current) {
//             return current is AppointmentsLoading ||
//                 current is AppointmentsLoaded ||
//                 current is AppointmentsError;
//           },
//           builder: (context, state) {
//             if (state is AppointmentsLoading) {
//               return Center(
//                 child: SizedBox(
//                   width: r.w(30),
//                   height: r.w(30),
//                   child: const CircularProgressIndicator(),
//                 ),
//               );
//             }

//             if (state is AppointmentsError) {
//               return Center(child: Text(state.message));
//             }

//             if (state is AppointmentsLoaded) {
//               final list = _selectedTab == 0
//                   ? state.upcoming
//                   : state.past;

//               final filtered = _applySearch(list);

//               return RefreshIndicator(
//                 onRefresh: () async {
//                   await context
//                       .read<AppointmentsCubit>()
//                       .loadDoctorAppointments(widget.doctorId);
//                 },
//                 child: Column(
//                   children: [
//                     SizedBox(height: r.h(8)),
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//                       child: AppointmentsFilterTabs(
//                         selectedIndex: _selectedTab,
//                         onChanged: (i) =>
//                             setState(() => _selectedTab = i),
//                         isCompact: true,
//                       ),
//                     ),
//                     SizedBox(height: r.h(4)),
//                     Padding(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: r.w(16),
//                         vertical: r.h(8),
//                       ),
//                       child: SizedBox(
//                         height: r.h(42),
//                         child: TextField(
//                           decoration: InputDecoration(
//                             hintText: LocaleHelper.tr('searchByName'),
//                             prefixIcon: Icon(Icons.search, size: r.sp(20)),
//                             filled: true,
//                             fillColor: Colors.grey.shade200,
//                             border: OutlineInputBorder(
//                               borderRadius:
//                                   BorderRadius.circular(r.w(12)),
//                               borderSide: BorderSide.none,
//                             ),
//                             contentPadding: EdgeInsets.symmetric(
//                               vertical: 0,
//                               horizontal: r.w(12),
//                             ),
//                           ),
//                           style: TextStyle(fontSize: r.sp(14)),
//                           onChanged: (v) =>
//                               setState(() => _searchQuery = v),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: r.h(8)),

//                     Expanded(
//                       child: filtered.isEmpty
//                           ? Center(
//                               child: Text(
//                                 LocaleHelper.tr('noAppointmentsFound'),
//                                 style: TextStyle(
//                                   color: Colors.grey,
//                                   fontSize: r.sp(14),
//                                 ),
//                               ),
//                             )
//                           : ListView.builder(
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: r.w(16),
//                                 vertical: r.h(8),
//                               ),
//                               itemCount: filtered.length,
//                               itemBuilder: (context, index) {
//                                 final appt = filtered[index];

//                                 final localizedAppt =
//                                     appt.copyWith(
//                                   reasonForVisit:
//                                       _localizedReason(
//                                           appt.reasonForVisit),
//                                 );

//                                 return DoctorAppointmentCard(
//                                   key: ValueKey(appt.appointmentId),
//                                   appointment: localizedAppt,
//                                   doctorId: widget.doctorId,
//                                 );
//                               },
//                             ),
//                     ),
//                   ],
//                 ),
//               );
//             }

//             return const SizedBox();
//           },
//         ),
//       ),
//     );
//   }
// }


