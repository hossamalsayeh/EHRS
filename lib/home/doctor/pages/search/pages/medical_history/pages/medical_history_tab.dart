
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







