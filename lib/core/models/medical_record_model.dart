import 'package:ehr_app/core/config/app_config.dart';

class RadiologyModel {
  final String imageUrl;
  final String downloadUrl;
  final String report;
  final String date;

  RadiologyModel({
    required this.imageUrl,
    required this.downloadUrl,
    required this.report,
    required this.date,
  });
}

class PrescriptionModel {
  final String imageUrl;
  final String downloadUrl;
  final DateTime date;

  PrescriptionModel({
    required this.imageUrl,
    required this.downloadUrl,
    required this.date,
  });
}

class PatientSummary {
  final String id;
  final String fullName;
  final String gender;
  final String? birthDate;
  final int? age;
  final String? bloodType;
  final double? heightCm;
  final double? weightKg;
  final String? address;
  final String? profilePicture;

  PatientSummary({
    required this.id,
    required this.fullName,
    required this.gender,
    this.birthDate,
    this.age,
    this.bloodType,
    this.heightCm,
    this.weightKg,
    this.address,
    this.profilePicture,
  });

  factory PatientSummary.fromJson(Map<String, dynamic> json) {
    return PatientSummary(
      id: (json['patientId'] ?? 0).toString(),
      fullName: json['fullName'] ?? '',
      gender: json['gender'] ?? '',
      birthDate: json['birthDate'],
      age: json['age'],
      bloodType: json['bloodType'],
      heightCm: (json['heightCm'] as num?)?.toDouble(),
      weightKg: (json['weightKg'] as num?)?.toDouble(),
      address: json['address'],
      profilePicture: json['profilePicture'],
    );
  }
}

class MedicalRecordModel {
  final String id;
  final String patientId;
  final String patientName;

  final String doctorId;
  final String doctorName;
  final String? doctorSpecialization;
  final String? doctorImageUrl;

  final DateTime date;
  final String? appointmentId;
  final String? chiefComplaint;
  final String? diagnosis;
  final String? clinicalNotes;
  final String? treatment;

  final RadiologyModel? radiology;
  final PrescriptionModel? prescription;
  final PatientSummary? patient;

  static const String _baseUrl = AppConfig.serverUrl;

  static String _fixUrl(String? path) {
    if (path == null || path.isEmpty) return '';

    final httpIndex = path.indexOf('http');
    if (httpIndex > 0) {
      return path.substring(httpIndex);
    }

    if (path.startsWith('http')) return path;
    return '$_baseUrl$path';
  }

  MedicalRecordModel({
    required this.id,
    required this.patientId,
    this.patientName = '',
    required this.doctorId,
    this.doctorName = '',
    this.doctorSpecialization,
    this.doctorImageUrl,
    required this.date,
    this.appointmentId,
    this.chiefComplaint,
    this.diagnosis,
    this.clinicalNotes,
    this.treatment,
    this.radiology,
    this.prescription,
    this.patient,
  });

  factory MedicalRecordModel.fromListDto(Map<String, dynamic> json) {
    final radiologyPath = json['radiology'] as String? ?? '';
    final prescriptionPath = json['prescriptionImagePath'] as String? ?? '';

    RadiologyModel? radiology;
    if (radiologyPath.isNotEmpty) {
      radiology = RadiologyModel(
        imageUrl: _fixUrl(radiologyPath),
        downloadUrl: _fixUrl(radiologyPath),
        report: json['clinicalNotes'] ?? '',
        date: json['recordDateTime'] ?? '',
      );
    }

    PrescriptionModel? prescription;
    if (prescriptionPath.isNotEmpty) {
      prescription = PrescriptionModel(
        imageUrl: _fixUrl(prescriptionPath),
        downloadUrl: '',
        date: DateTime.tryParse(json['recordDateTime'] ?? '') ?? DateTime.now(),
      );
    }

    return MedicalRecordModel(
      id: (json['recordId'] ?? 0).toString(),
      patientId: (json['patientId'] ?? 0).toString(),
      patientName: json['patientName'] ?? '',
      doctorId: (json['doctorId'] ?? 0).toString(),
      doctorName: json['doctorName'] ?? '',
      date: DateTime.tryParse(json['recordDateTime'] ?? '') ?? DateTime.now(),
      appointmentId: json['appointmentId']?.toString(),
      chiefComplaint: json['chiefComplaint'],
      diagnosis: json['diagnosis'],
      clinicalNotes: json['clinicalNotes'],
      treatment: json['treatment'],
      radiology: radiology,
      prescription: prescription,
    );
  }

  factory MedicalRecordModel.fromDetailsDto(Map<String, dynamic> json) {
    final patientJson = json['patient'];

    final radiologyPath = json['radiology'] as String? ?? '';
    RadiologyModel? radiology;
    if (radiologyPath.isNotEmpty) {
      radiology = RadiologyModel(
        imageUrl: _fixUrl(radiologyPath),
        downloadUrl: _fixUrl(radiologyPath),
        report: json['clinicalNotes'] ?? '',
        date: json['recordDateTime'] ?? '',
      );
    }

    final prescriptionPath = json['prescriptionImagePath'] as String? ?? '';
    PrescriptionModel? prescription;
    if (prescriptionPath.isNotEmpty) {
      prescription = PrescriptionModel(
        imageUrl: _fixUrl(prescriptionPath),
        downloadUrl: '',
        date: DateTime.tryParse(json['recordDateTime'] ?? '') ?? DateTime.now(),
      );
    }

    return MedicalRecordModel(
      id: (json['recordId'] ?? 0).toString(),
      patientId: (json['patientId'] ?? 0).toString(),
      patientName: json['patientName'] ?? '',
      doctorId: (json['doctorId'] ?? 0).toString(),
      doctorName: json['doctorName'] ?? '',
      doctorSpecialization: json['doctorSpecialization'],
      doctorImageUrl: _fixUrl(json['doctorImageUrl']),
      date: DateTime.tryParse(json['recordDateTime'] ?? '') ?? DateTime.now(),
      appointmentId: json['appointmentId']?.toString(),
      chiefComplaint: json['chiefComplaint'],
      diagnosis: json['diagnosis'],
      clinicalNotes: json['clinicalNotes'],
      treatment: json['treatment'],
      radiology: radiology,
      prescription: prescription,
      patient:
          patientJson != null ? PatientSummary.fromJson(patientJson) : null,
    );
  }

  factory MedicalRecordModel.fromImagingDto(Map<String, dynamic> json) {
    final radiologyPath = json['radiologyPath'] as String? ?? '';

    return MedicalRecordModel(
      id: (json['recordId'] ?? 0).toString(),
      patientId: '',
      patientName: '',
      doctorId: '',
      doctorName: '',
      date: DateTime.tryParse(json['recordDateTime'] ?? '') ?? DateTime.now(),
      clinicalNotes: json['clinicalNotes'],
      radiology: radiologyPath.isNotEmpty
          ? RadiologyModel(
              imageUrl: _fixUrl(radiologyPath),
              downloadUrl: _fixUrl(radiologyPath),
              report: json['clinicalNotes'] ?? '',
              date: json['recordDateTime'] ?? '',
            )
          : null,
    );
  }

  factory MedicalRecordModel.fromPrescriptionDto(Map<String, dynamic> json) {
    final prescriptionPath = json['prescriptionPath'] as String? ?? '';

    return MedicalRecordModel(
      id: (json['recordId'] ?? 0).toString(),
      patientId: '',
      patientName: '',
      doctorId: '',
      doctorName: json['doctorName'] ?? '',
      doctorSpecialization: json['doctorSpecialization'],
      doctorImageUrl: _fixUrl(json['doctorImageUrl']),
      date: DateTime.tryParse(json['prescriptionDate'] ?? '') ?? DateTime.now(),
      chiefComplaint: json['chiefComplaint'],
      diagnosis: json['diagnosis'],
      treatment: json['treatment'],
      prescription: prescriptionPath.isNotEmpty
          ? PrescriptionModel(
              imageUrl: _fixUrl(prescriptionPath),
              downloadUrl: _fixUrl(json['downloadUrl']),
              date: DateTime.tryParse(json['prescriptionDate'] ?? '') ??
                  DateTime.now(),
            )
          : null,
    );
  }

  factory MedicalRecordModel.fromDoctorSearchDto(Map<String, dynamic> json) {
    return MedicalRecordModel(
      id: (json['recordId'] ?? 0).toString(),
      patientId: '',
      patientName: '',
      doctorId: '',
      doctorName: json['doctorName'] ?? '',
      date: DateTime.tryParse(json['recordDateTime'] ?? '') ?? DateTime.now(),
      diagnosis: json['diagnosis'],
      treatment: json['treatment'],
      chiefComplaint: json['chiefComplaint'],
      clinicalNotes: json['clinicalNotes'],
    );
  }
}
