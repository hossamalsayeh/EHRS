









import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_tabs.dart';
import 'package:ehr_app/home/doctor/pages/search/pages/surgery/pages/surgery_tab.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import '../../medical_history/pages/medical_history_tab.dart';

class PatientSearchPage extends StatefulWidget {
  const PatientSearchPage({super.key});

  @override
  State<PatientSearchPage> createState() => _PatientSearchPageState();
}

class _PatientSearchPageState extends State<PatientSearchPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            LocaleHelper.tr('search_patient'),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: r.sp(22),
            ),
          ),
        ),
        body: Column(
          children: [
            SizedBox(height: r.h(8)),

            /// Tabs
            Padding(
              padding: EdgeInsets.symmetric(horizontal: r.w(16)),
              child: PatientSearchTabs(
                selectedIndex: selectedIndex,
                onChanged: (i) => setState(() => selectedIndex = i),
              ),
            ),

            SizedBox(height: r.h(12)),

            /// Content
            Expanded(
              child: selectedIndex == 0
                  ? const MedicalHistoryTab()
                  : const SurgeryTab(),
            ),
          ],
        ),
      ),
    );
  }
}
















// import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
// import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_tabs.dart';
// import 'package:ehr_app/home/doctor/pages/search/pages/surgery/pages/surgery_tab.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import '../../medical_history/pages/medical_history_tab.dart';

// class PatientSearchPage extends StatefulWidget {
//   const PatientSearchPage({super.key});

//   @override
//   State<PatientSearchPage> createState() => _PatientSearchPageState();
// }

// class _PatientSearchPageState extends State<PatientSearchPage> {
//   int selectedIndex = 0;
//   String nationalId = "";

//   void _onSearch(String id) {
//     setState(() {
//       nationalId = id;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(
//             LocaleHelper.tr('search_patient'),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: r.sp(22),
//             ),
//           ),
//         ),
//         body: Column(
//           children: [
//             SizedBox(height: r.h(8)),

//             /// Tabs
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//               child: PatientSearchTabs(
//                 selectedIndex: selectedIndex,
//                 onChanged: (i) => setState(() => selectedIndex = i),
//               ),
//             ),

//             SizedBox(height: r.h(12)),

//             /// Search
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//               child: PatientSearchBar(onSearch: _onSearch),
//             ),

//             SizedBox(height: r.h(12)),

//             /// Content
//             Expanded(
//               child: selectedIndex == 0
//                   ? MedicalHistoryTab(nationalId: nationalId)
//                   : SurgeryTab(nationalId: nationalId),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }










// import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
// import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_tabs.dart';
// import 'package:ehr_app/home/doctor/pages/search/pages/surgery/surgery_tab.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import '../../medical_history/pages/medical_history_tab.dart';


// class PatientSearchPage extends StatefulWidget {
//   const PatientSearchPage({super.key});

//   @override
//   State<PatientSearchPage> createState() => _PatientSearchPageState();
// }

// class _PatientSearchPageState extends State<PatientSearchPage> {
//   int selectedIndex = 0;
//   String nationalId = "";

//   void _onSearch(String id) {
//     setState(() {
//       nationalId = id;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Scaffold(
//       appBar: AppBar(
//               title: Text(
//                 LocaleHelper.tr('search_patient'),
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: r.sp(22),
//                 ),
//               ),
//             ),
//       body: Column(
//         children: [
//           SizedBox(height: r.h(12)),

//           /// Tabs
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//             child: PatientSearchTabs(
//               selectedIndex: selectedIndex,
//               onChanged: (i) => setState(() => selectedIndex = i),
//             ),
//           ),

//           SizedBox(height: r.h(12)),

//           /// Search
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//             child: PatientSearchBar(onSearch: _onSearch),
//           ),

//           SizedBox(height: r.h(12)),

//           /// Content
//           Expanded(
//             child: selectedIndex == 0
//                 ? MedicalHistoryTab(nationalId: nationalId)
//                 : SurgeryTab(nationalId: nationalId),
//           ),
//         ],
//       ),
//     );
//   }
// }