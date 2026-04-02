
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/doctor_model.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/dashboard_header.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_signs_grid.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/upcoming_appointment_card.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/recent_visits_section.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import '../../appointments/pages/patient_appointments_page.dart';

class RecentVisitsNotifier {
  static ValueNotifier<List<Map<String, dynamic>>> visits = ValueNotifier([]);
}

class RecentVisitsRepository {
  static Future<void> loadRecentVisits(String patientId) async {
    final patient = FakePatientsService.getPatientById(patientId);
    if (patient == null) return;

    final records = FakePatientsService.getAllMedicalRecords()
        .where((r) => r['patientId'] == patientId)
        .toList();

    final recentVisits = records
        .where(
          (r) =>
              (r['diagnosis'] ?? '').isNotEmpty ||
              (r['clinicalNotes'] ?? '').isNotEmpty,
        )
        .toList()
      ..sort((a, b) => b['date'].compareTo(a['date']));

    RecentVisitsNotifier.visits.value = recentVisits.take(2).map((r) {
      return {
        'date': "${r['date'].day}/${r['date'].month}/${r['date'].year}",
        'diagnosis': r['diagnosis'] ?? '',
        'notes': r['clinicalNotes'] ?? '',
      };
    }).toList();
  }
}

class _Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _Pressable({required this.child, required this.onTap});

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 100));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform:
            _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}

class PatientDashboardPage extends StatelessWidget {
  final String patientId;

  PatientDashboardPage({super.key, required this.patientId}) {
    RecentVisitsRepository.loadRecentVisits(patientId);
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);
    final patient = FakePatientsService.getPatientById(patientId);

    if (patient == null) {
      return Center(child: Text(LocaleHelper.tr("patient_not_found")));
    }

    return Directionality(
      textDirection:
          LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            LocaleHelper.tr('dashboard'),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: responsive.sp(22),
              color: Theme.of(context).appBarTheme.foregroundColor,
            ),
          ),
        ),
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(responsive.w(16)),
            children: [
              _Pressable(
                onTap: () {},
                child: DashboardHeader(patientId: patientId),
              ),

              SizedBox(height: responsive.h(16)),

              VitalSignsGrid(patientId: patientId),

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

              ValueListenableBuilder<List<AppointmentModel>>(
                valueListenable: PatientAppointmentsNotifier.appointments,
                builder: (context, list, _) {
                  final now = DateTime.now();
                  final today = DateTime(now.year, now.month, now.day);

                  final patientAppointments = list.where((a) {
                    if (a.patientId != patientId) return false;
                    if (a.status != AppointmentStatus.pending) return false;

                    final appointmentDay =
                        DateTime(a.date.year, a.date.month, a.date.day);

                    return !appointmentDay.isBefore(today);
                  }).toList();

                  if (patientAppointments.isEmpty) {
                    return _emptyCard(
                      icon: Icons.event_busy,
                      text: LocaleHelper.tr('no_upcoming_appointments'),
                      responsive: responsive,
                    );
                  }

                  patientAppointments.sort((a, b) => a.date.compareTo(b.date));

                  final first = patientAppointments.first;

                  final DoctorModel? doctor =
                      FakeDoctorsService.getDoctorById(first.doctorId);

                  final doctorName = doctor?.name ?? 'Unknown Doctor';

                  return UpcomingAppointmentCard(
                    doctorName: doctorName,
                    date: first.date,
                    onViewAll: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PatientAppointmentsPage(patientId: patientId),
                        ),
                      );
                    },
                  );
                },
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

              RecentVisitsSection(patientId: patientId),
            ],
          ),
        ),
      ),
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
                color: Colors.grey,
                fontSize: responsive.sp(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}











// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/dashboard_header.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_signs_grid.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/upcoming_appointment_card.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/recent_visits_section.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import '../../appointments/pages/patient_appointments_page.dart';

// class RecentVisitsNotifier {
//   static ValueNotifier<List<Map<String, dynamic>>> visits = ValueNotifier([]);
// }

// class RecentVisitsRepository {
//   static Future<void> loadRecentVisits(String patientId) async {
//     final patient = FakePatientsService.getPatientById(patientId);
//     if (patient == null) return;

//     final records = FakePatientsService.getAllMedicalRecords()
//         .where((r) => r['patientId'] == patientId)
//         .toList();

//     final recentVisits =
//         records
//             .where(
//               (r) =>
//                   (r['diagnosis'] ?? '').isNotEmpty ||
//                   (r['clinicalNotes'] ?? '').isNotEmpty,
//             )
//             .toList()
//           ..sort((a, b) => b['date'].compareTo(a['date']));

//     RecentVisitsNotifier.visits.value = recentVisits.take(2).map((r) {
//       return {
//         'date': "${r['date'].day}/${r['date'].month}/${r['date'].year}",
//         'diagnosis': r['diagnosis'] ?? '',
//         'notes': r['clinicalNotes'] ?? '',
//       };
//     }).toList();
//   }
// }

// class _Pressable extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _Pressable({required this.child, required this.onTap});

//   @override
//   State<_Pressable> createState() => _PressableState();
// }

// class _PressableState extends State<_Pressable> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 100));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 100),
//         curve: Curves.easeOut,
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }

// class PatientDashboardPage extends StatelessWidget {
//   final String patientId;

//   PatientDashboardPage({super.key, required this.patientId}) {
//     RecentVisitsRepository.loadRecentVisits(patientId);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);
//     final patient = FakePatientsService.getPatientById(patientId);

//     if (patient == null) {
//       return Center(child: Text(LocaleHelper.tr("patient_not_found")));
//     }

//     return Directionality(
//       textDirection:
//           LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(
//             LocaleHelper.tr('dashboard'),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: responsive.sp(22),
//               color: Theme.of(context).appBarTheme.foregroundColor,
//             ),
//           ),
//         ),
//         body: SafeArea(
//           child: ListView(
//             padding: EdgeInsets.all(responsive.w(16)),
//             children: [
//               _Pressable(
//                 onTap: () {},
//                 child: DashboardHeader(patientId: patientId),
//               ),
//               SizedBox(height: responsive.h(16)),
//               VitalSignsGrid(patientId: patientId),
//               SizedBox(height: responsive.h(12)),
//               Text(
//                 LocaleHelper.tr('upcoming_appointment'),
//                 style: TextStyle(
//                   fontSize: responsive.sp(13),
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).primaryColor,
//                 ),
//               ),
//               SizedBox(height: responsive.h(8)),
//               ValueListenableBuilder<List<Map<String, dynamic>>>(
//                 valueListenable: PatientAppointmentsNotifier.appointments,
//                 builder: (context, list, _) {

//                   final now = DateTime.now();
//                   final today = DateTime(now.year, now.month, now.day);

//                   // فلترة الحجوزات بحيث حجز اليوم يفضل Upcoming
//                   final patientAppointments = list.where((a) {

//                     if (a['PatientId'] != patientId) return false;
//                     if (a['Status'] != 0) return false;

//                     final date =
//                         DateTime.tryParse(a['AppointmentDate'] ?? '') ?? now;

//                     final appointmentDay =
//                         DateTime(date.year, date.month, date.day);

//                     return !appointmentDay.isBefore(today);

//                   }).toList();

//                   if (patientAppointments.isEmpty) {
//                     return _emptyCard(
//                       icon: Icons.event_busy,
//                       text: LocaleHelper.tr('no_upcoming_appointments'),
//                       responsive: responsive,
//                     );
//                   }

//                   // ترتيب من الأقرب للأبعد
//                   patientAppointments.sort((a, b) {
//                     final dateA =
//                         DateTime.tryParse(a['AppointmentDate'] ?? '') ?? now;
//                     final dateB =
//                         DateTime.tryParse(b['AppointmentDate'] ?? '') ?? now;
//                     return dateA.compareTo(dateB);
//                   });

//                   final first = patientAppointments.first;

//                   final doctor = FakeDoctorsService.getDoctorById(
//                     first['DoctorId'] ?? '',
//                   );

//                   final doctorName = doctor?['name'] ?? 'Unknown Doctor';

//                   return UpcomingAppointmentCard(
//                     doctorName: doctorName,
//                     date: DateTime.parse(first['AppointmentDate']),
//                     onViewAll: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               PatientAppointmentsPage(patientId: patientId),
//                         ),
//                       );
//                     },
//                   );
//                 },
//               ),
//               SizedBox(height: responsive.h(12)),
//               Text(
//                 LocaleHelper.tr('recent_visits'),
//                 style: TextStyle(
//                   fontSize: responsive.sp(13),
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).primaryColor,
//                 ),
//               ),
//               SizedBox(height: responsive.h(10)),
//               RecentVisitsSection(patientId: patientId),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _emptyCard({
//     required IconData icon,
//     required String text,
//     required Responsive responsive,
//   }) {
//     return Container(
//       padding: EdgeInsets.all(responsive.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(responsive.w(16)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.grey, size: responsive.w(24)),
//           SizedBox(width: responsive.w(10)),
//           Expanded(
//             child: Text(
//               text,
//               style:
//                   TextStyle(color: Colors.grey, fontSize: responsive.sp(14)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
























// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/dashboard_header.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_signs_grid.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/upcoming_appointment_card.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/recent_visits_section.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import '../../appointments/pages/patient_appointments_page.dart';

// class RecentVisitsNotifier {
//   static ValueNotifier<List<Map<String, dynamic>>> visits = ValueNotifier([]);
// }

// class RecentVisitsRepository {
//   static Future<void> loadRecentVisits(String patientId) async {
//     final patient = FakePatientsService.getPatientById(patientId);
//     if (patient == null) return;

//     final records = FakePatientsService.getAllMedicalRecords()
//         .where((r) => r['patientId'] == patientId)
//         .toList();

//     final recentVisits =
//         records
//             .where(
//               (r) =>
//                   (r['diagnosis'] ?? '').isNotEmpty ||
//                   (r['clinicalNotes'] ?? '').isNotEmpty,
//             )
//             .toList()
//           ..sort((a, b) => b['date'].compareTo(a['date']));

//     RecentVisitsNotifier.visits.value = recentVisits.take(2).map((r) {
//       return {
//         'date': "${r['date'].day}/${r['date'].month}/${r['date'].year}",
//         'diagnosis': r['diagnosis'] ?? '',
//         'notes': r['clinicalNotes'] ?? '',
//       };
//     }).toList();
//   }
// }

// class _Pressable extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _Pressable({required this.child, required this.onTap});

//   @override
//   State<_Pressable> createState() => _PressableState();
// }

// class _PressableState extends State<_Pressable> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 100));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 100),
//         curve: Curves.easeOut,
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }

// class PatientDashboardPage extends StatelessWidget {
//   final String patientId;

//   PatientDashboardPage({super.key, required this.patientId}) {
//     RecentVisitsRepository.loadRecentVisits(patientId);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);
//     final patient = FakePatientsService.getPatientById(patientId);

//     if (patient == null) {
//       return Center(child: Text(LocaleHelper.tr("patient_not_found")));
//     }

//     return Directionality(
//       textDirection: LocaleHelper.isRTL()
//           ? TextDirection.rtl
//           : TextDirection.ltr,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(
//             LocaleHelper.tr('dashboard'),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: responsive.sp(22),
//               color: Theme.of(context).appBarTheme.foregroundColor,
//             ),
//           ),
//         ),
//         body: SafeArea(
//           child: ListView(
//             padding: EdgeInsets.all(responsive.w(16)),
//             children: [
//               _Pressable(
//                 onTap: () {},
//                 child: DashboardHeader(patientId: patientId),
//               ),
//               SizedBox(height: responsive.h(16)),
//               VitalSignsGrid(patientId: patientId),
//               SizedBox(height: responsive.h(12)),
//               Text(
//                 LocaleHelper.tr('upcoming_appointment'),
//                 style: TextStyle(
//                   fontSize: responsive.sp(13),
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).primaryColor,
//                 ),
//               ),
//               SizedBox(height: responsive.h(8)),
//               ValueListenableBuilder<List<Map<String, dynamic>>>(
//                 valueListenable: PatientAppointmentsNotifier.appointments,
//                 builder: (context, list, _) {
//                   final now = DateTime.now();

//                   // فلترة فقط على الأقرب من Upcoming (status = 0 و date بعد اليوم)
//                   final patientAppointments = list
//                       .where((a) =>
//                           a['PatientId'] == patientId &&
//                           a['Status'] == 0 &&
//                           (DateTime.tryParse(a['AppointmentDate'] ?? '') ?? now)
//                               .isAfter(now))
//                       .toList();

//                   if (patientAppointments.isEmpty) {
//                     return _emptyCard(
//                       icon: Icons.event_busy,
//                       text: LocaleHelper.tr('no_upcoming_appointments'),
//                       responsive: responsive,
//                     );
//                   }

//                   // ترتيب من الأقرب للأبعد
//                   patientAppointments.sort((a, b) {
//                     final dateA = DateTime.tryParse(a['AppointmentDate'] ?? '') ?? now;
//                     final dateB = DateTime.tryParse(b['AppointmentDate'] ?? '') ?? now;
//                     return dateA.compareTo(dateB);
//                   });

//                   final first = patientAppointments.first; // أقرب حجز

//                   final doctor = FakeDoctorsService.getDoctorById(
//                     first['DoctorId'] ?? '',
//                   );
//                   final doctorName = doctor?['name'] ?? 'Unknown Doctor';

//                   return UpcomingAppointmentCard(
//                     doctorName: doctorName,
//                     date: DateTime.parse(first['AppointmentDate']),
//                     onViewAll: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               PatientAppointmentsPage(patientId: patientId),
//                         ),
//                       );
//                     },
//                   );
//                 },
//               ),
//               SizedBox(height: responsive.h(12)),
//               Text(
//                 LocaleHelper.tr('recent_visits'),
//                 style: TextStyle(
//                   fontSize: responsive.sp(13),
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).primaryColor,
//                 ),
//               ),
//               SizedBox(height: responsive.h(10)),
//               RecentVisitsSection(patientId: patientId),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _emptyCard({
//     required IconData icon,
//     required String text,
//     required Responsive responsive,
//   }) {
//     return Container(
//       padding: EdgeInsets.all(responsive.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(responsive.w(16)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.grey, size: responsive.w(24)),
//           SizedBox(width: responsive.w(10)),
//           Expanded(
//             child: Text(
//               text,
//               style: TextStyle(color: Colors.grey, fontSize: responsive.sp(14)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/dashboard_header.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_signs_grid.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/upcoming_appointment_card.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/recent_visits_section.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import '../../appointments/pages/patient_appointments_page.dart';

// class RecentVisitsNotifier {
//   static ValueNotifier<List<Map<String, dynamic>>> visits = ValueNotifier([]);
// }

// class RecentVisitsRepository {
//   static Future<void> loadRecentVisits(String patientId) async {
//     final patient = FakePatientsService.getPatientById(patientId);
//     if (patient == null) return;

//     final records = FakePatientsService.getAllMedicalRecords()
//         .where((r) => r['patientId'] == patientId)
//         .toList();

//     final recentVisits =
//         records
//             .where(
//               (r) =>
//                   (r['diagnosis'] ?? '').isNotEmpty ||
//                   (r['clinicalNotes'] ?? '').isNotEmpty,
//             )
//             .toList()
//           ..sort((a, b) => b['date'].compareTo(a['date']));

//     RecentVisitsNotifier.visits.value = recentVisits.take(2).map((r) {
//       return {
//         'date': "${r['date'].day}/${r['date'].month}/${r['date'].year}",
//         'diagnosis': r['diagnosis'] ?? '',
//         'notes': r['clinicalNotes'] ?? '',
//       };
//     }).toList();
//   }
// }

// class _Pressable extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _Pressable({required this.child, required this.onTap});

//   @override
//   State<_Pressable> createState() => _PressableState();
// }

// class _PressableState extends State<_Pressable> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 100));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 100),
//         curve: Curves.easeOut,
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }

// class PatientDashboardPage extends StatelessWidget {
//   final String patientId;

//   PatientDashboardPage({super.key, required this.patientId}) {
//     RecentVisitsRepository.loadRecentVisits(patientId);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);
//     final patient = FakePatientsService.getPatientById(patientId);

//     if (patient == null) {
//       Text(LocaleHelper.tr("patient_not_found"));
//     }

//     return Directionality(
//       textDirection: LocaleHelper.isRTL()
//           ? TextDirection.rtl
//           : TextDirection.ltr,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(
//             LocaleHelper.tr('dashboard'),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: responsive.sp(22),
//               color: Theme.of(context).appBarTheme.foregroundColor,
//             ),
//           ),
//         ),
//         body: SafeArea(
//           child: ListView(
//             padding: EdgeInsets.all(responsive.w(16)),
//             children: [
//               _Pressable(
//                 onTap: () {},
//                 child: DashboardHeader(patientId: patientId),
//               ),
//               SizedBox(height: responsive.h(16)),
//               VitalSignsGrid(patientId: patientId),
//               SizedBox(height: responsive.h(12)),
//               Text(
//                 LocaleHelper.tr('upcoming_appointment'),
//                 style: TextStyle(
//                   fontSize: responsive.sp(13),
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).primaryColor,
//                 ),
//               ),
//               SizedBox(height: responsive.h(8)),
//               ValueListenableBuilder<List<Map<String, dynamic>>>(
//                 valueListenable: PatientAppointmentsNotifier.appointments,
//                 builder: (context, list, _) {
//                   final patientAppointments = list
//                       .where((a) => a['PatientId'] == patientId)
//                       .toList();

//                   if (patientAppointments.isEmpty) {
//                     return _emptyCard(
//                       icon: Icons.event_busy,
//                       text: LocaleHelper.tr('no_upcoming_appointments'),
//                       responsive: responsive,
//                     );
//                   }

//                   patientAppointments.sort((a, b) {
//                     final dateA =
//                         DateTime.tryParse(a['AppointmentDate'] ?? '') ??
//                         DateTime.now();
//                     final dateB =
//                         DateTime.tryParse(b['AppointmentDate'] ?? '') ??
//                         DateTime.now();
//                     return dateA.compareTo(dateB);
//                   });

//                   final first = patientAppointments.first;

//                   final doctor = FakeDoctorsService.getDoctorById(
//                     first['DoctorId'] ?? '',
//                   );
//                   final doctorName = doctor?['name'] ?? 'Unknown Doctor';

//                   return UpcomingAppointmentCard(
//                     doctorName: doctorName,
//                     date: DateTime.parse(first['AppointmentDate']),
//                     onViewAll: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               PatientAppointmentsPage(patientId: patientId),
//                         ),
//                       );
//                     },
//                   );
//                 },
//               ),
//               SizedBox(height: responsive.h(12)),
//               Text(
//                 LocaleHelper.tr('recent_visits'),
//                 style: TextStyle(
//                   fontSize: responsive.sp(13),
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).primaryColor,
//                 ),
//               ),
//               SizedBox(height: responsive.h(10)),
//               RecentVisitsSection(patientId: patientId),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _emptyCard({
//     required IconData icon,
//     required String text,
//     required Responsive responsive,
//   }) {
//     return Container(
//       padding: EdgeInsets.all(responsive.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(responsive.w(16)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.grey, size: responsive.w(24)),
//           SizedBox(width: responsive.w(10)),
//           Expanded(
//             child: Text(
//               text,
//               style: TextStyle(color: Colors.grey, fontSize: responsive.sp(14)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
