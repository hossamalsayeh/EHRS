
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import '../widgets/appointment_card.dart';
import 'patient_booking_page.dart';
import 'dart:ui' as ui;

class PatientAppointmentsPage extends StatefulWidget {
  const PatientAppointmentsPage({super.key});

  static final ValueNotifier<List<Map<String, dynamic>>> appointmentsNotifier =
      ValueNotifier<List<Map<String, dynamic>>>([]);

  @override
  State<PatientAppointmentsPage> createState() =>
      _PatientAppointmentsPageState();
}

class _PatientAppointmentsPageState extends State<PatientAppointmentsPage> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
          child: Scaffold(
            backgroundColor: const Color(0xffF7F8FA),
            appBar: AppBar(
              backgroundColor: Colors.white,
              title: Text(
                LocaleHelper.tr('appointments'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                valueListenable: PatientAppointmentsPage.appointmentsNotifier,
                builder: (_, appointments, __) {
                  return ListView(
                    children: [
                      // ==== Appointment Cards مع انيميشن عند الضغط + Shadow ====
                      ...appointments.map((item) {
                        return _PressableCard(
                          onTap: () {},
                          child: AppointmentCard(
                            doctorName: item['doctor'],
                            specialty: item['specialty'],
                            reason: item['reason'],
                            imageUrl: item['image'] ??
                                'https://i.pravatar.cc/150?img=12',
                            date: DateTime.parse(item['date']),
                            onCancel: () {
                              PatientAppointmentsPage
                                  .appointmentsNotifier.value =
                                  appointments
                                      .where((e) => e != item)
                                      .toList();
                            },
                          ),
                        );
                      }).toList(),

                      const SizedBox(height: 20),

                      // ==== زر إضافة موعد مع Animation + Shadow ====
                      _PressableCard(
                        onTap: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const PatientBookingPage()),
                          );

                          if (result != null) {
                            final List<Map<String, dynamic>> updated =
                                List<Map<String, dynamic>>.from(appointments)
                                  ..add(result);

                            updated.sort((a, b) {
                              final dateA = DateTime.parse(a['date']);
                              final dateB = DateTime.parse(b['date']);
                              return dateA.compareTo(dateB);
                            });

                            PatientAppointmentsPage.appointmentsNotifier.value =
                                updated;
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 14, horizontal: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.add, color: Colors.white),
                              const SizedBox(width: 8),
                              Text(
                                LocaleHelper.tr('book_appointment'),
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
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
}

/// Wrapper للكروت والازرار مع Animation + Shadow
class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _PressableCard({required this.child, required this.onTap});

  @override
  State<_PressableCard> createState() => _PressableCardState();
}

class _PressableCardState extends State<_PressableCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 120));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          boxShadow: _pressed
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: widget.child,
      ),
    );
  }
}










// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import '../widgets/appointment_card.dart';
// import 'patient_booking_page.dart';
// import 'dart:ui' as ui;

// class PatientAppointmentsPage extends StatefulWidget {
//   const PatientAppointmentsPage({super.key});

//   /// 🔗 Source of truth
//   static final ValueNotifier<List<Map<String, dynamic>>>
//       appointmentsNotifier =
//       ValueNotifier<List<Map<String, dynamic>>>([]);

//   @override
//   State<PatientAppointmentsPage> createState() =>
//       _PatientAppointmentsPageState();
// }

// class _PatientAppointmentsPageState
//     extends State<PatientAppointmentsPage> {
//   @override
//   Widget build(BuildContext context) {
//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? ui.TextDirection.rtl
//               : ui.TextDirection.ltr,
//           child: Scaffold(
//             // backgroundColor: Colors.grey[100],
//             backgroundColor: const Color(0xffF7F8FA),
//             appBar: AppBar(
//                backgroundColor: Colors.white,
//               title: Text(
//                 LocaleHelper.tr('appointments'),
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//               // centerTitle: true,
//             ),
//             body: Padding(
//               padding: const EdgeInsets.all(16),
//               child: ValueListenableBuilder<List<Map<String, dynamic>>>(
//                 valueListenable:
//                     PatientAppointmentsPage.appointmentsNotifier,
//                 builder: (_, appointments, __) {
//                   return ListView(
//                     children: [
//                       ...appointments.map((item) {
//                         return AppointmentCard(
//                           doctorName: item['doctor'],
//                           specialty: item['specialty'],
//                           reason: item['reason'],
//                           imageUrl: item['image'] ??
//                               'https://i.pravatar.cc/150?img=12',
//                           date: DateTime.parse(item['date']),
//                           onCancel: () {
//                             PatientAppointmentsPage
//                                 .appointmentsNotifier.value =
//                                 appointments
//                                     .where((e) => e != item)
//                                     .toList();
//                           },
//                         );
//                       }).toList(),

//                       const SizedBox(height: 20),

//                       ElevatedButton.icon(
//                         icon:
//                             const Icon(Icons.add, color: Colors.white),
//                         label: Text(
//                           LocaleHelper.tr('book_appointment'),
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.blue,
//                           minimumSize:
//                               const Size(double.infinity, 50),
//                           shape: RoundedRectangleBorder(
//                             borderRadius:
//                                 BorderRadius.circular(14),
//                           ),
//                         ),
//                         onPressed: () async {
//                           final result = await Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) =>
//                                   const PatientBookingPage(),
//                             ),
//                           );


//                           if (result != null) {
//   final List<Map<String, dynamic>> updated =
//       List<Map<String, dynamic>>.from(appointments)
//         ..add(result);

//   updated.sort((a, b) {
//     final dateA = DateTime.parse(a['date']);
//     final dateB = DateTime.parse(b['date']);
//     return dateA.compareTo(dateB);
//   });

//   PatientAppointmentsPage.appointmentsNotifier.value =
//       updated;
// }


//                         },
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }














