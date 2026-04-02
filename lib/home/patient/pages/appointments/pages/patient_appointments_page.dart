
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/home/patient/pages/appointments/widgets/appointment_card.dart';
import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'dart:ui' as ui;
import 'patient_booking_page.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/doctor_model.dart';

class PatientAppointmentsPage extends StatefulWidget {
  final String patientId;
  const PatientAppointmentsPage({super.key, required this.patientId});

  @override
  State<PatientAppointmentsPage> createState() =>
      _PatientAppointmentsPageState();
}

class _PatientAppointmentsPageState extends State<PatientAppointmentsPage>
    with SingleTickerProviderStateMixin {
  final PatientAppointmentsService _service = PatientAppointmentsService();
  bool _isLoading = true;

  late AnimationController _buttonController;
  late Animation<double> _buttonScale;

  @override
  void initState() {
    super.initState();
    _loadAppointments();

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

  Future<void> _loadAppointments() async {
    final list =
        await _service.getAppointmentsByPatientId(widget.patientId);

    list.sort((a, b) => a.date.compareTo(b.date));

    PatientAppointmentsNotifier.appointments.value = list;

    if (mounted) setState(() => _isLoading = false);
  }

  String localizedReason(String serverText) {
    final entry = AppLookupTables.reasons.entries.firstWhere(
      (e) => e.value['en'] == serverText || e.value['ar'] == serverText,
      orElse: () => MapEntry('', {'en': serverText, 'ar': serverText}),
    );

    return LocaleHelper.isRTL() ? entry.value['ar']! : entry.value['en']!;
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final buttonSize = r.w(60);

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
              iconTheme:
                  IconThemeData(color: Colors.black, size: r.sp(24)),
            ),
            floatingActionButton: ScaleTransition(
              scale: _buttonScale,
              child: _buildAddButton(r, buttonSize),
            ),
            body: Padding(
              padding: EdgeInsets.all(r.w(16)),
              child: _isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        strokeWidth: r.w(2.5),
                      ),
                    )
                  : ValueListenableBuilder<List<AppointmentModel>>(
                      valueListenable:
                          PatientAppointmentsNotifier.appointments,
                      builder: (_, appointments, __) {
                        if (appointments.isEmpty) {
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

                        final now = DateTime.now();
                        final today =
                            DateTime(now.year, now.month, now.day);

                        final upcoming = appointments.where((a) {
                          final appointmentDay =
                              DateTime(a.date.year, a.date.month, a.date.day);

                          return a.status.index == 0 &&
                              !appointmentDay.isBefore(today);
                        }).toList();

                        final past = appointments.where((a) {
                          final appointmentDay =
                              DateTime(a.date.year, a.date.month, a.date.day);

                          return a.status.index != 0 ||
                              appointmentDay.isBefore(today);
                        }).toList();

                        past.sort((a, b) => b.date.compareTo(a.date));

                        return ListView(
                          children: [
                            ...upcoming.map((item) {
                              final DoctorModel? doctor =
                                  FakeDoctorsService.getDoctorById(
                                      item.doctorId);

                              final reasonText =
                                  localizedReason(item.reasonForVisit);

                              final bool canCancel =
                                  item.status == AppointmentStatus.pending;

                              return AppointmentCard(
                                doctorId: item.doctorId,
                                date: item.date,
                                reason: reasonText,
                                canCancel: canCancel,
                                onCancel: canCancel
                                    ? () async {
                                        await _service.cancelAppointment(
                                            item.appointmentId);

                                        final updated =
                                            List<AppointmentModel>.from(
                                                PatientAppointmentsNotifier
                                                    .appointments.value)
                                              ..removeWhere((a) =>
                                                  a.appointmentId ==
                                                  item.appointmentId);

                                        PatientAppointmentsNotifier
                                            .appointments.value = updated;
                                      }
                                    : null,
                              );
                            }),

                            if (upcoming.isNotEmpty && past.isNotEmpty)
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(vertical: r.h(20)),
                                child: Divider(
                                  thickness: r.w(1.2),
                                  color: Colors.grey.shade300,
                                ),
                              ),

                            ...past.map((item) {
                              final reasonText =
                                  localizedReason(item.reasonForVisit);

                              return AppointmentCard(
                                doctorId: item.doctorId,
                                date: item.date,
                                reason: reasonText,
                                canCancel: false,
                                onCancel: null,
                              );
                            }),
                          ],
                        );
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

        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                PatientBookingPage(patientId: widget.patientId),
          ),
        );

        if (result == true) _loadAppointments();
      },
      onTapCancel: () => _buttonController.forward(),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.blue,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.35),
              blurRadius: r.w(12),
              offset: Offset(0, r.h(5)),
            ),
          ],
        ),
        child: Center(
          child: Icon(
            Icons.add,
            color: Colors.white,
            size: r.sp(30),
          ),
        ),
      ),
    );
  }
}





















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/home/patient/pages/appointments/widgets/appointment_card.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'patient_booking_page.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class PatientAppointmentsPage extends StatefulWidget {
//   final String patientId;
//   const PatientAppointmentsPage({super.key, required this.patientId});

//   @override
//   State<PatientAppointmentsPage> createState() =>
//       _PatientAppointmentsPageState();
// }

// class _PatientAppointmentsPageState extends State<PatientAppointmentsPage>
//     with SingleTickerProviderStateMixin {
//   final PatientAppointmentsService _service = PatientAppointmentsService();
//   bool _isLoading = true;

//   late AnimationController _buttonController;
//   late Animation<double> _buttonScale;

//   @override
//   void initState() {
//     super.initState();
//     _loadAppointments();
//     _buttonController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 100),
//       lowerBound: 0.9,
//       upperBound: 1.0,
//       value: 1.0,
//     );

//     _buttonScale = CurvedAnimation(
//       parent: _buttonController,
//       curve: Curves.easeOut,
//     );
//   }

//   @override
//   void dispose() {
//     _buttonController.dispose();
//     super.dispose();
//   }

//   Future<void> _loadAppointments() async {
//     final list =
//         await _service.getAppointmentsByPatientId(widget.patientId);

//     final enrichedList = list.map((item) {
//       final doctor =
//           FakeDoctorsService.getDoctorById(item['DoctorId'] ?? '');

//       return {
//         ...item,
//         "image": doctor?['image'] ?? '',
//         "hospital": doctor?['hospital'] ?? '',
//         "specialty": doctor?['specialty'] ?? '',
//       };
//     }).toList();

//     // ترتيب الحجوزات حسب التاريخ من الأقرب للأبعد
//     enrichedList.sort((a, b) {
//       final dateA =
//           DateTime.tryParse(a['AppointmentDate'] ?? '') ?? DateTime.now();
//       final dateB =
//           DateTime.tryParse(b['AppointmentDate'] ?? '') ?? DateTime.now();
//       return dateA.compareTo(dateB);
//     });

//     PatientAppointmentsNotifier.appointments.value = enrichedList;

//     if (mounted) setState(() => _isLoading = false);
//   }

//   String localizedReason(String serverText) {
//     final entry = AppLookupTables.reasons.entries.firstWhere(
//       (e) => e.value['en'] == serverText || e.value['ar'] == serverText,
//       orElse: () => MapEntry('', {'en': serverText, 'ar': serverText}),
//     );

//     return LocaleHelper.isRTL() ? entry.value['ar']! : entry.value['en']!;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final buttonSize = r.w(60);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               elevation: 0,
//               title: Text(
//                 LocaleHelper.tr('appointments'),
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: r.sp(22),
//                 ),
//               ),
//               iconTheme:
//                   IconThemeData(color: Colors.black, size: r.sp(24)),
//             ),
//             floatingActionButton: ScaleTransition(
//               scale: _buttonScale,
//               child: _buildAddButton(r, buttonSize),
//             ),
//             body: Padding(
//               padding: EdgeInsets.all(r.w(16)),
//               child: _isLoading
//                   ? Center(
//                       child: CircularProgressIndicator(
//                         strokeWidth: r.w(2.5),
//                       ),
//                     )
//                   : ValueListenableBuilder<List<Map<String, dynamic>>>(
//                       valueListenable:
//                           PatientAppointmentsNotifier.appointments,
//                       builder: (_, appointments, __) {
//                         if (appointments.isEmpty) {
//                           return Center(
//                             child: Text(
//                               LocaleHelper.tr('no_appointments'),
//                               style: TextStyle(
//                                 fontSize: r.sp(16),
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           );
//                         }





//                         final now = DateTime.now();
// final today = DateTime(now.year, now.month, now.day);

// final upcoming = appointments.where((a) {
//   final date = DateTime.tryParse(a['AppointmentDate'] ?? '') ?? DateTime.now();
//   final appointmentDay = DateTime(date.year, date.month, date.day);
//   final status = a['Status'];

//   return status == 0 && !appointmentDay.isBefore(today);
// }).toList();

// final past = appointments.where((a) {
//   final date = DateTime.tryParse(a['AppointmentDate'] ?? '') ?? DateTime.now();
//   final appointmentDay = DateTime(date.year, date.month, date.day);
//   final status = a['Status'];

//   return status != 0 || appointmentDay.isBefore(today);
// }).toList();




//                         past.sort((a, b) {
//                           final dateA =
//                               DateTime.tryParse(a['AppointmentDate'] ?? '') ??
//                                   DateTime.now();
//                           final dateB =
//                               DateTime.tryParse(b['AppointmentDate'] ?? '') ??
//                                   DateTime.now();
//                           return dateB.compareTo(dateA);
//                         });

//                         return ListView(
//                           children: [
//                             ...upcoming.map((item) {
//                               final reasonText =
//                                   localizedReason(item['ReasonForVisit'] ?? '');
//                               final bool canCancel = item['Status'] == 0;

//                               return AppointmentCard(
//                                 doctorId: item['DoctorId'] ?? '',
//                                 date: DateTime.tryParse(
//                                         item['AppointmentDate'] ?? '') ??
//                                     DateTime.now(),
//                                 reason: reasonText,
//                                 canCancel: canCancel,
//                                 onCancel: canCancel
//                                     ? () async {
//                                         await _service.cancelAppointment(
//                                           item['AppointmentId'],
//                                         );

//                                         PatientAppointmentsNotifier
//                                             .appointments.value =
//                                             List.from(
//                                                 PatientAppointmentsNotifier
//                                                     .appointments.value)
//                                               ..removeWhere((a) =>
//                                                   a['AppointmentId'] ==
//                                                   item['AppointmentId']);
//                                       }
//                                     : null,
//                               );
//                             }),

//                             if (upcoming.isNotEmpty && past.isNotEmpty)
//                               Padding(
//                                 padding: EdgeInsets.symmetric(
//                                   vertical: r.h(20),
//                                 ),
//                                 child: Divider(
//                                   thickness: r.w(1.2),
//                                   color: Colors.grey.shade300,
//                                 ),
//                               ),

//                             ...past.map((item) {
//                               final reasonText =
//                                   localizedReason(item['ReasonForVisit'] ?? '');

//                               return AppointmentCard(
//                                 doctorId: item['DoctorId'] ?? '',
//                                 date: DateTime.tryParse(
//                                         item['AppointmentDate'] ?? '') ??
//                                     DateTime.now(),
//                                 reason: reasonText,
//                                 canCancel: false,
//                                 onCancel: null,
//                               );
//                             }),
//                           ],
//                         );
//                       },
//                     ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildAddButton(Responsive r, double size) {
//     return GestureDetector(
//     onTapDown: (_) => _buttonController.reverse(),
//     onTapUp: (_) async {
//       _buttonController.forward();

//       final result = await Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) =>
//               PatientBookingPage(patientId: widget.patientId),
//         ),
//       );

//       if (result == true) _loadAppointments();
//     },
//     onTapCancel: () => _buttonController.forward(),
//     child: Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         color: Colors.blue,
//         shape: BoxShape.circle,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.blue.withOpacity(0.35),
//             blurRadius: r.w(12),
//             offset: Offset(0, r.h(5)),
//           ),
//         ],
//       ),
//       child: Center(
//         child: Icon(
//           Icons.add,
//           color: Colors.white,
//           size: r.sp(30),
//         ),
//       ),
//     ),
//   );
//   }
// }









// // PatientAppointmentsPage.dart
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/home/patient/pages/appointments/widgets/appointment_card.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'patient_booking_page.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class PatientAppointmentsPage extends StatefulWidget {
//   final String patientId;
//   const PatientAppointmentsPage({super.key, required this.patientId});

//   @override
//   State<PatientAppointmentsPage> createState() =>
//       _PatientAppointmentsPageState();
// }

// class _PatientAppointmentsPageState extends State<PatientAppointmentsPage>
//     with SingleTickerProviderStateMixin {
//   final PatientAppointmentsService _service = PatientAppointmentsService();
//   bool _isLoading = true;

//   late AnimationController _buttonController;
//   late Animation<double> _buttonScale;

//   @override
//   void initState() {
//     super.initState();
//     _loadAppointments();

//     _buttonController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 100),
//       lowerBound: 0.9,
//       upperBound: 1.0,
//       value: 1.0,
//     );

//     _buttonScale = CurvedAnimation(
//       parent: _buttonController,
//       curve: Curves.easeOut,
//     );
//   }

//   @override
//   void dispose() {
//     _buttonController.dispose();
//     super.dispose();
//   }

//   Future<void> _loadAppointments() async {
//     final list =
//         await _service.getAppointmentsByPatientId(widget.patientId);

//     final enrichedList = list.map((item) {
//       final doctor =
//           FakeDoctorsService.getDoctorById(item['DoctorId'] ?? '');

//       return {
//         ...item,
//         "image": doctor?['image'] ?? 'https://i.pravatar.cc/150?img=12',
//         "hospital": doctor?['hospital'] ?? '',
//         "specialty": doctor?['specialty'] ?? '',
//       };
//     }).toList();

//     enrichedList.sort((a, b) {
//       final dateA =
//           DateTime.tryParse(a['AppointmentDate'] ?? '') ?? DateTime.now();
//       final dateB =
//           DateTime.tryParse(b['AppointmentDate'] ?? '') ?? DateTime.now();
//       return dateA.compareTo(dateB);
//     });

//     PatientAppointmentsNotifier.appointments.value = enrichedList;

//     if (mounted) setState(() => _isLoading = false);
//   }

//   // === جديد: تحويل النص من السيرفر حسب لغة الابلكيشن ===
//   // String localizedReason(String serverText) {
//   //   final match = AppLookupTables.reasons.entries.firstWhere(
//   //     (e) => e.value['en'] == serverText || e.value['ar'] == serverText,
//   //     orElse: () => MapEntry('unknown', {'en': serverText, 'ar': serverText}),
//   //   );

//   //   return LocaleHelper.isRTL() ? match.value['ar']! : match.value['en']!;
//   // }

//   String localizedReason(String serverText) {
//   final entry = AppLookupTables.reasons.entries.firstWhere(
//     (e) => e.value['en'] == serverText || e.value['ar'] == serverText,
//     orElse: () => MapEntry('', {'en': serverText, 'ar': serverText}),
//   );

//   return LocaleHelper.isRTL() ? entry.value['ar']! : entry.value['en']!;
// }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final buttonSize = r.w(60);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               elevation: 0,
//               title: Text(
//                 LocaleHelper.tr('appointments'),
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: r.sp(22),
//                 ),
//               ),
//               iconTheme:
//                   IconThemeData(color: Colors.black, size: r.sp(24)),
//             ),
//             floatingActionButton: ScaleTransition(
//               scale: _buttonScale,
//               child: _buildAddButton(r, buttonSize),
//             ),
//             body: Padding(
//               padding: EdgeInsets.all(r.w(16)),
//               child: _isLoading
//                   ? Center(
//                       child: CircularProgressIndicator(
//                         strokeWidth: r.w(2.5),
//                       ),
//                     )
//                   : ValueListenableBuilder<List<Map<String, dynamic>>>(
//                       valueListenable:
//                           PatientAppointmentsNotifier.appointments,
//                       builder: (_, appointments, __) {
//                         if (appointments.isEmpty) {
//                           return Center(
//                             child: Text(
//                               LocaleHelper.tr('no_appointments'),
//                               style: TextStyle(
//                                 fontSize: r.sp(16),
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           );
//                         }

//                         return ListView.builder(
//                           itemCount: appointments.length,
//                           itemBuilder: (_, index) {
//                             final item = appointments[index];

//                             final reasonText = localizedReason(
//                                 item['ReasonForVisit'] ?? '');

//                             final bool canCancel = item['Status'] == 0;

//                             return TweenAnimationBuilder<double>(
//                               duration:
//                                   const Duration(milliseconds: 350),
//                               curve: Curves.easeOut,
//                               tween: Tween(begin: 0, end: 1),
//                               builder: (context, value, child) {
//                                 return Opacity(
//                                   opacity: value,
//                                   child: Transform.translate(
//                                     offset:
//                                         Offset(0, r.h(20) * (1 - value)),
//                                     child: child,
//                                   ),
//                                 );
//                               },
//                               child: AppointmentCard(
//                                 doctorId: item['DoctorId'] ?? '',
//                                 date: DateTime.tryParse(
//                                         item['AppointmentDate'] ?? '') ??
//                                     DateTime.now(),
//                                 reason: reasonText,
//                                 canCancel: canCancel,
//                                 onCancel: canCancel
//                                     ? () async {
//                                         await _service.cancelAppointment(
//                                           item['AppointmentId'],
//                                         );

//                                         PatientAppointmentsNotifier
//                                             .appointments.value =
//                                             List.from(
//                                                 PatientAppointmentsNotifier
//                                                     .appointments.value)
//                                               ..removeWhere((a) =>
//                                                   a['AppointmentId'] ==
//                                                   item['AppointmentId']);
//                                       }
//                                     : null,
//                               ),
//                             );
//                           },
//                         );
//                       },
//                     ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildAddButton(Responsive r, double size) {
//     return GestureDetector(
//       onTapDown: (_) => _buttonController.reverse(),
//       onTapUp: (_) async {
//         _buttonController.forward();

//         final result = await Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) =>
//                 PatientBookingPage(patientId: widget.patientId),
//           ),
//         );

//         if (result == true) _loadAppointments();
//       },
//       onTapCancel: () => _buttonController.forward(),
//       child: Container(
//         width: size,
//         height: size,
//         decoration: BoxDecoration(
//           color: Colors.blue,
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.blue.withOpacity(0.35),
//               blurRadius: r.w(12),
//               offset: Offset(0, r.h(5)),
//             ),
//           ],
//         ),
//         child: Center(
//           child: Icon(
//             Icons.add,
//             color: Colors.white,
//             size: r.sp(30),
//           ),
//         ),
//       ),
//     );
//   }
// }






































// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/home/patient/pages/appointments/widgets/appointment_card.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'patient_booking_page.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';

// class PatientAppointmentsPage extends StatefulWidget {
//   final String patientId;
//   const PatientAppointmentsPage({super.key, required this.patientId});

//   @override
//   State<PatientAppointmentsPage> createState() =>
//       _PatientAppointmentsPageState();
// }

// class _PatientAppointmentsPageState extends State<PatientAppointmentsPage>
//     with SingleTickerProviderStateMixin {
//   final PatientAppointmentsService _service = PatientAppointmentsService();
//   bool _isLoading = true;

//   late AnimationController _buttonController;
//   late Animation<double> _buttonScale;

//   Map<String, String> get reasonMap => {
//         'follow_up': LocaleHelper.tr('follow_up'),
//         'routine_checkup': LocaleHelper.tr('routine_checkup'),
//         'consultation': LocaleHelper.tr('consultation'),
//         'lab_results_review': LocaleHelper.tr('lab_results_review'),
//       };

//   @override
//   void initState() {
//     super.initState();
//     _loadAppointments();

//     _buttonController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 100),
//       lowerBound: 0.9,
//       upperBound: 1.0,
//       value: 1.0,
//     );

//     _buttonScale = CurvedAnimation(
//       parent: _buttonController,
//       curve: Curves.easeOut,
//     );
//   }

//   @override
//   void dispose() {
//     _buttonController.dispose();
//     super.dispose();
//   }

//   Future<void> _loadAppointments() async {
//     final list =
//         await _service.getAppointmentsByPatientId(widget.patientId);

//     final enrichedList = list.map((item) {
//       final doctor =
//           FakeDoctorsService.getDoctorById(item['DoctorId'] ?? '');

//       return {
//         ...item,
//         "image": doctor?['image'] ?? 'https://i.pravatar.cc/150?img=12',
//         "hospital": doctor?['hospital'] ?? '',
//       };
//     }).toList();

//     enrichedList.sort((a, b) {
//       final dateA =
//           DateTime.tryParse(a['AppointmentDate'] ?? '') ?? DateTime.now();
//       final dateB =
//           DateTime.tryParse(b['AppointmentDate'] ?? '') ?? DateTime.now();
//       return dateA.compareTo(dateB);
//     });

//     PatientAppointmentsNotifier.appointments.value = enrichedList;

//     if (mounted) setState(() => _isLoading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final buttonSize = r.w(60);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               elevation: 0,
//               title: Text(
//                 LocaleHelper.tr('appointments'),
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: r.sp(22),
//                 ),
//               ),
//               iconTheme:
//                   IconThemeData(color: Colors.black, size: r.sp(24)),
//             ),
//             floatingActionButton: ScaleTransition(
//               scale: _buttonScale,
//               child: _buildAddButton(r, buttonSize),
//             ),
//             body: Padding(
//               padding: EdgeInsets.all(r.w(16)),
//               child: _isLoading
//                   ? Center(
//                       child: CircularProgressIndicator(
//                         strokeWidth: r.w(2.5),
//                       ),
//                     )
//                   : ValueListenableBuilder<List<Map<String, dynamic>>>(
//                       valueListenable:
//                           PatientAppointmentsNotifier.appointments,
//                       builder: (_, appointments, __) {
//                         if (appointments.isEmpty) {
//                           return Center(
//                             child: Text(
//                               LocaleHelper.tr('no_appointments'),
//                               style: TextStyle(
//                                 fontSize: r.sp(16),
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           );
//                         }

//                         return ListView.builder(
//                           itemCount: appointments.length,
//                           itemBuilder: (_, index) {
//                             final item = appointments[index];

//                             final reasonKey = item['ReasonForVisit'];

//                             final reasonText =
//                                 reasonMap[reasonKey] ??
//                                     LocaleHelper.tr('no_reason');

//                             final bool canCancel = item['Status'] == 0;

//                             return TweenAnimationBuilder<double>(
//                               duration:
//                                   const Duration(milliseconds: 350),
//                               curve: Curves.easeOut,
//                               tween: Tween(begin: 0, end: 1),
//                               builder: (context, value, child) {
//                                 return Opacity(
//                                   opacity: value,
//                                   child: Transform.translate(
//                                     offset:
//                                         Offset(0, r.h(20) * (1 - value)),
//                                     child: child,
//                                   ),
//                                 );
//                               },
//                               child: AppointmentCard(
//                                 doctorId: item['DoctorId'] ?? '',
//                                 date: DateTime.tryParse(
//                                         item['AppointmentDate'] ?? '') ??
//                                     DateTime.now(),
//                                 reason: reasonText,
//                                 canCancel: canCancel,
//                                 onCancel: canCancel
//                                     ? () async {
//                                         await _service.cancelAppointment(
//                                           item['AppointmentId'],
//                                         );

//                                         PatientAppointmentsNotifier
//                                             .appointments.value =
//                                             List.from(
//                                                 PatientAppointmentsNotifier
//                                                     .appointments.value)
//                                               ..removeWhere((a) =>
//                                                   a['AppointmentId'] ==
//                                                   item['AppointmentId']);
//                                       }
//                                     : null,
//                               ),
//                             );
//                           },
//                         );
//                       },
//                     ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildAddButton(Responsive r, double size) {
//     return GestureDetector(
//       onTapDown: (_) => _buttonController.reverse(),
//       onTapUp: (_) async {
//         _buttonController.forward();

//         final result = await Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) =>
//                 PatientBookingPage(patientId: widget.patientId),
//           ),
//         );

//         if (result == true) _loadAppointments();
//       },
//       onTapCancel: () => _buttonController.forward(),
//       child: Container(
//         width: size,
//         height: size,
//         decoration: BoxDecoration(
//           color: Colors.blue,
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.blue.withOpacity(0.35),
//               blurRadius: r.w(12),
//               offset: Offset(0, r.h(5)),
//             ),
//           ],
//         ),
//         child: Center(
//           child: Icon(
//             Icons.add,
//             color: Colors.white,
//             size: r.sp(30),
//           ),
//         ),
//       ),
//     );
//   }
// }




























// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/home/patient/pages/appointments/widgets/appointment_card.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'patient_booking_page.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';

// class PatientAppointmentsPage extends StatefulWidget {
//   final String patientId;
//   const PatientAppointmentsPage({super.key, required this.patientId});

//   @override
//   State<PatientAppointmentsPage> createState() =>
//       _PatientAppointmentsPageState();
// }

// class _PatientAppointmentsPageState extends State<PatientAppointmentsPage>
//     with SingleTickerProviderStateMixin {
//   final PatientAppointmentsService _service = PatientAppointmentsService();
//   bool _isLoading = true;

//   late AnimationController _buttonController;
//   late Animation<double> _buttonScale;

//   final Map<String, String> reasonMap = {
//     'follow_up': LocaleHelper.tr('follow_up'),
//     'routine_checkup': LocaleHelper.tr('routine_checkup'),
//     'consultation': LocaleHelper.tr('consultation'),
//     'lab_results_review': LocaleHelper.tr('lab_results_review'),
//   };

//   @override
//   void initState() {
//     super.initState();
//     _loadAppointments();

//     _buttonController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 100),
//       lowerBound: 0.9,
//       upperBound: 1.0,
//       value: 1.0,
//     );

//     _buttonScale = CurvedAnimation(
//       parent: _buttonController,
//       curve: Curves.easeOut,
//     );
//   }

//   @override
//   void dispose() {
//     _buttonController.dispose();
//     super.dispose();
//   }

//   Future<void> _loadAppointments() async {
//     final list =
//         await _service.getAppointmentsByPatientId(widget.patientId);

//     final enrichedList = list.map((item) {
//       final doctor =
//           FakeDoctorsService.getDoctorById(item['DoctorId'] ?? '');

//       return {
//         ...item,
//         "image": doctor?['image'] ?? 'https://i.pravatar.cc/150?img=12',
//         "hospital": doctor?['hospital'] ?? '',
//       };
//     }).toList();

//     enrichedList.sort((a, b) {
//       final dateA =
//           DateTime.tryParse(a['AppointmentDate'] ?? '') ?? DateTime.now();
//       final dateB =
//           DateTime.tryParse(b['AppointmentDate'] ?? '') ?? DateTime.now();
//       return dateA.compareTo(dateB);
//     });

//     PatientAppointmentsNotifier.appointments.value = enrichedList;

//     if (mounted) setState(() => _isLoading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final buttonSize = r.w(60);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               elevation: 0,
//               title: Text(
//                 LocaleHelper.tr('appointments'),
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: r.sp(22),
//                 ),
//               ),
//               iconTheme:
//                   IconThemeData(color: Colors.black, size: r.sp(24)),
//             ),
//             floatingActionButton: ScaleTransition(
//               scale: _buttonScale,
//               child: _buildAddButton(r, buttonSize),
//             ),
//             body: Padding(
//               padding: EdgeInsets.all(r.w(16)),
//               child: _isLoading
//                   ? Center(
//                       child: CircularProgressIndicator(
//                         strokeWidth: r.w(2.5),
//                       ),
//                     )
//                   : ValueListenableBuilder<List<Map<String, dynamic>>>(
//                       valueListenable:
//                           PatientAppointmentsNotifier.appointments,
//                       builder: (_, appointments, __) {
//                         if (appointments.isEmpty) {
//                           return Center(
//                             child: Text(
//                               LocaleHelper.tr('no_appointments'),
//                               style: TextStyle(
//                                 fontSize: r.sp(16),
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           );
//                         }

//                         return ListView.builder(
//                           itemCount: appointments.length,
//                           itemBuilder: (_, index) {
//                             final item = appointments[index];

//                             final reasonText = reasonMap[item['ReasonForVisit']] ??
//                                 item['ReasonForVisit'] ??
//                                 (LocaleHelper.isRTL() ? 'بدون سبب' : 'No Reason');

//                             final bool canCancel = item['Status'] == 0;

//                             return TweenAnimationBuilder<double>(
//                               duration:
//                                   const Duration(milliseconds: 350),
//                               curve: Curves.easeOut,
//                               tween: Tween(begin: 0, end: 1),
//                               builder: (context, value, child) {
//                                 return Opacity(
//                                   opacity: value,
//                                   child: Transform.translate(
//                                     offset:
//                                         Offset(0, r.h(20) * (1 - value)),
//                                     child: child,
//                                   ),
//                                 );
//                               },
//                               child: AppointmentCard(
//                                 doctorId: item['DoctorId'] ?? '',
//                                 date: DateTime.tryParse(
//                                         item['AppointmentDate'] ?? '') ??
//                                     DateTime.now(),
//                                 reason: reasonText,
//                                 canCancel: canCancel,
//                                 onCancel: canCancel
//                                     ? () async {
//                                         await _service.cancelAppointment(
//                                           item['AppointmentId'],
//                                         );

//                                         PatientAppointmentsNotifier
//                                             .appointments.value =
//                                             List.from(
//                                                 PatientAppointmentsNotifier
//                                                     .appointments.value)
//                                               ..removeWhere((a) =>
//                                                   a['AppointmentId'] ==
//                                                   item['AppointmentId']);
//                                       }
//                                     : null,
//                               ),
//                             );
//                           },
//                         );
//                       },
//                     ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildAddButton(Responsive r, double size) {
//     return GestureDetector(
//       onTapDown: (_) => _buttonController.reverse(),
//       onTapUp: (_) async {
//         _buttonController.forward();

//         final result = await Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) =>
//                 PatientBookingPage(patientId: widget.patientId),
//           ),
//         );

//         if (result == true) _loadAppointments();
//       },
//       onTapCancel: () => _buttonController.forward(),
//       child: Container(
//         width: size,
//         height: size,
//         decoration: BoxDecoration(
//           color: Colors.blue,
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.blue.withOpacity(0.35),
//               blurRadius: r.w(12),
//               offset: Offset(0, r.h(5)),
//             ),
//           ],
//         ),
//         child: Center(
//           child: Icon(
//             Icons.add,
//             color: Colors.white,
//             size: r.sp(30),
//           ),
//         ),
//       ),
//     );
//   }
// }




















