
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';

part 'patient_state.dart';

class PatientCubit extends Cubit<PatientState> {
  PatientCubit() : super(PatientInitial());

  final PatientProfileService _service = PatientProfileService();
  PatientModel? _currentPatient;
  PatientModel? get currentPatient => _currentPatient;

  Future<void> loadPatient(String patientId) async {
    emit(PatientLoading());
    try {
      final patient = await _service.getProfile();
      _currentPatient = patient;
      emit(PatientLoaded(patient));
    } catch (e) {
      emit(PatientError('failed_to_load'));
    }
  }

  Future<void> updatePatientData(PatientModel updated) async {
    emit(PatientLoading());
    try {
      final result = await _service.updateProfile(patient: updated);
      _currentPatient = result;
      emit(PatientLoaded(result));
    } catch (e) {
      emit(PatientError('failed_to_update'));
    }
  }

  Future<void> pickAndUpdateImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null || _currentPatient == null) return;

    emit(PatientLoading());
    try {
      final result = await _service.updateProfile(
        patient: _currentPatient!,
        newImagePath: image.path,
      );
      _currentPatient = result;
      emit(PatientLoaded(result));
    } catch (e) {
      emit(PatientError('failed_to_update_image'));
    }
  }

  void updatePatientImage(String imagePath) => pickAndUpdateImage();
  void reloadPatient() {
    if (_currentPatient != null) loadPatient(_currentPatient!.id.toString());
  }
}



