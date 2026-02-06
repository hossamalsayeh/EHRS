import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/patient/patient_doctors_service.dart';
import 'package:intl/intl.dart';
import 'dart:ui' as ui; // ✅ FIX TextDirection

class PatientBookingPage extends StatefulWidget {
  const PatientBookingPage({super.key});

  @override
  State<PatientBookingPage> createState() => _PatientBookingPageState();
}

class _PatientBookingPageState extends State<PatientBookingPage> {
  final PatientDoctorsService _service = PatientDoctorsService();

  List<String> areas = [];
  List<String> specialties = [];
  List<Map<String, String>> doctors = [];
  List<Map<String, String>> filteredDoctors = [];

  String? selectedArea;
  String? selectedSpecialty;
  Map<String, String>? selectedDoctor;

  DateTime? selectedDate;
  String status = 'waiting';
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
    areas = _service.areas;
    specialties = _service.specialties;
  }

  String _formatDate(DateTime date) {
    return DateFormat.yMMMMd(
      LocaleHelper.currentLanguage,
    ).format(date);
  }

  bool get _isValid =>
      selectedArea != null &&
      selectedSpecialty != null &&
      selectedDoctor != null &&
      selectedDate != null &&
      selectedReason != null;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr, // ✅ FIX
          child: Scaffold(
            backgroundColor: Colors.grey[100],
            appBar: AppBar(
              title: Text(
                LocaleHelper.tr('book_new_appointment'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              centerTitle: true,
            ),
            body: ListView(
              padding: const EdgeInsets.only(top:16,right: 16,left: 16,bottom: 60 ),
              children: [
                _selector(
                  icon: Icons.location_on,
                  titleKey: 'select_area',
                  value: selectedArea == null
                      ? null
                      : LocaleHelper.tr(selectedArea!),
                  onTap: () => _openSearchSheet(
                    title: 'select_area',
                    items: areas,
                    onSelect: (v) {
                      setState(() {
                        selectedArea = v;
                        selectedSpecialty = null;
                        selectedDoctor = null;
                      });
                    },
                  ),
                ),

                _selector(
                  icon: Icons.medical_services,
                  titleKey: 'select_specialty',
                  value: selectedSpecialty == null
                      ? null
                      : LocaleHelper.tr(selectedSpecialty!),
                  onTap: selectedArea == null
                      ? null
                      : () => _openSearchSheet(
                            title: 'select_specialty',
                            items: specialties,
                            onSelect: (v) async {
                              selectedSpecialty = v;
                              doctors =
                                  await _service.getDoctorsBySpecialty(v);
                              filteredDoctors = doctors;
                              setState(() => selectedDoctor = null);
                            },
                          ),
                ),

                _selector(
                  icon: Icons.person,
                  titleKey: 'select_doctor',
                  value: selectedDoctor?['name'],
                  onTap:
                      selectedSpecialty == null ? null : _openDoctorSheet,
                ),

                _selector(
                  icon: Icons.calendar_today,
                  titleKey: 'select_date',
                  value: selectedDate == null
                      ? null
                      : _formatDate(selectedDate!),
                  onTap: _pickDate,
                ),

                _selector(
                  icon: Icons.timelapse,
                  titleKey: 'status',
                  value: LocaleHelper.tr('waiting'),
                  onTap: null,
                ),

                _reasonSection(),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: _isValid ? _confirmBooking : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        _isValid ? Colors.blue : Colors.grey[400],
                    minimumSize: const Size(double.infinity, 52),
                  ),
                  child: Text(
                    LocaleHelper.tr('confirm_booking'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  // ================= UI =================

  Widget _selector({
    required IconData icon,
    required String titleKey,
    required String? value,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                value ?? LocaleHelper.tr(titleKey),
                style: TextStyle(
                  color: value == null ? Colors.grey : Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _reasonSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleHelper.tr('reason_for_visit'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...reasons.map((r) {
          final selected = selectedReason == r;
          return GestureDetector(
            onTap: () => setState(() => selectedReason = r),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: selected ? Colors.blue : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.blue),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle,
                      color: selected ? Colors.white : Colors.grey),
                  const SizedBox(width: 12),
                  Text(
                    LocaleHelper.tr(r),
                    style: TextStyle(
                      color: selected ? Colors.white : Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  // ================= Bottom Sheets =================

  void _openSearchSheet({
    required String title,
    required List<String> items,
    required Function(String) onSelect,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        List<String> filtered = List.from(items);
        return StatefulBuilder(
          builder: (_, setModal) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    LocaleHelper.tr(title),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    decoration: InputDecoration(
                      hintText: LocaleHelper.tr('search'),
                      prefixIcon: const Icon(Icons.search),
                    ),
                    onChanged: (v) {
                      setModal(() {
                        filtered = items
                            .where((e) => LocaleHelper.tr(e)
                                .toLowerCase()
                                .contains(v.toLowerCase()))
                            .toList();
                      });
                    },
                  ),
                  Expanded(
                    child: ListView(
                      children: filtered
                          .map(
                            (e) => ListTile(
                              title: Text(LocaleHelper.tr(e)),
                              onTap: () {
                                onSelect(e);
                                Navigator.pop(context);
                              },
                            ),
                          )
                          .toList(),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _openDoctorSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return StatefulBuilder(
          builder: (_, setModal) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: LocaleHelper.tr('search_doctor'),
                      prefixIcon: const Icon(Icons.search),
                    ),
                    onChanged: (v) {
                      setModal(() {
                        filteredDoctors = doctors
                            .where((d) => d['name']!
                                .toLowerCase()
                                .contains(v.toLowerCase()))
                            .toList();
                      });
                    },
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredDoctors.length,
                      itemBuilder: (_, i) {
                        final d = filteredDoctors[i];
                        return ListTile(
                          title: Text(d['name']!),
                          subtitle:
                              Text(LocaleHelper.tr(d['specialty']!)),
                          onTap: () {
                            setState(() => selectedDoctor = d);
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      locale: Locale(LocaleHelper.currentLanguage),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDate: selectedDate ?? DateTime.now(),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  void _confirmBooking() {
    Navigator.pop(context, {
      'doctor': selectedDoctor!['name'],
      'doctor_id': selectedDoctor!['id'],
      'specialty': selectedDoctor!['specialty'],
      'area': selectedArea,
      'date': selectedDate!.toIso8601String(),
      'status': 'waiting',
      'reason': selectedReason,
    });
  }
}








