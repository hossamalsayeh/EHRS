
import 'package:ehr_app/core/models/vital_sign_model.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_sign_card.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class VitalSignsGrid extends StatelessWidget {
  const VitalSignsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final vitals = [
      VitalSignModel(
        title: LocaleHelper.tr('temperature'),
        value: '--',
        unit: '°C',
        icon: Icons.thermostat,
        color: Colors.orange,
      ),
      VitalSignModel(
        title: LocaleHelper.tr('heart_rate'),
        value: '--',
        unit: 'bpm',
        icon: Icons.favorite,
        color: Colors.red,
      ),
      VitalSignModel(
        title: LocaleHelper.tr('blood_pressure'),
        value: '--/--',
        unit: '',
        icon: Icons.monitor_heart,
        color: Colors.blue,
      ),
      VitalSignModel(
        title: LocaleHelper.tr('oxygen_saturation'),
        value: '--',
        unit: '%',
        icon: Icons.bubble_chart,
        color: Colors.teal,
      ),
      VitalSignModel(
        title: LocaleHelper.tr('weight'),
        value: PatientSession.weight,
        unit: 'kg',
        icon: Icons.monitor_weight,
        color: Colors.purple,
      ),
      VitalSignModel(
        title: LocaleHelper.tr('height'),
        value: PatientSession.height,
        unit: 'cm',
        icon: Icons.height,
        color: Colors.indigo,
      ),
      VitalSignModel(
        title: LocaleHelper.tr('bmi'),
        value: _calculateBMI(),
        unit: '',
        icon: Icons.fitness_center,
        color: Colors.green,
      ),
      VitalSignModel(
        title: LocaleHelper.tr('blood_type'),
        value: PatientSession.bloodType,
        unit: '',
        icon: Icons.bloodtype,
        color: Colors.redAccent,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: vitals.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 2.2,
      ),
      itemBuilder: (_, i) => VitalSignCard(vital: vitals[i]),
    );
  }

  String _calculateBMI() {
    final h = double.tryParse(PatientSession.height) ?? 0;
    final w = double.tryParse(PatientSession.weight) ?? 0;
    if (h == 0) return '--';
    final bmi = w / ((h / 100) * (h / 100));
    return bmi.toStringAsFixed(1);
  }
}
















