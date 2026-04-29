
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/services/doctor/doctor_patient_search_service.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'medical_history_search_state.dart';

class MedicalHistorySearchCubit extends Cubit<MedicalHistorySearchState> {
  final DoctorPatientSearchService _service;
  final MedicalRecordsService _recordsService = MedicalRecordsService();

  MedicalHistorySearchCubit({DoctorPatientSearchService? service})
      : _service = service ?? DoctorPatientSearchService(),
        super(MedicalHistorySearchInitial());

  Future<void> search(String ssn) async {
    if (ssn.isEmpty) return;

    emit(MedicalHistorySearchLoading());

    try {
      final data = await _service.getMedicalHistoryBySsn(ssn);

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

      final chronicDiseases = _parseStringList(data['chronicDiseases']);
      final allergies = _parseStringList(data['allergies']);

      final rawRecords = (data['medicalRecords'] as List<dynamic>?) ?? [];
      final List<MedicalRecordModel> records = [];

      for (final r in rawRecords) {
        final map = Map<String, dynamic>.from(r as Map);
        final id = (map['recordId'] ?? 0).toString();

        try {
          final detail = await _recordsService.getRecordById(id);
          if (detail != null) {
            records.add(detail);
          } else {
            records.add(MedicalRecordModel.fromDoctorSearchDto(map));
          }
        } catch (_) {
          records.add(MedicalRecordModel.fromDoctorSearchDto(map));
        }
      }

      emit(MedicalHistorySearchSuccess(
        patient: patient,
        records: records,
        chronicDiseases: chronicDiseases,
        allergies: allergies,
      ));
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        emit(MedicalHistorySearchNotFound());
      } else {
        emit(MedicalHistorySearchError(
          e.response?.data?.toString() ?? e.message ?? 'Unknown error',
        ));
      }
    } catch (e) {
      emit(MedicalHistorySearchError(e.toString()));
    }
  }

  void reset() => emit(MedicalHistorySearchInitial());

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

