
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/vital_sign_model.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_sign_card.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';

class VitalSignsGrid extends StatelessWidget {
  const VitalSignsGrid({super.key, required this.patientId});

  final String patientId;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    final PatientModel? patient =
        FakePatientsService.getPatientById(patientId);

    // ---------------- SAFE DATA
    final String weight = patient?.weight ?? '--';
    final String height = patient?.height ?? '--';
    final String bloodType = patient?.bloodType ?? '--';

    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: responsive.w(10),
        mainAxisSpacing: responsive.h(10),
        childAspectRatio: 2.2,
      ),
      children: [
        _buildVital(
          title: LocaleHelper.tr('temperature'),
          value: '--',
          unit: '°C',
          icon: Icons.thermostat,
          color: Colors.orange,
          responsive: responsive,
        ),
        _buildVital(
          title: LocaleHelper.tr('heart_rate'),
          value: '--',
          unit: 'bpm',
          icon: Icons.favorite,
          color: Colors.red,
          responsive: responsive,
        ),
        _buildVital(
          title: LocaleHelper.tr('blood_pressure'),
          value: '--/--',
          unit: '',
          icon: Icons.monitor_heart,
          color: Colors.blue,
          responsive: responsive,
        ),
        _buildVital(
          title: LocaleHelper.tr('oxygen_saturation'),
          value: '--',
          unit: '%',
          icon: Icons.bubble_chart,
          color: Colors.teal,
          responsive: responsive,
        ),
        _buildVital(
          title: LocaleHelper.tr('weight'),
          value: weight,
          unit: 'kg',
          icon: Icons.monitor_weight,
          color: Colors.purple,
          responsive: responsive,
        ),
        _buildVital(
          title: LocaleHelper.tr('height'),
          value: height,
          unit: 'cm',
          icon: Icons.height,
          color: Colors.indigo,
          responsive: responsive,
        ),
        _buildVital(
          title: LocaleHelper.tr('bmi'),
          value: _calculateBmi(height, weight),
          unit: '',
          icon: Icons.fitness_center,
          color: Colors.green,
          responsive: responsive,
        ),
        _buildVital(
          title: LocaleHelper.tr('blood_type'),
          value: bloodType,
          unit: '',
          icon: Icons.bloodtype,
          color: Colors.redAccent,
          responsive: responsive,
        ),
      ],
    );
  }

  // ---------------- CLEAN BUILDER
  Widget _buildVital({
    required String title,
    required String value,
    required String unit,
    required IconData icon,
    required Color color,
    required Responsive responsive,
  }) {
    return VitalSignCard(
      vital: VitalSignModel(
        title: title,
        value: value,
        unit: unit,
        icon: icon,
        color: color,
      ),
      responsive: responsive,
    );
  }

  // ---------------- BMI SAFE
  String _calculateBmi(String h, String w) {
    final height = double.tryParse(h);
    final weight = double.tryParse(w);

    if (height == null || weight == null || height <= 0) {
      return '--';
    }

    final bmi = weight / ((height / 100) * (height / 100));
    return bmi.toStringAsFixed(1);
  }
}













// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/vital_sign_model.dart';
// import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_sign_card.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';

// class VitalSignsGrid extends StatelessWidget {
//   const VitalSignsGrid({super.key, required this.patientId});

//   final String patientId;

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     final patient = FakePatientsService.getPatientById(patientId);

//     final String weight = patient?['weight'] ?? '--';
//     final String height = patient?['height'] ?? '--';
//     final String bloodType = patient?['bloodType'] ?? '--';

//     return GridView(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: responsive.w(10),
//         mainAxisSpacing: responsive.h(10),
//         childAspectRatio: 2.2,
//       ),
//       children: [
//         VitalSignCard(
//           vital: VitalSignModel(
//             title: LocaleHelper.tr('temperature'),
//             value: '--',
//             unit: '°C',
//             icon: Icons.thermostat,
//             color: Colors.orange,
//           ),
//           responsive: responsive,
//         ),
//         VitalSignCard(
//           vital: VitalSignModel(
//             title: LocaleHelper.tr('heart_rate'),
//             value: '--',
//             unit: 'bpm',
//             icon: Icons.favorite,
//             color: Colors.red,
//           ),
//           responsive: responsive,
//         ),
//         VitalSignCard(
//           vital: VitalSignModel(
//             title: LocaleHelper.tr('blood_pressure'),
//             value: '--/--',
//             unit: '',
//             icon: Icons.monitor_heart,
//             color: Colors.blue,
//           ),
//           responsive: responsive,
//         ),
//         VitalSignCard(
//           vital: VitalSignModel(
//             title: LocaleHelper.tr('oxygen_saturation'),
//             value: '--',
//             unit: '%',
//             icon: Icons.bubble_chart,
//             color: Colors.teal,
//           ),
//           responsive: responsive,
//         ),
//         VitalSignCard(
//           vital: VitalSignModel(
//             title: LocaleHelper.tr('weight'),
//             value: weight,
//             unit: 'kg',
//             icon: Icons.monitor_weight,
//             color: Colors.purple,
//           ),
//           responsive: responsive,
//         ),
//         VitalSignCard(
//           vital: VitalSignModel(
//             title: LocaleHelper.tr('height'),
//             value: height,
//             unit: 'cm',
//             icon: Icons.height,
//             color: Colors.indigo,
//           ),
//           responsive: responsive,
//         ),
//         VitalSignCard(
//           vital: VitalSignModel(
//             title: LocaleHelper.tr('bmi'),
//             value: calculateBmi(height, weight),
//             unit: '',
//             icon: Icons.fitness_center,
//             color: Colors.green,
//           ),
//           responsive: responsive,
//         ),
//         VitalSignCard(
//           vital: VitalSignModel(
//             title: LocaleHelper.tr('blood_type'),
//             value: bloodType,
//             unit: '',
//             icon: Icons.bloodtype,
//             color: Colors.redAccent,
//           ),
//           responsive: responsive,
//         ),
//       ],
//     );
//   }

//   String calculateBmi(String h, String w) {
//     final height = double.tryParse(h) ?? 0;
//     final weight = double.tryParse(w) ?? 0;
//     if (height > 0) {
//       return (weight / ((height / 100) * (height / 100))).toStringAsFixed(1);
//     }
//     return '--';
//   }
// }









