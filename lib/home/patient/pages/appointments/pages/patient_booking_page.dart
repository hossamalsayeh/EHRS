
import 'dart:io';
import 'dart:ui' as ui;
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/core/models/doctor_model.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PatientBookingPage extends StatefulWidget {
  final String patientId;
  const PatientBookingPage({super.key, required this.patientId});

  @override
  State<PatientBookingPage> createState() => _PatientBookingPageState();
}

class _PatientBookingPageState extends State<PatientBookingPage> {
  List<Map<String, String>> areas = [];
  List<Map<String, String>> specialties = [];

  List<DoctorModel> doctors = [];
  List<DoctorModel> filteredDoctors = [];

  Map<String, String>? selectedArea;
  Map<String, String>? selectedSpecialty;
  DoctorModel? selectedDoctor;

  DateTime? selectedDate;
  String? selectedReason;

  @override
  void initState() {
    super.initState();
    _loadAreasAndSpecialties();
    doctors = FakeDoctorsService.getAllDoctors();
  }

  void _loadAreasAndSpecialties() {
    specialties = AppLookupTables.specialties.entries
        .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
        .toList();

    areas = AppLookupTables.areas.entries
        .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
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

  String _normalize(String input) {
    return input
        .replaceAll(RegExp(r'[إأآا]'), 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .replaceAll('ء', '')
        .replaceAll('ـ', '')
        .toLowerCase();
  }

  void _filterDoctors() {
    if (selectedArea == null || selectedSpecialty == null) return;

    filteredDoctors = doctors.where((doc) {
      final specialtyTexts = AppLookupTables.specialties.entries
          .firstWhere((e) =>
              e.value['en'] == selectedSpecialty!['en'] ||
              e.value['ar'] == selectedSpecialty!['ar'])
          .value;

      final areaTexts = AppLookupTables.areas.entries
          .firstWhere((e) =>
              e.value['en'] == selectedArea!['en'] ||
              e.value['ar'] == selectedArea!['ar'])
          .value;

      return (doc.specialty == specialtyTexts['en'] ||
              doc.specialty == specialtyTexts['ar']) &&
          (doc.area == areaTexts['en'] || doc.area == areaTexts['ar']);
    }).toList();

    selectedDoctor = null;
  }

  void _onDoctorTap() {
    if (selectedSpecialty != null && filteredDoctors.isNotEmpty) {
      _showSelectionSheet(
        title: 'select_doctor',
        items: filteredDoctors
            .map((e) => {
                  'en': e.name,
                  'ar': e.name,
                  'hospital': e.hospital,
                  'image': e.image ?? '',
                  'id': e.id,
                })
            .toList(),
        onSelect: (v) {
          setState(() {
            selectedDoctor = filteredDoctors.firstWhere(
              (d) => d.id == v['id'],
            );
          });
        },
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocaleHelper.tr('please_select_specialty_first')),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        _loadAreasAndSpecialties();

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
                _buildSelectionCard(
                  title: 'select_area',
                  value: selectedArea == null
                      ? null
                      : LocaleHelper.isRTL()
                          ? selectedArea!['ar']
                          : selectedArea!['en'],
                  onTap: () {
                    _showSelectionSheet(
                      title: 'select_area',
                      items: areas,
                      onSelect: (v) {
                        setState(() {
                          selectedArea = v;
                          _filterDoctors();
                        });
                      },
                    );
                  },
                ),

                _buildSelectionCard(
                  title: 'select_specialty',
                  value: selectedSpecialty == null
                      ? null
                      : LocaleHelper.isRTL()
                          ? selectedSpecialty!['ar']
                          : selectedSpecialty!['en'],
                  onTap: selectedArea == null
                      ? null
                      : () {
                          _showSelectionSheet(
                            title: 'select_specialty',
                            items: specialties,
                            onSelect: (v) {
                              setState(() {
                                selectedSpecialty = v;
                                _filterDoctors();
                              });
                            },
                          );
                        },
                ),

                _buildSelectionCard(
                  title: 'select_doctor',
                  value: selectedDoctor == null
                      ? null
                      : selectedDoctor!.name,
                  onTap: _onDoctorTap,
                ),

                _buildSelectionCard(
                  title: 'select_date',
                  value: selectedDate == null
                      ? null
                      : _formatDate(selectedDate!),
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

                ...AppLookupTables.reasons.entries.map((entry) {
                  final rKey = entry.key;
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
                              LocaleHelper.isRTL()
                                  ? entry.value['ar']!
                                  : entry.value['en']!,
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

  Widget _buildSelectionCard({
    required String title,
    required String? value,
    required VoidCallback? onTap,
  }) {
    final r = Responsive(context);

    return _PressableCard(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: r.h(10)),
        padding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(14)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(12)),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              value ?? LocaleHelper.tr(title),
              style: TextStyle(
                color: value == null ? Colors.grey : Colors.black87,
                fontSize: r.sp(14),
              ),
            ),
            Icon(Icons.arrow_drop_down, color: Colors.grey),
          ],
        ),
      ),
    );
  }



  void _showSelectionSheet({
  required String title,
  required List<dynamic> items,
  required Function(dynamic) onSelect,
}) {
  final r = Responsive(context);
  List<dynamic> filtered = List.from(items);
  TextEditingController searchCtrl = TextEditingController();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54, 
    builder: (_) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.pop(context), 
        child: StatefulBuilder(
          builder: (context, setModal) {
            final bottomPadding =
                MediaQuery.of(context).viewInsets.bottom;

            return Directionality(
              textDirection: LocaleHelper.getTextDirection(),
              child: GestureDetector(
                onTap: () {}, 
                child: Padding(
                  padding: EdgeInsets.only(bottom: bottomPadding),
                  child: DraggableScrollableSheet(
                    initialChildSize: 0.55,
                    minChildSize: 0.3,
                    maxChildSize: 0.9,
                    builder: (_, controller) => Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(r.w(20)),
                        ),
                      ),
                      padding: EdgeInsets.all(r.w(16)),
                      child: Column(
                        children: [
                          /// 🔹 Handle
                          Container(
                            width: r.w(50),
                            height: r.h(5),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          SizedBox(height: r.h(12)),

                          Text(
                            LocaleHelper.tr(title),
                            style: TextStyle(
                              fontSize: r.sp(18),
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: r.h(12)),

                          TextField(
                            controller: searchCtrl,
                            textAlign: LocaleHelper.isRTL()
                                ? TextAlign.right
                                : TextAlign.left,
                            decoration: InputDecoration(
                              hintText: LocaleHelper.tr('search'),
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(r.w(12)),
                              ),
                            ),
                            onChanged: (value) {
                              setModal(() {
                                filtered = items.where((e) {
                                  final text = LocaleHelper.isRTL()
                                      ? (e['ar'] ?? e['en'] ?? '')
                                      : (e['en'] ?? e['ar'] ?? '');

                                  return _normalize(text).contains(
                                    _normalize(value),
                                  );
                                }).toList();
                              });
                            },
                          ),

                          SizedBox(height: r.h(12)),

                          Expanded(
                            child: filtered.isEmpty
                                ? Center(
                                    child: Text(
                                      LocaleHelper.tr('noResultsFound'),
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: r.sp(14),
                                      ),
                                    ),
                                  )
                                : ListView.separated(
                                    controller: controller,
                                    itemCount: filtered.length,
                                    separatorBuilder: (_, __) =>
                                        Divider(color: Colors.grey.shade300),
                                    itemBuilder: (_, index) {
                                      final s = filtered[index];

                                      final text = LocaleHelper.isRTL()
                                          ? (s['ar'] ?? s['en'] ?? '')
                                          : (s['en'] ?? s['ar'] ?? '');

                                      final isDoctor = s.containsKey('image');

                                      return ListTile(
                                        leading: isDoctor
                                            ? CircleAvatar(
                                                backgroundImage:
                                                    (s['image'] ?? '')
                                                            .toString()
                                                            .isNotEmpty
                                                        ? (s['image']
                                                                .toString()
                                                                .startsWith(
                                                                    'http')
                                                            ? NetworkImage(
                                                                s['image'])
                                                            : FileImage(
                                                                File(
                                                                    s['image'])))
                                                        : const AssetImage(
                                                                "images/doctor_avatar.png")
                                                            as ImageProvider,
                                              )
                                            : null,

                                        title: Text(text),

                                        subtitle: s['hospital'] != null
                                            ? Text(s['hospital'])
                                            : null,

                                        onTap: () {
                                          Navigator.pop(context);
                                          onSelect(s);
                                        },
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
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
    );

    if (date != null) setState(() => selectedDate = date);
  }

  void _confirmBooking() async {
    if (!_isValid || selectedDoctor == null) return;

    final service = PatientAppointmentsService();

    final reasonText = LocaleHelper.isRTL()
        ? AppLookupTables.reasons[selectedReason]!['ar']
        : AppLookupTables.reasons[selectedReason]!['en'];

    await service.addAppointment(
      patientId: widget.patientId,
      doctorId: selectedDoctor!.id,
      appointmentDate: selectedDate!,
      reasonForVisit: reasonText!,
    );

   

   final current = List<AppointmentModel>.from(
  PatientAppointmentsNotifier.appointments.value,
);

current.add(
  AppointmentModel(
    appointmentId: service.generateShortAppointmentId(),
    patientId: widget.patientId,
    doctorId: selectedDoctor!.id,
    date: selectedDate!,
    reasonForVisit: reasonText!,
    status: AppointmentStatus.pending,
    isCanceled: false,
    createdAt: DateTime.now(),
  ),
);

PatientAppointmentsNotifier.appointments.value = current;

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
        transform:
            _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        margin: EdgeInsets.only(bottom: r.h(8)),
        child: widget.child,
      ),
    );
  }
}







