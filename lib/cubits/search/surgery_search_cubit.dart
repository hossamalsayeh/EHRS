
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/services/doctor/doctor_patient_search_service.dart';
import 'surgery_search_state.dart';
 
class SurgerySearchCubit extends Cubit<SurgerySearchState> {
  final DoctorPatientSearchService _service;
 
  SurgerySearchCubit({DoctorPatientSearchService? service})
      : _service = service ?? DoctorPatientSearchService(),
        super(SurgerySearchInitial());
 
  Future<void> search(String ssn) async {
    if (ssn.isEmpty) return;
 
    emit(SurgerySearchLoading());
 
    try {
      final data = await _service.getSurgeriesBySsn(ssn);
 
      final patient = PatientModel(
        id: data['patientId'] ?? 0,
        fullName: data['fullName'] ?? '',
        gender: '',
        email: '',
        ssn: ssn,
        bloodType: data['bloodType'],
        heightCm: (data['heightCm'] as num?)?.toDouble(),
        weightKg: (data['weightKg'] as num?)?.toDouble(),
        birthDate: _buildBirthDateFromAge(data['age']),
      );
 
      final rawSurgeries = (data['surgeries'] as List<dynamic>?) ?? [];
      final surgeries = rawSurgeries
          .map((s) => SurgeryModel.fromMap(Map<String, dynamic>.from(s as Map)))
          .toList();
 
      final chronicDiseases = _parseStringList(data['chronicDiseases']);
      final allergies = _parseStringList(data['allergies']);
 
      emit(SurgerySearchSuccess(
        patient: patient,
        surgeries: surgeries,
        chronicDiseases: chronicDiseases,
        allergies: allergies,
      ));
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        emit(SurgerySearchNotFound());
      } else {
        emit(SurgerySearchError(
          e.response?.data?.toString() ?? e.message ?? 'Unknown error',
        ));
      }
    } catch (e) {
      emit(SurgerySearchError(e.toString()));
    }
  }
 
  void reset() => emit(SurgerySearchInitial());
 
 
  String? _buildBirthDateFromAge(dynamic age) {
    if (age == null) return null;
    final ageInt = age is int ? age : int.tryParse(age.toString());
    if (ageInt == null) return null;
    final birthYear = DateTime.now().year - ageInt;
    return DateTime(birthYear, 1, 1).toIso8601String();
  }
 
  List<String> _parseStringList(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }
    if (value is String) {
      return value
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }
    return [];
  }
}


