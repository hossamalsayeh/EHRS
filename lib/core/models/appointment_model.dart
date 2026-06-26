import 'package:ehr_app/core/config/app_config.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';

class AppointmentModel {
  final String appointmentId;
  final String patientId;
  final String patientName;
  final String doctorId;
  final String doctorName;
  final String? doctorProfilePicture;
  final DateTime date;
  final String reasonForVisit;
  final AppointmentStatus status;
  final bool isCanceled;
  final DateTime createdAt;

  final String? patientGender;
  final String? patientBirthDate;
  final int? patientAge;
  final String? patientBloodType;
  final double? patientHeightCm;
  final double? patientWeightKg;
  final String? patientAddress;
  final String? patientProfilePicture;

  final String? doctorSpecialization;
  final String? doctorArea;
  final String? doctorPhone;
  final int? doctorAge;
  final String? doctorAbout;
  final String? doctorAffiliatedHospital;

  AppointmentModel({
    required this.appointmentId,
    required this.patientId,
    required this.patientName,
    required this.doctorId,
    required this.doctorName,
    this.doctorProfilePicture,
    required this.date,
    required this.reasonForVisit,
    required this.status,
    required this.isCanceled,
    required this.createdAt,
    this.patientGender,
    this.patientBirthDate,
    this.patientAge,
    this.patientBloodType,
    this.patientHeightCm,
    this.patientWeightKg,
    this.patientAddress,
    this.patientProfilePicture,
    this.doctorSpecialization,
    this.doctorArea,
    this.doctorPhone,
    this.doctorAge,
    this.doctorAbout,
    this.doctorAffiliatedHospital,
  });

  bool get hasFullDoctorInfo =>
      doctorSpecialization != null || doctorArea != null;

  Map<String, dynamic> toDoctorProfileMap() {
    return {
      'fullName': doctorName,
      'specialization': doctorSpecialization,
      'area': doctorArea,
      'profilePicture': doctorProfilePicture,
      'contactNumber': doctorPhone,
      'age': doctorAge,
      'about': doctorAbout,
      'affiliatedHospital': doctorAffiliatedHospital,
    };
  }

  PatientSummary toPatientSummary() {
    return PatientSummary(
      id: patientId,
      fullName: patientName,
      gender: patientGender ?? '',
      birthDate: patientBirthDate,
      age: patientAge,
      bloodType: patientBloodType,
      heightCm: patientHeightCm,
      weightKg: patientWeightKg,
      address: patientAddress,
      profilePicture: patientProfilePicture != null
          ? _buildImageUrl(patientProfilePicture)
          : null,
    );
  }

  factory AppointmentModel.fromPatientDto(Map<String, dynamic> json) {
    final status = _parseStatus(json['status']);

    return AppointmentModel(
      appointmentId: (json['appointmentId'] ?? 0).toString(),
      patientId: (json['patientId'] ?? '').toString(),
      patientName: json['patientName'] ?? '',
      doctorId: (json['doctorId'] ?? '').toString(),
      doctorName: json['doctorName'] ?? json['fullName'] ?? '',
      doctorProfilePicture: _buildImageUrl(
          json['doctorProfilePicture'] ?? json['profilePicture']),
      date: DateTime.tryParse(
              json['appointmentDateTime'] ?? json['appointmentDate'] ?? '') ??
          DateTime.now(),
      reasonForVisit: json['reasonForVisit'] ?? '',
      status: status,
      isCanceled:
          status == AppointmentStatus.canceled || json['isCancelled'] == true,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      doctorSpecialization: json['specialization'],
      doctorArea: json['area'],
      doctorPhone: json['contactNumber'],
      doctorAge: json['age'] is int
          ? json['age']
          : int.tryParse(json['age']?.toString() ?? ''),
      doctorAbout: json['about'],
      doctorAffiliatedHospital: json['affiliatedHospital'],
    );
  }

  factory AppointmentModel.fromDoctorDto(Map<String, dynamic> json) {
    final status = _parseStatus(json['status']);

    return AppointmentModel(
      appointmentId: (json['appointmentId'] ?? 0).toString(),
      patientId: (json['patientId'] ?? '').toString(),
      patientName: json['patientName'] ?? '',
      doctorId: '',
      doctorName: '',
      doctorProfilePicture: null,
      date: DateTime.tryParse(json['appointmentDateTime'] ?? '') ??
          DateTime.now(),
      reasonForVisit: json['type'] ?? '',
      status: status,
      isCanceled: status == AppointmentStatus.canceled,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      patientGender: json['gender'],
      patientBirthDate: json['birthDate'],
      patientAge: json['age'] is int
          ? json['age']
          : int.tryParse(json['age']?.toString() ?? ''),
      patientBloodType: json['bloodType'],
      patientHeightCm: json['heightCm'] is num
          ? (json['heightCm'] as num).toDouble()
          : double.tryParse(json['heightCm']?.toString() ?? ''),
      patientWeightKg: json['weightKg'] is num
          ? (json['weightKg'] as num).toDouble()
          : double.tryParse(json['weightKg']?.toString() ?? ''),
      patientAddress: json['address'],
      patientProfilePicture: json['profilePicture'],
    );
  }

  factory AppointmentModel.fromDashboardDto(Map<String, dynamic> json) {
    final status = _parseStatus(json['status']);

    return AppointmentModel(
      appointmentId: (json['appointmentId'] ?? 0).toString(),
      patientId: (json['patientId'] ?? '').toString(),
      patientName: json['patientName'] ?? '',
      doctorId: (json['doctorId'] ?? '').toString(),
      doctorName: json['doctorName'] ?? '',
      doctorProfilePicture: null,
      date: DateTime.tryParse(json['startAt'] ?? '') ?? DateTime.now(),
      reasonForVisit: '',
      status: status,
      isCanceled: status == AppointmentStatus.canceled,
      createdAt: DateTime.now(),
    );
  }

  factory AppointmentModel.fromMap(Map<String, dynamic> json) {
    return AppointmentModel.fromPatientDto(json);
  }

  static String? _buildImageUrl(dynamic raw) {
    if (raw == null) return null;
    final str = raw.toString().trim();
    if (str.isEmpty) return null;
    if (str.startsWith('http://') || str.startsWith('https://')) return str;
    return '${AppConfig.serverUrl}$str';
  }

  static AppointmentStatus _parseStatus(dynamic status) {
    if (status == null) return AppointmentStatus.pending;

    if (status is int) {
      switch (status) {
        case 0:
          return AppointmentStatus.pending;
        case 1:
          return AppointmentStatus.pending;
        case 2:
          return AppointmentStatus.completed;
        case 3:
          return AppointmentStatus.canceled;
        case 4:
          return AppointmentStatus.missed;
        default:
          return AppointmentStatus.pending;
      }
    }

    final s = status.toString().toLowerCase().trim();
    switch (s) {
      case 'completed':
        return AppointmentStatus.completed;
      case 'cancelled':
      case 'canceled':
        return AppointmentStatus.canceled;
      case 'missed':
        return AppointmentStatus.missed;
      case 'pending':
      case 'waiting':
        return AppointmentStatus.pending;
      default:
        return AppointmentStatus.pending;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'appointmentId': appointmentId,
      'patientId': patientId,
      'patientName': patientName,
      'doctorId': doctorId,
      'appointmentDateTime': date.toIso8601String(),
      'reasonForVisit': reasonForVisit,
      'status': status.name,
      'isCanceled': isCanceled,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  AppointmentModel copyWith({
    String? appointmentId,
    String? patientId,
    String? patientName,
    String? doctorId,
    String? doctorName,
    String? doctorProfilePicture,
    DateTime? date,
    String? reasonForVisit,
    AppointmentStatus? status,
    bool? isCanceled,
    DateTime? createdAt,
    String? patientGender,
    String? patientBirthDate,
    int? patientAge,
    String? patientBloodType,
    double? patientHeightCm,
    double? patientWeightKg,
    String? patientAddress,
    String? patientProfilePicture,
    String? doctorSpecialization,
    String? doctorArea,
    String? doctorPhone,
    int? doctorAge,
    String? doctorAbout,
    String? doctorAffiliatedHospital,
  }) {
    return AppointmentModel(
      appointmentId: appointmentId ?? this.appointmentId,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      doctorId: doctorId ?? this.doctorId,
      doctorName: doctorName ?? this.doctorName,
      doctorProfilePicture: doctorProfilePicture ?? this.doctorProfilePicture,
      date: date ?? this.date,
      reasonForVisit: reasonForVisit ?? this.reasonForVisit,
      status: status ?? this.status,
      isCanceled: isCanceled ?? this.isCanceled,
      createdAt: createdAt ?? this.createdAt,
      patientGender: patientGender ?? this.patientGender,
      patientBirthDate: patientBirthDate ?? this.patientBirthDate,
      patientAge: patientAge ?? this.patientAge,
      patientBloodType: patientBloodType ?? this.patientBloodType,
      patientHeightCm: patientHeightCm ?? this.patientHeightCm,
      patientWeightKg: patientWeightKg ?? this.patientWeightKg,
      patientAddress: patientAddress ?? this.patientAddress,
      patientProfilePicture:
          patientProfilePicture ?? this.patientProfilePicture,
      doctorSpecialization: doctorSpecialization ?? this.doctorSpecialization,
      doctorArea: doctorArea ?? this.doctorArea,
      doctorPhone: doctorPhone ?? this.doctorPhone,
      doctorAge: doctorAge ?? this.doctorAge,
      doctorAbout: doctorAbout ?? this.doctorAbout,
      doctorAffiliatedHospital:
          doctorAffiliatedHospital ?? this.doctorAffiliatedHospital,
    );
  }
}

enum AppointmentStatus {
  pending,
  completed,
  canceled,
  missed,
}
