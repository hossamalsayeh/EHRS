import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'medical_records_state.dart';

class MedicalRecordsCubit extends Cubit<MedicalRecordsState> {
  final MedicalRecordsService _service;

  MedicalRecordsCubit(this._service) : super(MedicalRecordsInitial());


  Future<void> loadDoctorRecords(String doctorId) async {
    emit(MedicalRecordsLoading());
    try {
      final records = await _service.getAllRecords();
      emit(MedicalRecordsLoaded(records));
    } catch (e) {
      emit(MedicalRecordsError(_handleError(e)));
    }
  }


  Future<void> loadPatientRecords(String patientId) async {
    emit(MedicalRecordsLoading());
    try {
      final records = await _service.getRecordsByPatientId(patientId);
      emit(MedicalRecordsLoaded(records));
    } catch (e) {
      emit(MedicalRecordsError(_handleError(e)));
    }
  }


  Future<void> loadPatientImaging() async {
    emit(MedicalRecordsLoading());
    try {
      final records = await _service.getPatientImaging();
      emit(MedicalRecordsLoaded(records));
    } catch (e) {
      emit(MedicalRecordsError(_handleError(e)));
    }
  }


  Future<void> loadActivePrescriptions() async {
    emit(MedicalRecordsLoading());
    try {
      final records = await _service.getActivePrescriptions();
      emit(MedicalRecordsLoaded(records));
    } catch (e) {
      emit(MedicalRecordsError(_handleError(e)));
    }
  }

  Future<void> loadPastPrescriptions() async {
    emit(MedicalRecordsLoading());
    try {
      final records = await _service.getPastPrescriptions();
      emit(MedicalRecordsLoaded(records));
    } catch (e) {
      emit(MedicalRecordsError(_handleError(e)));
    }
  }


  Future<void> addRecord({
    required String doctorId,
    required String patientId,
    String? appointmentId,
    required String chiefComplaint,
    required String diagnosis,
    required String clinicalNotes,
    String? treatment,
    String? prescriptionFilePath,
    String? radiologyFilePath,
  }) async {

    if (chiefComplaint.isEmpty &&
        diagnosis.isEmpty &&
        clinicalNotes.isEmpty &&
        (treatment == null || treatment.isEmpty) &&
        prescriptionFilePath == null &&
        radiologyFilePath == null) {
      emit(MedicalRecordAddFailure('enterAtLeastOneOtherField'));
      return;
    }

    emit(MedicalRecordsLoading());

    try {
      await _service.addRecord(
        patientId: patientId,
        appointmentId: appointmentId,
        chiefComplaint: chiefComplaint,
        diagnosis: diagnosis,
        clinicalNotes: clinicalNotes,
        treatment: treatment,
        prescriptionFilePath: prescriptionFilePath,
        radiologyFilePath: radiologyFilePath,
      );

      final records = await _service.getAllRecords();
      emit(MedicalRecordAddSuccess(records));

    } catch (e) {
      emit(MedicalRecordsError(_handleError(e)));
    }
  }


  String _handleError(dynamic error) {
    if (error is DioException) {
      final data = error.response?.data;
      final status = error.response?.statusCode;

      String rawMessage = "";

      if (data is Map<String, dynamic>) {
        rawMessage = (data['message'] ?? "").toString();
      }

      rawMessage = rawMessage.toLowerCase();

      if (rawMessage.contains("operation is not allowed")) {
        return LocaleHelper.tr('operationNotAllowed');
      }

      if (rawMessage.contains("appointment") &&
          rawMessage.contains("patient")) {
        return LocaleHelper.tr('appointmentMismatch');
      }

      if (rawMessage.contains("invalid")) {
        return LocaleHelper.tr('invalidData');
      }

      switch (status) {
        case 400:
          return LocaleHelper.tr('badRequest');
        case 401:
          return LocaleHelper.tr('unauthorized');
        case 404:
          return LocaleHelper.tr('notFound');
        case 500:
          return LocaleHelper.tr('serverError');
        default:
          return LocaleHelper.tr('error');
      }
    }

    return LocaleHelper.tr('error');
  }
}

