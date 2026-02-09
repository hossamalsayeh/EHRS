
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/surgeries_section.dart';
import 'package:flutter/material.dart';

class MedicalHistoryPage extends StatefulWidget {
  const MedicalHistoryPage({super.key});

  @override
  State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
}

class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
  final List<String> chronicDiseases = ['Diabetes'];
  final List<String> allergies = ['Penicillin'];
  final List<SurgeryModel> surgeries = [];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          ChronicDiseasesSection(
            diseases: chronicDiseases,
            onAdd: (v) => setState(() => chronicDiseases.add(v)),
            onEdit: (i, v) => setState(() => chronicDiseases[i] = v),
            onRemove: (i) => setState(() => chronicDiseases.removeAt(i)),
          ),
          const SizedBox(height: 12),
          AllergiesSection(
            allergies: allergies,
            onAdd: (v) => setState(() => allergies.add(v)),
            onEdit: (i, v) => setState(() => allergies[i] = v),
            onRemove: (i) => setState(() => allergies.removeAt(i)),
          ),
          const SizedBox(height: 12),
          SurgeriesSection(
            surgeries: surgeries,
            onAdd: (s) => setState(() => surgeries.add(s)),
            onEdit: (i, s) => setState(() => surgeries[i] = s),
            onRemove: (i) => setState(() => surgeries.removeAt(i)),
          ),
        ],
      ),
    );
  }
}








