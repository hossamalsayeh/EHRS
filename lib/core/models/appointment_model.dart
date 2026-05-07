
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
  });
 
  factory AppointmentModel.fromPatientDto(Map<String, dynamic> json) {
    final status = _parseStatus(json['status']);
 
    return AppointmentModel(
      appointmentId: (json['appointmentId'] ?? 0).toString(),
      patientId: (json['patientId'] ?? '').toString(),
      patientName: json['patientName'] ?? '',
      doctorId: (json['doctorId'] ?? '').toString(),
      doctorName: json['doctorName'] ?? '',
      doctorProfilePicture: _buildImageUrl(json['doctorProfilePicture']),
      date: DateTime.tryParse(json['appointmentDateTime'] ?? '') ??
          DateTime.now(),
      reasonForVisit: json['reasonForVisit'] ?? '',
      status: status,
      isCanceled: status == AppointmentStatus.canceled,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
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
    return 'http://192.168.1.17:5175$str';
  }
 
  static AppointmentStatus _parseStatus(dynamic status) {
    if (status == null) return AppointmentStatus.pending;
 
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
  }) {
    return AppointmentModel(
      appointmentId: appointmentId ?? this.appointmentId,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      doctorId: doctorId ?? this.doctorId,
      doctorName: doctorName ?? this.doctorName,
      doctorProfilePicture:
          doctorProfilePicture ?? this.doctorProfilePicture,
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
  missed, 
}



