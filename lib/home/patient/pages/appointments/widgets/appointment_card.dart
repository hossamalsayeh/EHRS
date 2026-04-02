
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'dart:ui' as ui;
import 'package:intl/intl.dart';
import 'dart:io';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';

import 'package:ehr_app/core/models/doctor_model.dart';

class AppointmentCard extends StatelessWidget {
  final String doctorId;
  final DateTime date;
  final String reason;

  final bool canCancel;
  final VoidCallback? onCancel;

  const AppointmentCard({
    super.key,
    required this.doctorId,
    required this.date,
    required this.reason,
    this.canCancel = true,
    this.onCancel,
  });

  String _formatDate() {
    return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    // 🔥 CHANGED: Map → Model
    final DoctorModel? doctor =
        FakeDoctorsService.getDoctorById(doctorId);

    final doctorName = doctor?.name ?? 'Unknown Doctor';
    final hospital = doctor?.hospital ?? 'Unknown Hospital';

    final specialty = LocaleHelper.translateLookup(
      doctor?.specialty ?? 'Unknown Specialty',
      AppLookupTables.specialties,
    );

    final imageUrl = doctor?.image ?? '';

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
          child: Container(
            margin: EdgeInsets.only(bottom: r.h(16)),
            padding: EdgeInsets.all(r.w(16)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(r.w(18)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: r.w(10),
                  offset: Offset(0, r.h(4)),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: r.w(25),
                      backgroundImage: (imageUrl.isNotEmpty)
                          ? (imageUrl.startsWith('http')
                              ? NetworkImage(imageUrl)
                              : FileImage(File(imageUrl)) as ImageProvider)
                          : const AssetImage("images/doctor_avatar.png"),
                    ),
                    SizedBox(width: r.w(14)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doctorName,
                            style: TextStyle(
                              fontSize: r.sp(12),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: r.h(4)),
                          Text(
                            hospital,
                            style: TextStyle(
                              fontSize: r.sp(12),
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (canCancel)
                      GestureDetector(
                        onTap: onCancel,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: r.w(12),
                            vertical: r.h(8),
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(r.w(10)),
                            border: Border.all(
                              color: Colors.red.withOpacity(0.4),
                            ),
                          ),
                          child: Text(
                            LocaleHelper.tr('cancel'),
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: r.sp(12),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: r.h(14)),
                Divider(height: r.h(1)),
                SizedBox(height: r.h(14)),
                Row(
                  children: [
                    Icon(Icons.calendar_today,
                        size: r.sp(16), color: Colors.blue),
                    SizedBox(width: r.w(8)),
                    Text(
                      _formatDate(),
                      style: TextStyle(
                        fontSize: r.sp(10),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: r.h(12)),
                Row(
                  children: [
                    Expanded(
                      child: _infoChip(
                        r: r,
                        icon: Icons.medical_services_outlined,
                        text: specialty,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(width: r.w(8)),
                    Expanded(
                      child: _infoChip(
                        r: r,
                        icon: Icons.info_outline,
                        text: reason,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoChip({
    required Responsive r,
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: r.w(12),
        vertical: r.h(8),
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(r.w(20)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: r.sp(14), color: color),
          SizedBox(width: r.w(6)),
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                color: color,
                fontSize: r.sp(10),
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}



















// // AppointmentCard.dart
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'package:intl/intl.dart';
// import 'dart:io';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class AppointmentCard extends StatelessWidget {
//   final String doctorId;
//   final DateTime date;
//   final String reason;

//   final bool canCancel;
//   final VoidCallback? onCancel;

//   const AppointmentCard({
//     super.key,
//     required this.doctorId,
//     required this.date,
//     required this.reason,
//     this.canCancel = true,
//     this.onCancel,
//   });

//   String _formatDate() {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final doctor = FakeDoctorsService.getDoctorById(doctorId);

//     final doctorName = doctor?['name'] ?? 'Unknown Doctor';
//     final hospital = doctor?['hospital'] ?? 'Unknown Hospital';

//     final specialty = LocaleHelper.translateLookup(
//       doctor?['specialty'] ?? 'Unknown Specialty',
//       AppLookupTables.specialties,
//     );

//     final imageUrl = doctor?['image'] ?? '';

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Container(
//             margin: EdgeInsets.only(bottom: r.h(16)),
//             padding: EdgeInsets.all(r.w(16)),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(r.w(18)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.04),
//                   blurRadius: r.w(10),
//                   offset: Offset(0, r.h(4)),
//                 ),
//               ],
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CircleAvatar(
//                       radius: r.w(25),
//                       backgroundImage: (imageUrl.isNotEmpty)
//                           ? (imageUrl.startsWith('http')
//                               ? NetworkImage(imageUrl)
//                               : FileImage(File(imageUrl)) as ImageProvider)
//                           : const AssetImage("images/doctor_avatar.png"),
//                     ),
//                     SizedBox(width: r.w(14)),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             doctorName,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           SizedBox(height: r.h(4)),
//                           Text(
//                             hospital,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               color: Colors.grey.shade600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     if (canCancel)
//                       GestureDetector(
//                         onTap: onCancel,
//                         child: Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: r.w(12),
//                             vertical: r.h(8),
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.red.withOpacity(0.08),
//                             borderRadius: BorderRadius.circular(r.w(10)),
//                             border: Border.all(
//                               color: Colors.red.withOpacity(0.4),
//                             ),
//                           ),
//                           child: Text(
//                             LocaleHelper.tr('cancel'),
//                             style: TextStyle(
//                               color: Colors.red,
//                               fontWeight: FontWeight.bold,
//                               fontSize: r.sp(12),
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(14)),
//                 Divider(height: r.h(1)),
//                 SizedBox(height: r.h(14)),
//                 Row(
//                   children: [
//                     Icon(Icons.calendar_today,
//                         size: r.sp(16), color: Colors.blue),
//                     SizedBox(width: r.w(8)),
//                     Text(
//                       _formatDate(),
//                       style: TextStyle(
//                         fontSize: r.sp(10),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _infoChip(
//                         r: r,
//                         icon: Icons.medical_services_outlined,
//                         text: specialty,
//                         color: Colors.blue,
//                       ),
//                     ),
//                     SizedBox(width: r.w(8)),
//                     Expanded(
//                       child: _infoChip(
//                         r: r,
//                         icon: Icons.info_outline,
//                         text: reason,
//                         color: Colors.deepPurple,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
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
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(12),
//         vertical: r.h(8),
//       ),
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















// // AppointmentCard.dart
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'package:intl/intl.dart';
// import 'dart:io';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class AppointmentCard extends StatelessWidget {
//   final String doctorId;
//   final DateTime date;
//   final String reason;

//   final bool canCancel;
//   final VoidCallback? onCancel;

//   const AppointmentCard({
//     super.key,
//     required this.doctorId,
//     required this.date,
//     required this.reason,
//     this.canCancel = true,
//     this.onCancel,
//   });

//   String _formatDate() {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final doctor = FakeDoctorsService.getDoctorById(doctorId);

//     final doctorName = doctor?['name'] ?? 'Unknown Doctor';
//     final hospital = doctor?['hospital'] ?? 'Unknown Hospital';

//     final specialty = LocaleHelper.translateLookup(
//       doctor?['specialty'] ?? 'Unknown Specialty',
//       AppLookupTables.specialties,
//     );

//     final imageUrl = doctor?['image'] ?? 'null';

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Container(
//             margin: EdgeInsets.only(bottom: r.h(16)),
//             padding: EdgeInsets.all(r.w(16)),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(r.w(18)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.04),
//                   blurRadius: r.w(10),
//                   offset: Offset(0, r.h(4)),
//                 ),
//               ],
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CircleAvatar(
//                       radius: r.w(25),
//                       backgroundImage: imageUrl.startsWith('http')
//                           ? NetworkImage(imageUrl)
//                           : FileImage(File(imageUrl)) as ImageProvider,
//                     ),
//                     SizedBox(width: r.w(14)),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             doctorName,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           SizedBox(height: r.h(4)),
//                           Text(
//                             hospital,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               color: Colors.grey.shade600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     if (canCancel)
//                       GestureDetector(
//                         onTap: onCancel,
//                         child: Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: r.w(12),
//                             vertical: r.h(8),
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.red.withOpacity(0.08),
//                             borderRadius:
//                                 BorderRadius.circular(r.w(10)),
//                             border: Border.all(
//                               color: Colors.red.withOpacity(0.4),
//                             ),
//                           ),
//                           child: Text(
//                             LocaleHelper.tr('cancel'),
//                             style: TextStyle(
//                               color: Colors.red,
//                               fontWeight: FontWeight.bold,
//                               fontSize: r.sp(12),
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(14)),
//                 Divider(height: r.h(1)),
//                 SizedBox(height: r.h(14)),
//                 Row(
//                   children: [
//                     Icon(Icons.calendar_today,
//                         size: r.sp(16), color: Colors.blue),
//                     SizedBox(width: r.w(8)),
//                     Text(
//                       _formatDate(),
//                       style: TextStyle(
//                         fontSize: r.sp(10),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(12)),

//                 /// ✅ التعديل هنا لحل overflow
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _infoChip(
//                         r: r,
//                         icon: Icons.medical_services_outlined,
//                         text: specialty,
//                         color: Colors.blue,
//                       ),
//                     ),
//                     SizedBox(width: r.w(8)),
//                     Expanded(
//                       child: _infoChip(
//                         r: r,
//                         icon: Icons.info_outline,
//                         text: reason,
//                         color: Colors.deepPurple,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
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
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(12),
//         vertical: r.h(8),
//       ),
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




















// // AppointmentCard.dart
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'package:intl/intl.dart';
// import 'dart:io';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class AppointmentCard extends StatelessWidget {
//   final String doctorId;
//   final DateTime date;
//   final String reason;

//   final bool canCancel;
//   final VoidCallback? onCancel;

//   const AppointmentCard({
//     super.key,
//     required this.doctorId,
//     required this.date,
//     required this.reason,
//     this.canCancel = true, 
//     this.onCancel,
//   });

//   String _formatDate() {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final doctor = FakeDoctorsService.getDoctorById(doctorId);

//     final doctorName = doctor?['name'] ?? 'Unknown Doctor';
//     final hospital = doctor?['hospital'] ?? 'Unknown Hospital';




// final specialty = LocaleHelper.translateLookup(
//   doctor?['specialty'] ?? 'Unknown Specialty',
//   AppLookupTables.specialties,
// );

 


//     final imageUrl = doctor?['image'] ?? 'https://i.pravatar.cc/150?img=12';

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Container(
//             margin: EdgeInsets.only(bottom: r.h(16)),
//             padding: EdgeInsets.all(r.w(16)),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(r.w(18)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.04),
//                   blurRadius: r.w(10),
//                   offset: Offset(0, r.h(4)),
//                 ),
//               ],
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CircleAvatar(
//                       radius: r.w(25),
//                       backgroundImage: imageUrl.startsWith('http')
//                           ? NetworkImage(imageUrl)
//                           : FileImage(File(imageUrl)) as ImageProvider,
//                     ),
//                     SizedBox(width: r.w(14)),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             doctorName,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           SizedBox(height: r.h(4)),
//                           Text(
//                             hospital,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               color: Colors.grey.shade600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     if (canCancel)
//                       GestureDetector(
//                         onTap: onCancel,
//                         child: Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: r.w(12),
//                             vertical: r.h(8),
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.red.withOpacity(0.08),
//                             borderRadius:
//                                 BorderRadius.circular(r.w(10)),
//                             border: Border.all(
//                               color: Colors.red.withOpacity(0.4),
//                             ),
//                           ),
//                           child: Text(
//                             LocaleHelper.tr('cancel'),
//                             style: TextStyle(
//                               color: Colors.red,
//                               fontWeight: FontWeight.bold,
//                               fontSize: r.sp(12),
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(14)),
//                 Divider(height: r.h(1)),
//                 SizedBox(height: r.h(14)),
//                 Row(
//                   children: [
//                     Icon(Icons.calendar_today,
//                         size: r.sp(16), color: Colors.blue),
//                     SizedBox(width: r.w(8)),
//                     Text(
//                       _formatDate(),
//                       style: TextStyle(
//                         fontSize: r.sp(10),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Row(
//                   children: [
//                     _infoChip(
//                       r: r,
//                       icon: Icons.medical_services_outlined,
//                       text: specialty, // النص حسب لغة التطبيق
//                       color: Colors.blue,
//                     ),
//                     SizedBox(width: r.w(8)),
//                     _infoChip(
//                       r: r,
//                       icon: Icons.info_outline,
//                       text: reason, // النص مترجم حسب لغة الابلكيشن
//                       color: Colors.deepPurple,
//                     ),
//                   ],
//                 ),
//               ],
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
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(12),
//         vertical: r.h(8),
//       ),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(r.w(20)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: r.sp(14), color: color),
//           SizedBox(width: r.w(6)),
//           Text(
//             text,
//             style: TextStyle(
//               color: color,
//               fontSize: r.sp(10),
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }




















// // AppointmentCard.dart
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'package:intl/intl.dart';
// import 'dart:io';

// class AppointmentCard extends StatelessWidget {
//   final String doctorId;
//   final DateTime date;
//   final String reason;

//   final bool canCancel;
//   final VoidCallback? onCancel;

//   const AppointmentCard({
//     super.key,
//     required this.doctorId,
//     required this.date,
//     required this.reason,
//     this.canCancel = true, 
//     this.onCancel,
//   });

//   String _formatDate() {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final doctor = FakeDoctorsService.getDoctorById(doctorId);

//     final doctorName = doctor?['name'] ?? 'Unknown Doctor';
//     final hospital = doctor?['hospital'] ?? 'Unknown Hospital';
//     final specialty = doctor?['specialty'] ?? 'Unknown Specialty';
//     final imageUrl = doctor?['image'] ?? 'https://i.pravatar.cc/150?img=12';

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Container(
//             margin: EdgeInsets.only(bottom: r.h(16)),
//             padding: EdgeInsets.all(r.w(16)),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(r.w(18)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.04),
//                   blurRadius: r.w(10),
//                   offset: Offset(0, r.h(4)),
//                 ),
//               ],
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CircleAvatar(
//                       radius: r.w(25),
//                       backgroundImage: imageUrl.startsWith('http')
//                           ? NetworkImage(imageUrl)
//                           : FileImage(File(imageUrl)) as ImageProvider,
//                     ),
//                     SizedBox(width: r.w(14)),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             doctorName,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           SizedBox(height: r.h(4)),
//                           Text(
//                             hospital,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               color: Colors.grey.shade600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     if (canCancel)
//                       GestureDetector(
//                         onTap: onCancel,
//                         child: Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: r.w(12),
//                             vertical: r.h(8),
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.red.withOpacity(0.08),
//                             borderRadius:
//                                 BorderRadius.circular(r.w(10)),
//                             border: Border.all(
//                               color: Colors.red.withOpacity(0.4),
//                             ),
//                           ),
//                           child: Text(
//                             LocaleHelper.tr('cancel'),
//                             style: TextStyle(
//                               color: Colors.red,
//                               fontWeight: FontWeight.bold,
//                               fontSize: r.sp(12),
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(14)),
//                 Divider(height: r.h(1)),
//                 SizedBox(height: r.h(14)),
//                 Row(
//                   children: [
//                     Icon(Icons.calendar_today,
//                         size: r.sp(16), color: Colors.blue),
//                     SizedBox(width: r.w(8)),
//                     Text(
//                       _formatDate(),
//                       style: TextStyle(
//                         fontSize: r.sp(10),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Row(
//                   children: [
//                     _infoChip(
//                       r: r,
//                       icon: Icons.medical_services_outlined,
//                       text: specialty,
//                       color: Colors.blue,
//                     ),
//                     SizedBox(width: r.w(8)),
//                     _infoChip(
//                       r: r,
//                       icon: Icons.info_outline,
//                       text: reason, // النص مترجم حسب لغة الابلكيشن
//                       color: Colors.deepPurple,
//                     ),
//                   ],
//                 ),
//               ],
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
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(12),
//         vertical: r.h(8),
//       ),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(r.w(20)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: r.sp(14), color: color),
//           SizedBox(width: r.w(6)),
//           Text(
//             text,
//             style: TextStyle(
//               color: color,
//               fontSize: r.sp(10),
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;
// import 'package:intl/intl.dart';
// import 'dart:io';

// class AppointmentCard extends StatelessWidget {
//   final String doctorId;
//   final DateTime date;
//   final String reason;

//   /// 👇 جديد
//   final bool canCancel;
//   final VoidCallback? onCancel;

//   const AppointmentCard({
//     super.key,
//     required this.doctorId,
//     required this.date,
//     required this.reason,
//     this.canCancel = true, 
//     this.onCancel,
//   });

//   String _formatDate() {
//     return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final doctor = FakeDoctorsService.getDoctorById(doctorId);

//     final doctorName = doctor?['name'] ?? 'Unknown Doctor';
//     final hospital = doctor?['hospital'] ?? 'Unknown Hospital';
//     final specialty = doctor?['specialty'] ?? 'Unknown Specialty';
//     final imageUrl = doctor?['image'] ?? 'https://i.pravatar.cc/150?img=12';

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (_, __, ___) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Container(
//             margin: EdgeInsets.only(bottom: r.h(16)),
//             padding: EdgeInsets.all(r.w(16)),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(r.w(18)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.04),
//                   blurRadius: r.w(10),
//                   offset: Offset(0, r.h(4)),
//                 ),
//               ],
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CircleAvatar(
//                       radius: r.w(25),
//                       backgroundImage: imageUrl.startsWith('http')
//                           ? NetworkImage(imageUrl)
//                           : FileImage(File(imageUrl)) as ImageProvider,
//                     ),
//                     SizedBox(width: r.w(14)),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             doctorName,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           SizedBox(height: r.h(4)),
//                           Text(
//                             hospital,
//                             style: TextStyle(
//                               fontSize: r.sp(12),
//                               color: Colors.grey.shade600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     if (canCancel)
//                       GestureDetector(
//                         onTap: onCancel,
//                         child: Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: r.w(12),
//                             vertical: r.h(8),
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.red.withOpacity(0.08),
//                             borderRadius:
//                                 BorderRadius.circular(r.w(10)),
//                             border: Border.all(
//                               color: Colors.red.withOpacity(0.4),
//                             ),
//                           ),
//                           child: Text(
//                             LocaleHelper.tr('cancel'),
//                             style: TextStyle(
//                               color: Colors.red,
//                               fontWeight: FontWeight.bold,
//                               fontSize: r.sp(12),
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(14)),
//                 Divider(height: r.h(1)),
//                 SizedBox(height: r.h(14)),
//                 Row(
//                   children: [
//                     Icon(Icons.calendar_today,
//                         size: r.sp(16), color: Colors.blue),
//                     SizedBox(width: r.w(8)),
//                     Text(
//                       _formatDate(),
//                       style: TextStyle(
//                         fontSize: r.sp(10),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: r.h(12)),
//                 Row(
//                   children: [
//                     _infoChip(
//                       r: r,
//                       icon: Icons.medical_services_outlined,
//                       text: specialty,
//                       color: Colors.blue,
//                     ),
//                     SizedBox(width: r.w(8)),
//                     _infoChip(
//                       r: r,
//                       icon: Icons.info_outline,
//                       text: reason,
//                       color: Colors.deepPurple,
//                     ),
//                   ],
//                 ),
//               ],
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
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(12),
//         vertical: r.h(8),
//       ),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(r.w(20)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: r.sp(14), color: color),
//           SizedBox(width: r.w(6)),
//           Text(
//             text,
//             style: TextStyle(
//               color: color,
//               fontSize: r.sp(10),
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }




















