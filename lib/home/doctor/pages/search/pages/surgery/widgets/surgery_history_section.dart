
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';

import 'surgery_card.dart';

class SurgeryHistorySection extends StatelessWidget {
  final List<SurgeryModel> surgeries;

  const SurgeryHistorySection({
    super.key,
    required this.surgeries,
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

          /// 🔷 HEADER TITLE (styled)
          Text(
            LocaleHelper.tr("surgery_history"),
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontSize: r.sp(16),
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: r.h(12)),

          /// CONTENT
          if (surgeries.isEmpty)
            _emptyState(r)
          else
            Column(
              children: surgeries
                  .map(
                    (s) => SurgeryCard(
                      surgery: s,
                      responsive: r,
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }

  /// 🚫 EMPTY STATE UI (clean + consistent)
  Widget _emptyState(Responsive r) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(r.w(14)),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(r.w(12)),
      ),
      child: Text(
        LocaleHelper.tr("no_surgeries_found"),
        style: TextStyle(
          fontSize: r.sp(12),
          color: Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}














// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// import 'surgery_card.dart';

// class SurgeryHistorySection extends StatelessWidget {
//   final List<SurgeryModel> surgeries;

//   const SurgeryHistorySection({
//     super.key,
//     required this.surgeries,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           LocaleHelper.tr("surgery_history"),

//           style: TextStyle(
//           color: Theme.of(context).primaryColor,
//             fontSize: r.sp(16),
//             fontWeight: FontWeight.bold,
//           ),
//         ),

//         SizedBox(height: r.h(12)),

//         if (surgeries.isEmpty)
//           Text(LocaleHelper.tr("no_surgeries_found"))
//         else
//           ...surgeries.map(
//             (s) => SurgeryCard(
//               surgery: s,
//               responsive: r,
//             ),
//           ),
//       ],
//     );
//   }
// }















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// import 'surgery_card.dart';

// class SurgeryHistorySection extends StatelessWidget {
//   final List<SurgeryModel> surgeries;

//   const SurgeryHistorySection({
//     super.key,
//     required this.surgeries,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "Surgery History",
//           style: TextStyle(
//             fontSize: r.sp(16),
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         SizedBox(height: r.h(12)),

//         if (surgeries.isEmpty)
//           const Text("No surgeries found")
//         else
//           ...surgeries.map(
//             (s) => SurgeryCard(
//               surgery: s,
//               responsive: r,
//             ),
//           ),
//       ],
//     );
//   }
// }