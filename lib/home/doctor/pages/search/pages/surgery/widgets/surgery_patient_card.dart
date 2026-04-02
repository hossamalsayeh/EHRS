
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class SurgeryPatientCard extends StatelessWidget {
  final PatientModel patient;
  final Responsive responsive;
  final List<String> chronicDiseases;
  final List<String> allergies;

  const SurgeryPatientCard({
    super.key,
    required this.patient,
    required this.responsive,
    required this.chronicDiseases,
    required this.allergies,
  });

  double _bmi() {
    try {
      final h = double.parse(patient.height);
      final w = double.parse(patient.weight);
      if (h == 0) return 0;
      return w / ((h / 100) * (h / 100));
    } catch (_) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = responsive;
    final bmi = _bmi();

    return Container(
      margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(10)),
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔷 HEADER (OLD UI EXACTLY)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                patient.name.isNotEmpty
                    ? patient.name
                    : LocaleHelper.tr("unknown_patient"),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: r.sp(17),
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: r.h(4)),

              Text(
                "${LocaleHelper.tr("patient_id")}: ${patient.id}",
                style: TextStyle(
                  fontSize: r.sp(11),
                  color: Colors.grey.shade600,
                ),
              ),

              SizedBox(height: r.h(8)),

              Row(
                children: [
                  _infoChip(
                    r,
                    icon: Icons.cake,
                    label: LocaleHelper.tr("age"),
                    value: patient.age,
                  ),
                  SizedBox(width: r.w(8)),
                  _infoChip(
                    r,
                    icon: Icons.bloodtype,
                    label: LocaleHelper.tr("blood_type"),
                    value: patient.bloodType,
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: r.h(14)),

          Divider(height: 1, color: Colors.grey.shade200),

          SizedBox(height: r.h(14)),

          /// VITALS (OLD UI EXACTLY)
          Row(
            children: [
              Expanded(
                child: _vital(
                  r,
                  LocaleHelper.tr("height"),
                  "${patient.height} cm",
                ),
              ),
              Expanded(
                child: _vital(
                  r,
                  LocaleHelper.tr("weight"),
                  "${patient.weight} kg",
                ),
              ),
              Expanded(
                child: _vital(
                  r,
                  "BMI",
                  bmi == 0 ? "--" : bmi.toStringAsFixed(1),
                ),
              ),
            ],
          ),

          SizedBox(height: r.h(14)),

          Divider(height: 1, color: Colors.grey.shade200),

          SizedBox(height: r.h(14)),

          /// CHRONIC (NEW DATA ONLY)
          _boxSection(
            r,
            title: LocaleHelper.tr("chronic_diseases"),
            content: chronicDiseases.isNotEmpty
                ? chronicDiseases.join(", ")
                : LocaleHelper.tr("no_chronic_diseases"),
          ),

          SizedBox(height: r.h(10)),

          /// ALLERGIES (NEW DATA ONLY)
          _boxSection(
            r,
            title: LocaleHelper.tr("allergies"),
            content: allergies.isNotEmpty
                ? allergies.join(", ")
                : LocaleHelper.tr("no_allergies"),
          ),
        ],
      ),
    );
  }

  /// ================= OLD UI HELPERS (UNCHANGED) =================

  Widget _infoChip(
    Responsive r, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: r.w(10),
        vertical: r.h(6),
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(r.w(10)),
      ),
      child: Row(
        children: [
          Icon(icon, size: r.sp(12), color: Colors.grey),
          SizedBox(width: r.w(4)),
          Text(
            "$label: ",
            style: TextStyle(
              fontSize: r.sp(11),
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: r.sp(11),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _vital(Responsive r, String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: r.sp(11),
            color: Colors.grey,
          ),
        ),
        SizedBox(height: r.h(6)),
        Text(
          value,
          style: TextStyle(
            fontSize: r.sp(14),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _boxSection(
    Responsive r, {
    required String title,
    required String content,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(r.w(12)),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(r.w(12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: r.sp(12),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: r.h(6)),
          Text(
            content,
            style: TextStyle(
              fontSize: r.sp(12),
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}









// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class SurgeryPatientCard extends StatelessWidget {
//   final PatientModel patient;
//   final Responsive responsive;

//   const SurgeryPatientCard({
//     super.key,
//     required this.patient,
//     required this.responsive,
//   });

//   double _bmi() {
//     try {
//       final h = double.parse(patient.height);
//       final w = double.parse(patient.weight);
//       if (h == 0) return 0;
//       return w / ((h / 100) * (h / 100));
//     } catch (_) {
//       return 0;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;
//     final bmi = _bmi();

//     final List<String> chronicDiseases = [];
//     final List<String> allergies = [];

//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(10)),
//       padding: EdgeInsets.all(r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(20)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [

//           /// 🔷 HEADER
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 patient.name.isNotEmpty
//                     ? patient.name
//                     : LocaleHelper.tr("unknown_patient"),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: TextStyle(
//                   fontSize: r.sp(17),
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),

//               SizedBox(height: r.h(4)),

//               Text(
//                 "${LocaleHelper.tr("patient_id")}: ${patient.id}",
//                 style: TextStyle(
//                   fontSize: r.sp(11),
//                   color: Colors.grey.shade600,
//                 ),
//               ),

//               SizedBox(height: r.h(8)),

//               Row(
//                 children: [
//                   _infoChip(
//                     r,
//                     icon: Icons.cake,
//                     label: LocaleHelper.tr("age"),
//                     value: patient.age,
//                   ),
//                   SizedBox(width: r.w(8)),
//                   _infoChip(
//                     r,
//                     icon: Icons.bloodtype,
//                     label: LocaleHelper.tr("blood_type"),
//                     value: patient.bloodType,
//                   ),
//                 ],
//               ),
//             ],
//           ),

//           SizedBox(height: r.h(14)),

//           Divider(height: 1, color: Colors.grey.shade200),

//           SizedBox(height: r.h(14)),

//           /// VITALS
//           Row(
//             children: [
//               Expanded(
//                 child: _vital(
//                   r,
//                   LocaleHelper.tr("height"),
//                   "${patient.height} cm",
//                 ),
//               ),
//               Expanded(
//                 child: _vital(
//                   r,
//                   LocaleHelper.tr("weight"),
//                   "${patient.weight} kg",
//                 ),
//               ),
//               Expanded(
//                 child: _vital(
//                   r,
//                   "BMI",
//                   bmi == 0 ? "--" : bmi.toStringAsFixed(1),
//                 ),
//               ),
//             ],
//           ),

//           SizedBox(height: r.h(14)),

//           Divider(height: 1, color: Colors.grey.shade200),

//           SizedBox(height: r.h(14)),

//           /// CHRONIC
//           _boxSection(
//             r,
//             title: LocaleHelper.tr("chronic_diseases"),
//             content: chronicDiseases.isNotEmpty
//                 ? chronicDiseases.join(", ")
//                 : LocaleHelper.tr("no_chronic_diseases"),
//           ),

//           SizedBox(height: r.h(10)),

//           /// ALLERGIES
//           _boxSection(
//             r,
//             title: LocaleHelper.tr("allergies"),
//             content: allergies.isNotEmpty
//                 ? allergies.join(", ")
//                 : LocaleHelper.tr("no_allergies"),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _infoChip(
//     Responsive r, {
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(10),
//         vertical: r.h(6),
//       ),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(r.w(10)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, size: r.sp(12), color: Colors.grey),
//           SizedBox(width: r.w(4)),
//           Text(
//             "$label: ",
//             style: TextStyle(
//               fontSize: r.sp(11),
//               color: Colors.grey,
//             ),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: r.sp(11),
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _vital(Responsive r, String title, String value) {
//     return Column(
//       children: [
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: r.sp(11),
//             color: Colors.grey,
//           ),
//         ),
//         SizedBox(height: r.h(6)),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: r.sp(14),
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _boxSection(
//     Responsive r, {
//     required String title,
//     required String content,
//   }) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(r.w(12)),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(r.w(12)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: r.sp(12),
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: r.h(6)),
//           Text(
//             content,
//             style: TextStyle(
//               fontSize: r.sp(12),
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }













// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class SurgeryPatientCard extends StatelessWidget {
//   final PatientModel patient;
//   final Responsive responsive;

//   const SurgeryPatientCard({
//     super.key,
//     required this.patient,
//     required this.responsive,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return Container(
//       padding: EdgeInsets.all(r.w(16)),
//       margin: EdgeInsets.only(bottom: r.h(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(16)),
//         boxShadow: const [
//           BoxShadow(color: Colors.black12, blurRadius: 8),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             patient.name,
//             style: TextStyle(
//               fontSize: r.sp(16),
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: r.h(8)),

// Text("${LocaleHelper.tr("patient_id")}: ${patient.id}"),
// Text("${LocaleHelper.tr("blood_type")}: ${patient.bloodType}"),

//           // Text("ID: ${patient.id}"),
//           // Text("Blood Type: ${patient.bloodType}"),
//         ],
//       ),
//     );
//   }
// }