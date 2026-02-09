
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/dashboard_header.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/recent_visits_section.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/upcoming_appointment_card.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_signs_grid.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import '../../appointments/pages/patient_appointments_page.dart';
import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';

/// 🔹 Notifier مؤقت لحد ما نربطه بالباك
class RecentVisitsNotifier {
  static ValueNotifier<List<Map<String, dynamic>>> visits = ValueNotifier([]);
}

/// 🔹 تحميل الزيارات مؤقتًا (جاهز للباك)
class RecentVisitsRepository {
  static Future<void> loadRecentVisits() async {
    final records = await MedicalRecordsService().getRecords();

    final recentVisits = records
        .where((r) => r.diagnosis != null || r.notes != null)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    RecentVisitsNotifier.visits.value = recentVisits.take(2).map((r) => {
      'date': "${r.date.day}/${r.date.month}/${r.date.year}",
      'diagnosis': r.diagnosis ?? '',
      'notes': r.notes ?? '',
    }).toList();
  }
}

/// ===== Pressable Wrapper للكارتات / الأزرار =====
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
        transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}

class PatientDashboardPage extends StatelessWidget {
  PatientDashboardPage({super.key}) {
    RecentVisitsRepository.loadRecentVisits();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xffF7F8FA),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              /// ===== Dashboard Header مع الانميشن =====
              _Pressable(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PatientProfilePage(),
                    ),
                  );
                },
                child: const DashboardHeader(),
              ),

              const SizedBox(height: 18),
              const VitalSignsGrid(),
              const SizedBox(height: 16),

              /// ================= Upcoming Appointment =================
              Text(
                LocaleHelper.tr('upcoming_appointment'),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ValueListenableBuilder<List<Map<String, dynamic>>>(
                valueListenable: PatientAppointmentsPage.appointmentsNotifier,
                builder: (_, list, __) {
                  if (list.isEmpty) {
                    return _emptyCard(
                      icon: Icons.event_busy,
                      text: LocaleHelper.tr('no_upcoming_appointments'),
                    );
                  }

                  final upcoming = list.first;

                  return UpcomingAppointmentCard(
                    doctorName: upcoming['doctor'],
                    date: DateTime.parse(upcoming['date']),
                    /// الانميشن على زر View All
                    onViewAll: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PatientAppointmentsPage(),
                        ),
                      );
                    },
                  );
                },
              ),

              const SizedBox(height: 15),

              /// ================= Recent Visits =================
              Text(
                LocaleHelper.tr('recent_visits'),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const RecentVisitsSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emptyCard({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}








// import 'package:ehr_app/core/services/patient/medical_records_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/dashboard_header.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/recent_visits_section.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/upcoming_appointment_card.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_signs_grid.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import '../../appointments/pages/patient_appointments_page.dart';

// /// 🔹 Notifier مؤقت لحد ما نربطه بالباك
// class RecentVisitsNotifier {
//   static ValueNotifier<List<Map<String, dynamic>>> visits = ValueNotifier([]);
// }

// /// 🔹 تحميل الزيارات مؤقتًا (جاهز للباك)
// class RecentVisitsRepository {
//   static Future<void> loadRecentVisits() async {
//     final records = await MedicalRecordsService().getRecords();

//     final recentVisits = records
//         .where((r) => r.diagnosis != null || r.notes != null)
//         .toList()
//       ..sort((a, b) => b.date.compareTo(a.date));

//     RecentVisitsNotifier.visits.value = recentVisits.take(2).map((r) => {
//       'date': "${r.date.day}/${r.date.month}/${r.date.year}",
//       'diagnosis': r.diagnosis ?? '',
//       'notes': r.notes ?? '',
//     }).toList();
//   }
// }

// class PatientDashboardPage extends StatelessWidget {
//   PatientDashboardPage({super.key}) {
//     RecentVisitsRepository.loadRecentVisits();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xffF7F8FA),
//         body: SafeArea(
//           child: ListView(
//             padding: const EdgeInsets.all(16),
//             children: [
//               const DashboardHeader(),
//               const SizedBox(height: 18),
//               const VitalSignsGrid(),
//               const SizedBox(height: 16),

//               /// ================= Upcoming Appointment =================
//               Text(
//                 LocaleHelper.tr('upcoming_appointment'),
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               ValueListenableBuilder<List<Map<String, dynamic>>>(
//                 valueListenable: PatientAppointmentsPage.appointmentsNotifier,
//                 builder: (_, list, __) {
//                   if (list.isEmpty) {
//                     return _emptyCard(
//                       icon: Icons.event_busy,
//                       text: LocaleHelper.tr('no_upcoming_appointments'),
//                     );
//                   }

//                   final upcoming = list.first;

//                   return UpcomingAppointmentCard(
//                     doctorName: upcoming['doctor'],
//                     date: DateTime.parse(upcoming['date']),
//                     onViewAll: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => const PatientAppointmentsPage(),
//                         ),
//                       );
//                     },
//                   );
//                 },
//               ),

//               const SizedBox(height: 15),

//               /// ================= Recent Visits =================
//               Text(
//                 LocaleHelper.tr('recent_visits'),
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               const RecentVisitsSection(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _emptyCard({required IconData icon, required String text}) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.grey),
//           const SizedBox(width: 10),
//           Text(text, style: const TextStyle(color: Colors.grey)),
//         ],
//       ),
//     );
//   }
// }







