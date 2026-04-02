
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PatientInfoCard extends StatelessWidget {
  final PatientModel patient;
  final List<String> chronicDiseases;
  final List<String> allergies;
  final Responsive responsive;

  const PatientInfoCard({
    super.key,
    required this.patient,
    required this.chronicDiseases,
    required this.allergies,
    required this.responsive,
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

          /// 🔷 HEADER (Name + ID + Age + Blood)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 👤 NAME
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

              /// 🪪 PATIENT ID
              Text(
                "${LocaleHelper.tr("patient_id")}: ${patient.id}",
                style: TextStyle(
                  fontSize: r.sp(11),
                  color: Colors.grey.shade600,
                ),
              ),

              SizedBox(height: r.h(8)),

              /// 🧾 AGE + BLOOD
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

          /// 🔻 Divider
          Divider(height: 1, color: Colors.grey.shade200),

          SizedBox(height: r.h(14)),

          /// 📊 VITALS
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

          /// 🔻 Divider
          Divider(height: 1, color: Colors.grey.shade200),

          SizedBox(height: r.h(14)),

          /// 🩺 CHRONIC
          _boxSection(
            r,
            title: LocaleHelper.tr("chronic_diseases"),
            content: chronicDiseases.isNotEmpty
                ? chronicDiseases.join(", ")
                : LocaleHelper.tr("no_chronic_diseases"),
          ),

          SizedBox(height: r.h(10)),

          /// ⚠️ ALLERGIES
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

  /// 🔹 Chip (Age / Blood)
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

  /// 🔹 Vital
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

  /// 🔹 Section Box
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

// class PatientInfoCard extends StatelessWidget {
//   final PatientModel patient;
//   final List<String> chronicDiseases;
//   final List<String> allergies;
//   final Responsive responsive;

//   const PatientInfoCard({
//     super.key,
//     required this.patient,
//     required this.chronicDiseases,
//     required this.allergies,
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
//           Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       patient.name.isNotEmpty
//                           ? patient.name
//                           : LocaleHelper.tr("unknown_patient"),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         fontSize: r.sp(17),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: r.h(4)),
//                     Text(
//                       "ID: ${patient.id}",
//                       style: TextStyle(
//                         fontSize: r.sp(11),
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   _badge(r, patient.bloodType),
//                   SizedBox(height: r.h(6)),
//                   _badge(r, "${patient.age}"),
//                 ],
//               )
//             ],
//           ),

//           SizedBox(height: r.h(14)),

//           /// 🔻 Divider
//           Divider(height: 1, color: Colors.grey.shade200),

//           SizedBox(height: r.h(14)),

//           /// 📊 VITALS
//           Row(
//             children: [
//               Expanded(child: _vital(r, "Height", "${patient.height} cm")),
//               Expanded(child: _vital(r, "Weight", "${patient.weight} kg")),
//               Expanded(child: _vital(r, "BMI", bmi == 0 ? "--" : bmi.toStringAsFixed(1))),
//             ],
//           ),

//           SizedBox(height: r.h(14)),

//           /// 🔻 Divider
//           Divider(height: 1, color: Colors.grey.shade200),

//           SizedBox(height: r.h(14)),

//           /// 🩺 CHRONIC
//           _boxSection(
//             r,
//             title: LocaleHelper.tr("chronic_diseases"),
//             content: chronicDiseases.isNotEmpty
//                 ? chronicDiseases.join(", ")
//                 : LocaleHelper.tr("no_chronic_diseases"),
//           ),

//           SizedBox(height: r.h(10)),

//           /// ⚠️ ALLERGIES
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

//   /// 🔹 Badge
//   Widget _badge(Responsive r, String text) {
//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(10),
//         vertical: r.h(4),
//       ),
//       decoration: BoxDecoration(
//         color: Colors.blue.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(r.w(8)),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           fontSize: r.sp(10),
//           fontWeight: FontWeight.w600,
//           color: Colors.blue,
//         ),
//       ),
//     );
//   }

//   /// 🔹 Vital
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

//   /// 🔹 Section Box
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










// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientInfoCard extends StatelessWidget {
//   final PatientModel patient;
//   final List<String> chronicDiseases;
//   final List<String> allergies;
//   final Responsive responsive;

//   const PatientInfoCard({
//     super.key,
//     required this.patient,
//     required this.chronicDiseases,
//     required this.allergies,
//     required this.responsive,
//   });

//   double _calculateBMI() {
//     try {
//       final h = double.parse(patient.height);
//       final w = double.parse(patient.weight);
//       if (h == 0) return 0;
//       final hm = h / 100;
//       return w / (hm * hm);
//     } catch (_) {
//       return 0;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;
//     final bmi = _calculateBMI();

//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(10)),
//       padding: EdgeInsets.all(r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(18)),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 10,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔷 HEADER (Name + Blood + Age)
//           Row(
//             children: [
//               Expanded(
//                 child: Text(
//                   patient.name.isNotEmpty
//                       ? patient.name
//                       : LocaleHelper.tr("unknown_patient"),
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: r.sp(16),
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//               _badge(r, patient.bloodType),
//               SizedBox(width: r.w(6)),
//               _badge(r, "${patient.age} ${LocaleHelper.tr("age")}"),
//             ],
//           ),

//           SizedBox(height: r.h(10)),

//           /// 🪪 ID
//           Text(
//             "${LocaleHelper.tr("patient_id")}: ${patient.id}",
//             style: TextStyle(
//               fontSize: r.sp(12),
//               color: Colors.grey,
//             ),
//           ),

//           SizedBox(height: r.h(12)),

//           /// 📊 HEIGHT / WEIGHT / BMI
//           Row(
//             children: [
//               Expanded(
//                 child: _miniCard(
//                   r,
//                   icon: Icons.height,
//                   label: LocaleHelper.tr("height"),
//                   value: "${patient.height} cm",
//                 ),
//               ),
//               SizedBox(width: r.w(8)),
//               Expanded(
//                 child: _miniCard(
//                   r,
//                   icon: Icons.monitor_weight,
//                   label: LocaleHelper.tr("weight"),
//                   value: "${patient.weight} kg",
//                 ),
//               ),
//               SizedBox(width: r.w(8)),
//               Expanded(
//                 child: _miniCard(
//                   r,
//                   icon: Icons.favorite,
//                   label: "BMI",
//                   value: bmi == 0 ? "--" : bmi.toStringAsFixed(1),
//                 ),
//               ),
//             ],
//           ),

//           SizedBox(height: r.h(12)),

//           /// 🩺 CHRONIC DISEASES
//           _section(
//             r,
//             icon: Icons.medical_services,
//             title: LocaleHelper.tr("chronic_diseases"),
//             content: chronicDiseases.isNotEmpty
//                 ? chronicDiseases.join(", ")
//                 : LocaleHelper.tr("no_chronic_diseases"),
//           ),

//           SizedBox(height: r.h(8)),

//           /// ⚠️ ALLERGIES
//           _section(
//             r,
//             icon: Icons.warning_amber_rounded,
//             title: LocaleHelper.tr("allergies"),
//             content: allergies.isNotEmpty
//                 ? allergies.join(", ")
//                 : LocaleHelper.tr("no_allergies"),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 Badge (Blood / Age)
//   Widget _badge(Responsive r, String text) {
//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: r.w(8),
//         vertical: r.h(4),
//       ),
//       decoration: BoxDecoration(
//         color: Colors.blue.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(r.w(8)),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           fontSize: r.sp(10),
//           fontWeight: FontWeight.w600,
//           color: Colors.blue,
//         ),
//       ),
//     );
//   }

//   /// 🔹 Mini Cards
//   Widget _miniCard(
//     Responsive r, {
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Container(
//       padding: EdgeInsets.all(r.w(10)),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(r.w(12)),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, size: r.sp(16), color: Colors.grey),
//           SizedBox(height: r.h(4)),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: r.sp(10),
//               color: Colors.grey,
//             ),
//           ),
//           SizedBox(height: r.h(2)),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: r.sp(13),
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 Sections (Diseases / Allergies)
//   Widget _section(
//     Responsive r, {
//     required IconData icon,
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
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: r.sp(16), color: Colors.grey),
//           SizedBox(width: r.w(8)),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: r.sp(12),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: r.h(4)),
//                 Text(
//                   content,
//                   style: TextStyle(fontSize: r.sp(12)),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientInfoCard extends StatelessWidget {
//   final PatientModel patient;
//   final List<String> chronicDiseases;
//   final List<String> allergies;
//   final Responsive responsive;

//   const PatientInfoCard({
//     super.key,
//     required this.patient,
//     required this.chronicDiseases,
//     required this.allergies,
//     required this.responsive,
//   });

//   double _calculateBMI() {
//     try {
//       final height = double.parse(patient.height);
//       final weight = double.parse(patient.weight);

//       if (height == 0) return 0;

//       final heightInMeter = height / 100;
//       return weight / (heightInMeter * heightInMeter);
//     } catch (_) {
//       return 0;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;
//     final bmi = _calculateBMI();

//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(10)),
//       padding: EdgeInsets.all(r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(18)),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 8,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// NAME
//           Text(
//             patient.name.isNotEmpty
//                 ? patient.name
//                 : LocaleHelper.tr("unknown_patient"),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: r.sp(16),
//             ),
//           ),

//           SizedBox(height: r.h(10)),

//           /// ID
//           _buildRow(
//             r,
//             icon: Icons.badge,
//             label: LocaleHelper.tr("patient_id"),
//             value: patient.id,
//           ),

//           SizedBox(height: r.h(4)),

//           /// BLOOD TYPE
//           _buildRow(
//             r,
//             icon: Icons.bloodtype,
//             label: LocaleHelper.tr("blood_type"),
//             value: patient.bloodType,
//           ),

//           SizedBox(height: r.h(4)),

//           /// AGE
//           _buildRow(
//             r,
//             icon: Icons.cake,
//             label: LocaleHelper.tr("age"),
//             value: patient.age,
//           ),

//           SizedBox(height: r.h(8)),

//           /// HEIGHT + WEIGHT + BMI (صف واحد)
//           Row(
//             children: [
//               Expanded(
//                 child: _buildMiniCard(
//                   r,
//                   icon: Icons.height,
//                   label: LocaleHelper.tr("height"),
//                   value: "${patient.height} cm",
//                 ),
//               ),
//               SizedBox(width: r.w(8)),
//               Expanded(
//                 child: _buildMiniCard(
//                   r,
//                   icon: Icons.monitor_weight,
//                   label: LocaleHelper.tr("weight"),
//                   value: "${patient.weight} kg",
//                 ),
//               ),
//               SizedBox(width: r.w(8)),
//               Expanded(
//                 child: _buildMiniCard(
//                   r,
//                   icon: Icons.favorite,
//                   label: "BMI",
//                   value: bmi == 0 ? "--" : bmi.toStringAsFixed(1),
//                 ),
//               ),
//             ],
//           ),

//           SizedBox(height: r.h(8)),

//           /// CHRONIC DISEASES
//           _buildRow(
//             r,
//             icon: Icons.medical_services,
//             label: LocaleHelper.tr("chronic_diseases"),
//             value: chronicDiseases.isNotEmpty
//                 ? chronicDiseases.join(", ")
//                 : LocaleHelper.tr("no_chronic_diseases"),
//           ),

//           SizedBox(height: r.h(4)),

//           /// ALLERGIES
//           _buildRow(
//             r,
//             icon: Icons.warning_amber_rounded,
//             label: LocaleHelper.tr("allergies"),
//             value: allergies.isNotEmpty
//                 ? allergies.join(", ")
//                 : LocaleHelper.tr("no_allergies"),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRow(
//     Responsive r, {
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
//         Icon(icon, size: r.sp(14), color: Colors.grey),
//         SizedBox(width: r.w(6)),
//         Text(
//           "$label:",
//           style: TextStyle(
//             fontSize: r.sp(12),
//             color: Colors.grey,
//           ),
//         ),
//         SizedBox(width: r.w(6)),
//         Expanded(
//           child: Text(
//             value,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: r.sp(12),
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildMiniCard(
//     Responsive r, {
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Container(
//       padding: EdgeInsets.symmetric(
//         vertical: r.h(8),
//         horizontal: r.w(6),
//       ),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(r.w(10)),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, size: r.sp(14), color: Colors.grey),
//           SizedBox(height: r.h(4)),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: r.sp(10),
//               color: Colors.grey,
//             ),
//           ),
//           SizedBox(height: r.h(2)),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: r.sp(12),
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }










// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientInfoCard extends StatelessWidget {
//   final PatientModel patient;
//   final List<String> chronicDiseases;
//   final List<String> allergies;
//   final Responsive responsive;

//   const PatientInfoCard({
//     super.key,
//     required this.patient,
//     required this.chronicDiseases,
//     required this.allergies,
//     required this.responsive,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(10)),
//       padding: EdgeInsets.all(r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(18)),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 8,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// NAME
//           Text(
//             patient.name.isNotEmpty
//                 ? patient.name
//                 : LocaleHelper.tr("unknown_patient"),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: r.sp(16),
//             ),
//           ),

//           SizedBox(height: r.h(10)),

//           _buildRow(
//             r,
//             icon: Icons.badge,
//             label: LocaleHelper.tr("patient_id"),
//             value: patient.id,
//           ),

//           SizedBox(height: r.h(4)),

//           _buildRow(
//             r,
//             icon: Icons.bloodtype,
//             label: LocaleHelper.tr("blood_type"),
//             value: patient.bloodType,
//           ),

//           SizedBox(height: r.h(4)),

//           /// CHRONIC DISEASES
//           _buildRow(
//             r,
//             icon: Icons.medical_services,
//             label: LocaleHelper.tr("chronic_diseases"),
//             value: chronicDiseases.isNotEmpty
//                 ? chronicDiseases.join(", ")
//                 : LocaleHelper.tr("no_chronic_diseases"),
//           ),

//           SizedBox(height: r.h(4)),

//           /// ALLERGIES
//           _buildRow(
//             r,
//             icon: Icons.warning_amber_rounded,
//             label: LocaleHelper.tr("allergies"),
//             value: allergies.isNotEmpty
//                 ? allergies.join(", ")
//                 : LocaleHelper.tr("no_allergies"),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRow(
//     Responsive r, {
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
//         Icon(icon, size: r.sp(14), color: Colors.grey),
//         SizedBox(width: r.w(6)),
//         Text(
//           "$label:",
//           style: TextStyle(
//             fontSize: r.sp(12),
//             color: Colors.grey,
//           ),
//         ),
//         SizedBox(width: r.w(6)),
//         Expanded(
//           child: Text(
//             value,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: r.sp(12),
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }



















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientInfoCard extends StatelessWidget {
//   final PatientModel patient;
//   final List<String> chronicDiseases;
//   final List<String> allergies;
//   final Responsive responsive;

//   const PatientInfoCard({
//     super.key,
//     required this.patient,
//     required this.chronicDiseases,
//     required this.allergies,
//     required this.responsive,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(10)),
//       padding: EdgeInsets.all(r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(18)),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 8,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// NAME
//           Text(
//             patient.name.isNotEmpty
//                 ? patient.name
//                 : LocaleHelper.tr("unknown_patient"),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: r.sp(16),
//             ),
//           ),

//           SizedBox(height: r.h(10)),

//           _buildRow(
//             r,
//             icon: Icons.badge,
//             label: LocaleHelper.tr("patient_id"),
//             value: patient.id,
//           ),

//           SizedBox(height: r.h(4)),

//           _buildRow(
//             r,
//             icon: Icons.bloodtype,
//             label: LocaleHelper.tr("blood_type"),
//             value: patient.bloodType,
//           ),

//           SizedBox(height: r.h(4)),

//           /// CHRONIC DISEASES (FIXED)
//           if (chronicDiseases.isNotEmpty)
//             _buildRow(
//               r,
//               icon: Icons.medical_services,
//               label: LocaleHelper.tr("chronic_diseases"),
//               value: chronicDiseases.join(", "),
//             ),

//           SizedBox(height: r.h(4)),

//           /// ALLERGIES (FIXED)
//           if (allergies.isNotEmpty)
//             _buildRow(
//               r,
//               icon: Icons.warning_amber_rounded,
//               label: LocaleHelper.tr("allergies"),
//               value: allergies.join(", "),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRow(
//     Responsive r, {
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
//         Icon(icon, size: r.sp(14), color: Colors.grey),
//         SizedBox(width: r.w(6)),
//         Text(
//           "$label:",
//           style: TextStyle(
//             fontSize: r.sp(12),
//             color: Colors.grey,
//           ),
//         ),
//         SizedBox(width: r.w(6)),
//         Expanded(
//           child: Text(
//             value,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: r.sp(12),
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }














// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientInfoCard extends StatelessWidget {
//   final PatientModel patient;
//   final Responsive responsive;

//   const PatientInfoCard({
//     super.key,
//     required this.patient,
//     required this.responsive,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(10)),
//       padding: EdgeInsets.all(r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(18)),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 8,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// NAME
//           Text(
//             patient.name.isNotEmpty
//                 ? patient.name
//                 : LocaleHelper.tr("unknown_patient"),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: r.sp(16),
//             ),
//           ),

//           SizedBox(height: r.h(10)),

//           _buildRow(
//             r,
//             icon: Icons.badge,
//             label: LocaleHelper.tr("patient_id"),
//             value: patient.id,
//           ),

//           SizedBox(height: r.h(4)),

//           _buildRow(
//             r,
//             icon: Icons.bloodtype,
//             label: LocaleHelper.tr("blood_type"),
//             value: patient.bloodType,
//           ),

//           SizedBox(height: r.h(4)),

//           if (patient.id.isNotEmpty)
//             _buildRow(
//               r,
//               icon: Icons.medical_services,
//               label: LocaleHelper.tr("chronic_diseases"),
//               value: patient.id, // placeholder (لو مش موجود في model)
//             ),

//           SizedBox(height: r.h(4)),

//           _buildRow(
//             r,
//             icon: Icons.warning_amber_rounded,
//             label: LocaleHelper.tr("allergies"),
//             value: patient.id, // placeholder (نفس الفكرة)
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRow(
//     Responsive r, {
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
//         Icon(icon, size: r.sp(14), color: Colors.grey),
//         SizedBox(width: r.w(6)),
//         Text(
//           "$label:",
//           style: TextStyle(
//             fontSize: r.sp(12),
//             color: Colors.grey,
//           ),
//         ),
//         SizedBox(width: r.w(6)),
//         Expanded(
//           child: Text(
//             value,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: r.sp(12),
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }













// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientInfoCard extends StatelessWidget {
//   final Map<String, dynamic> patient;
//   final Responsive responsive;

//   const PatientInfoCard({
//     super.key,
//     required this.patient,
//     required this.responsive,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(10)),
//       padding: EdgeInsets.all(r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(18)),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 8,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// NAME
//           Text(
//             patient['name'] ?? LocaleHelper.tr("unknown_patient"),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: r.sp(16),
//             ),
//           ),

//           SizedBox(height: r.h(10)),

//           _buildRow(
//             r,
//             icon: Icons.badge,
//             label: LocaleHelper.tr("id"),
//             value: patient['id'] ?? "-",
//           ),

//           SizedBox(height: r.h(4)),

//           _buildRow(
//             r,
//             icon: Icons.bloodtype,
//             label: LocaleHelper.tr("blood"),
//             value: patient['bloodType'] ?? "-",
//           ),

//           SizedBox(height: r.h(4)),

//           if ((patient['chronicDiseases'] ?? "").toString().isNotEmpty)
//             _buildRow(
//               r,
//               icon: Icons.medical_services,
//               label: LocaleHelper.tr("chronic"),
//               value: patient['chronicDiseases'],
//             ),

//           SizedBox(height: r.h(4)),

//           if ((patient['allergies'] ?? "").toString().isNotEmpty)
//             _buildRow(
//               r,
//               icon: Icons.warning_amber_rounded,
//               label: LocaleHelper.tr("allergies"),
//               value: patient['allergies'],
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRow(
//     Responsive r, {
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
//         Icon(icon, size: r.sp(14), color: Colors.grey),

//         SizedBox(width: r.w(6)),

//         Text(
//           "$label:",
//           style: TextStyle(
//             fontSize: r.sp(12),
//             color: Colors.grey,
//           ),
//         ),

//         SizedBox(width: r.w(6)),

//         Expanded(
//           child: Text(
//             value,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: r.sp(12),
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }