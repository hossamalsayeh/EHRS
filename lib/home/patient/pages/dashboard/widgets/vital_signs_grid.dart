
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_vitals_model.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_sign_card.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class VitalSignsGrid extends StatelessWidget {
  final String patientId;
  final PatientVitalsModel? vitals;
  final double? heightCm;
  final double? weightKg;
  final String? bloodType;

  const VitalSignsGrid({
    super.key,
    required this.patientId,
    this.vitals,
    this.heightCm,
    this.weightKg,
    this.bloodType,
  });

  String _calculateBmi() {
    if (heightCm == null || weightKg == null || heightCm! <= 0) return '--';
    final bmi = weightKg! / ((heightCm! / 100) * (heightCm! / 100));
    return bmi.toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    final weight = weightKg?.toStringAsFixed(0) ?? '--';
    final height = heightCm?.toStringAsFixed(0) ?? '--';
    final blood = bloodType ?? '--';

    final temperature = vitals?.temperatureStr ?? '--';
    final heartRate = vitals?.heartRateStr ?? '--';
    final bloodPressure = vitals?.bloodPressureStr ?? '--';
    final oxygenSaturation = vitals?.oxygenSaturationStr ?? '--';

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
            value: temperature,
            unit: '°C',
            icon: Icons.thermostat,
            color: Colors.orange,
            responsive: responsive),
        _buildVital(
            title: LocaleHelper.tr('heart_rate'),
            value: heartRate,
            unit: 'bpm',
            icon: Icons.favorite,
            color: Colors.red,
            responsive: responsive),
        _buildVital(
            title: LocaleHelper.tr('blood_pressure'),
            value: bloodPressure,
            unit: 'mmHg',
            icon: Icons.monitor_heart,
            color: Colors.blue,
            responsive: responsive),
        _buildVital(
            title: LocaleHelper.tr('oxygen_saturation'),
            value: oxygenSaturation,
            unit: '%',
            icon: Icons.bubble_chart,
            color: Colors.teal,
            responsive: responsive),
        _buildVital(
            title: LocaleHelper.tr('weight'),
            value: weight,
            unit: 'kg',
            icon: Icons.monitor_weight,
            color: Colors.purple,
            responsive: responsive),
        _buildVital(
            title: LocaleHelper.tr('height'),
            value: height,
            unit: 'cm',
            icon: Icons.height,
            color: Colors.indigo,
            responsive: responsive),
        _buildVital(
            title: LocaleHelper.tr('bmi'),
            value: _calculateBmi(),
            unit: '',
            icon: Icons.fitness_center,
            color: Colors.green,
            responsive: responsive),
        _buildVital(
            title: LocaleHelper.tr('blood_type'),
            value: blood,
            unit: '',
            icon: Icons.bloodtype,
            color: Colors.redAccent,
            responsive: responsive),
      ],
    );
  }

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
          title: title, value: value, unit: unit, icon: icon, color: color),
      responsive: responsive,
    );
  }
}
