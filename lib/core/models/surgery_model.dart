import 'package:ehr_app/core/config/app_config.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';

class SurgeryModel {
  final int surgeryId;
  final int doctorId;
  final int patientIdInt;
  final String surgeryType;
  final DateTime date;
  final String notes;

  final String? patientName;
  final String? patientImage;
  final String? patientGender;
  final String? patientBirthDate;
  final int? patientAge;
  final String? patientBloodType;
  final double? patientHeightCm;
  final double? patientWeightKg;
  final String? patientAddress;

  final String? doctorName;
  final String? doctorSpecialization;
  final String? doctorImage;

  String get id => surgeryId.toString();
  String get patientId => patientIdInt.toString();

  static const String _baseUrl = AppConfig.serverUrl;

  static String? _fixUrl(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    if (path.contains('/uploads/patients//uploads/')) {
      final fixed = path.replaceAll('/uploads/patients//uploads/', '/uploads/');
      return '$_baseUrl$fixed';
    }
    return '$_baseUrl$path';
  }

  const SurgeryModel({
    required this.surgeryId,
    required this.doctorId,
    required this.patientIdInt,
    required this.surgeryType,
    required this.date,
    this.notes = '',
    this.patientName,
    this.patientImage,
    this.patientGender,
    this.patientBirthDate,
    this.patientAge,
    this.patientBloodType,
    this.patientHeightCm,
    this.patientWeightKg,
    this.patientAddress,
    this.doctorName,
    this.doctorSpecialization,
    this.doctorImage,
  });

  factory SurgeryModel.fromMap(Map<String, dynamic> map) {
    DateTime parsedDate;
    final rawDate = map['surgeryDate'] ?? map['date'] ?? '';
    try {
      parsedDate = DateTime.parse(rawDate.toString());
    } catch (_) {
      parsedDate = DateTime.now();
    }

    final patient = map['patient'];
    final doctor = map['doctor'];

    return SurgeryModel(
      surgeryId: map['surgeryId'] ?? map['id'] ?? 0,
      doctorId: map['doctorId'] is int
          ? map['doctorId']
          : int.tryParse(map['doctorId']?.toString() ?? '') ?? 0,
      patientIdInt: map['patientId'] is int
          ? map['patientId']
          : int.tryParse(map['patientId']?.toString() ?? '') ?? 0,
      surgeryType: map['surgeryType'] ?? '',
      date: parsedDate,
      notes: map['notes'] ?? '',
      patientName:
          map['patientName'] ?? (patient != null ? patient['fullName'] : null),
      patientImage: _fixUrl(
        map['patientImageUrl'] ??
            map['patientImage'] ??
            (patient != null
                ? (patient['profilePicture'] ?? patient['imageUrl'])
                : null),
      ),
      patientGender:
          map['gender'] ?? (patient != null ? patient['gender'] : null),
      patientBirthDate:
          map['birthDate'] ?? (patient != null ? patient['birthDate'] : null),
      patientAge: map['age'] is int
          ? map['age']
          : int.tryParse(map['age']?.toString() ?? ''),
      patientBloodType:
          map['bloodType'] ?? (patient != null ? patient['bloodType'] : null),
      patientHeightCm: map['heightCm'] is num
          ? (map['heightCm'] as num).toDouble()
          : double.tryParse(map['heightCm']?.toString() ?? ''),
      patientWeightKg: map['weightKg'] is num
          ? (map['weightKg'] as num).toDouble()
          : double.tryParse(map['weightKg']?.toString() ?? ''),
      patientAddress:
          map['address'] ?? (patient != null ? patient['address'] : null),
      doctorName: map['doctorName'] ??
          (doctor != null ? (doctor['name'] ?? doctor['fullName']) : null),
      doctorSpecialization: map['doctorSpecialization'] ??
          (doctor != null
              ? (doctor['specialty'] ?? doctor['specialization'])
              : null),
      doctorImage: _fixUrl(
        map['doctorImageUrl'] ??
            map['doctorImage'] ??
            (doctor != null
                ? (doctor['imageUrl'] ?? doctor['profilePicture'])
                : null),
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'surgeryId': surgeryId,
      'doctorId': doctorId,
      'patientId': patientIdInt,
      'surgeryType': surgeryType,
      'surgeryDate': date.toIso8601String(),
      'notes': notes,
      'patientName': patientName,
      'patientImage': patientImage,
      'gender': patientGender,
      'birthDate': patientBirthDate,
      'age': patientAge,
      'bloodType': patientBloodType,
      'heightCm': patientHeightCm,
      'weightKg': patientWeightKg,
      'address': patientAddress,
      'doctorName': doctorName,
      'doctorSpecialization': doctorSpecialization,
      'doctorImage': doctorImage,
    };
  }

  PatientSummary toPatientSummary() {
    return PatientSummary(
      id: patientIdInt.toString(),
      fullName: patientName ?? '',
      gender: patientGender ?? '',
      birthDate: patientBirthDate,
      age: patientAge,
      bloodType: patientBloodType,
      heightCm: patientHeightCm,
      weightKg: patientWeightKg,
      address: patientAddress,
      profilePicture: patientImage,
    );
  }
}
