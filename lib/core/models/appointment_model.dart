class AppointmentModel {
  final String appointmentId;
  final String patientId;
  final String doctorId;
  final DateTime date;
  final String reasonForVisit;
  final AppointmentStatus status;
  final bool isCanceled;
  final DateTime createdAt;

  AppointmentModel({
    required this.appointmentId,
    required this.patientId,
    required this.doctorId,
    required this.date,
    required this.reasonForVisit,
    required this.status,
    required this.isCanceled,
    required this.createdAt,
  });

  factory AppointmentModel.fromMap(Map<String, dynamic> json) {
    return AppointmentModel(
      appointmentId: json['AppointmentId'] ?? '',
      patientId: json['PatientId'] ?? '',
      doctorId: json['DoctorId'] ?? '',
      date: DateTime.tryParse(json['AppointmentDate'] ?? '') ?? DateTime.now(),
      reasonForVisit: json['ReasonForVisit'] ?? '',
      status: AppointmentStatus.values[json['Status'] ?? 0],
      isCanceled: json['IsCanceled'] ?? false,
      createdAt:
          DateTime.tryParse(json['CreatedAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'AppointmentId': appointmentId,
      'PatientId': patientId,
      'DoctorId': doctorId,
      'AppointmentDate': date.toIso8601String(),
      'ReasonForVisit': reasonForVisit,
      'Status': status.index,
      'IsCanceled': isCanceled,
      'CreatedAt': createdAt.toIso8601String(),
    };
  }

  AppointmentModel copyWith({
    String? appointmentId,
    String? patientId,
    String? doctorId,
    DateTime? date,
    String? reasonForVisit,
    AppointmentStatus? status,
    bool? isCanceled,
    DateTime? createdAt,
  }) {
    return AppointmentModel(
      appointmentId: appointmentId ?? this.appointmentId,
      patientId: patientId ?? this.patientId,
      doctorId: doctorId ?? this.doctorId,
      date: date ?? this.date,
      reasonForVisit: reasonForVisit ?? this.reasonForVisit,
      status: status ?? this.status,
      isCanceled: isCanceled ?? this.isCanceled,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

enum AppointmentStatus {
  pending,
  completed,
  canceled,
}