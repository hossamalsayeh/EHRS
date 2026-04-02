
import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';

import '../widgets/patient_info_card.dart';
import '../widgets/patient_records_section.dart';

class MedicalHistoryTab extends StatefulWidget {
  const MedicalHistoryTab({super.key});

  @override
  State<MedicalHistoryTab> createState() => _MedicalHistoryTabState();
}

class _MedicalHistoryTabState extends State<MedicalHistoryTab> {
  final MedicalRecordsService _service = MedicalRecordsService();

  String ssn = "";

  List<MedicalRecordModel> records = [];
  PatientModel? patient;

  List<String> chronicDiseases = [];
  List<String> allergies = [];

  bool isLoading = false;

  void _onSearch(String value) {
    setState(() {
      ssn = value;
    });
    _search();
  }

  List<String> _parseList(String data) {
    return data
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  Future<void> _search() async {
    if (ssn.isEmpty) return;

    setState(() => isLoading = true);

    /// 🔵 Search by SSN (NOT ID)
    final patientData =
        FakePatientsService.getPatientBySsn(ssn);

    if (patientData == null) {
      setState(() => isLoading = false);
      return;
    }

    final data =
        await _service.getRecordsByPatientId(patientData.id);

    final chronic =
        FakeMedicalHistoryService.getChronicDiseases(patientData.id);

    final allergyList =
        FakeMedicalHistoryService.getAllergies(patientData.id);

    if (!mounted) return;

    setState(() {
      patient = patientData;
      records = data;
      chronicDiseases = _parseList(chronic);
      allergies = _parseList(allergyList);
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Column(
        children: [
          /// 🔍 Search (SSN)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: r.w(16)),
            child: PatientSearchBar(onSearch: _onSearch),
          ),

          SizedBox(height: r.h(12)),

          /// Content
          Expanded(
            child: ssn.isEmpty
                ? Center(
                    child: Text(
                      LocaleHelper.tr("search_patient"),
                      style: TextStyle(fontSize: r.sp(14)),
                    ),
                  )
                : isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ListView(
                        children: [

                          if (patient != null)

                          PatientInfoCard(
  patient: patient!,
  chronicDiseases: chronicDiseases,
  allergies: allergies,
  responsive: r,
),




                            // PatientInfoCard(
                            //   patient: patient!,
                            //   responsive: r,
                            // ),

                          PatientRecordsSection(
                            records: records,
                          ),
                        ],
                      ),
          ),
        ],
      ),
    );
  }
}













// import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/core/services/patient/medical_records_service.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// import '../widgets/patient_info_card.dart';
// import '../widgets/patient_records_section.dart';

// class MedicalHistoryTab extends StatefulWidget {
//   const MedicalHistoryTab({super.key});

//   @override
//   State<MedicalHistoryTab> createState() => _MedicalHistoryTabState();
// }

// class _MedicalHistoryTabState extends State<MedicalHistoryTab> {
//   final MedicalRecordsService _service = MedicalRecordsService();

//   String nationalId = "";

//   List<MedicalRecordModel> records = [];
//   PatientModel? patient;

//   List<String> chronicDiseases = [];
//   List<String> allergies = [];

//   bool isLoading = false;

//   void _onSearch(String id) {
//     setState(() {
//       nationalId = id;
//     });
//     _search();
//   }

//   List<String> _parseList(String data) {
//     return data
//         .split(',')
//         .map((e) => e.trim())
//         .where((e) => e.isNotEmpty)
//         .toList();
//   }

//   Future<void> _search() async {
//     if (nationalId.isEmpty) return;

//     setState(() => isLoading = true);

//     final patientData =
//         FakePatientsService.getPatientById(nationalId);

//     if (patientData == null) {
//       setState(() => isLoading = false);
//       return;
//     }

//     final data =
//         await _service.getRecordsByPatientId(patientData.id);

//     final chronic =
//         FakeMedicalHistoryService.getChronicDiseases(patientData.id);

//     final allergyList =
//         FakeMedicalHistoryService.getAllergies(patientData.id);

//     if (!mounted) return;

//     setState(() {
//       patient = patientData;
//       records = data;
//       chronicDiseases = _parseList(chronic);
//       allergies = _parseList(allergyList);
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Column(
//         children: [
//           /// 🔍 Search
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//             child: PatientSearchBar(onSearch: _onSearch),
//           ),

//           SizedBox(height: r.h(12)),

//           /// Content
//           Expanded(
//             child: nationalId.isEmpty
//                 ? Center(
//                     child: Text(
//                       LocaleHelper.tr("search_patient"),
//                       style: TextStyle(fontSize: r.sp(14)),
//                     ),
//                   )
//                 : isLoading
//                     ? const Center(child: CircularProgressIndicator())
//                     : ListView(
//                         children: [
//                           if (patient != null)
//                             PatientInfoCard(
//                               patient: patient!,
//                               responsive: r,
//                             ),

//                           PatientRecordsSection(
//                             records: records,
//                           ),
//                         ],
//                       ),
//           ),
//         ],
//       ),
//     );
//   }
// }















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/core/services/patient/medical_records_service.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// import '../widgets/patient_info_card.dart';
// import '../widgets/patient_records_section.dart';

// class MedicalHistoryTab extends StatefulWidget {
//   final String nationalId;

//   const MedicalHistoryTab({super.key, required this.nationalId});

//   @override
//   State<MedicalHistoryTab> createState() => _MedicalHistoryTabState();
// }

// class _MedicalHistoryTabState extends State<MedicalHistoryTab> {
//   final MedicalRecordsService _service = MedicalRecordsService();

//   List<MedicalRecordModel> records = [];
//   PatientModel? patient;

//   List<String> chronicDiseases = [];
//   List<String> allergies = [];

//   bool isLoading = false;

//   @override
//   void initState() {
//     super.initState();
//     _search();
//   }

//   @override
//   void didUpdateWidget(covariant MedicalHistoryTab oldWidget) {
//     super.didUpdateWidget(oldWidget);

//     if (widget.nationalId != oldWidget.nationalId) {
//       _search();
//     }
//   }

//   List<String> _parseList(String data) {
//     return data
//         .split(',')
//         .map((e) => e.trim())
//         .where((e) => e.isNotEmpty)
//         .toList();
//   }

//   Future<void> _search() async {
//     if (widget.nationalId.isEmpty) return;

//     setState(() => isLoading = true);

//     final patientData =
//         FakePatientsService.getPatientById(widget.nationalId);

//     if (patientData == null) {
//       setState(() => isLoading = false);
//       return;
//     }

//     /// 🔥 IMPORTANT FIX:
//     /// بدل ما تجيب كل الداتا، بتجيب الخاص بالمريض فقط
//     final data =
//         await _service.getRecordsByPatientId(patientData.id);

//     final chronic =
//         FakeMedicalHistoryService.getChronicDiseases(patientData.id);

//     final allergyList =
//         FakeMedicalHistoryService.getAllergies(patientData.id);

//     if (!mounted) return;

//     setState(() {
//       patient = patientData;
//       records = data;

//       chronicDiseases = _parseList(chronic);
//       allergies = _parseList(allergyList);

//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: widget.nationalId.isEmpty
//           ? Center(
//               child: Text(
//                 LocaleHelper.tr("search_patient"),
//                 style: TextStyle(fontSize: r.sp(14)),
//               ),
//             )
//           : isLoading
//               ? const Center(child: CircularProgressIndicator())
//               : ListView(
//                   children: [
//                     if (patient != null)
//                       PatientInfoCard(
//                         patient: patient!,
//                         responsive: r,
//                       ),

//                     PatientRecordsSection(
//                       records: records,
//                     ),
//                   ],
//                 ),
//     );
//   }
// }
















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/core/services/patient/medical_records_service.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// import '../widgets/patient_info_card.dart';
// import '../widgets/patient_records_section.dart';

// class MedicalHistoryTab extends StatefulWidget {
//   final String nationalId;

//   const MedicalHistoryTab({super.key, required this.nationalId});

//   @override
//   State<MedicalHistoryTab> createState() => _MedicalHistoryTabState();
// }

// class _MedicalHistoryTabState extends State<MedicalHistoryTab> {
//   final MedicalRecordsService _service = MedicalRecordsService();

//   List<MedicalRecordModel> records = [];
//   PatientModel? patient;

//   List<String> chronicDiseases = [];
//   List<String> allergies = [];

//   @override
//   void didUpdateWidget(covariant MedicalHistoryTab oldWidget) {
//     super.didUpdateWidget(oldWidget);

//     if (widget.nationalId != oldWidget.nationalId) {
//       _search();
//     }
//   }

//   List<String> _parseList(String data) {
//     return data
//         .split(',')
//         .map((e) => e.trim())
//         .where((e) => e.isNotEmpty)
//         .toList();
//   }

//   Future<void> _search() async {
//     if (widget.nationalId.isEmpty) return;

//     final patientData =
//         FakePatientsService.getPatientById(widget.nationalId);

//     if (patientData == null) return;

//     final data = await _service.getAllRecords();

//     final chronic =
//         FakeMedicalHistoryService.getChronicDiseases(patientData.id);

//     final allergyList =
//         FakeMedicalHistoryService.getAllergies(patientData.id);

//     if (!mounted) return;

//     setState(() {
//       patient = patientData;
//       records = data;

//       chronicDiseases = _parseList(chronic);
//       allergies = _parseList(allergyList);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: widget.nationalId.isEmpty
//           ? Center(
//               child: Text(
//                 LocaleHelper.tr("search_patient"),
//                 style: TextStyle(fontSize: r.sp(14)),
//               ),
//             )
//           : ListView(
//               children: [
//                 if (patient != null)
//                   PatientInfoCard(
//                     patient: patient!,
//                     responsive: r,
//                   ),

//                 PatientRecordsSection(
//                   records: records,
//                 ),
//               ],
//             ),
//     );
//   }
// }






// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/services/patient/medical_records_service.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// import '../widgets/patient_info_card.dart';
// import '../widgets/patient_records_section.dart';

// class MedicalHistoryTab extends StatefulWidget {
//   final String nationalId;

//   const MedicalHistoryTab({super.key, required this.nationalId});

//   @override
//   State<MedicalHistoryTab> createState() => _MedicalHistoryTabState();
// }

// class _MedicalHistoryTabState extends State<MedicalHistoryTab> {
//   final MedicalRecordsService _service = MedicalRecordsService();

//   List<MedicalRecordModel> records = [];
//   Map<String, dynamic>? patient;

//   @override
//   void didUpdateWidget(covariant MedicalHistoryTab oldWidget) {
//     super.didUpdateWidget(oldWidget);

//     if (widget.nationalId != oldWidget.nationalId) {
//       _search();
//     }
//   }

//   Future<void> _search() async {
//     if (widget.nationalId.isEmpty) return;

//     final patientData =
//         FakePatientsService.getPatientById(widget.nationalId);

//     if (patientData == null) return;

//     final data = await _service.getAllRecords();

//     final chronic =
//         FakeMedicalHistoryService.getChronicDiseases(patientData['id']);

//     final allergies =
//         FakeMedicalHistoryService.getAllergies(patientData['id']);

//     if (!mounted) return;

//     setState(() {
//       records = data;

//       patient = {
//         "id": patientData['id'],
//         "name": patientData['name'],
//         "bloodType": patientData['bloodType'],
//         "chronicDiseases": chronic,
//         "allergies": allergies,
//       };
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: widget.nationalId.isEmpty
//           ? Center(
//               child: Text(
//                 LocaleHelper.tr("search_patient"),
//                 style: TextStyle(fontSize: r.sp(14)),
//               ),
//             )
//           : ListView(
//               children: [
//                 if (patient != null)
//                   PatientInfoCard(
//                     patient: patient!,
//                     responsive: r,
//                   ),

//                 /// ⭐ الجديد هنا
//                 PatientRecordsSection(
//                   records: records,
//                 ),
//               ],
//             ),
//     );
//   }
// }













// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/services/patient/medical_records_service.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// import '../widgets/medical_record_card.dart';
// import '../widgets/patient_info_card.dart';

// class MedicalHistoryTab extends StatefulWidget {
//   final String nationalId;

//   const MedicalHistoryTab({super.key, required this.nationalId});

//   @override
//   State<MedicalHistoryTab> createState() => _MedicalHistoryTabState();
// }

// class _MedicalHistoryTabState extends State<MedicalHistoryTab> {
//   final MedicalRecordsService _service = MedicalRecordsService();

//   List<MedicalRecordModel> records = [];
//   Map<String, dynamic>? patient;

//   @override
//   void didUpdateWidget(covariant MedicalHistoryTab oldWidget) {
//     super.didUpdateWidget(oldWidget);

//     if (widget.nationalId != oldWidget.nationalId) {
//       _search();
//     }
//   }

//   Future<void> _search() async {
//     if (widget.nationalId.isEmpty) return;

//     final patientData =
//         FakePatientsService.getPatientById(widget.nationalId);

//     if (patientData == null) return;

//     final data = await _service.getAllRecords();

//     final chronic =
//         FakeMedicalHistoryService.getChronicDiseases(patientData['id']);

//     final allergies =
//         FakeMedicalHistoryService.getAllergies(patientData['id']);

//     if (!mounted) return;

//     setState(() {
//       records = data;

//       patient = {
//         "id": patientData['id'],
//         "name": patientData['name'],
//         "bloodType": patientData['bloodType'],
//         "chronicDiseases": chronic,
//         "allergies": allergies,
//       };
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: widget.nationalId.isEmpty
//           ? Center(
//               child: Text(
//                 LocaleHelper.tr("search_patient"),
//                 style: TextStyle(fontSize: r.sp(14)),
//               ),
//             )
//           : ListView(
//               children: [
//                 if (patient != null)
//                   PatientInfoCard(
//                     patient: patient!,
//                     responsive: r,
//                   ),

//                 ...records.map(
//                   (e) => MedicalRecordCard(
//                     record: e,
//                     responsive: r,
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }