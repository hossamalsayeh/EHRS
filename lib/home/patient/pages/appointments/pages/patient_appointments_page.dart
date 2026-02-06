
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import '../widgets/appointment_card.dart';
import 'patient_booking_page.dart';
import 'dart:ui' as ui;

class PatientAppointmentsPage extends StatefulWidget {
  const PatientAppointmentsPage({super.key});

  /// 🔗 Source of truth
  static final ValueNotifier<List<Map<String, dynamic>>>
      appointmentsNotifier =
      ValueNotifier<List<Map<String, dynamic>>>([]);

  @override
  State<PatientAppointmentsPage> createState() =>
      _PatientAppointmentsPageState();
}

class _PatientAppointmentsPageState
    extends State<PatientAppointmentsPage> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
          child: Scaffold(
            // backgroundColor: Colors.grey[100],
            backgroundColor: const Color(0xffF7F8FA),
            appBar: AppBar(
               backgroundColor: Colors.white,
              title: Text(
                LocaleHelper.tr('appointments'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              // centerTitle: true,
            ),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                valueListenable:
                    PatientAppointmentsPage.appointmentsNotifier,
                builder: (_, appointments, __) {
                  return ListView(
                    children: [
                      ...appointments.map((item) {
                        return AppointmentCard(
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
                        );
                      }).toList(),

                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        icon:
                            const Icon(Icons.add, color: Colors.white),
                        label: Text(
                          LocaleHelper.tr('book_appointment'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          minimumSize:
                              const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const PatientBookingPage(),
                            ),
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














