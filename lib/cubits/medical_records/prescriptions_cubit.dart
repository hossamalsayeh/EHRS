import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';

abstract class PrescriptionsState {}
class PrescriptionsInitial extends PrescriptionsState {}
class PrescriptionsLoading extends PrescriptionsState {}
class PrescriptionsLoaded extends PrescriptionsState {
  final List<MedicalRecordModel> active;
  final List<MedicalRecordModel> past;
  PrescriptionsLoaded({required this.active, required this.past});
}
class PrescriptionsError extends PrescriptionsState {
  final String message;
  PrescriptionsError(this.message);
}

class PrescriptionsCubit extends Cubit<PrescriptionsState> {
  final MedicalRecordsService _service;
  PrescriptionsCubit(this._service) : super(PrescriptionsInitial());

  Future<void> loadAll() async {
    emit(PrescriptionsLoading());
    try {
      final results = await Future.wait([
        _service.getActivePrescriptions(),
        _service.getPastPrescriptions(),
      ]);
      emit(PrescriptionsLoaded(active: results[0], past: results[1]));
    } catch (e) {
      emit(PrescriptionsError(e.toString()));
    }
  }
}