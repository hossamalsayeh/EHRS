class PatientVitalsModel {
  final double? temperature;
  final int? heartRate;
  final int? systolicPressure;
  final int? diastolicPressure;
  final int? spO2;
  final String? activityLevel;

  PatientVitalsModel({
    this.temperature,
    this.heartRate,
    this.systolicPressure,
    this.diastolicPressure,
    this.spO2,
    this.activityLevel,
  });

  factory PatientVitalsModel.fromMap(Map<String, dynamic> map) {
    return PatientVitalsModel(
      temperature: (map['temperature'] as num?)?.toDouble(),
      heartRate: (map['heartRate'] as num?)?.toInt(),
      systolicPressure: (map['systolicPressure'] as num?)?.toInt(),
      diastolicPressure: (map['diastolicPressure'] as num?)?.toInt(),
      spO2: (map['spO2'] as num?)?.toInt(),
      activityLevel: map['activityLevel'],
    );
  }

  String get temperatureStr =>
      temperature != null ? temperature!.toStringAsFixed(1) : '--';

  String get heartRateStr => heartRate?.toString() ?? '--';

  String get bloodPressureStr {
    if (systolicPressure != null && diastolicPressure != null) {
      return '$systolicPressure/$diastolicPressure';
    }
    if (systolicPressure != null) return '$systolicPressure/--';
    if (diastolicPressure != null) return '--/$diastolicPressure';
    return '--';
  }

  String get oxygenSaturationStr => spO2?.toString() ?? '--';
}
