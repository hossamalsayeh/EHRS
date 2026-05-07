
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class DoctorAppointmentCard extends StatelessWidget {
  final AppointmentModel appointment;
  final String doctorId;
  final VoidCallback? onAddRecord;

  const DoctorAppointmentCard({
    super.key,
    required this.appointment,
    required this.doctorId,
    this.onAddRecord,
  });

  Color _lighten(Color color, [double amount = 0.25]) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness(
          (hsl.lightness + amount).clamp(0.0, 1.0),
        )
        .toColor();
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final patientName = appointment.patientName.isNotEmpty
        ? appointment.patientName
        : LocaleHelper.tr('unknownPatient');

    final date = appointment.date;

    const primaryColor = Color(0xFF18537F);

    return Container(
      margin: EdgeInsets.symmetric(vertical: r.h(8)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(18)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: r.w(14),
            offset: Offset(0, r.h(6)),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: r.w(12),
              vertical: r.h(10),
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  primaryColor,
                  _lighten(primaryColor, 0.25),
                ],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(r.w(18)),
                topRight: Radius.circular(r.w(18)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'APT-${appointment.appointmentId}',
                  style: const TextStyle(color: Colors.white),
                ),
                Text(
                  '${date.day}/${date.month}/${date.year}',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(r.w(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        patientName,
                        style: TextStyle(
                          fontSize: r.sp(15),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _statusChip(r),
                  ],
                ),
                SizedBox(height: r.h(10)),
                if (appointment.reasonForVisit.isNotEmpty)
                  Text(
                    appointment.reasonForVisit,
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                if (onAddRecord != null) ...[
                  SizedBox(height: r.h(12)),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: onAddRecord,
                      icon: Icon(Icons.note_add_outlined, size: r.sp(16)),
                      label: Text(
                        LocaleHelper.tr('addMedicalRecord'),
                        style: TextStyle(fontSize: r.sp(13)),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primaryColor,
                        side: const BorderSide(color: primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(r.w(10)),
                        ),
                        padding: EdgeInsets.symmetric(vertical: r.h(8)),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip(Responsive r) {
    Color color;
    String text;

    if (appointment.isCanceled) {
      color = Colors.red;
      text = LocaleHelper.tr('canceledLabel');
    } else if (appointment.status == AppointmentStatus.completed) {
      color = Colors.green;
      text = LocaleHelper.tr('completedLabel');
    } else if (appointment.status == AppointmentStatus.missed) {
      color = Colors.deepOrange;
      text = LocaleHelper.tr('missedLabel');
    } else {
      color = Colors.orange;
      text = LocaleHelper.tr('waitingLabel');
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: r.w(12),
        vertical: r.h(6),
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: color),
      ),
    );
  }
}




















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/appointment_model.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
 
// class DoctorAppointmentCard extends StatelessWidget {
//   final AppointmentModel appointment;
//   final String doctorId;
 
//   const DoctorAppointmentCard({
//     super.key,
//     required this.appointment,
//     required this.doctorId,
//   });
 
//   Color _lighten(Color color, [double amount = 0.25]) {
//     final hsl = HSLColor.fromColor(color);
//     return hsl
//         .withLightness(
//           (hsl.lightness + amount).clamp(0.0, 1.0),
//         )
//         .toColor();
//   }
 
//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
 
//     final patientName = appointment.patientName.isNotEmpty
//         ? appointment.patientName
//         : LocaleHelper.tr('unknownPatient');
 
//     final date = appointment.date;
 
//     const primaryColor = Color(0xFF18537F);
 
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: r.h(8)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(18)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: r.w(14),
//             offset: Offset(0, r.h(6)),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.symmetric(
//               horizontal: r.w(12),
//               vertical: r.h(10),
//             ),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   primaryColor,
//                   _lighten(primaryColor, 0.25),
//                 ],
//               ),
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(r.w(18)),
//                 topRight: Radius.circular(r.w(18)),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'APT-${appointment.appointmentId}',
//                   style: const TextStyle(color: Colors.white),
//                 ),
//                 Text(
//                   '${date.day}/${date.month}/${date.year}',
//                   style: const TextStyle(color: Colors.white),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.all(r.w(14)),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         patientName,
//                         style: TextStyle(
//                           fontSize: r.sp(15),
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     _statusChip(r),
//                   ],
//                 ),
//                 SizedBox(height: r.h(10)),
//                 if (appointment.reasonForVisit.isNotEmpty)
//                   Text(
//                     appointment.reasonForVisit,
//                     style: TextStyle(color: Colors.grey.shade700),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
 
//   Widget _statusChip(Responsive r) {
//     Color color;
//     String text;
 
//     if (appointment.isCanceled) {
//       color = Colors.red;
//       text = LocaleHelper.tr('canceledLabel');
//     } else if (appointment.status == AppointmentStatus.completed) {
//       color = Colors.green;
//       text = LocaleHelper.tr('completedLabel');
//     } else if (appointment.status == AppointmentStatus.missed) {
//       // ── missed: كان في الماضي ومفيش سجل طبي ──────────────────────
//       color = Colors.deepOrange;
//       text = LocaleHelper.tr('missedLabel');
//     } else {
//       color = Colors.orange;
//       text = LocaleHelper.tr('waitingLabel');
//     }
 
//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(12),
//         vertical: r.h(6),
//       ),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(color: color),
//       ),
//     );
//   }
// }





















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/appointment_model.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class DoctorAppointmentCard extends StatelessWidget {
//   final AppointmentModel appointment;
//   final String doctorId;

//   const DoctorAppointmentCard({
//     super.key,
//     required this.appointment,
//     required this.doctorId,
//   });

//   Color _lighten(Color color, [double amount = 0.25]) {
//     final hsl = HSLColor.fromColor(color);
//     return hsl.withLightness(
//       (hsl.lightness + amount).clamp(0.0, 1.0),
//     ).toColor();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     final patientName = appointment.patientName.isNotEmpty
//         ? appointment.patientName
//         : LocaleHelper.tr('unknownPatient');

//     final date = appointment.date;

//     const primaryColor = Color(0xFF18537F);

//     return Container(
//       margin: EdgeInsets.symmetric(vertical: r.h(8)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(18)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: r.w(14),
//             offset: Offset(0, r.h(6)),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [

//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.symmetric(
//               horizontal: r.w(12),
//               vertical: r.h(10),
//             ),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   primaryColor,
//                   _lighten(primaryColor, 0.25),
//                 ],
//               ),
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(r.w(18)),
//                 topRight: Radius.circular(r.w(18)),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'APT-${appointment.appointmentId}',
//                   style: const TextStyle(color: Colors.white),
//                 ),
//                 Text(
//                   '${date.day}/${date.month}/${date.year}',
//                   style: const TextStyle(color: Colors.white),
//                 ),
//               ],
//             ),
//           ),

//           Padding(
//             padding: EdgeInsets.all(r.w(14)),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [

//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         patientName,
//                         style: TextStyle(
//                           fontSize: r.sp(15),
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     _statusChip(r),
//                   ],
//                 ),

//                 SizedBox(height: r.h(10)),

//                 if (appointment.reasonForVisit.isNotEmpty)
//                   Text(
//                     appointment.reasonForVisit,
//                     style: TextStyle(color: Colors.grey.shade700),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _statusChip(Responsive r) {
//     Color color;
//     String text;

//     if (appointment.isCanceled) {
//       color = Colors.red;
//       text = LocaleHelper.tr('canceledLabel');
//     } else if (appointment.status == AppointmentStatus.completed) {
//       color = Colors.green;
//       text = LocaleHelper.tr('completedLabel');
//     } else {
//       color = Colors.orange;
//       text = LocaleHelper.tr('waitingLabel');
//     }

//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(12),
//         vertical: r.h(6),
//       ),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(color: color),
//       ),
//     );
//   }
// }

