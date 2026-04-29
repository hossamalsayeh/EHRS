import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';

abstract class ImagingState {}
class ImagingInitial extends ImagingState {}
class ImagingLoading extends ImagingState {}
class ImagingLoaded extends ImagingState {
  final List<MedicalRecordModel> records;
  ImagingLoaded(this.records);
}
class ImagingError extends ImagingState {
  final String message;
  ImagingError(this.message);
}

class ImagingCubit extends Cubit<ImagingState> {
  final MedicalRecordsService _service;
  ImagingCubit(this._service) : super(ImagingInitial());

  Future<void> loadImaging() async {
    emit(ImagingLoading());
    try {
      final records = await _service.getPatientImaging();
      emit(ImagingLoaded(records));
    } catch (e) {
      emit(ImagingError(e.toString()));
    }
  }
}