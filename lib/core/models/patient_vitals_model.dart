
class PatientVitalsModel {
  final double? temperature;
  final int? heartRate;
  final int? pressureHeart;
  final int? spO2;
  final String? activityLevel;

  PatientVitalsModel({
    this.temperature,
    this.heartRate,
    this.pressureHeart,
    this.spO2,
    this.activityLevel,
  });

  factory PatientVitalsModel.fromMap(Map<String, dynamic> map) {
    return PatientVitalsModel(
      temperature: (map['temperature'] as num?)?.toDouble(),
      heartRate: (map['heartRate'] as num?)?.toInt(),
      pressureHeart: (map['pressureHeart'] as num?)?.toInt(),
      spO2: (map['spO2'] as num?)?.toInt(),
      activityLevel: map['activityLevel'],
    );
  }

  String get temperatureStr =>
      temperature != null ? temperature!.toStringAsFixed(1) : '--';
  String get heartRateStr => heartRate?.toString() ?? '--';
  String get bloodPressureStr =>
      pressureHeart != null ? '$pressureHeart' : '--';
  String get oxygenSaturationStr => spO2?.toString() ?? '--';
}






