part of 'medical_history_cubit.dart';
 
abstract class MedicalHistoryState {}
 
class MedicalHistoryInitial extends MedicalHistoryState {}
 
class MedicalHistoryLoading extends MedicalHistoryState {}
 
class MedicalHistoryLoaded extends MedicalHistoryState {
  final List<String> chronicDiseases;
  final List<String> allergies;
  final List<SurgeryModel> surgeries;
 
  MedicalHistoryLoaded({
    required this.chronicDiseases,
    required this.allergies,
    required this.surgeries,
  });
 
  MedicalHistoryLoaded copyWith({
    List<String>? chronicDiseases,
    List<String>? allergies,
    List<SurgeryModel>? surgeries,
  }) {
    return MedicalHistoryLoaded(
      chronicDiseases: chronicDiseases ?? this.chronicDiseases,
      allergies: allergies ?? this.allergies,
      surgeries: surgeries ?? this.surgeries,
    );
  }
}
 
class MedicalHistoryError extends MedicalHistoryState {
  final String message;
  MedicalHistoryError(this.message);
}
 