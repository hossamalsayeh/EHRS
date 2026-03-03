


import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'dart:ui' as ui;
import 'package:intl/intl.dart';
import 'dart:io';

class PatientBookingPage extends StatefulWidget {
  final String patientId;

  const PatientBookingPage({super.key, required this.patientId});

  @override
  State<PatientBookingPage> createState() => _PatientBookingPageState();
}

class _PatientBookingPageState extends State<PatientBookingPage> {
  List<String> areas = [];
  List<String> specialties = [];
  List<Map<String, dynamic>> doctors = [];
  List<Map<String, dynamic>> filteredDoctors = [];

  String? selectedArea;
  String? selectedSpecialty;
  Map<String, dynamic>? selectedDoctor;
  DateTime? selectedDate;
  String? selectedReason;

  final reasons = [
    'follow_up',
    'routine_checkup',
    'consultation',
    'lab_results_review',
  ];

  @override
  void initState() {
    super.initState();
    areas = FakeDoctorsService.getAllDoctors()
        .map((d) => (d['area'] ?? ' ').toString())
        .toSet()
        .toList();
    specialties = FakeDoctorsService.getAllDoctors()
        .map((d) => (d['specialty'] ?? '').toString())
        .toSet()
        .toList();
  }

  bool get _isValid =>
      selectedArea != null &&
      selectedSpecialty != null &&
      selectedDoctor != null &&
      selectedDate != null &&
      selectedReason != null;

  String _formatDate(DateTime date) {
    return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                LocaleHelper.tr('book_new_appointment'),
                style: TextStyle(fontSize: r.sp(20)),
              ),
            ),
            body: ListView(
              padding: EdgeInsets.all(r.w(16)),
              children: [
                _buildSelector(
                  r: r,
                  titleKey: 'select_area',
                  value: selectedArea,
                  icon: Icons.location_on,
                  onTap: () => _openSearchSheet(
                    title: 'select_area',
                    items: areas,
                    r: r,
                    onSelect: (v) {
                      setState(() {
                        selectedArea = v;
                        selectedSpecialty = null;
                        selectedDoctor = null;
                        filteredDoctors = [];
                      });
                    },
                  ),
                ),
                _buildSelector(
                  r: r,
                  titleKey: 'select_specialty',
                  value: selectedSpecialty,
                  icon: Icons.medical_services,
                  onTap: selectedArea == null
                      ? null
                      : () => _openSearchSheet(
                          title: 'select_specialty',
                          items: specialties,
                          r: r,
                          onSelect: (v) {
                            selectedSpecialty = v;
                            doctors = FakeDoctorsService.getAllDoctors()
                                .where((d) => (d['specialty'] ?? '') == v)
                                .toList();
                            filteredDoctors = doctors
                                .where((d) => (d['area'] ?? '') == selectedArea)
                                .toList();
                            setState(() => selectedDoctor = null);
                          },
                        ),
                ),
                _buildSelector(
                  r: r,
                  titleKey: 'select_doctor',
                  value: selectedDoctor?['name'],
                  icon: Icons.person,
                  onTap: selectedSpecialty == null || filteredDoctors.isEmpty
                      ? null
                      : _openDoctorSheet,
                ),
                _buildSelector(
                  r: r,
                  titleKey: 'select_date',
                  value: selectedDate == null
                      ? null
                      : _formatDate(selectedDate!),
                  icon: Icons.calendar_today,
                  onTap: _pickDate,
                ),
                SizedBox(height: r.h(12)),
                Text(
                  LocaleHelper.tr('reason_for_visit'),
                  style: TextStyle(
                    fontSize: r.sp(16),
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                SizedBox(height: r.h(12)),
                ...reasons.map((rKey) {
                  final selected = selectedReason == rKey;
                  return _PressableCard(
                    onTap: () => setState(() => selectedReason = rKey),
                    child: Container(
                      margin: EdgeInsets.only(bottom: r.h(6)),
                      padding: EdgeInsets.all(r.w(14)),
                      decoration: BoxDecoration(
                        color: selected ? Colors.blue : Colors.white,
                        borderRadius: BorderRadius.circular(r.w(14)),
                        border: Border.all(color: Colors.blue),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: selected ? Colors.white : Colors.grey,
                            size: r.sp(20),
                          ),
                          SizedBox(width: r.w(12)),
                          Expanded(
                            child: Text(
                              LocaleHelper.tr(rKey),
                              style: TextStyle(
                                color: selected ? Colors.white : Colors.blue,
                                fontWeight: FontWeight.w600,
                                fontSize: r.sp(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
                SizedBox(height: r.h(24)),
                _PressableCard(
                  onTap: _isValid ? _confirmBooking : null,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: r.h(14)),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _isValid ? Colors.blue : Colors.grey[400],
                      borderRadius: BorderRadius.circular(r.w(14)),
                    ),
                    child: Text(
                      LocaleHelper.tr('confirm_booking'),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: r.sp(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSelector({
    required Responsive r,
    required String titleKey,
    required String? value,
    required IconData icon,
    required VoidCallback? onTap,
  }) {
    return _PressableCard(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: r.h(10)),
        padding: EdgeInsets.all(r.w(16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(14)),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue, size: r.sp(16)),
            SizedBox(width: r.w(12)),
            Expanded(
              child: Text(
                value ?? LocaleHelper.tr(titleKey),
                style: TextStyle(
                  color: value == null ? Colors.grey : Colors.black,
                  fontSize: r.sp(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openSearchSheet({
    required String title,
    required List<String> items,
    required Responsive r,
    required Function(String) onSelect,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
      ),
      builder: (_) {
        List<String> filtered = List.from(items);
        return StatefulBuilder(
          builder: (_, setModal) {
            return Padding(
              padding: EdgeInsets.all(r.w(12)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    LocaleHelper.tr(title),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: r.sp(16),
                    ),
                  ),
                  SizedBox(height: r.h(16)),
                  TextField(
                    decoration: InputDecoration(
                      hintText: LocaleHelper.tr('search'),
                      prefixIcon: Icon(Icons.search, size: r.sp(20)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(r.w(12)),
                      ),
                    ),
                    onChanged: (value) {
                      setModal(() {
                        filtered = items
                            .where(
                              (e) =>
                                  e.toLowerCase().contains(value.toLowerCase()),
                            )
                            .toList();
                      });
                    },
                  ),
                  SizedBox(height: r.h(10)),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (_, index) {
                        final item = filtered[index];
                        return ListTile(
                          title: Text(
                            item,
                            style: TextStyle(fontSize: r.sp(12)),
                          ),
                          onTap: () {
                            Navigator.pop(context);
                            onSelect(item);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _openDoctorSheet() {
    final r = Responsive(context);

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
      ),
      builder: (_) {
        return ListView(
          padding: EdgeInsets.all(r.w(16)),
          children: filteredDoctors.map((doctor) {
            final name = doctor['name'] ?? 'Unknown Doctor';
            final hospital = doctor['hospital'] ?? '';
            final image = doctor['image'] ?? '';

            return ListTile(
              leading: CircleAvatar(
                backgroundImage: image.toString().isNotEmpty
                    ? (image.toString().startsWith('http')
                          ? NetworkImage(image)
                          : FileImage(File(image)))
                    : const AssetImage("images/patient.avif") as ImageProvider,
              ),
              title: Text(name, style: TextStyle(fontSize: r.sp(12))),
              subtitle: Text(hospital, style: TextStyle(fontSize: r.sp(10))),
              onTap: () {
                final chosenDoctor = FakeDoctorsService.getAllDoctors()
                    .firstWhere(
                      (d) => (d['name'] ?? '') == name,
                      orElse: () => doctor,
                    );
                setState(() => selectedDoctor = chosenDoctor);
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  void _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      locale: LocaleHelper.currentLocale,
      builder: (context, child) {
        return LocaleHelper.isRTL()
            ? Directionality(textDirection: ui.TextDirection.rtl, child: child!)
            : child!;
      },
    );

    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  void _confirmBooking() async {
    if (!_isValid || selectedDoctor == null) return;

    final service = PatientAppointmentsService();

    await service.addAppointment(
      patientId: widget.patientId,
      doctorId: selectedDoctor!['id'].toString(),
      appointmentDate: selectedDate!,
      reasonForVisit: selectedReason!,
    );

    final currentAppointments = List<Map<String, dynamic>>.from(
      PatientAppointmentsNotifier.appointments.value,
    );
    currentAppointments.add({
      "PatientId": widget.patientId,
      "DoctorId": selectedDoctor!['id'].toString(),
      "AppointmentDate": selectedDate!.toIso8601String(),
      "ReasonForVisit": selectedReason!,
    });
    PatientAppointmentsNotifier.appointments.value = currentAppointments;

    Navigator.pop(context, true);
  }
}

class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const _PressableCard({required this.child, this.onTap});

  @override
  State<_PressableCard> createState() => _PressableCardState();
}

class _PressableCardState extends State<_PressableCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return GestureDetector(
      onTapDown: (_) {
        if (widget.onTap != null) setState(() => _pressed = true);
      },
      onTapUp: (_) async {
        if (widget.onTap != null) {
          await Future.delayed(const Duration(milliseconds: 40));
          if (mounted) setState(() => _pressed = false);
          widget.onTap!();
        }
      },
      onTapCancel: () {
        if (widget.onTap != null) setState(() => _pressed = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 40),
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        margin: EdgeInsets.only(bottom: r.h(8)),
        decoration: BoxDecoration(
          boxShadow: _pressed
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: r.w(1),
                    offset: Offset(0, r.h(1)),
                  ),
                ]
              : [],
        ),
        child: widget.child,
      ),
    );
  }
}
