
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ehr_app/core/models/doctor_model.dart';
import 'package:ehr_app/core/services/doctor/doctor_profile_service.dart';

part 'doctor_state.dart';

class DoctorCubit extends Cubit<DoctorState> {
  DoctorCubit() : super(DoctorInitial());

  final DoctorProfileService _service = DoctorProfileService();
  DoctorModel? _doctor;
  DoctorModel? get currentDoctor => _doctor;

  String _removePrefix(String name) {
    return name.replaceFirst(RegExp(r'^(د\.|DR)\s*'), '').trim();
  }

  bool _containsArabic(String text) {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(text);
  }

  String _formatDoctorName(String name) {
    final clean = _removePrefix(name);
    final prefix = _containsArabic(clean) ? 'د.' : 'DR';
    return '$prefix $clean';
  }

  int? _calcAge(String? birthDate) {
    if (birthDate == null || birthDate.isEmpty) return null;
    final dob = DateTime.tryParse(birthDate);
    if (dob == null) return null;
    final today = DateTime.now();
    int age = today.year - dob.year;
    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) age--;
    return age;
  }

  Future<void> loadDoctor(String doctorId) async {
    emit(DoctorLoading());
    try {
      final doctor = await _service.getProfile();
      _doctor = doctor;
      emit(DoctorLoaded(_doctor!));
    } catch (e) {
      emit(DoctorError('doctorNotFound'));
    }
  }

  Future<void> updateDoctor(
      String doctorId, Map<String, dynamic> newData) async {
    if (_doctor == null) return;

    emit(DoctorLoading());

    try {
      final rawName = newData['name'] ??
          newData['fullName'] ??
          _doctor!.fullName;

      final rawBirthDate = newData['birthDate']?.toString().trim();
      final birthDate = (rawBirthDate != null && rawBirthDate.isNotEmpty)
          ? rawBirthDate
          : _doctor!.birthDate;
      final computedAge = _calcAge(birthDate);

      final updated = DoctorModel(
        id: _doctor!.id,
        fullName: _formatDoctorName(rawName),
        specialization: newData['specialty'] ??
            newData['specialization'] ??
            _doctor!.specialization,
        medicalLicense: _doctor!.medicalLicense,
        email: newData['email'] ?? _doctor!.email,
        contactNumber: newData['phone'] ??
            newData['contactNumber'] ??
            _doctor!.contactNumber,
        affiliatedHospital: newData['hospital'] ??
            newData['affiliatedHospital'] ??
            _doctor!.affiliatedHospital,
        gender: newData['gender'] ?? _doctor!.gender,
        birthDate: birthDate,
        age: computedAge ?? _doctor!.age,
        about: newData['about'] ?? _doctor!.about,
        profilePicture: newData['image'] ?? _doctor!.profilePicture,
        certificatePdf: _doctor!.certificatePdf,
        area: newData['area'] ?? _doctor!.area,
      );

      await _service.updateProfile(doctor: updated);

      _doctor = updated;
      emit(DoctorLoaded(_doctor!));
    } catch (e) {
      emit(DoctorError('failed_to_update'));
    }
  }

  Future<void> pickAndUpdateImage(String doctorId) async {
    final image =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (image == null || _doctor == null) return;

    emit(DoctorLoading());

    try {
      await _service.updateProfile(
        doctor: _doctor!,
        newImagePath: image.path,
      );
      await loadDoctor(doctorId);
    } catch (e) {
      emit(DoctorError('failed_to_update_image'));
    }
  }
}











