
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:io';

import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';

class SurgeryCardWidget extends StatefulWidget {
  final SurgeryModel surgery;
  final Responsive resp;
  final VoidCallback onUpdated;

  const SurgeryCardWidget({
    super.key,
    required this.surgery,
    required this.resp,
    required this.onUpdated,
  });

  @override
  State<SurgeryCardWidget> createState() => _SurgeryCardWidgetState();
}

class _SurgeryCardWidgetState extends State<SurgeryCardWidget> {
  PatientModel? patient;

  @override
  void initState() {
    super.initState();
    _loadPatient();
  }

  void _loadPatient() {
    patient =
        FakePatientsService.getPatientById(widget.surgery.patientId);
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.resp;

    final patientName = patient?.name ?? 'Unknown Patient';
    final patientImage = patient?.image ?? '';
    final patientId = patient?.id ?? 'Unknown ID';

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: r.w(2),
        vertical: r.h(6),
      ),
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(14)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              CircleAvatar(
                radius: r.sp(24),
                backgroundImage: _getImage(patientImage),
              ),
              SizedBox(width: r.w(12)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patientName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: r.sp(16),
                      ),
                    ),
                    SizedBox(height: r.h(4)),
                    Text(
                      'ID: $patientId',
                      style: TextStyle(
                        fontSize: r.sp(12),
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddSurgeryPage(
                        doctorId: widget.surgery.doctorId,
                        surgeryToEdit: widget.surgery,
                      ),
                    ),
                  );

                  widget.onUpdated();
                  _loadPatient();
                  if (mounted) setState(() {});
                },
              ),
            ],
          ),

          SizedBox(height: r.h(12)),

          /// SURGERY TYPE
          Text(
            widget.surgery.surgeryType,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: r.sp(14),
              color: Theme.of(context).primaryColor,
            ),
          ),

          SizedBox(height: r.h(4)),

          /// DATE
          Text(
            DateFormat('dd/MM/yyyy').format(widget.surgery.date),
            style: TextStyle(
              fontSize: r.sp(12),
              color: Colors.grey.shade600,
            ),
          ),

          SizedBox(height: r.h(4)),

          /// NOTES
          if (widget.surgery.notes.isNotEmpty)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(r.w(12)),
              margin: EdgeInsets.only(top: r.h(8)),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(r.w(12)),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                widget.surgery.notes,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: r.sp(12)),
              ),
            ),
        ],
      ),
    );
  }

  /// ✅ Safe image handler
  ImageProvider _getImage(String path) {
    if (path.isEmpty) {
      return const AssetImage('images/patient.avif');
    }

    if (path.startsWith('http')) {
      return NetworkImage(path);
    }

    if (File(path).existsSync()) {
      return FileImage(File(path));
    }

    return const AssetImage('images/patient.avif');
  }
}


















// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'dart:io';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';

// class SurgeryCardWidget extends StatefulWidget {
//   final SurgeryModel surgery;
//   final Responsive resp;
//   final VoidCallback onUpdated;

//   const SurgeryCardWidget({
//     super.key,
//     required this.surgery,
//     required this.resp,
//     required this.onUpdated,
//   });

//   @override
//   State<SurgeryCardWidget> createState() => _SurgeryCardWidgetState();
// }

// class _SurgeryCardWidgetState extends State<SurgeryCardWidget> {
//   Map<String, dynamic>? patient;

//   @override
//   void initState() {
//     super.initState();
//     _loadPatient();
//   }

//   void _loadPatient() {
//     patient = FakePatientsService.getPatientById(widget.surgery.patientId);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = widget.resp;
//     final patientName = patient?['name'] ?? 'Unknown Patient';
//     final patientImage = patient?['image'] ?? '';
//     final patientId = patient?['id'] ?? 'Unknown ID';

//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: r.w(2), vertical: r.h(6)),
//       padding: EdgeInsets.all(r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(14)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 6,
//             offset: Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header: الصورة + الاسم + زر التعديل
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: r.sp(24),
//                 backgroundImage: patientImage.isNotEmpty
//                     ? (patientImage.startsWith('http')
//                         ? NetworkImage(patientImage)
//                         : File(patientImage).existsSync()
//                             ? FileImage(File(patientImage))
//                             : const AssetImage('images/patient.avif'))
//                         as ImageProvider
//                     : const AssetImage('images/patient.avif'),
//               ),
//               SizedBox(width: r.w(12)),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(patientName,
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: r.sp(16))),
//                     SizedBox(height: r.h(4)),
//                     // Patient ID تحت الاسم مباشرة
//                     Text('ID: $patientId',
//                         style: TextStyle(
//                             fontSize: r.sp(12), color: Colors.grey.shade600)),
//                   ],
//                 ),
//               ),
//               IconButton(
//                 icon: const Icon(Icons.edit),
//                 onPressed: () async {
//                   await Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => AddSurgeryPage(
//                         doctorId: widget.surgery.doctorId,
//                         surgeryToEdit: widget.surgery,
//                       ),
//                     ),
//                   );
//                   widget.onUpdated();
//                   _loadPatient();
//                   if (mounted) setState(() {});
//                 },
//               ),
//             ],
//           ),
//           SizedBox(height: r.h(12)),

//           // اسم العملية + التاريخ تحته
//           Text(widget.surgery.surgeryType,
//               style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: r.sp(14),
//                   color: Theme.of(context).primaryColor)),
//           SizedBox(height: r.h(4)),
//           Text(DateFormat('dd/MM/yyyy').format(widget.surgery.date),
//               style:
//                   TextStyle(fontSize: r.sp(12), color: Colors.grey.shade600)),
//           SizedBox(height: r.h(4)),

//           // الملاحظات (إذا موجودة)
//           if (widget.surgery.notes.isNotEmpty)
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(r.w(12)),
//               margin: EdgeInsets.only(top: r.h(8)),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 borderRadius: BorderRadius.circular(r.w(12)),
//                 border: Border.all(color: Colors.grey.shade300),
//               ),
//               child: Text(
//                 widget.surgery.notes,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//                 style: TextStyle(fontSize: r.sp(12)),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }
























// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'dart:io';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';

// class SurgeryCardWidget extends StatefulWidget {
//   final SurgeryModel surgery;
//   final Responsive resp;
//   final VoidCallback onUpdated;

//   const SurgeryCardWidget({
//     super.key,
//     required this.surgery,
//     required this.resp,
//     required this.onUpdated,
//   });

//   @override
//   State<SurgeryCardWidget> createState() => _SurgeryCardWidgetState();
// }

// class _SurgeryCardWidgetState extends State<SurgeryCardWidget> {
//   bool _pressed = false;

//   Map<String, dynamic>? patient;

//   @override
//   void initState() {
//     super.initState();
//     _loadPatient();
//   }

//   void _loadPatient() {
//     patient = FakePatientsService.getPatientById(widget.surgery.patientId);
//   }

//   void _onTapDown(TapDownDetails details) => setState(() => _pressed = true);
//   void _onTapCancel() => setState(() => _pressed = false);

//   Future<void> _onTapUp(TapUpDetails details) async {
//     await Future.delayed(const Duration(milliseconds: 100));
//     if (!mounted) return;
//     setState(() => _pressed = false);
//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => AddSurgeryPage(
//           doctorId: widget.surgery.doctorId,
//           surgeryToEdit: widget.surgery,
//         ),
//       ),
//     );
//     widget.onUpdated(); // يعيد تحميل البيانات
//     _loadPatient(); // يحدث الصورة والبيانات
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = widget.resp;
//     final patientName = patient?['name'] ?? 'Unknown Patient';
//     final patientImage = patient?['image'] ?? '';

//     return GestureDetector(
//       onTapDown: _onTapDown,
//       onTapUp: _onTapUp,
//       onTapCancel: _onTapCancel,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 100),
//         transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
//         margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(8)),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(14)),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 6,
//               offset: Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header: الصورة + الاسم + التاريخ
//             Row(
//               children: [
//                 CircleAvatar(
//                   radius: r.sp(24),
//                   backgroundImage: patientImage.isNotEmpty
//                       ? (patientImage.startsWith('http')
//                           ? NetworkImage(patientImage)
//                           : File(patientImage).existsSync()
//                               ? FileImage(File(patientImage))
//                               : const AssetImage('assets/images/default_patient.png'))
//                           as ImageProvider
//                       : const AssetImage('assets/images/default_patient.png'),
//                 ),
//                 SizedBox(width: r.w(12)),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(patientName,
//                           style: TextStyle(
//                               fontWeight: FontWeight.bold, fontSize: r.sp(16))),
//                       SizedBox(height: r.h(4)),
//                       Text(DateFormat('dd/MM/yyyy').format(widget.surgery.date),
//                           style: TextStyle(
//                               fontSize: r.sp(12), color: Colors.grey.shade600)),
//                     ],
//                   ),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.edit),
//                   onPressed: () async {
//                     await Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => AddSurgeryPage(
//                           doctorId: widget.surgery.doctorId,
//                           surgeryToEdit: widget.surgery,
//                         ),
//                       ),
//                     );
//                     widget.onUpdated();
//                     _loadPatient();
//                   },
//                 ),
//               ],
//             ),
//             SizedBox(height: r.h(12)),

//             // نوع العملية
//             Text(widget.surgery.surgeryType,
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: r.sp(14),
//                     color: Theme.of(context).primaryColor)),
//             SizedBox(height: r.h(4)),

//             // الملاحظات
//             if (widget.surgery.notes.isNotEmpty)
//               Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(r.w(12)),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade100,
//                   borderRadius: BorderRadius.circular(r.w(12)),
//                   border: Border.all(color: Colors.grey.shade300),
//                 ),
//                 child: Text(
//                   widget.surgery.notes,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(fontSize: r.sp(12)),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }











// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/patient/surgeries_service.dart';
// import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';

// class SurgeryCardWidget extends StatelessWidget {
//   final SurgeryModel surgery;
//   final Responsive resp;
//   final VoidCallback onUpdated;

//   const SurgeryCardWidget({
//     super.key,
//     required this.surgery,
//     required this.resp,
//     required this.onUpdated,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final patient = FakePatientsService.getPatientById(surgery.patientId);
//     final patientImage = patient?['image'] ?? '';
//     final patientName = patient?['name'] ?? 'Unknown Patient';

//     return Card(
//       margin: EdgeInsets.symmetric(vertical: resp.h(8)),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(resp.w(14))),
//       child: Padding(
//         padding: EdgeInsets.all(resp.w(12)),
//         child: Row(
//           children: [
//             CircleAvatar(
//               radius: resp.w(30),
//               backgroundImage: patientImage.isNotEmpty
//                   ? NetworkImage(patientImage)
//                   : const AssetImage('assets/images/default_patient.png') as ImageProvider,
//             ),
//             SizedBox(width: resp.w(12)),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     patientName,
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: resp.sp(16)),
//                   ),
//                   SizedBox(height: resp.h(4)),
//                   Text(surgery.surgeryType, style: TextStyle(fontSize: resp.sp(14))),
//                   SizedBox(height: resp.h(4)),
//                   Text(DateFormat('dd/MM/yyyy').format(surgery.date),
//                       style: TextStyle(fontSize: resp.sp(12), color: Colors.grey.shade600)),
//                   if (surgery.notes.isNotEmpty)
//                     Padding(
//                       padding: EdgeInsets.only(top: resp.h(4)),
//                       child: Text(
//                         surgery.notes,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(fontSize: resp.sp(12)),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//             IconButton(
//               icon: const Icon(Icons.edit),
//               onPressed: () async {
//                 await Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => AddSurgeryPage(
//                       doctorId: surgery.doctorId,
//                       surgeryToEdit: surgery,
//                     ),
//                   ),
//                 );
//                 onUpdated();
//               },
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }










// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'package:intl/intl.dart';
// import 'dart:io';

// class SurgeryCardWidget extends StatefulWidget {
//   final SurgeryModel surgery;
//   final Responsive resp;

//   const SurgeryCardWidget({
//     super.key,
//     required this.surgery,
//     required this.resp,
//   });

//   @override
//   State<SurgeryCardWidget> createState() => _SurgeryCardWidgetState();
// }

// class _SurgeryCardWidgetState extends State<SurgeryCardWidget> {
//   bool _pressed = false;

//   void _onTapDown(TapDownDetails details) => setState(() => _pressed = true);
//   void _onTapUp(TapUpDetails details) async {
//     await Future.delayed(const Duration(milliseconds: 100));
//     if (mounted) setState(() => _pressed = false);
//     // هنا ممكن تضيف صفحة تفاصيل العملية
//   }

//   void _onTapCancel() => setState(() => _pressed = false);

//   @override
//   Widget build(BuildContext context) {
//     final r = widget.resp;
//     final patient = FakePatientsService.getPatientById(
//       widget.surgery.patientId,
//     );
//     final patientName =
//         patient?['name'] ??
//         LocaleHelper.tr('unknown_patient') ??
//         'Unknown Patient';
//     final imageUrl = patient?['image'] ?? '';

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, _, __) {
//         return Directionality(
//           textDirection: LocaleHelper.isRTL()
//               ? ui.TextDirection.rtl
//               : ui.TextDirection.ltr,
//           child: GestureDetector(
//             onTapDown: _onTapDown,
//             onTapUp: _onTapUp,
//             onTapCancel: _onTapCancel,
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 100),
//               transform: _pressed
//                   ? (Matrix4.identity()..scale(0.97))
//                   : Matrix4.identity(),
//               margin: EdgeInsets.symmetric(vertical: r.h(8)),
//               padding: EdgeInsets.all(r.w(16)),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(r.w(18)),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: r.w(8),
//                     offset: Offset(0, r.h(4)),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               patientName,
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: r.sp(14),
//                               ),
//                             ),
//                             Text(
//                               "ID: ${widget.surgery.patientId}",
//                               style: TextStyle(
//                                 color: Colors.grey,
//                                 fontSize: r.sp(12),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: r.h(8)),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         DateFormat.yMMMMd(
//                           LocaleHelper.currentLanguage,
//                         ).format(widget.surgery.date),
//                         style: TextStyle(
//                           fontSize: r.sp(12),
//                           color: Colors.blue,
//                         ),
//                       ),
//                       Text(
//                         "Surgery ID: ${widget.surgery.id}",
//                         style: TextStyle(
//                           color: Colors.grey,
//                           fontSize: r.sp(10),
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: r.h(8)),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: _infoChip(
//                           r: r,
//                           icon: Icons.medical_services,
//                           text: widget.surgery.surgeryType,
//                           color: Colors.blue,
//                         ),
//                       ),
//                       SizedBox(width: r.w(8)),
//                       Expanded(
//                         child: _infoChip(
//                           r: r,
//                           icon: Icons.note_alt_outlined,
//                           text: widget.surgery.notes.isNotEmpty
//                               ? widget.surgery.notes
//                               : 'No notes',
//                           color: Colors.deepPurple,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _infoChip({
//     required Responsive r,
//     required IconData icon,
//     required String text,
//     required Color color,
//   }) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(8)),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(r.w(20)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: r.sp(14), color: color),
//           SizedBox(width: r.w(6)),
//           Flexible(
//             child: Text(
//               text,
//               style: TextStyle(
//                 color: color,
//                 fontSize: r.sp(10),
//                 fontWeight: FontWeight.w600,
//               ),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
