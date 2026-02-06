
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
            onAdd: (value) => setState(() => chronicDiseases.add(value)),
            onEdit: (index, newValue) => setState(() => chronicDiseases[index] = newValue),
            onRemove: (index) => setState(() => chronicDiseases.removeAt(index)),
          ),
          const SizedBox(height: 12),
          AllergiesSection(
            allergies: allergies,
            onAdd: (value) => setState(() => allergies.add(value)),
            onEdit: (index, newValue) => setState(() => allergies[index] = newValue),
            onRemove: (index) => setState(() => allergies.removeAt(index)),
          ),
          const SizedBox(height: 12),
          SurgeriesSection(
            surgeries: surgeries,
            onAdd: (surgery) => setState(() => surgeries.add(surgery)),
            onEdit: (index, newSurgery) => setState(() => surgeries[index] = newSurgery),
            onRemove: (index) => setState(() => surgeries.removeAt(index)),
          ),
        ],
      ),
    );
  }
}












// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/surgeries_section.dart';
// import 'package:flutter/material.dart';

// class MedicalHistoryPage extends StatefulWidget {
//   const MedicalHistoryPage({super.key});

//   @override
//   State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
// }

// class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
//   final List<String> chronicDiseases = ['Diabetes'];
//   final List<String> allergies = ['Penicillin'];
//   final List<SurgeryModel> surgeries = [];

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           ChronicDiseasesSection(
//             diseases: chronicDiseases,
//             onAdd: (value) {
//               setState(() => chronicDiseases.add(value));
//             },
//           ),
//           const SizedBox(height: 1),
//           AllergiesSection(
//             allergies: allergies,
//             onAdd: (value) {
//               setState(() => allergies.add(value));
//             },
//           ),
//           const SizedBox(height: 12),
//           SurgeriesSection(
//             surgeries: surgeries,
//             onAdd: (surgery) {
//               setState(() => surgeries.add(surgery));
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }





