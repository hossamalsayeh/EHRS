
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'medical_record_card.dart';

class PatientRecordsSection extends StatelessWidget {
  final List<MedicalRecordModel> records;

  const PatientRecordsSection({
    super.key,
    required this.records,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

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
          /// 🔷 TITLE
          Text(
            LocaleHelper.tr("medical_records"),
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontSize: r.sp(16),
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: r.h(12)),

          /// CONTENT
          if (records.isEmpty)
            _emptyState(r)
          else
            Column(
              children: records
                  .map(
                    (record) => MedicalRecordCard(
                      record: record,
                      responsive: r,
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }

  /// 🚫 EMPTY STATE
  Widget _emptyState(Responsive r) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(r.w(14)),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(r.w(12)),
      ),
      child: Text(
        LocaleHelper.tr("no_medical_records_found"),
        style: TextStyle(
          fontSize: r.sp(12),
          color: Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}














// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'medical_record_card.dart';

// class PatientRecordsSection extends StatelessWidget {
//   final List<MedicalRecordModel> records;

//   const PatientRecordsSection({
//     super.key,
//     required this.records,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     if (records.isEmpty) {
//       return Padding(
//         padding: EdgeInsets.all(r.w(16)),
//         child: Center(
//          child: Text(
//   LocaleHelper.tr("noMedicalRecordsFound"),
//   style: TextStyle(fontSize: r.sp(14)),
// ),
//         ),
//       );
//     }

//     return Column(
//       children: records
//           .map(
//             (record) => MedicalRecordCard(
//               record: record,
//               responsive: r,
//             ),
//           )
//           .toList(),
//     );
//   }
// }