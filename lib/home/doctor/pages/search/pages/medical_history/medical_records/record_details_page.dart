
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'record_image_viewer_page.dart';

class RecordDetailsSearchPage extends StatelessWidget {
  final MedicalRecordModel record;

  const RecordDetailsSearchPage({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final formattedDate = DateFormat('dd/MM/yyyy').format(record.date);

    final items = <_TimelineItem>[


      if (record.chiefComplaint != null && record.chiefComplaint!.isNotEmpty)
        _TimelineItem(
            icon: Icons.sick,
            title: LocaleHelper.tr("chiefComplaint"),
            content: record.chiefComplaint!),

      if (record.diagnosis != null && record.diagnosis!.isNotEmpty)
        _TimelineItem(
            icon: Icons.health_and_safety,
            title: LocaleHelper.tr("diagnosis"),
            content: record.diagnosis!),

      if (record.treatment != null && record.treatment!.isNotEmpty)
        _TimelineItem(
            icon: Icons.medication,
            title: LocaleHelper.tr("treatment"),
            content: record.treatment!),

      if (record.clinicalNotes != null && record.clinicalNotes!.isNotEmpty)
        _TimelineItem(
            icon: Icons.notes,
            title: LocaleHelper.tr("clinicalNotes"),
            content: record.clinicalNotes!),

      if (record.radiology != null && record.radiology!.image.isNotEmpty)
        _TimelineItem(
            icon: Icons.monitor_heart,
            title: LocaleHelper.tr("radiologyImage"),
            imagePath: record.radiology!.image),

      if (record.prescription != null &&
          record.prescription!.image.isNotEmpty)
        _TimelineItem(
            icon: Icons.receipt_long,
            title: LocaleHelper.tr("prescriptionImage"),
            imagePath: record.prescription!.image),
    ];

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
  LocaleHelper.tr("medicalRecordDetails"),
  style: TextStyle(fontSize: r.sp(18)),
),
        ),
        body: ListView.builder(
          padding: EdgeInsets.all(r.w(16)),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return _TimelineCard(item: item);
          },
        ),
      ),
    );
  }
}

class _TimelineItem {
  final String title;
  final String? content;
  final String? imagePath;
  final IconData icon;

  _TimelineItem({
    required this.icon,
    required this.title,
    this.content,
    this.imagePath,
  });
}

class _TimelineCard extends StatelessWidget {
  final _TimelineItem item;
  const _TimelineCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final bool isImage = item.imagePath != null && item.imagePath!.isNotEmpty;

    return Padding(
      padding: EdgeInsets.only(bottom: r.h(4)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                padding: EdgeInsets.all(r.w(8)),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon,
                    color: Colors.blueAccent, size: r.sp(16)),
              ),
              Container(
                width: 2,
                height: isImage ? r.h(120) : r.h(60),
                color: Colors.grey.shade300,
              )
            ],
          ),
          SizedBox(width: r.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: r.sp(14),
                        color: Theme.of(context).primaryColor)),
                SizedBox(height: r.h(2)),
                if (isImage)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecordImageViewerSearchPage(
                            imagePath: item.imagePath!,
                            heroTag: item.imagePath!,
                            title: item.title,
                          ),
                        ),
                      );
                    },
                    child: Hero(
                      tag: item.imagePath!,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(r.w(12)),
                        child: Image(
                          image: item.imagePath!.startsWith('assets/')
                              ? AssetImage(item.imagePath!)
                              : FileImage(File(item.imagePath!))
                                  as ImageProvider,
                          height: r.h(150),
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(r.w(12)),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(r.w(12)),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      item.content ?? "",
                      style:
                          TextStyle(fontSize: r.sp(13), height: 1.4),
                    ),
                  )
              ],
            ),
          )
        ],
      ),
    );
  }
}






















// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class RecordDetailsSearchPage extends StatelessWidget {
//   final RecordDetailsSearchPage record;

//   const RecordDetailsSearchPage({super.key, required this.record});

//   String _getDoctorName(String id) {
//     final doctor = FakeDoctorsService.getDoctorById(id);
//     return doctor != null ? doctor["name"] : "Unknown Doctor";
//   }

//   void _openImage(BuildContext context, String path) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => _ImageViewerPage(imagePath: path),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final doctorName = _getDoctorName(record.doctorId);
//     final date = DateFormat('dd/MM/yyyy').format(record.date);

//     final items = <_TimelineItem>[
//       _TimelineItem(
//         icon: Icons.sick,
//         title: LocaleHelper.tr("chiefComplaint"),
//         content: record.chiefComplaint,
//       ),
//       _TimelineItem(
//         icon: Icons.health_and_safety,
//         title: LocaleHelper.tr("diagnosis"),
//         content: record.diagnosis,
//       ),
//       if (record.treatment != null)
//         _TimelineItem(
//           icon: Icons.medication,
//           title: LocaleHelper.tr("treatment"),
//           content: record.treatment!,
//         ),
//       _TimelineItem(
//         icon: Icons.notes,
//         title: LocaleHelper.tr("clinicalNotes"),
//         content: record.clinicalNotes,
//       ),
//       if (record.radiology != null)
//         _TimelineItem(
//           icon: Icons.image,
//           title: LocaleHelper.tr("radiologyImage"),
//           imagePath: record.radiology!.image,
//         ),
//       if (record.!= null)
//         _TimelineItem(
//           icon: Icons.receipt_long,
//           title: LocaleHelper.tr("prescriptionImage"),
//           imagePath: record.prescription!.image,
//         ),
//     ];

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Scaffold(
//         appBar: AppBar(
//           centerTitle: true,
//           title: Text(doctorName),
//         ),
//         body: ListView.builder(
//           padding: EdgeInsets.all(r.w(16)),
//           itemCount: items.length + 1,
//           itemBuilder: (context, index) {
//             if (index == 0) {
//               return _HeaderCard(
//                 doctorName: doctorName,
//                 date: date,
//                 r: r,
//               );
//             }

//             return _TimelineCard(
//               item: items[index - 1],
//               r: r,
//               onOpenImage: _openImage,
//             );
//           },
//         ),
//       ),
//     );
//   }
// }



// class _HeaderCard extends StatelessWidget {
//   final String doctorName;
//   final String date;
//   final Responsive r;

//   const _HeaderCard({
//     required this.doctorName,
//     required this.date,
//     required this.r,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(bottom: r.h(12)),
//       padding: EdgeInsets.all(r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(14)),
//         boxShadow: const [
//           BoxShadow(color: Colors.black12, blurRadius: 6)
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             doctorName,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: r.sp(16),
//             ),
//           ),
//           SizedBox(height: r.h(6)),
//           Text(
//             date,
//             style: TextStyle(
//               color: Colors.blueAccent,
//               fontSize: r.sp(12),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



// class _TimelineItem {
//   final String title;
//   final String? content;
//   final String? imagePath;
//   final IconData icon;

//   _TimelineItem({
//     required this.icon,
//     required this.title,
//     this.content,
//     this.imagePath,
//   });
// }



// class _TimelineCard extends StatelessWidget {
//   final _TimelineItem item;
//   final Responsive r;
//   final Function(BuildContext, String) onOpenImage;

//   const _TimelineCard({
//     super.key,
//     required this.item,
//     required this.r,
//     required this.onOpenImage,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final isImage =
//         item.imagePath != null && item.imagePath!.isNotEmpty;

//     return Padding(
//       padding: EdgeInsets.only(bottom: r.h(8)),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Column(
//             children: [
//               Container(
//                 padding: EdgeInsets.all(r.w(8)),
//                 decoration: BoxDecoration(
//                   color: Colors.blue.withOpacity(.12),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(item.icon,
//                     color: Colors.blueAccent, size: r.sp(16)),
//               ),
//               Container(
//                 width: 2,
//                 height: isImage ? r.h(120) : r.h(60),
//                 color: Colors.grey.shade300,
//               )
//             ],
//           ),
//           SizedBox(width: r.w(12)),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   item.title,
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: r.sp(14),
//                     color: Theme.of(context).primaryColor,
//                   ),
//                 ),
//                 SizedBox(height: r.h(4)),

//                 if (isImage)
//                   GestureDetector(
//                     onTap: () =>
//                         onOpenImage(context, item.imagePath!),
//                     child: ClipRRect(
//                       borderRadius:
//                           BorderRadius.circular(r.w(12)),
//                       child: Image(
//                         image: item.imagePath!.startsWith('assets/')
//                             ? AssetImage(item.imagePath!)
//                             : FileImage(File(item.imagePath!)),
//                         height: r.h(150),
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   )
//                 else
//                   Container(
//                     width: double.infinity,
//                     padding: EdgeInsets.all(r.w(12)),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade100,
//                       borderRadius:
//                           BorderRadius.circular(r.w(12)),
//                       border:
//                           Border.all(color: Colors.grey.shade300),
//                     ),
//                     child: Text(
//                       item.content ?? "",
//                       style: TextStyle(
//                         fontSize: r.sp(13),
//                         height: 1.4,
//                       ),
//                     ),
//                   )
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }



// class _ImageViewerPage extends StatelessWidget {
//   final String imagePath;

//   const _ImageViewerPage({required this.imagePath});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(backgroundColor: Colors.black),
//       body: Center(
//         child: Image(
//           image: imagePath.startsWith('assets/')
//               ? AssetImage(imagePath)
//               : FileImage(File(imagePath)),
//           fit: BoxFit.contain,
//         ),
//       ),
//     );
//   }
// }