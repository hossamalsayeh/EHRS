
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';

class SurgeryCard extends StatelessWidget {
  final SurgeryModel surgery;
  final Responsive responsive;

  const SurgeryCard({
    super.key,
    required this.surgery,
    required this.responsive,
  });

  String _format(DateTime d) => DateFormat('yMMMd').format(d);

  String _getDoctorName(String id) {
    final doctor = FakeDoctorsService.getDoctorById(id);
    return doctor?.name ?? "Unknown Doctor";
  }

  @override
  Widget build(BuildContext context) {
    final r = responsive;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: r.w(2),
        vertical: r.h(4),
      ),
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(18)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER (DOCTOR + DATE)
          Row(
            children: [
              Expanded(
                child: Text(
                  _getDoctorName(surgery.doctorId),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: r.sp(14),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              SizedBox(width: r.w(8)),

              Text(
                _format(surgery.date),
                style: TextStyle(
                  fontSize: r.sp(10),
                  color: Colors.grey,
                ),
              ),
            ],
          ),

          SizedBox(height: r.h(12)),

          /// SURGERY TYPE (PRIMARY COLOR)
          Text(
            surgery.surgeryType,
            style: TextStyle(
              fontSize: r.sp(14),
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),

          SizedBox(height: r.h(8)),

          /// NOTES
          Text(
            surgery.notes,
            style: TextStyle(
              fontSize: r.sp(13),
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}












// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';

// class SurgeryCard extends StatelessWidget {
//   final SurgeryModel surgery;
//   final Responsive responsive;

//   const SurgeryCard({
//     super.key,
//     required this.surgery,
//     required this.responsive,
//   });

//   String _format(DateTime d) => DateFormat('yMMMd').format(d);

//   String _getDoctorName(String id) {
//     final doctor = FakeDoctorsService.getDoctorById(id);
//     return doctor?.name ?? "Unknown Doctor";
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return Container(
//       margin: EdgeInsets.only(bottom: r.h(12)),
//       padding: EdgeInsets.all(r.w(14)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(16)),
//         boxShadow: const [
//           BoxShadow(color: Colors.black12, blurRadius: 6),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// SURGERY TYPE
//           Text(
//             surgery.surgeryType,
//             style: TextStyle(
//               fontSize: r.sp(14),
//               fontWeight: FontWeight.bold,
//             ),
//           ),

//           SizedBox(height: r.h(6)),

//           /// DOCTOR
//           Text("Doctor: ${_getDoctorName(surgery.doctorId)}"),

//           /// DATE
//           Text("Date: ${_format(surgery.date)}"),

//           SizedBox(height: r.h(6)),

//           /// NOTES
//           Text(
//             surgery.notes,
//             style: TextStyle(
//               color: Colors.grey.shade700,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }