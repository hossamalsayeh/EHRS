
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
import 'package:ehr_app/core/services/patient/notifiers/surgeries_notifier.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';

import '../widgets/surgery_patient_card.dart';
import '../widgets/surgery_history_section.dart';

class SurgeryTab extends StatefulWidget {
  const SurgeryTab({super.key});

  @override
  State<SurgeryTab> createState() => _SurgeryTabState();
}

class _SurgeryTabState extends State<SurgeryTab> {
  String ssn = "";
  PatientModel? patient;

  List<SurgeryModel> surgeries = [];

  List<String> chronicDiseases = [];
  List<String> allergies = [];

  @override
  void initState() {
    super.initState();
    SurgeriesNotifier.loadAll();
  }

  void _onSearch(String value) {
    setState(() {
      ssn = value;
    });
    _loadPatient();
  }

  List<String> _parseList(String data) {
    return data
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  void _loadPatient() {
    if (ssn.isEmpty) return;

    final p = FakePatientsService.getPatientBySsn(ssn);

    if (p == null) {
      setState(() {
        patient = null;
        surgeries = [];
        chronicDiseases = [];
        allergies = [];
      });
      return;
    }

    final chronic =
        FakeMedicalHistoryService.getChronicDiseases(p.id);

    final allergyList =
        FakeMedicalHistoryService.getAllergies(p.id);

    setState(() {
      patient = p;
      surgeries = SurgeriesNotifier.forPatient(p.id);

      chronicDiseases = _parseList(chronic);
      allergies = _parseList(allergyList);
    });
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Column(
      children: [
        /// 🔍 Search
        Padding(
          padding: EdgeInsets.symmetric(horizontal: r.w(16)),
          child: PatientSearchBar(onSearch: _onSearch),
        ),

        SizedBox(height: r.h(12)),

        Expanded(
          child: ssn.isEmpty
              ? Center(
                  child: Text(LocaleHelper.tr("search_patient")),
                )
              : ValueListenableBuilder(
                  valueListenable: SurgeriesNotifier.surgeries,
                  builder: (context, value, _) {
                    return ListView(
                      children: [
                        if (patient != null)
                          SurgeryPatientCard(
                            patient: patient!,
                            responsive: r,
                            chronicDiseases: chronicDiseases,
                            allergies: allergies,
                          ),

                        SurgeryHistorySection(
                          surgeries: surgeries,
                        ),
                      ],
                    );
                  },
                ),
        ),
      ],
    );
  }
}

















// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
// import 'package:ehr_app/core/services/patient/notifiers/surgeries_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';

// import '../widgets/surgery_patient_card.dart';
// import '../widgets/surgery_history_section.dart';

// class SurgeryTab extends StatefulWidget {
//   const SurgeryTab({super.key});

//   @override
//   State<SurgeryTab> createState() => _SurgeryTabState();
// }

// class _SurgeryTabState extends State<SurgeryTab> {
//   String ssn = "";
//   PatientModel? patient;

// List<SurgeryModel> surgeries = [];
//   @override
//   void initState() {
//     super.initState();
//     SurgeriesNotifier.loadAll();
//   }

//   void _onSearch(String value) {
//     setState(() {
//       ssn = value;
//     });
//     _loadPatient();
//   }

//   void _loadPatient() {
//     if (ssn.isEmpty) return;

//     /// 🔵 SEARCH BY SSN ONLY
//     final p = FakePatientsService.getPatientBySsn(ssn);

//     setState(() {
//       patient = p;

//       /// 🔥 safe + no null crash
//       surgeries = (p == null)
//           ? []
//           : SurgeriesNotifier.forPatient(p.id);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Column(
//       children: [
//         /// 🔍 Search (SSN)
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//           child: PatientSearchBar(onSearch: _onSearch),
//         ),

//         SizedBox(height: r.h(12)),

//         /// Content
//         Expanded(
//           child: ssn.isEmpty
//               ? Center(
//                   child: Text(LocaleHelper.tr("search_patient")),
//                 )
//               : ValueListenableBuilder(
//                   valueListenable: SurgeriesNotifier.surgeries,
//                   builder: (context, value, _) {
//                     return ListView(
//                       padding: EdgeInsets.all(r.w(0)),
//                       children: [
//                         if (patient != null)
//                           SurgeryPatientCard(
//                             patient: patient!,
//                             responsive: r,
//                           ),

//                         SurgeryHistorySection(
//                           surgeries: surgeries,
//                         ),
//                       ],
//                     );
//                   },
//                 ),
//         ),
//       ],
//     );
//   }
// }













// import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
// import 'package:ehr_app/core/services/patient/notifiers/surgeries_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';

// import '../widgets/surgery_patient_card.dart';
// import '../widgets/surgery_history_section.dart';

// class SurgeryTab extends StatefulWidget {
//   const SurgeryTab({super.key});

//   @override
//   State<SurgeryTab> createState() => _SurgeryTabState();
// }

// class _SurgeryTabState extends State<SurgeryTab> {
//   String nationalId = "";
//   PatientModel? patient;

//   @override
//   void initState() {
//     super.initState();
//     SurgeriesNotifier.loadAll();
//   }

//   void _onSearch(String id) {
//     setState(() {
//       nationalId = id;
//     });
//     _loadPatient();
//   }

//   void _loadPatient() {
//     if (nationalId.isEmpty) return;

//     final p = FakePatientsService.getPatientById(nationalId);

//     setState(() {
//       patient = p;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Column(
//       children: [
//         /// 🔍 Search
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//           child: PatientSearchBar(onSearch: _onSearch),
//         ),

//         SizedBox(height: r.h(12)),

//         /// Content
//         Expanded(
//           child: nationalId.isEmpty
//               ? Center(
//                   child: Text(LocaleHelper.tr("search_patient")),
//                 )
//               : ValueListenableBuilder(
//                   valueListenable: SurgeriesNotifier.surgeries,
//                   builder: (context, value, _) {
//                     final patientSurgeries =
//                         SurgeriesNotifier.forPatient(nationalId);

//                     return ListView(
//                       padding: EdgeInsets.all(r.w(16)),
//                       children: [
//                         if (patient != null)
//                           SurgeryPatientCard(
//                             patient: patient!,
//                             responsive: r,
//                           ),

//                         SurgeryHistorySection(
//                           surgeries: patientSurgeries,
//                         ),
//                       ],
//                     );
//                   },
//                 ),
//         ),
//       ],
//     );
//   }
// }













// import 'package:ehr_app/core/services/patient/notifiers/surgeries_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';

// import '../widgets/surgery_patient_card.dart';
// import '../widgets/surgery_history_section.dart';

// class SurgeryTab extends StatefulWidget {
//   final String nationalId;

//   const SurgeryTab({super.key, required this.nationalId});

//   @override
//   State<SurgeryTab> createState() => _SurgeryTabState();
// }

// class _SurgeryTabState extends State<SurgeryTab> {
//   PatientModel? patient;

//   @override
//   void initState() {
//     super.initState();
//     _loadPatient();
//     SurgeriesNotifier.loadAll(); // load once
//   }

//   @override
//   void didUpdateWidget(covariant SurgeryTab oldWidget) {
//     super.didUpdateWidget(oldWidget);

//     if (oldWidget.nationalId != widget.nationalId) {
//       _loadPatient();
//     }
//   }

//   void _loadPatient() {
//     if (widget.nationalId.isEmpty) return;

//     final p =
//         FakePatientsService.getPatientById(widget.nationalId);

//     setState(() {
//       patient = p;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     if (widget.nationalId.isEmpty) {
// return Center(
//   child: Text(LocaleHelper.tr("search_patient")),
// );    }

//     return ValueListenableBuilder(
//       valueListenable: SurgeriesNotifier.surgeries,
//       builder: (context, value, _) {
//         final patientSurgeries =
//             SurgeriesNotifier.forPatient(widget.nationalId);

//         return ListView(
//           padding: EdgeInsets.all(r.w(16)),
//           children: [
//             if (patient != null)
//               SurgeryPatientCard(
//                 patient: patient!,
//                 responsive: r,
//               ),

//             SurgeryHistorySection(
//               surgeries: patientSurgeries,
//             ),
//           ],
//         );
//       },
//     );
//   }
// }












// import 'package:flutter/material.dart';

// class SurgeryTab extends StatelessWidget {
//   final String nationalId;

//   const SurgeryTab({super.key, required this.nationalId});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text("Surgery Tab - ID: $nationalId"),
//     );
//   }
// }