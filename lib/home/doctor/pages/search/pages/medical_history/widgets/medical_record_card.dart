
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/home/doctor/pages/search/pages/medical_history/medical_records/record_details_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:intl/intl.dart';

class MedicalRecordCard extends StatefulWidget {
  final MedicalRecordModel record;
  final Responsive responsive;

  const MedicalRecordCard({
    super.key,
    required this.record,
    required this.responsive,
  });

  @override
  State<MedicalRecordCard> createState() => _MedicalRecordCardState();
}

class _MedicalRecordCardState extends State<MedicalRecordCard> {
  bool _pressed = false;

  void _onTapDown(TapDownDetails d) => setState(() => _pressed = true);

  void _onTapCancel() => setState(() => _pressed = false);

  void _onTapUp(TapUpDetails d) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (mounted) setState(() => _pressed = false);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecordDetailsSearchPage(record: widget.record),
      ),
    );
  }

  String _getDoctorName(String id) {
    final doctor = FakeDoctorsService.getDoctorById(id);
    return doctor?.name ?? "Unknown Doctor";
  }

  String _formatDate(DateTime date) {
    return DateFormat('yMMMd').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.responsive;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        margin: EdgeInsets.symmetric(
          horizontal: r.w(2),
          vertical: r.h(8),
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
            /// HEADER (DOCTOR + DATE + ARROW)
            Row(
              children: [
                Expanded(
                  child: Text(
                    _getDoctorName(widget.record.doctorId),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: r.sp(14),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                SizedBox(width: r.w(8)),

                Text(
                  _formatDate(widget.record.date),
                  style: TextStyle(
                    fontSize: r.sp(10),
                    color: Colors.grey,
                  ),
                ),

                SizedBox(width: r.w(8)),

                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: r.sp(14),
                  color: Colors.grey,
                ),
              ],
            ),

            SizedBox(height: r.h(14)),

            /// DIAGNOSIS
            if (widget.record.diagnosis.isNotEmpty) ...[
              Text(
                LocaleHelper.tr("diagnosis"),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: r.sp(14),
                  color: Theme.of(context).primaryColor,
                ),
              ),
              SizedBox(height: r.h(6)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(r.w(12)),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(r.w(12)),
                ),
                child: Text(
                  widget.record.diagnosis,
                  style: TextStyle(fontSize: r.sp(14)),
                ),
              ),
              SizedBox(height: r.h(12)),
            ],

            /// TREATMENT
            if (widget.record.treatment != null &&
                widget.record.treatment!.isNotEmpty) ...[
              Text(
                LocaleHelper.tr("treatment"),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: r.sp(14),
                  color: Theme.of(context).primaryColor,
                ),
              ),
              SizedBox(height: r.h(6)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(r.w(12)),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(r.w(12)),
                ),
                child: Text(
                  widget.record.treatment!,
                  style: TextStyle(fontSize: r.sp(14)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

















// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/home/doctor/pages/search/pages/medical_history/medical_records/record_details_page.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:intl/intl.dart';

// class MedicalRecordCard extends StatelessWidget {
//   final MedicalRecordModel record;
//   final Responsive responsive;

//   const MedicalRecordCard({
//     super.key,
//     required this.record,
//     required this.responsive,
//   });

//   String _getDoctorName(String id) {
//     final doctor = FakeDoctorsService.getDoctorById(id);
//     return doctor?.name ?? "Unknown Doctor";
//   }

//   String _formatDate(DateTime date) {
//     return DateFormat('yyyy-MM-dd').format(date);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => RecordDetailsSearchPage(record: record),
//           ),
//         );
//       },
//       child: Container(
//         margin: EdgeInsets.symmetric(
//           horizontal: r.w(16),
//           vertical: r.h(10),
//         ),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(18)),
//           boxShadow: const [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 8,
//               offset: Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// DOCTOR NAME
//             Text(
//               _getDoctorName(record.doctorId),
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: r.sp(16),
//               ),
//             ),

//             SizedBox(height: r.h(8)),

//             /// DATE
//             if (record.date != null)
//               Text(
//                 _formatDate(record.date!),
//                 style: TextStyle(
//                   fontSize: r.sp(12),
//                   color: Colors.grey,
//                 ),
//               ),

//             SizedBox(height: r.h(10)),

//             /// DIAGNOSIS
//             if (record.diagnosis.isNotEmpty)
//               _buildRow(
//                 r,
//                 label: LocaleHelper.tr("diagnosis"),
//                 value: record.diagnosis,
//               ),

//             SizedBox(height: r.h(6)),

//             /// TREATMENT
//             if (record.treatment != null && record.treatment!.isNotEmpty)
//               _buildRow(
//                 r,
//                 label: LocaleHelper.tr("treatment"),
//                 value: record.treatment!,
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildRow(
//     Responsive r, {
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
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












// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/home/doctor/pages/search/pages/medical_history/medical_records/record_details_page.dart';

// class MedicalRecordCard extends StatelessWidget {
//   final MedicalRecordModel record;
//   final Responsive responsive;

//   const MedicalRecordCard({
//     super.key,
//     required this.record,
//     required this.responsive,
//   });

//   String _getDoctorName(String id) {
//   final doctor = FakeDoctorsService.getDoctorById(id);
//   return doctor?.name ?? "Unknown Doctor";
// }

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => RecordDetailsSearchPage(record: record),
//           ),
//         );
//       },
//       child: Container(
//         margin: EdgeInsets.symmetric(
//           horizontal: r.w(16),
//           vertical: r.h(10),
//         ),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(18)),
//           boxShadow: const [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 8,
//               offset: Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// DOCTOR NAME
//             Text(
//               _getDoctorName(record.doctorId),
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: r.sp(16),
//               ),
//             ),

//             SizedBox(height: r.h(10)),

//             /// DIAGNOSIS
//             if (record.diagnosis.isNotEmpty)
//               _buildRow(
//                 r,
//                 label: "Diagnosis",
//                 value: record.diagnosis,
//               ),

//             SizedBox(height: r.h(6)),

//             /// TREATMENT
//             if (record.treatment != null &&
//                 record.treatment!.isNotEmpty)
//               _buildRow(
//                 r,
//                 label: "Treatment",
//                 value: record.treatment!,
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildRow(
//     Responsive r, {
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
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














// import 'package:ehr_app/home/doctor/pages/search/pages/medical_history/medical_records/record_details_page.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';

// class MedicalRecordCard extends StatelessWidget {
//   final MedicalRecordModel record;
//   final Responsive responsive;

//   const MedicalRecordCard({
//     super.key,
//     required this.record,
//     required this.responsive,
//   });

//   String _getDoctorName(String id) {
//     // مؤقتًا - ممكن تربطه FakeDoctorsService بعدين
//     return "Doctor $id";
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => RecordDetailsSearchPage(record: record),
//           ),
//         );
//       },
//       child: Container(
//         margin: EdgeInsets.symmetric(
//           horizontal: r.w(16),
//           vertical: r.h(8),
//         ),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(16)),
//           boxShadow: const [
//             BoxShadow(color: Colors.black12, blurRadius: 6)
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// DOCTOR
//             Text(
//               _getDoctorName(record.doctorId),
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: r.sp(14),
//               ),
//             ),

//             SizedBox(height: r.h(8)),

//             /// DIAGNOSIS
//             if (record.diagnosis.isNotEmpty)
//               Text(
//                 record.diagnosis,
//                 style: TextStyle(fontSize: r.sp(13)),
//               ),

//             SizedBox(height: r.h(4)),

//             /// TREATMENT
//             if (record.treatment != null)
//               Text(
//                 record.treatment!,
//                 style: TextStyle(
//                   fontSize: r.sp(12),
//                   color: Colors.grey[700],
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }










// import 'package:ehr_app/home/doctor/pages/medical_history/medical_records/pages/record_details_page.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';

// class MedicalRecordCard extends StatelessWidget {
//   final MedicalRecordModel record;
//   final Responsive responsive;

//   const MedicalRecordCard({
//     super.key,
//     required this.record,
//     required this.responsive,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = responsive;

//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => RecordDetailsPage(record: record),
//           ),
//         );
//       },
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(8)),
//         padding: EdgeInsets.all(r.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(r.w(16)),
//           boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Dr. ${record.doctorId}",
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold, fontSize: r.sp(14))),

//             SizedBox(height: r.h(8)),

//             if (record.diagnosis.isNotEmpty)
//               Text(record.diagnosis),

//             if (record.treatment != null)
//               Text(record.treatment!),
//           ],
//         ),
//       ),
//     );
//   }
// }