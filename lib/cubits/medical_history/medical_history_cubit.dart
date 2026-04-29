import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/services/patient/medical_history_service.dart';
 
part 'medical_history_state.dart';
 
class MedicalHistoryCubit extends Cubit<MedicalHistoryState> {
  final MedicalHistoryService _service = MedicalHistoryService();
 
  MedicalHistoryCubit() : super(MedicalHistoryInitial());
 
  Future<void> load() async {
    emit(MedicalHistoryLoading());
    try {
      final data = await _service.getMedicalHistory();
 
      final chronicDiseases =
          List<String>.from(data['chronicDiseases'] ?? []);
      final allergies =
          List<String>.from(data['allergies'] ?? []);
      final surgeriesRaw =
          List<dynamic>.from(data['surgeries'] ?? []);
      final surgeries = surgeriesRaw
          .map((e) => SurgeryModel.fromMap(e as Map<String, dynamic>))
          .toList();
 
      emit(MedicalHistoryLoaded(
        chronicDiseases: chronicDiseases,
        allergies: allergies,
        surgeries: surgeries,
      ));
    } catch (e) {
      emit(MedicalHistoryError('failed_to_load'));
    }
  }
 
  Future<void> updateChronicDiseases(List<String> diseases) async {
    final current = state;
    if (current is! MedicalHistoryLoaded) return;
 
    emit(current.copyWith(chronicDiseases: diseases));
 
    try {
      await _service.updateMedicalHistory(chronicDiseases: diseases);
    } catch (e) {
      emit(current);
      emit(MedicalHistoryError('failed_to_update'));
    }
  }
 
  Future<void> updateAllergies(List<String> allergies) async {
    final current = state;
    if (current is! MedicalHistoryLoaded) return;
 
    emit(current.copyWith(allergies: allergies));
 
    try {
      await _service.updateMedicalHistory(allergies: allergies);
    } catch (e) {
      emit(current);
      emit(MedicalHistoryError('failed_to_update'));
    }
  }
}