
import 'dart:io';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/home/patient/pages/medical/imaging/pages/radiology_image_viewer_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class ImagingCard extends StatelessWidget {
  final MedicalRecordModel record;

  const ImagingCard({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);

    final radiology = record.radiology;
    if (radiology == null) return const SizedBox();

    final DoctorModel? doctor =
        FakeDoctorsService.getDoctorById(record.doctorId);

    final bool hasReport = record.clinicalNotes.isNotEmpty;

    // ---------------- DOCTOR IMAGE SAFE
    ImageProvider doctorImage;

    final doctorImagePath = doctor?.image;

    if (doctorImagePath != null && doctorImagePath.isNotEmpty) {
      if (doctorImagePath.startsWith('assets/')) {
        doctorImage = AssetImage(doctorImagePath);
      } else if (doctorImagePath.startsWith('http')) {
        doctorImage = NetworkImage(doctorImagePath);
      } else if (File(doctorImagePath).existsSync()) {
        doctorImage = FileImage(File(doctorImagePath));
      } else {
        doctorImage = const AssetImage('images/doctor_avatar.png');
      }
    } else {
      doctorImage = const AssetImage('images/doctor_avatar.png');
    }

    // ---------------- RADIOLOGY IMAGE SAFE
    ImageProvider radiologyImage;

    final imagePath = radiology.image;

    if (imagePath.startsWith('assets/')) {
      radiologyImage = AssetImage(imagePath);
    } else if (File(imagePath).existsSync()) {
      radiologyImage = FileImage(File(imagePath));
    } else {
      radiologyImage = const AssetImage('images/doctor_avatar.png');
    }

    // ---------------- DATE SAFE
    final DateTime scanDate =
        DateTime.tryParse(radiology.date) ?? DateTime.now();

    final String formattedDate =
        DateFormat('dd/MM/yyyy').format(scanDate);

    return Container(
      margin: EdgeInsets.only(bottom: res.h(16)),
      padding: EdgeInsets.all(res.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(res.w(16)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------------- DOCTOR ROW
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: res.sp(14),
                backgroundImage: doctorImage,
              ),
              SizedBox(width: res.w(12)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            doctor?.name ?? "Unknown Doctor",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: res.sp(12),
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: res.w(10),
                            vertical: res.h(4),
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(res.w(12)),
                          ),
                          child: Text(
                            formattedDate,
                            style: TextStyle(
                              fontSize: res.sp(10),
                              fontWeight: FontWeight.w500,
                              color: Colors.blueAccent,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: res.h(4)),

                    Text(
                      doctor != null
                          ? LocaleHelper.translateLookup(
                              doctor.specialty,
                              AppLookupTables.specialties,
                            )
                          : "",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: res.sp(12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: res.h(14)),

          // ---------------- RADIOLOGY IMAGE
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RadiologyImageViewerPage(
                    imagePath: radiology.image,
                    scanDate: formattedDate,
                  ),
                ),
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(res.w(14)),
              child: Image(
                image: radiologyImage,
                height: res.h(180),
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          SizedBox(height: res.h(14)),

          // ---------------- REPORT
          if (hasReport)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleHelper.tr('report'),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: res.sp(14),
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                SizedBox(height: res.h(6)),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(res.w(14)),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(res.w(12)),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    record.clinicalNotes,
                    style: TextStyle(
                      fontSize: res.sp(12),
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}




















// // ImagingCard.dart
// import 'dart:io';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/home/patient/pages/medical/imaging/pages/radiology_image_viewer_page.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class ImagingCard extends StatelessWidget {
//   final MedicalRecordModel record;

//   const ImagingCard({super.key, required this.record});

//   @override
//   Widget build(BuildContext context) {
//     final res = Responsive(context);  

//     final radiology = record.radiology;
//     if (radiology == null) return const SizedBox();

//     final doctor = FakeDoctorsService.getDoctorById(record.doctorId);
//     final hasReport = record.clinicalNotes.isNotEmpty;

//     /// ✅ تعديل الصورة لتظهر patient avatar إذا لا توجد صورة للدكتور
//     ImageProvider doctorImage;
//     if (doctor != null && doctor['image'] != null && doctor['image'].toString().isNotEmpty) {
//       final img = doctor['image'].toString();
//       if (img.startsWith('assets/')) {
//         doctorImage = AssetImage(img);
//       } else if (img.startsWith('http')) {
//         doctorImage = NetworkImage(img);
//       } else if (File(img).existsSync()) {
//         doctorImage = FileImage(File(img));
//       } else {
//         doctorImage = const AssetImage('images/doctor_avatar.png');
//       }
//     } else {
//       doctorImage = const AssetImage('images/doctor_avatar.png');
//     }

//     final ImageProvider radiologyImage = radiology.image.startsWith('assets/')
//         ? AssetImage(radiology.image)
//         : FileImage(File(radiology.image));

//     final formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.parse(radiology.date));

//     return Container(
//       margin: EdgeInsets.only(bottom: res.h(16)),
//       padding: EdgeInsets.all(res.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(res.w(16)),
//         boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// Doctor row
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               CircleAvatar(
//                 radius: res.sp(14),
//                 backgroundImage: doctorImage,
//               ),
//               SizedBox(width: res.w(12)),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text(
//                             doctor?['name'] ?? "Unknown Doctor",
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: res.sp(12),
//                             ),
//                           ),
//                         ),
//                         Container(
//                           padding: EdgeInsets.symmetric(
//                               horizontal: res.w(10), vertical: res.h(4)),
//                           decoration: BoxDecoration(
//                             color: Colors.blue.withOpacity(0.12),
//                             borderRadius: BorderRadius.circular(res.w(12)),
//                           ),
//                           child: Text(
//                             formattedDate,
//                             style: TextStyle(
//                               fontSize: res.sp(10),
//                               fontWeight: FontWeight.w500,
//                               color: Colors.blueAccent,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: res.h(4)),

//                     Text(
//                       doctor != null
//                           ? LocaleHelper.translateLookup(
//                               doctor['specialty'] ?? "",
//                               AppLookupTables.specialties,
//                             )
//                           : "",
//                       style: TextStyle(color: Colors.grey, fontSize: res.sp(12)),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),

//           SizedBox(height: res.h(14)),

//           /// Radiology image
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => RadiologyImageViewerPage(
//                     imagePath: radiology.image,
//                     scanDate: formattedDate,
//                   ),
//                 ),
//               );
//             },
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(res.w(14)),
//               child: Image(
//                 image: radiologyImage,
//                 height: res.h(180),
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),

//           SizedBox(height: res.h(14)),

//           if (hasReport)
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   LocaleHelper.tr('report'),
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: res.sp(14),
//                       color: Theme.of(context).primaryColor),
//                 ),
//                 SizedBox(height: res.h(6)),
//                 Container(
//                   width: double.infinity,
//                   padding: EdgeInsets.all(res.w(14)),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade100,
//                     borderRadius: BorderRadius.circular(res.w(12)),
//                     border: Border.all(color: Colors.grey.shade300),
//                   ),
//                   child: Text(
//                     record.clinicalNotes,
//                     style: TextStyle(
//                         fontSize: res.sp(12),
//                         height: 1.5,
//                         color: Colors.black87),
//                   ),
//                 ),
//               ],
//             ),
//         ],
//       ),
//     );
//   }
// }















// import 'dart:io';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/home/patient/pages/medical/imaging/pages/radiology_image_viewer_page.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class ImagingCard extends StatelessWidget {
//   final MedicalRecordModel record;

//   const ImagingCard({super.key, required this.record});

//   @override
//   Widget build(BuildContext context) {
//     final res = Responsive(context);  

//     final radiology = record.radiology;
//     if (radiology == null) return const SizedBox();

//     final doctor = FakeDoctorsService.getDoctorById(record.doctorId);
//     final hasReport = record.clinicalNotes.isNotEmpty;

//     ImageProvider doctorImage;
//     if (doctor != null && doctor['image'] != null && doctor['image'].toString().isNotEmpty) {
//       final img = doctor['image'].toString();
//       if (img.startsWith('assets/')) {
//         doctorImage = AssetImage(img);
//       } else if (img.startsWith('http')) {
//         doctorImage = NetworkImage(img);
//       } else if (File(img).existsSync()) {
//         doctorImage = FileImage(File(img));
//       } else {
//         doctorImage = const AssetImage('assets/default_doctor.png');
//       }
//     } else {
//       doctorImage = const AssetImage('assets/default_doctor.png');
//     }

//     final ImageProvider radiologyImage = radiology.image.startsWith('assets/')
//         ? AssetImage(radiology.image)
//         : FileImage(File(radiology.image));

//     final formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.parse(radiology.date));

//     return Container(
//       margin: EdgeInsets.only(bottom: res.h(16)),
//       padding: EdgeInsets.all(res.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(res.w(16)),
//         boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// Doctor row
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               CircleAvatar(
//                 radius: res.sp(14),
//                 backgroundImage: doctorImage,
//               ),
//               SizedBox(width: res.w(12)),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text(
//                             doctor?['name'] ?? "Unknown Doctor",
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: res.sp(12),
//                             ),
//                           ),
//                         ),
//                         Container(
//                           padding: EdgeInsets.symmetric(
//                               horizontal: res.w(10), vertical: res.h(4)),
//                           decoration: BoxDecoration(
//                             color: Colors.blue.withOpacity(0.12),
//                             borderRadius: BorderRadius.circular(res.w(12)),
//                           ),
//                           child: Text(
//                             formattedDate,
//                             style: TextStyle(
//                               fontSize: res.sp(10),
//                               fontWeight: FontWeight.w500,
//                               color: Colors.blueAccent,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: res.h(4)),






// Text(
//   doctor != null
//       ? LocaleHelper.translateLookup(
//           doctor['specialty'] ?? "",
//           AppLookupTables.specialties,
//         )
//       : "",
//   style: TextStyle(color: Colors.grey, fontSize: res.sp(12)),
// ),







//                   ],
//                 ),
//               ),
//             ],
//           ),

//           SizedBox(height: res.h(14)),

//           /// Radiology image
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => RadiologyImageViewerPage(
//                     imagePath: radiology.image,
//                     scanDate: formattedDate,
//                   ),
//                 ),
//               );
//             },
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(res.w(14)),
//               child: Image(
//                 image: radiologyImage,
//                 height: res.h(180),
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),

//           SizedBox(height: res.h(14)),

//           if (hasReport)
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   LocaleHelper.tr('report'),
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold, fontSize: res.sp(14),color: Theme.of(context).primaryColor ),
//                 ),
//                 SizedBox(height: res.h(6)),
//                 Container(
//                   width: double.infinity,
//                   padding: EdgeInsets.all(res.w(14)),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade100,
//                     borderRadius: BorderRadius.circular(res.w(12)),
//                     border: Border.all(color: Colors.grey.shade300),
//                   ),
//                   child: Text(
//                     record.clinicalNotes,
//                     style: TextStyle(
//                         fontSize: res.sp(12),
//                         height: 1.5,
//                         color: Colors.black87),
//                   ),
//                 ),
//               ],
//             ),
//         ],
//       ),
//     );
//   }
// }








