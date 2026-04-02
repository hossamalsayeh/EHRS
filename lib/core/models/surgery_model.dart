
class SurgeryModel {
  final String id;
  final String patientId;
  final String doctorId;
  final String surgeryType;
  final String notes;
  final DateTime date;

  SurgeryModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.surgeryType,
    required this.notes,
    required this.date,
  });

  SurgeryModel copyWith({
    String? id,
    String? patientId,
    String? doctorId,
    String? surgeryType,
    String? notes,
    DateTime? date,
  }) {
    return SurgeryModel(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      doctorId: doctorId ?? this.doctorId,
      surgeryType: surgeryType ?? this.surgeryType,
      notes: notes ?? this.notes,
      date: date ?? this.date,
    );
  }
}










