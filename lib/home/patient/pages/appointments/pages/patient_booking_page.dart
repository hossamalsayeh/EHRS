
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

  // void _showSelectionSheet({
  //   required String title,
  //   required List<dynamic> items,
  //   required Function(dynamic) onSelect,
  // }) {
  //   final r = Responsive(context);
  //   List<dynamic> filtered = List.from(items);
  //   TextEditingController searchCtrl = TextEditingController();

  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     backgroundColor: Colors.transparent,
  //     builder: (_) {
  //       return StatefulBuilder(
  //         builder: (context, setModal) {
  //           final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

  //           return Padding(
  //             padding: EdgeInsets.only(bottom: bottomPadding),
  //             child: DraggableScrollableSheet(
  //               initialChildSize: 0.5,
  //               minChildSize: 0.3,
  //               maxChildSize: 0.9,
  //               builder: (_, controller) => Directionality(
  //                 textDirection: LocaleHelper.isRTL()
  //                     ? ui.TextDirection.rtl
  //                     : ui.TextDirection.ltr,
  //                 child: Container(
  //                   decoration: BoxDecoration(
  //                     color: Colors.white,
  //                     borderRadius: BorderRadius.vertical(
  //                       top: Radius.circular(r.w(20)),
  //                     ),
  //                   ),
  //                   padding: EdgeInsets.all(r.w(16)),
  //                   child: Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Center(
  //                         child: Container(
  //                           width: 50,
  //                           height: 5,
  //                           decoration: BoxDecoration(
  //                             color: Colors.grey.shade300,
  //                             borderRadius: BorderRadius.circular(10),
  //                           ),
  //                         ),
  //                       ),
  //                       SizedBox(height: r.h(12)),
  //                       Text(
  //                         LocaleHelper.tr(title),
  //                         style: TextStyle(
  //                             fontSize: r.sp(18),
  //                             fontWeight: FontWeight.bold),
  //                       ),
  //                       SizedBox(height: r.h(12)),
  //                       TextField(
  //                         controller: searchCtrl,
  //                         textAlign: LocaleHelper.isRTL()
  //                             ? TextAlign.right
  //                             : TextAlign.left,
  //                         decoration: InputDecoration(
  //                           hintText: LocaleHelper.tr('search'),
  //                           prefixIcon: Icon(Icons.search),
  //                         ),
  //                         onChanged: (value) {
  //                           setModal(() {
  //                             filtered = items.where((e) {
  //                               final text = LocaleHelper.isRTL()
  //                                   ? (e['ar'] ?? e['en'] ?? '')
  //                                   : (e['en'] ?? e['ar'] ?? '');

  //                               return _normalize(text)
  //                                   .contains(_normalize(value));
  //                             }).toList();
  //                           });
  //                         },
  //                       ),
  //                       SizedBox(height: r.h(12)),
  //                       Expanded(
  //                         child: ListView.separated(
  //                           controller: controller,
  //                           itemCount: filtered.length,
  //                           separatorBuilder: (_, __) =>
  //                               Divider(color: Colors.grey.shade300),
  //                           itemBuilder: (_, index) {
  //                             final s = filtered[index];

  //                             return ListTile(
  //                               leading: s.containsKey('image')
  //                                   ? CircleAvatar(
  //                                       backgroundImage:
  //                                           (s['image'] ?? '')
  //                                                   .toString()
  //                                                   .isNotEmpty
  //                                               ? (s['image']
  //                                                       .toString()
  //                                                       .startsWith('http')
  //                                                   ? NetworkImage(s['image'])
  //                                                   : FileImage(
  //                                                       File(s['image'])))
  //                                               : const AssetImage(
  //                                                       "images/doctor_avatar.png")
  //                                                   as ImageProvider,
  //                                     )
  //                                   : null,
  //                               title: Text(
  //                                 LocaleHelper.isRTL()
  //                                     ? (s['ar'] ?? s['en'] ?? '')
  //                                     : (s['en'] ?? s['ar'] ?? ''),
  //                               ),
  //                               subtitle: s['hospital'] != null
  //                                   ? Text(s['hospital'])
  //                                   : null,
  //                               onTap: () {
  //                                 Navigator.pop(context);
  //                                 onSelect(s);
  //                               },
  //                             );
  //                           },
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           );
  //         },
  //       );
  //     },
  //   );
  // }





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
    barrierColor: Colors.black54, // 🔥 overlay
    builder: (_) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.pop(context), // 🔥 click outside closes
        child: StatefulBuilder(
          builder: (context, setModal) {
            final bottomPadding =
                MediaQuery.of(context).viewInsets.bottom;

            return Directionality(
              textDirection: LocaleHelper.getTextDirection(),
              child: GestureDetector(
                onTap: () {}, // 🔥 prevent close inside sheet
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

                          /// 🔹 Title
                          Text(
                            LocaleHelper.tr(title),
                            style: TextStyle(
                              fontSize: r.sp(18),
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: r.h(12)),

                          /// 🔹 Search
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

                          /// 🔹 List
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

    // final current = List<Map<String, dynamic>>.from(
    //   PatientAppointmentsNotifier.appointments.value,
    // );

    // current.add({
    //   "PatientId": widget.patientId,
    //   "DoctorId": selectedDoctor!.id,
    //   "AppointmentDate": selectedDate!.toIso8601String(),
    //   "ReasonForVisit": reasonText,
    // });

    // PatientAppointmentsNotifier.appointments.value = current;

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






















// import 'dart:io';
// import 'dart:ui' as ui;
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// import 'package:ehr_app/core/models/doctor_model.dart';
// import 'package:ehr_app/core/models/appointment_model.dart';

// class PatientBookingPage extends StatefulWidget {
//   final String patientId;

//   const PatientBookingPage({super.key, required this.patientId});

//   @override
//   State<PatientBookingPage> createState() => _PatientBookingPageState();
// }

// class _PatientBookingPageState extends State<PatientBookingPage> {
//   List<Map<String, String>> areas = [];
//   List<Map<String, String>> specialties = [];

//   List<DoctorModel> filteredDoctors = [];

//   Map<String, String>? selectedArea;
//   Map<String, String>? selectedSpecialty;
//   DoctorModel? selectedDoctor;

//   DateTime? selectedDate;
//   String? selectedReason;

//   @override
//   void initState() {
//     super.initState();
//     _loadAreasAndSpecialties();
//   }

//   void _loadAreasAndSpecialties() {
//     specialties = AppLookupTables.specialties.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();

//     areas = AppLookupTables.areas.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();
//   }

//   bool get _isValid =>
//       selectedArea != null &&
//       selectedSpecialty != null &&
//       selectedDoctor != null &&
//       selectedDate != null &&
//       selectedReason != null;

//   String _formatDate(DateTime date) {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   void _filterDoctors() {
//     if (selectedArea == null || selectedSpecialty == null) return;

//     final allDoctors = FakeDoctorsService.getAllDoctors();

//     filteredDoctors = allDoctors.where((doc) {
//       final specialtyMatch =
//           doc.specialty == selectedSpecialty!['en'] ||
//           doc.specialty == selectedSpecialty!['ar'];

//       final areaMatch =
//           doc.area == selectedArea!['en'] ||
//           doc.area == selectedArea!['ar'];

//       return specialtyMatch && areaMatch;
//     }).toList();

//     selectedDoctor = null;
//   }

//   void _onDoctorTap() {
//     if (filteredDoctors.isEmpty) return;

//     _showSelectionSheetDoctor(
//       title: 'select_doctor',
//       items: filteredDoctors,
//       onSelect: (doctor) {
//         setState(() {
//           selectedDoctor = doctor;
//         });
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         _loadAreasAndSpecialties();

//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? ui.TextDirection.rtl
//               : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               title: Text(
//                 LocaleHelper.tr('book_new_appointment'),
//                 style: TextStyle(fontSize: r.sp(18)),
//               ),
//             ),
//             body: ListView(
//               padding: EdgeInsets.all(r.w(16)),
//               children: [
//                 _buildCard(
//                   title: 'select_area',
//                   value: selectedArea == null
//                       ? null
//                       : (LocaleHelper.isRTL()
//                           ? selectedArea!['ar']
//                           : selectedArea!['en']),
//                   onTap: () {
//                     _showSelectionSheet(
//                       title: 'select_area',
//                       items: areas,
//                       onSelect: (v) {
//                         setState(() {
//                           selectedArea = v;
//                           _filterDoctors();
//                         });
//                       },
//                     );
//                   },
//                 ),

//                 _buildCard(
//                   title: 'select_specialty',
//                   value: selectedSpecialty == null
//                       ? null
//                       : (LocaleHelper.isRTL()
//                           ? selectedSpecialty!['ar']
//                           : selectedSpecialty!['en']),
//                   onTap: selectedArea == null
//                       ? null
//                       : () {
//                           _showSelectionSheet(
//                             title: 'select_specialty',
//                             items: specialties,
//                             onSelect: (v) {
//                               setState(() {
//                                 selectedSpecialty = v;
//                                 _filterDoctors();
//                               });
//                             },
//                           );
//                         },
//                 ),

//                 _buildCard(
//                   title: 'select_doctor',
//                   value: selectedDoctor?.name,
//                   onTap: _onDoctorTap,
//                 ),

//                 _buildCard(
//                   title: 'select_date',
//                   value: selectedDate == null
//                       ? null
//                       : _formatDate(selectedDate!),
//                   onTap: _pickDate,
//                 ),

//                 SizedBox(height: r.h(12)),

//                 Text(
//                   LocaleHelper.tr('reason_for_visit'),
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 ),

//                 SizedBox(height: r.h(10)),

//                 ...AppLookupTables.reasons.entries.map((entry) {
//                   final key = entry.key;
//                   final selected = selectedReason == key;

//                   return GestureDetector(
//                     onTap: () => setState(() => selectedReason = key),
//                     child: Container(
//                       margin: EdgeInsets.only(bottom: r.h(6)),
//                       padding: EdgeInsets.all(r.w(12)),
//                       decoration: BoxDecoration(
//                         color: selected ? Colors.blue : Colors.white,
//                         borderRadius: BorderRadius.circular(r.w(12)),
//                         border: Border.all(color: Colors.blue),
//                       ),
//                       child: Text(
//                         LocaleHelper.isRTL()
//                             ? entry.value['ar']!
//                             : entry.value['en']!,
//                         style: TextStyle(
//                           color: selected ? Colors.white : Colors.blue,
//                         ),
//                       ),
//                     ),
//                   );
//                 }),

//                 SizedBox(height: r.h(20)),

//                 ElevatedButton(
//                   onPressed: _isValid ? _confirmBooking : null,
//                   child: Text(LocaleHelper.tr('confirm_booking')),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildCard({
//     required String title,
//     required String? value,
//     required VoidCallback? onTap,
//   }) {
//     final r = Responsive(context);

//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.only(bottom: r.h(10)),
//         padding: EdgeInsets.all(r.w(14)),
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.grey),
//           borderRadius: BorderRadius.circular(r.w(12)),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(value ?? LocaleHelper.tr(title)),
//             const Icon(Icons.arrow_drop_down),
//           ],
//         ),
//       ),
//     );
//   }

//   void _pickDate() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//     );

//     if (date != null) setState(() => selectedDate = date);
//   }

//   void _confirmBooking() async {
//     final service = PatientAppointmentsService();

//     final reasonText = LocaleHelper.isRTL()
//         ? AppLookupTables.reasons[selectedReason]!['ar']
//         : AppLookupTables.reasons[selectedReason]!['en'];

//     await service.addAppointment(
//       patientId: widget.patientId,
//       doctorId: selectedDoctor!.id,
//       appointmentDate: selectedDate!,
//       reasonForVisit: reasonText!,
//     );

//     final current = List<AppointmentModel>.from(
//       PatientAppointmentsNotifier.appointments.value,
//     );

//     current.add(AppointmentModel(
//       appointmentId: '',
//       patientId: widget.patientId,
//       doctorId: selectedDoctor!.id,
//       date: selectedDate!,
//       reasonForVisit: reasonText!,
//       status: AppointmentStatus.pending,
//       isCanceled: false,
//       createdAt: DateTime.now(),
//     ));

//     PatientAppointmentsNotifier.appointments.value = current;

//     Navigator.pop(context, true);
//   }

//   void _showSelectionSheet({
//     required String title,
//     required List<Map<String, String>> items,
//     required Function(Map<String, String>) onSelect,
//   }) {
//     showModalBottomSheet(
//       context: context,
//       builder: (_) {
//         return ListView(
//           children: items
//               .map(
//                 (item) => ListTile(
//                   title: Text(item['en'] ?? ''),
//                   subtitle: Text(item['ar'] ?? ''),
//                   onTap: () {
//                     Navigator.pop(context);
//                     onSelect(item);
//                   },
//                 ),
//               )
//               .toList(),
//         );
//       },
//     );
//   }

//   void _showSelectionSheetDoctor({
//     required String title,
//     required List<DoctorModel> items,
//     required Function(DoctorModel) onSelect,
//   }) {
//     showModalBottomSheet(
//       context: context,
//       builder: (_) {
//         return ListView.builder(
//           itemCount: items.length,
//           itemBuilder: (_, i) {
//             final doctor = items[i];

//             return ListTile(
//               title: Text(doctor.name),
//               subtitle: Text(doctor.hospital),
//               onTap: () {
//                 Navigator.pop(context);
//                 onSelect(doctor);
//               },
//             );
//           },
//         );
//       },
//     );
//   }
// }







































// import 'dart:io';
// import 'dart:ui' as ui;
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientBookingPage extends StatefulWidget {
//   final String patientId;
//   const PatientBookingPage({super.key, required this.patientId});

//   @override
//   State<PatientBookingPage> createState() => _PatientBookingPageState();
// }

// class _PatientBookingPageState extends State<PatientBookingPage> {
//   List<Map<String, String>> areas = [];
//   List<Map<String, String>> specialties = [];
//   List<Map<String, dynamic>> doctors = [];
//   List<Map<String, dynamic>> filteredDoctors = [];

//   Map<String, String>? selectedArea;
//   Map<String, String>? selectedSpecialty;
//   Map<String, dynamic>? selectedDoctor;
//   DateTime? selectedDate;
//   String? selectedReason;

//   @override
//   void initState() {
//     super.initState();
//     _loadAreasAndSpecialties();
//   }

//   void _loadAreasAndSpecialties() {
//     specialties = AppLookupTables.specialties.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();
//     areas = AppLookupTables.areas.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();
//   }

//   bool get _isValid =>
//       selectedArea != null &&
//       selectedSpecialty != null &&
//       selectedDoctor != null &&
//       selectedDate != null &&
//       selectedReason != null;

//   String _formatDate(DateTime date) {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   /// ==== توحيد النصوص للبحث وإلغاء الهمزات والألف المقصورة وطويلة والى والتاء المربوطة ====
//   String _normalize(String input) {
//     return input
//         .replaceAll(RegExp(r'[إأآا]'), 'ا')
//         .replaceAll('ى', 'ي')
//         .replaceAll('ة', 'ه')
//         .replaceAll('ء', '')
//         .replaceAll('ـ', '')
//         .toLowerCase();
//   }

//   void _onDoctorTap() {
//     if (selectedSpecialty != null && filteredDoctors.isNotEmpty) {
//       _showSelectionSheet(
//         title: 'select_doctor',
//         items: filteredDoctors
//             .map((e) => {
//                   'en': e['name'] ?? '',
//                   'ar': e['name'] ?? '',
//                   'hospital': e['hospital'] ?? '',
//                   'image': e['image'] ?? ''
//                 })
//             .toList(),
//         onSelect: (v) {
//           setState(() {
//             selectedDoctor = filteredDoctors.firstWhere(
//                 (d) => d['name'] == v['en'] || d['name'] == v['ar']);
//           });
//         },
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(LocaleHelper.tr('please_select_specialty_first')),
//         ),
//       );
//     }
//   }

//   void _filterDoctors() {
//     if (selectedArea == null || selectedSpecialty == null) return;

//     final allDoctors = FakeDoctorsService.getAllDoctors();

//     filteredDoctors = allDoctors.where((doc) {
//       final docSpecialty = doc['specialty']!;
//       final docArea = doc['area'] ?? '';

//       final specialtyTexts = AppLookupTables.specialties.entries
//           .firstWhere(
//               (e) =>
//                   e.value['en'] == selectedSpecialty!['en'] ||
//                   e.value['ar'] == selectedSpecialty!['ar'])
//           .value;

//       final areaTexts = AppLookupTables.areas.entries
//           .firstWhere(
//               (e) =>
//                   e.value['en'] == selectedArea!['en'] ||
//                   e.value['ar'] == selectedArea!['ar'])
//           .value;

//       return (docSpecialty == specialtyTexts['en'] ||
//               docSpecialty == specialtyTexts['ar']) &&
//           (docArea == areaTexts['en'] || docArea == areaTexts['ar']);
//     }).toList();

//     selectedDoctor = null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         _loadAreasAndSpecialties();

//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? ui.TextDirection.rtl
//               : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               centerTitle: true,
//               title: Text(
//                 LocaleHelper.tr('book_new_appointment'),
//                 style: TextStyle(fontSize: r.sp(20)),
//               ),
//             ),
//             body: ListView(
//               padding: EdgeInsets.all(r.w(16)),
//               children: [
//                 // المحافظه
//                 _buildSelectionCard(
//                   title: 'select_area',
//                   value: selectedArea == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedArea!['ar']
//                           : selectedArea!['en'],
//                   onTap: () {
//                     _showSelectionSheet(
//                       title: 'select_area',
//                       items: areas,
//                       onSelect: (v) {
//                         setState(() {
//                           selectedArea = v;
//                           _filterDoctors();
//                         });
//                       },
//                     );
//                   },
//                 ),
//                 // التخصص
//                 _buildSelectionCard(
//                   title: 'select_specialty',
//                   value: selectedSpecialty == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedSpecialty!['ar']
//                           : selectedSpecialty!['en'],
//                   onTap: selectedArea == null
//                       ? null
//                       : () {
//                           _showSelectionSheet(
//                             title: 'select_specialty',
//                             items: specialties,
//                             onSelect: (v) {
//                               setState(() {
//                                 selectedSpecialty = v;
//                                 _filterDoctors();
//                               });
//                             },
//                           );
//                         },
//                 ),
//                 // الدكتور
//                 _buildSelectionCard(
//                   title: 'select_doctor',
//                   value: selectedDoctor == null
//                       ? null
//                       : selectedDoctor!['name'],
//                   onTap: _onDoctorTap,
//                 ),
//                 // التاريخ
//                 _buildSelectionCard(
//                   title: 'select_date',
//                   value: selectedDate == null ? null : _formatDate(selectedDate!),
//                   onTap: _pickDate,
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Text(
//                   LocaleHelper.tr('reason_for_visit'),
//                   style: TextStyle(
//                     fontSize: r.sp(16),
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).primaryColor,
//                   ),
//                 ),
//                 SizedBox(height: r.h(12)),
//                 ...AppLookupTables.reasons.entries.map((entry) {
//                   final rKey = entry.key;
//                   final selected = selectedReason == rKey;
//                   return _PressableCard(
//                     onTap: () => setState(() => selectedReason = rKey),
//                     child: Container(
//                       margin: EdgeInsets.only(bottom: r.h(6)),
//                       padding: EdgeInsets.all(r.w(14)),
//                       decoration: BoxDecoration(
//                         color: selected ? Colors.blue : Colors.white,
//                         borderRadius: BorderRadius.circular(r.w(14)),
//                         border: Border.all(color: Colors.blue),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.check_circle,
//                             color: selected ? Colors.white : Colors.grey,
//                             size: r.sp(20),
//                           ),
//                           SizedBox(width: r.w(12)),
//                           Expanded(
//                             child: Text(
//                               LocaleHelper.isRTL()
//                                   ? entry.value['ar']!
//                                   : entry.value['en']!,
//                               style: TextStyle(
//                                 color: selected ? Colors.white : Colors.blue,
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: r.sp(12),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }).toList(),
//                 SizedBox(height: r.h(24)),
//                 _PressableCard(
//                   onTap: _isValid ? _confirmBooking : null,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(vertical: r.h(14)),
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: _isValid ? Colors.blue : Colors.grey[400],
//                       borderRadius: BorderRadius.circular(r.w(14)),
//                     ),
//                     child: Text(
//                       LocaleHelper.tr('confirm_booking'),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: r.sp(14),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildSelectionCard({
//     required String title,
//     required String? value,
//     required VoidCallback? onTap,
//   }) {
//     final r = Responsive(context);
//     return _PressableCard(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.only(bottom: r.h(10)),
//         padding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(14)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(12)),
//           border: Border.all(color: Colors.grey.shade400),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               value ?? LocaleHelper.tr(title),
//               style: TextStyle(
//                 color: value == null ? Colors.grey : Colors.black87,
//                 fontSize: r.sp(14),
//               ),
//             ),
//             Icon(Icons.arrow_drop_down, color: Colors.grey),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showSelectionSheet({
//     required String title,
//     required List<dynamic> items,
//     required Function(dynamic) onSelect,
//   }) {
//     final r = Responsive(context);
//     List<dynamic> filtered = List.from(items);
//     TextEditingController searchCtrl = TextEditingController();

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) {
//         return StatefulBuilder(
//           builder: (context, setModal) {
//             final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
//             return Padding(
//               padding: EdgeInsets.only(bottom: bottomPadding),
//               child: DraggableScrollableSheet(
//                 initialChildSize: 0.5,
//                 minChildSize: 0.3,
//                 maxChildSize: 0.9,
//                 builder: (_, controller) => Directionality(
//                   textDirection: LocaleHelper.isRTL()
//                       ? ui.TextDirection.rtl 
//                       : ui.TextDirection.ltr,
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.vertical(
//                         top: Radius.circular(r.w(20)),
//                       ),
//                     ),
//                     padding: EdgeInsets.all(r.w(16)),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Center(
//                           child: Container(
//                             width: 50,
//                             height: 5,
//                             decoration: BoxDecoration(
//                               color: Colors.grey.shade300,
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: r.h(12)),
//                         Text(
//                           LocaleHelper.tr(title),
//                           style: TextStyle(
//                               fontSize: r.sp(18), fontWeight: FontWeight.bold),
//                         ),
//                         SizedBox(height: r.h(12)),
//                         TextField(
//                           controller: searchCtrl,
//                           textAlign: LocaleHelper.isRTL()
//                               ? TextAlign.right
//                               : TextAlign.left,
//                           decoration: InputDecoration(
//                             hintText: LocaleHelper.tr('search'),
//                             prefixIcon: Icon(Icons.search),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(r.w(12)),
//                               borderSide:
//                                   BorderSide(color: Colors.grey.shade400),
//                             ),
//                             contentPadding: EdgeInsets.symmetric(
//                               vertical: r.h(10),
//                               horizontal: r.w(12),
//                             ),
//                           ),
//                           onChanged: (value) {
//                             setModal(() {
//                               filtered = items
//                                   .where((e) {
//                                     final text = LocaleHelper.isRTL()
//                                         ? (e['ar'] ?? e['en'] ?? '')
//                                         : (e['en'] ?? e['ar'] ?? '');
//                                     return _normalize(text)
//                                         .contains(_normalize(value));
//                                   })
//                                   .toList();
//                             });
//                           },
//                         ),
//                         SizedBox(height: r.h(12)),
//                         Expanded(
//                           child: filtered.isEmpty
//                               ? Center(
//                                   child: Text(
//                                     LocaleHelper.tr('noResultsFound'),
//                                     style: TextStyle(
//                                       color: Colors.grey,
//                                       fontSize: r.sp(14),
//                                     ),
//                                   ),
//                                 )
//                               : ListView.separated(
//                                   controller: controller,
//                                   itemCount: filtered.length,
//                                   separatorBuilder: (_, __) =>
//                                       Divider(color: Colors.grey.shade300),
//                                   itemBuilder: (_, index) {
//                                     final s = filtered[index];
//                                     final isSelected = s == selectedArea ||
//                                         s == selectedSpecialty ||
//                                         s == selectedDoctor;
//                                     return ListTile(
//                                       leading: s.containsKey('image')
//                                           ? CircleAvatar(
//                                               backgroundImage:
//                                                   (s['image'] ?? '').toString().isNotEmpty
//                                                       ? (s['image'].toString().startsWith('http')
//                                                           ? NetworkImage(s['image'])
//                                                           : FileImage(File(s['image'])))
//                                                       : const AssetImage("images/doctor_avatar.png")
//                                                           as ImageProvider,
//                                             )
//                                           : null,
//                                       title: Text(
//                                         LocaleHelper.isRTL()
//                                             ? (s['ar'] ?? s['en'] ?? '')
//                                             : (s['en'] ?? s['ar'] ?? ''),
//                                         style: TextStyle(
//                                           fontWeight: isSelected
//                                               ? FontWeight.bold
//                                               : FontWeight.normal,
//                                           color: isSelected
//                                               ? Colors.blueAccent
//                                               : Colors.black87,
//                                         ),
//                                       ),
//                                       subtitle: s['hospital'] != null
//                                           ? Text(s['hospital'],
//                                               style: TextStyle(fontSize: r.sp(12)))
//                                           : null,
//                                       trailing: isSelected
//                                           ? Icon(Icons.check, color: Colors.blueAccent)
//                                           : null,
//                                       onTap: () {
//                                         Navigator.pop(context);
//                                         onSelect(s);
//                                       },
//                                     );
//                                   },
//                                 ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   void _pickDate() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//       locale: LocaleHelper.currentLocale,
//       builder: (context, child) {
//         return LocaleHelper.isRTL()
//             ? Directionality(textDirection: ui.TextDirection.rtl, child: child!)
//             : child!;
//       },
//     );

//     if (date != null) setState(() => selectedDate = date);
//   }

//   void _confirmBooking() async {
//     if (!_isValid || selectedDoctor == null) return;

//     final service = PatientAppointmentsService();

//     final reasonText = LocaleHelper.isRTL()
//         ? AppLookupTables.reasons[selectedReason]!['ar']
//         : AppLookupTables.reasons[selectedReason]!['en'];

//     await service.addAppointment(
//       patientId: widget.patientId,
//       doctorId: selectedDoctor!['id'].toString(),
//       appointmentDate: selectedDate!,
//       reasonForVisit: reasonText!,
//     );

//     final currentAppointments = List<Map<String, dynamic>>.from(
//       PatientAppointmentsNotifier.appointments.value,
//     );
//     currentAppointments.add({
//       "PatientId": widget.patientId,
//       "DoctorId": selectedDoctor!['id'].toString(),
//       "AppointmentDate": selectedDate!.toIso8601String(),
//       "ReasonForVisit": reasonText,
//     });
//     PatientAppointmentsNotifier.appointments.value = currentAppointments;

//     Navigator.pop(context, true);
//   }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback? onTap;
//   const _PressableCard({required this.child, this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;
//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     return GestureDetector(
//       onTapDown: (_) {
//         if (widget.onTap != null) setState(() => _pressed = true);
//       },
//       onTapUp: (_) async {
//         if (widget.onTap != null) {
//           await Future.delayed(const Duration(milliseconds: 40));
//           if (mounted) setState(() => _pressed = false);
//           widget.onTap!();
//         }
//       },
//       onTapCancel: () {
//         if (widget.onTap != null) setState(() => _pressed = false);
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 40),
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         margin: EdgeInsets.only(bottom: r.h(8)),
//         decoration: BoxDecoration(
//           boxShadow: _pressed
//               ? [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: r.w(1),
//                     offset: Offset(0, r.h(1)),
//                   ),
//                 ]
//               : [],
//         ),
//         child: widget.child,
//       ),
//     );
//   }
// }

























// import 'dart:io';
// import 'dart:ui' as ui;
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientBookingPage extends StatefulWidget {
//   final String patientId;

//   const PatientBookingPage({super.key, required this.patientId});

//   @override
//   State<PatientBookingPage> createState() => _PatientBookingPageState();
// }

// class _PatientBookingPageState extends State<PatientBookingPage> {
//   List<Map<String, String>> areas = [];
//   List<Map<String, String>> specialties = [];
//   List<Map<String, dynamic>> doctors = [];
//   List<Map<String, dynamic>> filteredDoctors = [];

//   Map<String, String>? selectedArea;
//   Map<String, String>? selectedSpecialty;
//   Map<String, dynamic>? selectedDoctor;
//   DateTime? selectedDate;
//   String? selectedReason;

//   @override
//   void initState() {
//     super.initState();
//     _loadAreasAndSpecialties();
//   }

//   void _loadAreasAndSpecialties() {
//     specialties = AppLookupTables.specialties.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();
//     areas = AppLookupTables.areas.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();
//   }

//   bool get _isValid =>
//       selectedArea != null &&
//       selectedSpecialty != null &&
//       selectedDoctor != null &&
//       selectedDate != null &&
//       selectedReason != null;

//   String _formatDate(DateTime date) {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   void _onDoctorTap() {
//     if (selectedSpecialty != null && filteredDoctors.isNotEmpty) {
//       _showSelectionSheet(
//         title: 'select_doctor',
//         items: filteredDoctors
//             .map((e) => {
//                   'en': e['name'] ?? '',
//                   'ar': e['name'] ?? '',
//                   'hospital': e['hospital'] ?? '',
//                   'image': e['image'] ?? ''
//                 })
//             .toList(),
//         onSelect: (v) {
//           setState(() {
//             selectedDoctor = filteredDoctors.firstWhere(
//                 (d) => d['name'] == v['en'] || d['name'] == v['ar']);
//           });
//         },
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(LocaleHelper.tr('please_select_specialty_first')),
//         ),
//       );
//     }
//   }

//   void _filterDoctors() {
//     if (selectedArea == null || selectedSpecialty == null) return;

//     final allDoctors = FakeDoctorsService.getAllDoctors();

//     filteredDoctors = allDoctors.where((doc) {
//       final docSpecialty = doc['specialty']!;
//       final docArea = doc['area']!;

//       final specialtyTexts = AppLookupTables.specialties.entries
//           .firstWhere(
//               (e) =>
//                   e.value['en'] == selectedSpecialty!['en'] ||
//                   e.value['ar'] == selectedSpecialty!['ar'])
//           .value;

//       final areaTexts = AppLookupTables.areas.entries
//           .firstWhere(
//               (e) =>
//                   e.value['en'] == selectedArea!['en'] ||
//                   e.value['ar'] == selectedArea!['ar'])
//           .value;

//       return (docSpecialty == specialtyTexts['en'] ||
//               docSpecialty == specialtyTexts['ar']) &&
//           (docArea == areaTexts['en'] || docArea == areaTexts['ar']);
//     }).toList();

//     selectedDoctor = null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         _loadAreasAndSpecialties();

//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? ui.TextDirection.rtl
//               : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               centerTitle: true,
//               title: Text(
//                 LocaleHelper.tr('book_new_appointment'),
//                 style: TextStyle(fontSize: r.sp(20)),
//               ),
//             ),
//             body: ListView(
//               padding: EdgeInsets.all(r.w(16)),
//               children: [
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_area',
//                   value: selectedArea == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedArea!['ar']
//                           : selectedArea!['en'],
//                   icon: Icons.location_on,
//                   onTap: () => _showSelectionSheet(
//                     title: 'select_area',
//                     items: areas,
//                     onSelect: (v) {
//                       setState(() {
//                         selectedArea = v;
//                         _filterDoctors();
//                       });
//                     },
//                   ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_specialty',
//                   value: selectedSpecialty == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedSpecialty!['ar']
//                           : selectedSpecialty!['en'],
//                   icon: Icons.medical_services,
//                   onTap: selectedArea == null
//                       ? null
//                       : () => _showSelectionSheet(
//                             title: 'select_specialty',
//                             items: specialties,
//                             onSelect: (v) {
//                               setState(() {
//                                 selectedSpecialty = v;
//                                 _filterDoctors();
//                               });
//                             },
//                           ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_doctor',
//                   value: selectedDoctor?['name'],
//                   icon: Icons.person,
//                   onTap: _onDoctorTap,
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_date',
//                   value:
//                       selectedDate == null ? null : _formatDate(selectedDate!),
//                   icon: Icons.calendar_today,
//                   onTap: _pickDate,
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Text(
//                   LocaleHelper.tr('reason_for_visit'),
//                   style: TextStyle(
//                     fontSize: r.sp(16),
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).primaryColor,
//                   ),
//                 ),
//                 SizedBox(height: r.h(12)),
//                 ...AppLookupTables.reasons.entries.map((entry) {
//                   final rKey = entry.key;
//                   final selected = selectedReason == rKey;
//                   return _PressableCard(
//                     onTap: () => setState(() => selectedReason = rKey),
//                     child: Container(
//                       margin: EdgeInsets.only(bottom: r.h(6)),
//                       padding: EdgeInsets.all(r.w(14)),
//                       decoration: BoxDecoration(
//                         color: selected ? Colors.blue : Colors.white,
//                         borderRadius: BorderRadius.circular(r.w(14)),
//                         border: Border.all(color: Colors.blue),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.check_circle,
//                             color: selected ? Colors.white : Colors.grey,
//                             size: r.sp(20),
//                           ),
//                           SizedBox(width: r.w(12)),
//                           Expanded(
//                             child: Text(
//                               LocaleHelper.isRTL()
//                                   ? entry.value['ar']!
//                                   : entry.value['en']!,
//                               style: TextStyle(
//                                 color: selected ? Colors.white : Colors.blue,
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: r.sp(12),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }).toList(),
//                 SizedBox(height: r.h(24)),
//                 _PressableCard(
//                   onTap: _isValid ? _confirmBooking : null,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(vertical: r.h(14)),
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: _isValid ? Colors.blue : Colors.grey[400],
//                       borderRadius: BorderRadius.circular(r.w(14)),
//                     ),
//                     child: Text(
//                       LocaleHelper.tr('confirm_booking'),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: r.sp(14),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildSelector({
//     required Responsive r,
//     required String titleKey,
//     required String? value,
//     required IconData icon,
//     required VoidCallback? onTap,
//   }) {
//     return _PressableCard(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.only(bottom: r.h(10)),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(14)),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: Colors.blue, size: r.sp(16)),
//             SizedBox(width: r.w(12)),
//             Expanded(
//               child: Text(
//                 value ?? LocaleHelper.tr(titleKey),
//                 style: TextStyle(
//                   color: value == null ? Colors.grey : Colors.black,
//                   fontSize: r.sp(12),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showSelectionSheet({
//     required String title,
//     required List<dynamic> items,
//     required Function(dynamic) onSelect,
//   }) {
//     final r = Responsive(context);
//     List<dynamic> filtered = List.from(items);
//     TextEditingController searchCtrl = TextEditingController();

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
//       ),
//       builder: (_) {
//         return StatefulBuilder(
//           builder: (context, setModal) {
//             return Padding(
//               padding: EdgeInsets.only(
//                   left: r.w(12),
//                   right: r.w(12),
//                   top: r.h(12),
//                   bottom: MediaQuery.of(context).viewInsets.bottom + r.h(12)),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     LocaleHelper.tr(title),
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold, fontSize: r.sp(16)),
//                   ),
//                   SizedBox(height: r.h(12)),
//                   TextField(
//                     controller: searchCtrl,
//                     decoration: InputDecoration(
//                       hintText: LocaleHelper.tr('search'),
//                       prefixIcon: Icon(Icons.search, size: r.sp(20)),
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(r.w(12))),
//                     ),
//                     onChanged: (value) {
//                       setModal(() {
//                         filtered = items
//                             .where((e) {
//                               final text = LocaleHelper.isRTL()
//                                   ? (e['ar'] ?? e['en'] ?? '')
//                                   : (e['en'] ?? e['ar'] ?? '');
//                               return text
//                                   .toLowerCase()
//                                   .contains(value.toLowerCase());
//                             })
//                             .toList();
//                       });
//                     },
//                   ),
//                   SizedBox(height: r.h(12)),
//                   Expanded(
//                     child: Directionality(
//                       textDirection: LocaleHelper.isRTL()
//                           ? ui.TextDirection.rtl
//                           : ui.TextDirection.ltr,
//                       child: ListView.builder(
//                         itemCount: filtered.length,
//                         itemBuilder: (_, index) {
//                           final item = filtered[index];
//                           final hasImage = item.containsKey('image');
//                           final subtitle = item['hospital'] ?? '';
//                           return ListTile(
//                             leading: hasImage
//                                 ? CircleAvatar(
//                                     backgroundImage:
//                                         (item['image'] ?? '').toString().isNotEmpty
//                                             ? (item['image'].toString().startsWith('http')
//                                                 ? NetworkImage(item['image'])
//                                                 : FileImage(File(item['image'])))
//                                             : const AssetImage(
//                                                     "images/patient.avif")
//                                                 as ImageProvider,
//                                   )
//                                 : null,
//                             title: Text(
//                               LocaleHelper.isRTL()
//                                   ? (item['ar'] ?? item['en'] ?? '')
//                                   : (item['en'] ?? item['ar'] ?? ''),
//                               style: TextStyle(fontSize: r.sp(12)),
//                             ),
//                             subtitle: subtitle.isNotEmpty
//                                 ? Text(subtitle, style: TextStyle(fontSize: r.sp(10)))
//                                 : null,
//                             onTap: () {
//                               Navigator.pop(context);
//                               onSelect(item);
//                             },
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   void _pickDate() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//       locale: LocaleHelper.currentLocale,
//       builder: (context, child) {
//         return LocaleHelper.isRTL()
//             ? Directionality(textDirection: ui.TextDirection.rtl, child: child!)
//             : child!;
//       },
//     );

//     if (date != null) setState(() => selectedDate = date);
//   }

//   void _confirmBooking() async {
//     if (!_isValid || selectedDoctor == null) return;

//     final service = PatientAppointmentsService();

//     final reasonText = LocaleHelper.isRTL()
//         ? AppLookupTables.reasons[selectedReason]!['ar']
//         : AppLookupTables.reasons[selectedReason]!['en'];

//     await service.addAppointment(
//       patientId: widget.patientId,
//       doctorId: selectedDoctor!['id'].toString(),
//       appointmentDate: selectedDate!,
//       reasonForVisit: reasonText!,
//     );

//     final currentAppointments = List<Map<String, dynamic>>.from(
//       PatientAppointmentsNotifier.appointments.value,
//     );
//     currentAppointments.add({
//       "PatientId": widget.patientId,
//       "DoctorId": selectedDoctor!['id'].toString(),
//       "AppointmentDate": selectedDate!.toIso8601String(),
//       "ReasonForVisit": reasonText,
//     });
//     PatientAppointmentsNotifier.appointments.value = currentAppointments;

//     Navigator.pop(context, true);
//   }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback? onTap;

//   const _PressableCard({required this.child, this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return GestureDetector(
//       onTapDown: (_) {
//         if (widget.onTap != null) setState(() => _pressed = true);
//       },
//       onTapUp: (_) async {
//         if (widget.onTap != null) {
//           await Future.delayed(const Duration(milliseconds: 40));
//           if (mounted) setState(() => _pressed = false);
//           widget.onTap!();
//         }
//       },
//       onTapCancel: () {
//         if (widget.onTap != null) setState(() => _pressed = false);
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 40),
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         margin: EdgeInsets.only(bottom: r.h(8)),
//         decoration: BoxDecoration(
//           boxShadow: _pressed
//               ? [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: r.w(1),
//                     offset: Offset(0, r.h(1)),
//                   ),
//                 ]
//               : [],
//         ),
//         child: widget.child,
//       ),
//     );
//   }
// }


















// import 'dart:io';
// import 'dart:ui' as ui;
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientBookingPage extends StatefulWidget {
//   final String patientId;

//   const PatientBookingPage({super.key, required this.patientId});

//   @override
//   State<PatientBookingPage> createState() => _PatientBookingPageState();
// }

// class _PatientBookingPageState extends State<PatientBookingPage> {
//   List<Map<String, String>> areas = [];
//   List<Map<String, String>> specialties = [];
//   List<Map<String, dynamic>> doctors = [];
//   List<Map<String, dynamic>> filteredDoctors = [];

//   Map<String, String>? selectedArea;
//   Map<String, String>? selectedSpecialty;
//   Map<String, dynamic>? selectedDoctor;
//   DateTime? selectedDate;
//   String? selectedReason;

//   @override
//   void initState() {
//     super.initState();
//     _loadAreasAndSpecialties();
//   }

//   void _loadAreasAndSpecialties() {
//     specialties = AppLookupTables.specialties.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();
//     areas = AppLookupTables.areas.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();
//   }

//   bool get _isValid =>
//       selectedArea != null &&
//       selectedSpecialty != null &&
//       selectedDoctor != null &&
//       selectedDate != null &&
//       selectedReason != null;

//   String _formatDate(DateTime date) {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   void _onDoctorTap() {
//     if (selectedSpecialty != null && filteredDoctors.isNotEmpty) {
//       _openDoctorSheet();
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(LocaleHelper.tr('please_select_specialty_first')),
//         ),
//       );
//     }
//   }

//   void _filterDoctors() {
//     if (selectedArea == null || selectedSpecialty == null) return;

//     final allDoctors = FakeDoctorsService.getAllDoctors();

//     filteredDoctors = allDoctors.where((doc) {
//       final docSpecialty = doc['specialty']!;
//       final docArea = doc['area']!;

//       final specialtyTexts = AppLookupTables.specialties.entries
//           .firstWhere(
//               (e) =>
//                   e.value['en'] == selectedSpecialty!['en'] ||
//                   e.value['ar'] == selectedSpecialty!['ar'])
//           .value;

//       final areaTexts = AppLookupTables.areas.entries
//           .firstWhere(
//               (e) =>
//                   e.value['en'] == selectedArea!['en'] ||
//                   e.value['ar'] == selectedArea!['ar'])
//           .value;

//       return (docSpecialty == specialtyTexts['en'] ||
//               docSpecialty == specialtyTexts['ar']) &&
//           (docArea == areaTexts['en'] || docArea == areaTexts['ar']);
//     }).toList();

//     selectedDoctor = null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         _loadAreasAndSpecialties();

//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? ui.TextDirection.rtl
//               : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               centerTitle: true,
//               title: Text(
//                 LocaleHelper.tr('book_new_appointment'),
//                 style: TextStyle(fontSize: r.sp(20)),
//               ),
//             ),
//             body: ListView(
//               padding: EdgeInsets.all(r.w(16)),
//               children: [
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_area',
//                   value: selectedArea == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedArea!['ar']
//                           : selectedArea!['en'],
//                   icon: Icons.location_on,
//                   onTap: () => _openSearchSheet(
//                     title: 'select_area',
//                     items: areas,
//                     r: r,
//                     onSelect: (v) {
//                       setState(() {
//                         selectedArea = v;
//                         _filterDoctors();
//                       });
//                     },
//                   ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_specialty',
//                   value: selectedSpecialty == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedSpecialty!['ar']
//                           : selectedSpecialty!['en'],
//                   icon: Icons.medical_services,
//                   onTap: selectedArea == null
//                       ? null
//                       : () => _openSearchSheet(
//                             title: 'select_specialty',
//                             items: specialties,
//                             r: r,
//                             onSelect: (v) {
//                               setState(() {
//                                 selectedSpecialty = v;
//                                 _filterDoctors();
//                               });
//                             },
//                           ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_doctor',
//                   value: selectedDoctor?['name'],
//                   icon: Icons.person,
//                   onTap: _onDoctorTap,
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_date',
//                   value:
//                       selectedDate == null ? null : _formatDate(selectedDate!),
//                   icon: Icons.calendar_today,
//                   onTap: _pickDate,
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Text(
//                   LocaleHelper.tr('reason_for_visit'),
//                   style: TextStyle(
//                     fontSize: r.sp(16),
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).primaryColor,
//                   ),
//                 ),
//                 SizedBox(height: r.h(12)),
//                 ...AppLookupTables.reasons.entries.map((entry) {
//                   final rKey = entry.key;
//                   final selected = selectedReason == rKey;
//                   return _PressableCard(
//                     onTap: () => setState(() => selectedReason = rKey),
//                     child: Container(
//                       margin: EdgeInsets.only(bottom: r.h(6)),
//                       padding: EdgeInsets.all(r.w(14)),
//                       decoration: BoxDecoration(
//                         color: selected ? Colors.blue : Colors.white,
//                         borderRadius: BorderRadius.circular(r.w(14)),
//                         border: Border.all(color: Colors.blue),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.check_circle,
//                             color: selected ? Colors.white : Colors.grey,
//                             size: r.sp(20),
//                           ),
//                           SizedBox(width: r.w(12)),
//                           Expanded(
//                             child: Text(
//                               LocaleHelper.isRTL()
//                                   ? entry.value['ar']!
//                                   : entry.value['en']!,
//                               style: TextStyle(
//                                 color: selected ? Colors.white : Colors.blue,
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: r.sp(12),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }).toList(),
//                 SizedBox(height: r.h(24)),
//                 _PressableCard(
//                   onTap: _isValid ? _confirmBooking : null,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(vertical: r.h(14)),
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: _isValid ? Colors.blue : Colors.grey[400],
//                       borderRadius: BorderRadius.circular(r.w(14)),
//                     ),
//                     child: Text(
//                       LocaleHelper.tr('confirm_booking'),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: r.sp(14),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildSelector({
//     required Responsive r,
//     required String titleKey,
//     required String? value,
//     required IconData icon,
//     required VoidCallback? onTap,
//   }) {
//     return _PressableCard(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.only(bottom: r.h(10)),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(14)),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: Colors.blue, size: r.sp(16)),
//             SizedBox(width: r.w(12)),
//             Expanded(
//               child: Text(
//                 value ?? LocaleHelper.tr(titleKey),
//                 style: TextStyle(
//                   color: value == null ? Colors.grey : Colors.black,
//                   fontSize: r.sp(12),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _openSearchSheet({
//     required String title,
//     required List<Map<String, String>> items,
//     required Responsive r,
//     required Function(Map<String, String>) onSelect,
//   }) {
//     List<Map<String, String>> filtered = List.from(items);

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
//       ),
//       builder: (_) {
//         TextEditingController searchCtrl = TextEditingController();

//         return StatefulBuilder(
//           builder: (_, setModal) {
//             return Padding(
//               padding: EdgeInsets.all(r.w(12)),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     LocaleHelper.tr(title),
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: r.sp(16),
//                     ),
//                   ),
//                   SizedBox(height: r.h(16)),
//                   TextField(
//                     controller: searchCtrl,
//                     decoration: InputDecoration(
//                       hintText: LocaleHelper.tr('search'),
//                       prefixIcon: Icon(Icons.search, size: r.sp(20)),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(r.w(12)),
//                       ),
//                     ),
//                     onChanged: (value) {
//                       setModal(() {
//                         filtered = items
//                             .where(
//                               (e) => (LocaleHelper.isRTL() ? e['ar']! : e['en']!)
//                                   .toLowerCase()
//                                   .contains(value.toLowerCase()),
//                             )
//                             .toList();
//                       });
//                     },
//                   ),
//                   SizedBox(height: r.h(10)),
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: filtered.length,
//                       itemBuilder: (_, index) {
//                         final item = filtered[index];
//                         return ListTile(
//                           title: Text(
//                             LocaleHelper.isRTL() ? item['ar']! : item['en']!,
//                             style: TextStyle(fontSize: r.sp(12)),
//                           ),
//                           onTap: () {
//                             Navigator.pop(context);
//                             onSelect(item);
//                           },
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   void _openDoctorSheet() {
//     final r = Responsive(context);

//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
//       ),
//       builder: (_) {
//         return ListView(
//           padding: EdgeInsets.all(r.w(16)),
//           children: filteredDoctors.map((doctor) {
//             final name = doctor['name'] ?? 'Unknown Doctor';
//             final hospital = doctor['hospital'] ?? '';
//             final image = doctor['image'] ?? '';

//             return ListTile(
//               leading: CircleAvatar(
//                 backgroundImage: image.toString().isNotEmpty
//                     ? (image.toString().startsWith('http')
//                         ? NetworkImage(image)
//                         : FileImage(File(image)))
//                     : const AssetImage("images/patient.avif") as ImageProvider,
//               ),
//               title: Text(name, style: TextStyle(fontSize: r.sp(12))),
//               subtitle: Text(hospital, style: TextStyle(fontSize: r.sp(10))),
//               onTap: () {
//                 setState(() => selectedDoctor = doctor);
//                 Navigator.pop(context);
//               },
//             );
//           }).toList(),
//         );
//       },
//     );
//   }

//   void _pickDate() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//       locale: LocaleHelper.currentLocale,
//       builder: (context, child) {
//         return LocaleHelper.isRTL()
//             ? Directionality(textDirection: ui.TextDirection.rtl, child: child!)
//             : child!;
//       },
//     );

//     if (date != null) setState(() => selectedDate = date);
//   }

//   void _confirmBooking() async {
//     if (!_isValid || selectedDoctor == null) return;

//     final service = PatientAppointmentsService();

//     final reasonText = LocaleHelper.isRTL()
//         ? AppLookupTables.reasons[selectedReason]!['ar']
//         : AppLookupTables.reasons[selectedReason]!['en'];

//     await service.addAppointment(
//       patientId: widget.patientId,
//       doctorId: selectedDoctor!['id'].toString(),
//       appointmentDate: selectedDate!,
//       reasonForVisit: reasonText!,
//     );

//     final currentAppointments = List<Map<String, dynamic>>.from(
//       PatientAppointmentsNotifier.appointments.value,
//     );
//     currentAppointments.add({
//       "PatientId": widget.patientId,
//       "DoctorId": selectedDoctor!['id'].toString(),
//       "AppointmentDate": selectedDate!.toIso8601String(),
//       "ReasonForVisit": reasonText,
//     });
//     PatientAppointmentsNotifier.appointments.value = currentAppointments;

//     Navigator.pop(context, true);
//   }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback? onTap;

//   const _PressableCard({required this.child, this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return GestureDetector(
//       onTapDown: (_) {
//         if (widget.onTap != null) setState(() => _pressed = true);
//       },
//       onTapUp: (_) async {
//         if (widget.onTap != null) {
//           await Future.delayed(const Duration(milliseconds: 40));
//           if (mounted) setState(() => _pressed = false);
//           widget.onTap!();
//         }
//       },
//       onTapCancel: () {
//         if (widget.onTap != null) setState(() => _pressed = false);
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 40),
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         margin: EdgeInsets.only(bottom: r.h(8)),
//         decoration: BoxDecoration(
//           boxShadow: _pressed
//               ? [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: r.w(1),
//                     offset: Offset(0, r.h(1)),
//                   ),
//                 ]
//               : [],
//         ),
//         child: widget.child,
//       ),
//     );
//   }
// }































// import 'dart:io';
// import 'dart:ui' as ui;
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientBookingPage extends StatefulWidget {
//   final String patientId;

//   const PatientBookingPage({super.key, required this.patientId});

//   @override
//   State<PatientBookingPage> createState() => _PatientBookingPageState();
// }

// class _PatientBookingPageState extends State<PatientBookingPage> {
//   List<Map<String, String>> areas = [];
//   List<Map<String, String>> specialties = [];
//   List<Map<String, dynamic>> doctors = [];
//   List<Map<String, dynamic>> filteredDoctors = [];

//   Map<String, String>? selectedArea;
//   Map<String, String>? selectedSpecialty;
//   Map<String, dynamic>? selectedDoctor;
//   DateTime? selectedDate;
//   String? selectedReason;

//   @override
//   void initState() {
//     super.initState();
//     _loadAreasAndSpecialties();
//   }

//   void _loadAreasAndSpecialties() {
//     specialties = AppLookupTables.specialties.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();
//     areas = AppLookupTables.areas.entries
//         .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//         .toList();
//   }

//   bool get _isValid =>
//       selectedArea != null &&
//       selectedSpecialty != null &&
//       selectedDoctor != null &&
//       selectedDate != null &&
//       selectedReason != null;

//   String _formatDate(DateTime date) {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   void _onDoctorTap() {
//     if (selectedSpecialty != null && filteredDoctors.isNotEmpty) {
//       _openDoctorSheet();
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(LocaleHelper.tr('please_select_specialty_first')),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         _loadAreasAndSpecialties();

//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? ui.TextDirection.rtl
//               : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               centerTitle: true,
//               title: Text(
//                 LocaleHelper.tr('book_new_appointment'),
//                 style: TextStyle(fontSize: r.sp(20)),
//               ),
//             ),
//             body: ListView(
//               padding: EdgeInsets.all(r.w(16)),
//               children: [
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_area',
//                   value: selectedArea == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedArea!['ar']
//                           : selectedArea!['en'],
//                   icon: Icons.location_on,
//                   onTap: () => _openSearchSheet(
//                     title: 'select_area',
//                     items: areas,
//                     r: r,
//                     onSelect: (v) {
//                       setState(() {
//                         selectedArea = v;
//                         selectedSpecialty = null;
//                         selectedDoctor = null;
//                         filteredDoctors = [];
//                       });
//                     },
//                   ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_specialty',
//                   value: selectedSpecialty == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedSpecialty!['ar']
//                           : selectedSpecialty!['en'],
//                   icon: Icons.medical_services,
//                   onTap: selectedArea == null
//                       ? null
//                       : () => _openSearchSheet(
//                             title: 'select_specialty',
//                             items: specialties,
//                             r: r,
//                             onSelect: (v) {
//                               selectedSpecialty = v;
//                               doctors = FakeDoctorsService.getAllDoctors()
//                                   .where((d) =>
//                                       d['specialty'] == v['en'])
//                                   .toList();
//                               filteredDoctors = doctors
//                                   .where((d) =>
//                                       d['area'] == selectedArea!['en'])
//                                   .toList();
//                               setState(() => selectedDoctor = null);
//                             },
//                           ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_doctor',
//                   value: selectedDoctor?['name'],
//                   icon: Icons.person,
//                   onTap: _onDoctorTap,
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_date',
//                   value:
//                       selectedDate == null ? null : _formatDate(selectedDate!),
//                   icon: Icons.calendar_today,
//                   onTap: _pickDate,
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Text(
//                   LocaleHelper.tr('reason_for_visit'),
//                   style: TextStyle(
//                     fontSize: r.sp(16),
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).primaryColor,
//                   ),
//                 ),
//                 SizedBox(height: r.h(12)),
//                 ...AppLookupTables.reasons.entries.map((entry) {
//                   final rKey = entry.key;
//                   final selected = selectedReason == rKey;
//                   return _PressableCard(
//                     onTap: () => setState(() => selectedReason = rKey),
//                     child: Container(
//                       margin: EdgeInsets.only(bottom: r.h(6)),
//                       padding: EdgeInsets.all(r.w(14)),
//                       decoration: BoxDecoration(
//                         color: selected ? Colors.blue : Colors.white,
//                         borderRadius: BorderRadius.circular(r.w(14)),
//                         border: Border.all(color: Colors.blue),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.check_circle,
//                             color: selected ? Colors.white : Colors.grey,
//                             size: r.sp(20),
//                           ),
//                           SizedBox(width: r.w(12)),
//                           Expanded(
//                             child: Text(
//                               LocaleHelper.isRTL()
//                                   ? entry.value['ar']!
//                                   : entry.value['en']!,
//                               style: TextStyle(
//                                 color: selected ? Colors.white : Colors.blue,
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: r.sp(12),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }).toList(),
//                 SizedBox(height: r.h(24)),
//                 _PressableCard(
//                   onTap: _isValid ? _confirmBooking : null,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(vertical: r.h(14)),
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: _isValid ? Colors.blue : Colors.grey[400],
//                       borderRadius: BorderRadius.circular(r.w(14)),
//                     ),
//                     child: Text(
//                       LocaleHelper.tr('confirm_booking'),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: r.sp(14),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildSelector({
//     required Responsive r,
//     required String titleKey,
//     required String? value,
//     required IconData icon,
//     required VoidCallback? onTap,
//   }) {
//     return _PressableCard(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.only(bottom: r.h(10)),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(14)),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: Colors.blue, size: r.sp(16)),
//             SizedBox(width: r.w(12)),
//             Expanded(
//               child: Text(
//                 value ?? LocaleHelper.tr(titleKey),
//                 style: TextStyle(
//                   color: value == null ? Colors.grey : Colors.black,
//                   fontSize: r.sp(12),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _openSearchSheet({
//     required String title,
//     required List<Map<String, String>> items,
//     required Responsive r,
//     required Function(Map<String, String>) onSelect,
//   }) {
//     List<Map<String, String>> filtered = List.from(items);

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
//       ),
//       builder: (_) {
//         TextEditingController searchCtrl = TextEditingController();

//         return StatefulBuilder(
//           builder: (_, setModal) {
//             return Padding(
//               padding: EdgeInsets.all(r.w(12)),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     LocaleHelper.tr(title),
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: r.sp(16),
//                     ),
//                   ),
//                   SizedBox(height: r.h(16)),
//                   TextField(
//                     controller: searchCtrl,
//                     decoration: InputDecoration(
//                       hintText: LocaleHelper.tr('search'),
//                       prefixIcon: Icon(Icons.search, size: r.sp(20)),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(r.w(12)),
//                       ),
//                     ),
//                     onChanged: (value) {
//                       setModal(() {
//                         filtered = items
//                             .where(
//                               (e) => (LocaleHelper.isRTL() ? e['ar']! : e['en']!)
//                                   .toLowerCase()
//                                   .contains(value.toLowerCase()),
//                             )
//                             .toList();
//                       });
//                     },
//                   ),
//                   SizedBox(height: r.h(10)),
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: filtered.length,
//                       itemBuilder: (_, index) {
//                         final item = filtered[index];
//                         return ListTile(
//                           title: Text(
//                             LocaleHelper.isRTL() ? item['ar']! : item['en']!,
//                             style: TextStyle(fontSize: r.sp(12)),
//                           ),
//                           onTap: () {
//                             Navigator.pop(context);
//                             onSelect(item);
//                           },
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   void _openDoctorSheet() {
//     final r = Responsive(context);

//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
//       ),
//       builder: (_) {
//         return ListView(
//           padding: EdgeInsets.all(r.w(16)),
//           children: filteredDoctors.map((doctor) {
//             final name = doctor['name'] ?? 'Unknown Doctor';
//             final hospital = doctor['hospital'] ?? '';
//             final image = doctor['image'] ?? '';

//             return ListTile(
//               leading: CircleAvatar(
//                 backgroundImage: image.toString().isNotEmpty
//                     ? (image.toString().startsWith('http')
//                         ? NetworkImage(image)
//                         : FileImage(File(image)))
//                     : const AssetImage("images/patient.avif") as ImageProvider,
//               ),
//               title: Text(name, style: TextStyle(fontSize: r.sp(12))),
//               subtitle: Text(hospital, style: TextStyle(fontSize: r.sp(10))),
//               onTap: () {
//                 setState(() => selectedDoctor = doctor);
//                 Navigator.pop(context);
//               },
//             );
//           }).toList(),
//         );
//       },
//     );
//   }

//   void _pickDate() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//       locale: LocaleHelper.currentLocale,
//       builder: (context, child) {
//         return LocaleHelper.isRTL()
//             ? Directionality(textDirection: ui.TextDirection.rtl, child: child!)
//             : child!;
//       },
//     );

//     if (date != null) setState(() => selectedDate = date);
//   }

// void _confirmBooking() async {
//   if (!_isValid || selectedDoctor == null) return;

//   final service = PatientAppointmentsService();

//   // === هنا بعتنا النص بدل الكي ===
//   final reasonText = LocaleHelper.isRTL()
//       ? AppLookupTables.reasons[selectedReason]!['ar']
//       : AppLookupTables.reasons[selectedReason]!['en'];

//   await service.addAppointment(
//     patientId: widget.patientId,
//     doctorId: selectedDoctor!['id'].toString(),
//     appointmentDate: selectedDate!,
//     reasonForVisit: reasonText!, // النص الفعلي يروح للسيرفر
//   );

//   // === تحديث الـ notifier ===
//   final currentAppointments = List<Map<String, dynamic>>.from(
//     PatientAppointmentsNotifier.appointments.value,
//   );
//   currentAppointments.add({
//     "PatientId": widget.patientId,
//     "DoctorId": selectedDoctor!['id'].toString(),
//     "AppointmentDate": selectedDate!.toIso8601String(),
//     "ReasonForVisit": reasonText,
//   });
//   PatientAppointmentsNotifier.appointments.value = currentAppointments;

//   Navigator.pop(context, true);
// }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback? onTap;

//   const _PressableCard({required this.child, this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return GestureDetector(
//       onTapDown: (_) {
//         if (widget.onTap != null) setState(() => _pressed = true);
//       },
//       onTapUp: (_) async {
//         if (widget.onTap != null) {
//           await Future.delayed(const Duration(milliseconds: 40));
//           if (mounted) setState(() => _pressed = false);
//           widget.onTap!();
//         }
//       },
//       onTapCancel: () {
//         if (widget.onTap != null) setState(() => _pressed = false);
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 40),
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         margin: EdgeInsets.only(bottom: r.h(8)),
//         decoration: BoxDecoration(
//           boxShadow: _pressed
//               ? [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: r.w(1),
//                     offset: Offset(0, r.h(1)),
//                   ),
//                 ]
//               : [],
//         ),
//         child: widget.child,
//       ),
//     );
//   }
// }




















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'package:intl/intl.dart';
// import 'dart:io';

// class PatientBookingPage extends StatefulWidget {
//   final String patientId;

//   const PatientBookingPage({super.key, required this.patientId});

//   @override
//   State<PatientBookingPage> createState() => _PatientBookingPageState();
// }

// class _PatientBookingPageState extends State<PatientBookingPage> {
//   List<Map<String, String>> areas = [];
//   List<Map<String, String>> specialties = [];
//   List<Map<String, dynamic>> doctors = [];
//   List<Map<String, dynamic>> filteredDoctors = [];

//   Map<String, String>? selectedArea;
//   Map<String, String>? selectedSpecialty;
//   Map<String, dynamic>? selectedDoctor;
//   DateTime? selectedDate;
//   String? selectedReason;

//   final reasons = [
//     'follow_up',
//     'routine_checkup',
//     'consultation',
//     'lab_results_review',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _loadAreasAndSpecialties();
//   }

//   void _loadAreasAndSpecialties() {
//     // بناء القوائم من LocaleHelper حسب اللغة
//     specialties = LocaleHelper.specialties.entries
//         .map((e) => {'en': e.key, 'ar': e.value})
//         .toList();
//     areas = LocaleHelper.areas.entries.map((e) => {'en': e.key, 'ar': e.value}).toList();
//   }

//   bool get _isValid =>
//       selectedArea != null &&
//       selectedSpecialty != null &&
//       selectedDoctor != null &&
//       selectedDate != null &&
//       selectedReason != null;

//   String _formatDate(DateTime date) {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         // كل مرة اللغة تتغير، نرجع القوائم
//         _loadAreasAndSpecialties();

//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               centerTitle: true,
//               title: Text(
//                 LocaleHelper.tr('book_new_appointment'),
//                 style: TextStyle(fontSize: r.sp(20)),
//               ),
//             ),
//             body: ListView(
//               padding: EdgeInsets.all(r.w(16)),
//               children: [
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_area',
//                   value: selectedArea == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedArea!['ar']
//                           : selectedArea!['en'],
//                   icon: Icons.location_on,
//                   onTap: () => _openSearchSheet(
//                     title: 'select_area',
//                     items: areas,
//                     r: r,
//                     onSelect: (v) {
//                       setState(() {
//                         selectedArea = v;
//                         selectedSpecialty = null;
//                         selectedDoctor = null;
//                         filteredDoctors = [];
//                       });
//                     },
//                   ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_specialty',
//                   value: selectedSpecialty == null
//                       ? null
//                       : LocaleHelper.isRTL()
//                           ? selectedSpecialty!['ar']
//                           : selectedSpecialty!['en'],
//                   icon: Icons.medical_services,
//                   onTap: selectedArea == null
//                       ? null
//                       : () => _openSearchSheet(
//                           title: 'select_specialty',
//                           items: specialties,
//                           r: r,
//                           onSelect: (v) {
//                             selectedSpecialty = v;
//                             doctors = FakeDoctorsService.getAllDoctors()
//                                 .where((d) => (d['specialty'] ?? '') == v['en'])
//                                 .toList();
//                             filteredDoctors = doctors
//                                 .where((d) => (d['area'] ?? '') == selectedArea!['en'])
//                                 .toList();
//                             setState(() => selectedDoctor = null);
//                           },
//                         ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_doctor',
//                   value: selectedDoctor?['name'],
//                   icon: Icons.person,
//                   onTap: selectedSpecialty == null || filteredDoctors.isEmpty
//                       ? null
//                       : _openDoctorSheet,
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_date',
//                   value: selectedDate == null ? null : _formatDate(selectedDate!),
//                   icon: Icons.calendar_today,
//                   onTap: _pickDate,
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Text(
//                   LocaleHelper.tr('reason_for_visit'),
//                   style: TextStyle(
//                     fontSize: r.sp(16),
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).primaryColor,
//                   ),
//                 ),
//                 SizedBox(height: r.h(12)),
//                 ...reasons.map((rKey) {
//                   final selected = selectedReason == rKey;
//                   return _PressableCard(
//                     onTap: () => setState(() => selectedReason = rKey),
//                     child: Container(
//                       margin: EdgeInsets.only(bottom: r.h(6)),
//                       padding: EdgeInsets.all(r.w(14)),
//                       decoration: BoxDecoration(
//                         color: selected ? Colors.blue : Colors.white,
//                         borderRadius: BorderRadius.circular(r.w(14)),
//                         border: Border.all(color: Colors.blue),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.check_circle,
//                             color: selected ? Colors.white : Colors.grey,
//                             size: r.sp(20),
//                           ),
//                           SizedBox(width: r.w(12)),
//                           Expanded(
//                             child: Text(
//                               LocaleHelper.tr(rKey),
//                               style: TextStyle(
//                                 color: selected ? Colors.white : Colors.blue,
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: r.sp(12),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }).toList(),
//                 SizedBox(height: r.h(24)),
//                 _PressableCard(
//                   onTap: _isValid ? _confirmBooking : null,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(vertical: r.h(14)),
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: _isValid ? Colors.blue : Colors.grey[400],
//                       borderRadius: BorderRadius.circular(r.w(14)),
//                     ),
//                     child: Text(
//                       LocaleHelper.tr('confirm_booking'),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: r.sp(14),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildSelector({
//     required Responsive r,
//     required String titleKey,
//     required String? value,
//     required IconData icon,
//     required VoidCallback? onTap,
//   }) {
//     return _PressableCard(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.only(bottom: r.h(10)),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(14)),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: Colors.blue, size: r.sp(16)),
//             SizedBox(width: r.w(12)),
//             Expanded(
//               child: Text(
//                 value ?? LocaleHelper.tr(titleKey),
//                 style: TextStyle(
//                   color: value == null ? Colors.grey : Colors.black,
//                   fontSize: r.sp(12),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _openSearchSheet({
//     required String title,
//     required List<Map<String, String>> items,
//     required Responsive r,
//     required Function(Map<String, String>) onSelect,
//   }) {
//     List<Map<String, String>> filtered = List.from(items);

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
//       ),
//       builder: (_) {
//         TextEditingController searchCtrl = TextEditingController();

//         return StatefulBuilder(
//           builder: (_, setModal) {
//             return Padding(
//               padding: EdgeInsets.all(r.w(12)),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     LocaleHelper.tr(title),
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: r.sp(16),
//                     ),
//                   ),
//                   SizedBox(height: r.h(16)),
//                   TextField(
//                     controller: searchCtrl,
//                     decoration: InputDecoration(
//                       hintText: LocaleHelper.tr('search'),
//                       prefixIcon: Icon(Icons.search, size: r.sp(20)),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(r.w(12)),
//                       ),
//                     ),
//                     onChanged: (value) {
//                       setModal(() {
//                         filtered = items
//                             .where(
//                               (e) => (LocaleHelper.isRTL() ? e['ar']! : e['en']!)
//                                   .toLowerCase()
//                                   .contains(value.toLowerCase()),
//                             )
//                             .toList();
//                       });
//                     },
//                   ),
//                   SizedBox(height: r.h(10)),
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: filtered.length,
//                       itemBuilder: (_, index) {
//                         final item = filtered[index];
//                         final isSelected = (selectedArea ?? selectedSpecialty) == item;
//                         return ListTile(
//                           title: Text(
//                             LocaleHelper.isRTL() ? item['ar']! : item['en']!,
//                             style: TextStyle(fontSize: r.sp(12)),
//                           ),
//                           onTap: () {
//                             Navigator.pop(context);
//                             onSelect(item);
//                           },
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   void _openDoctorSheet() {
//     final r = Responsive(context);

//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
//       ),
//       builder: (_) {
//         return ListView(
//           padding: EdgeInsets.all(r.w(16)),
//           children: filteredDoctors.map((doctor) {
//             final name = doctor['name'] ?? 'Unknown Doctor';
//             final hospital = doctor['hospital'] ?? '';
//             final image = doctor['image'] ?? '';

//             return ListTile(
//               leading: CircleAvatar(
//                 backgroundImage: image.toString().isNotEmpty
//                     ? (image.toString().startsWith('http')
//                         ? NetworkImage(image)
//                         : FileImage(File(image)))
//                     : const AssetImage("images/patient.avif") as ImageProvider,
//               ),
//               title: Text(name, style: TextStyle(fontSize: r.sp(12))),
//               subtitle: Text(hospital, style: TextStyle(fontSize: r.sp(10))),
//               onTap: () {
//                 setState(() => selectedDoctor = doctor);
//                 Navigator.pop(context);
//               },
//             );
//           }).toList(),
//         );
//       },
//     );
//   }

//   void _pickDate() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//       locale: LocaleHelper.currentLocale,
//       builder: (context, child) {
//         return LocaleHelper.isRTL()
//             ? Directionality(textDirection: ui.TextDirection.rtl, child: child!)
//             : child!;
//       },
//     );

//     if (date != null) {
//       setState(() => selectedDate = date);
//     }
//   }

//   void _confirmBooking() async {
//     if (!_isValid || selectedDoctor == null) return;

//     final service = PatientAppointmentsService();

//     await service.addAppointment(
//       patientId: widget.patientId,
//       doctorId: selectedDoctor!['id'].toString(),
//       appointmentDate: selectedDate!,
//       reasonForVisit: selectedReason!,
//     );

//     final currentAppointments = List<Map<String, dynamic>>.from(
//       PatientAppointmentsNotifier.appointments.value,
//     );
//     currentAppointments.add({
//       "PatientId": widget.patientId,
//       "DoctorId": selectedDoctor!['id'].toString(),
//       "AppointmentDate": selectedDate!.toIso8601String(),
//       "ReasonForVisit": selectedReason!,
//     });
//     PatientAppointmentsNotifier.appointments.value = currentAppointments;

//     Navigator.pop(context, true);
//   }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback? onTap;

//   const _PressableCard({required this.child, this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return GestureDetector(
//       onTapDown: (_) {
//         if (widget.onTap != null) setState(() => _pressed = true);
//       },
//       onTapUp: (_) async {
//         if (widget.onTap != null) {
//           await Future.delayed(const Duration(milliseconds: 40));
//           if (mounted) setState(() => _pressed = false);
//           widget.onTap!();
//         }
//       },
//       onTapCancel: () {
//         if (widget.onTap != null) setState(() => _pressed = false);
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 40),
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         margin: EdgeInsets.only(bottom: r.h(8)),
//         decoration: BoxDecoration(
//           boxShadow: _pressed
//               ? [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: r.w(1),
//                     offset: Offset(0, r.h(1)),
//                   ),
//                 ]
//               : [],
//         ),
//         child: widget.child,
//       ),
//     );
//   }
// }

















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/pages/patient_appointments_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'package:intl/intl.dart';
// import 'dart:io';

// class PatientBookingPage extends StatefulWidget {
//   final String patientId;

//   const PatientBookingPage({super.key, required this.patientId});

//   @override
//   State<PatientBookingPage> createState() => _PatientBookingPageState();
// }

// class _PatientBookingPageState extends State<PatientBookingPage> {
//   List<String> areas = [];
//   List<String> specialties = [];
//   List<Map<String, dynamic>> doctors = [];
//   List<Map<String, dynamic>> filteredDoctors = [];

//   String? selectedArea;
//   String? selectedSpecialty;
//   Map<String, dynamic>? selectedDoctor;
//   DateTime? selectedDate;
//   String? selectedReason;

//   final reasons = [
//     'follow_up',
//     'routine_checkup',
//     'consultation',
//     'lab_results_review',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     areas = FakeDoctorsService.getAllDoctors()
//         .map((d) => (d['area'] ?? ' ').toString())
//         .toSet()
//         .toList();
//     specialties = FakeDoctorsService.getAllDoctors()
//         .map((d) => (d['specialty'] ?? '').toString())
//         .toSet()
//         .toList();
//   }

//   bool get _isValid =>
//       selectedArea != null &&
//       selectedSpecialty != null &&
//       selectedDoctor != null &&
//       selectedDate != null &&
//       selectedReason != null;

//   String _formatDate(DateTime date) {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? ui.TextDirection.rtl
//               : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               centerTitle: true,
//               title: Text(
//                 LocaleHelper.tr('book_new_appointment'),
//                 style: TextStyle(fontSize: r.sp(20)),
//               ),
//             ),
//             body: ListView(
//               padding: EdgeInsets.all(r.w(16)),
//               children: [
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_area',
//                   value: selectedArea,
//                   icon: Icons.location_on,
//                   onTap: () => _openSearchSheet(
//                     title: 'select_area',
//                     items: areas,
//                     r: r,
//                     onSelect: (v) {
//                       setState(() {
//                         selectedArea = v;
//                         selectedSpecialty = null;
//                         selectedDoctor = null;
//                         filteredDoctors = [];
//                       });
//                     },
//                   ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_specialty',
//                   value: selectedSpecialty,
//                   icon: Icons.medical_services,
//                   onTap: selectedArea == null
//                       ? null
//                       : () => _openSearchSheet(
//                           title: 'select_specialty',
//                           items: specialties,
//                           r: r,
//                           onSelect: (v) {
//                             selectedSpecialty = v;
//                             doctors = FakeDoctorsService.getAllDoctors()
//                                 .where((d) => (d['specialty'] ?? '') == v)
//                                 .toList();
//                             filteredDoctors = doctors
//                                 .where((d) => (d['area'] ?? '') == selectedArea)
//                                 .toList();
//                             setState(() => selectedDoctor = null);
//                           },
//                         ),
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_doctor',
//                   value: selectedDoctor?['name'],
//                   icon: Icons.person,
//                   onTap: selectedSpecialty == null || filteredDoctors.isEmpty
//                       ? null
//                       : _openDoctorSheet,
//                 ),
//                 _buildSelector(
//                   r: r,
//                   titleKey: 'select_date',
//                   value: selectedDate == null
//                       ? null
//                       : _formatDate(selectedDate!),
//                   icon: Icons.calendar_today,
//                   onTap: _pickDate,
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Text(
//                   LocaleHelper.tr('reason_for_visit'),
//                   style: TextStyle(
//                     fontSize: r.sp(16),
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).primaryColor,
//                   ),
//                 ),
//                 SizedBox(height: r.h(12)),
//                 ...reasons.map((rKey) {
//                   final selected = selectedReason == rKey;
//                   return _PressableCard(
//                     onTap: () => setState(() => selectedReason = rKey),
//                     child: Container(
//                       margin: EdgeInsets.only(bottom: r.h(6)),
//                       padding: EdgeInsets.all(r.w(14)),
//                       decoration: BoxDecoration(
//                         color: selected ? Colors.blue : Colors.white,
//                         borderRadius: BorderRadius.circular(r.w(14)),
//                         border: Border.all(color: Colors.blue),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.check_circle,
//                             color: selected ? Colors.white : Colors.grey,
//                             size: r.sp(20),
//                           ),
//                           SizedBox(width: r.w(12)),
//                           Expanded(
//                             child: Text(
//                               LocaleHelper.tr(rKey),
//                               style: TextStyle(
//                                 color: selected ? Colors.white : Colors.blue,
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: r.sp(12),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }).toList(),
//                 SizedBox(height: r.h(24)),
//                 _PressableCard(
//                   onTap: _isValid ? _confirmBooking : null,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(vertical: r.h(14)),
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: _isValid ? Colors.blue : Colors.grey[400],
//                       borderRadius: BorderRadius.circular(r.w(14)),
//                     ),
//                     child: Text(
//                       LocaleHelper.tr('confirm_booking'),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: r.sp(14),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildSelector({
//     required Responsive r,
//     required String titleKey,
//     required String? value,
//     required IconData icon,
//     required VoidCallback? onTap,
//   }) {
//     return _PressableCard(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.only(bottom: r.h(10)),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(14)),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: Colors.blue, size: r.sp(16)),
//             SizedBox(width: r.w(12)),
//             Expanded(
//               child: Text(
//                 value ?? LocaleHelper.tr(titleKey),
//                 style: TextStyle(
//                   color: value == null ? Colors.grey : Colors.black,
//                   fontSize: r.sp(12),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _openSearchSheet({
//     required String title,
//     required List<String> items,
//     required Responsive r,
//     required Function(String) onSelect,
//   }) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
//       ),
//       builder: (_) {
//         List<String> filtered = List.from(items);
//         return StatefulBuilder(
//           builder: (_, setModal) {
//             return Padding(
//               padding: EdgeInsets.all(r.w(12)),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     LocaleHelper.tr(title),
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: r.sp(16),
//                     ),
//                   ),
//                   SizedBox(height: r.h(16)),
//                   TextField(
//                     decoration: InputDecoration(
//                       hintText: LocaleHelper.tr('search'),
//                       prefixIcon: Icon(Icons.search, size: r.sp(20)),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(r.w(12)),
//                       ),
//                     ),
//                     onChanged: (value) {
//                       setModal(() {
//                         filtered = items
//                             .where(
//                               (e) =>
//                                   e.toLowerCase().contains(value.toLowerCase()),
//                             )
//                             .toList();
//                       });
//                     },
//                   ),
//                   SizedBox(height: r.h(10)),
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: filtered.length,
//                       itemBuilder: (_, index) {
//                         final item = filtered[index];
//                         return ListTile(
//                           title: Text(
//                             item,
//                             style: TextStyle(fontSize: r.sp(12)),
//                           ),
//                           onTap: () {
//                             Navigator.pop(context);
//                             onSelect(item);
//                           },
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   void _openDoctorSheet() {
//     final r = Responsive(context);

//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(20))),
//       ),
//       builder: (_) {
//         return ListView(
//           padding: EdgeInsets.all(r.w(16)),
//           children: filteredDoctors.map((doctor) {
//             final name = doctor['name'] ?? 'Unknown Doctor';
//             final hospital = doctor['hospital'] ?? '';
//             final image = doctor['image'] ?? '';

//             return ListTile(
//               leading: CircleAvatar(
//                 backgroundImage: image.toString().isNotEmpty
//                     ? (image.toString().startsWith('http')
//                           ? NetworkImage(image)
//                           : FileImage(File(image)))
//                     : const AssetImage("images/patient.avif") as ImageProvider,
//               ),
//               title: Text(name, style: TextStyle(fontSize: r.sp(12))),
//               subtitle: Text(hospital, style: TextStyle(fontSize: r.sp(10))),
//               onTap: () {
//                 final chosenDoctor = FakeDoctorsService.getAllDoctors()
//                     .firstWhere(
//                       (d) => (d['name'] ?? '') == name,
//                       orElse: () => doctor,
//                     );
//                 setState(() => selectedDoctor = chosenDoctor);
//                 Navigator.pop(context);
//               },
//             );
//           }).toList(),
//         );
//       },
//     );
//   }

//   void _pickDate() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//       locale: LocaleHelper.currentLocale,
//       builder: (context, child) {
//         return LocaleHelper.isRTL()
//             ? Directionality(textDirection: ui.TextDirection.rtl, child: child!)
//             : child!;
//       },
//     );

//     if (date != null) {
//       setState(() => selectedDate = date);
//     }
//   }

//   void _confirmBooking() async {
//     if (!_isValid || selectedDoctor == null) return;

//     final service = PatientAppointmentsService();

//     await service.addAppointment(
//       patientId: widget.patientId,
//       doctorId: selectedDoctor!['id'].toString(),
//       appointmentDate: selectedDate!,
//       reasonForVisit: selectedReason!,
//     );

//     final currentAppointments = List<Map<String, dynamic>>.from(
//       PatientAppointmentsNotifier.appointments.value,
//     );
//     currentAppointments.add({
//       "PatientId": widget.patientId,
//       "DoctorId": selectedDoctor!['id'].toString(),
//       "AppointmentDate": selectedDate!.toIso8601String(),
//       "ReasonForVisit": selectedReason!,
//     });
//     PatientAppointmentsNotifier.appointments.value = currentAppointments;

//     Navigator.pop(context, true);
//   }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback? onTap;

//   const _PressableCard({required this.child, this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return GestureDetector(
//       onTapDown: (_) {
//         if (widget.onTap != null) setState(() => _pressed = true);
//       },
//       onTapUp: (_) async {
//         if (widget.onTap != null) {
//           await Future.delayed(const Duration(milliseconds: 40));
//           if (mounted) setState(() => _pressed = false);
//           widget.onTap!();
//         }
//       },
//       onTapCancel: () {
//         if (widget.onTap != null) setState(() => _pressed = false);
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 40),
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         margin: EdgeInsets.only(bottom: r.h(8)),
//         decoration: BoxDecoration(
//           boxShadow: _pressed
//               ? [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: r.w(1),
//                     offset: Offset(0, r.h(1)),
//                   ),
//                 ]
//               : [],
//         ),
//         child: widget.child,
//       ),
//     );
//   }
// }
