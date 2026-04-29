
import 'package:dio/dio.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/network/api_client.dart';

class MedicalRecordsService {
  final Dio _dio = ApiClient.instance;

  Future<List<MedicalRecordModel>> getAllRecords() async {
    final response = await _dio.get('/MedicalRecords');
    final body = response.data;
    final List items =
        (body is Map ? (body['items'] ?? []) : body) as List;

    final List<MedicalRecordModel> result = [];
    for (final e in items) {
      final map = e as Map<String, dynamic>;
      final id = (map['recordId'] ?? 0).toString();
      try {
        final detail = await getRecordById(id);
        if (detail != null) {
          result.add(detail);
        } else {
          result.add(MedicalRecordModel.fromListDto(map));
        }
      } catch (_) {
        result.add(MedicalRecordModel.fromListDto(map));
      }
    }
    return result;
  }

  Future<List<MedicalRecordModel>> searchRecordsBySsn(String ssn) async {
    final response = await _dio.get(
      '/DoctorPatients/medical-records',
      queryParameters: {'ssn': ssn},
    );

    final List items = response.data as List;
    final List<MedicalRecordModel> result = [];

    for (final e in items) {
      final map = e as Map<String, dynamic>;
      final id = (map['recordId'] ?? 0).toString();

      try {
        final detail = await getRecordById(id);
        if (detail != null) {
          result.add(detail);
        } else {
          result.add(MedicalRecordModel.fromListDto(map));
        }
      } catch (_) {
        result.add(MedicalRecordModel.fromListDto(map));
      }
    }

    return result;
  }

  Future<MedicalRecordModel?> getRecordById(String id) async {
    try {
      final response = await _dio.get('/MedicalRecords/$id');
      return MedicalRecordModel.fromDetailsDto(
          response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404 ||
          e.response?.statusCode == 403 ||
          e.response?.statusCode == 401) {
        return null;
      }
      rethrow;
    }
  }

  Future<MedicalRecordModel?> getRecordByAppointmentId(
      String appointmentId) async {
    try {
      final response =
          await _dio.get('/MedicalRecords/by-appointment/$appointmentId');
      return MedicalRecordModel.fromDetailsDto(
          response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  Future<List<MedicalRecordModel>> getRecordsByPatientId(
      String patientId) async {
    try {
      final response =
          await _dio.get('/MedicalRecords/by-patient/$patientId');
      final List items = response.data as List;
      return items
          .map((e) =>
              MedicalRecordModel.fromDetailsDto(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return [];
      rethrow;
    }
  }

  Future<MedicalRecordModel> addRecord({
    required String patientId,
    String? appointmentId,
    required String chiefComplaint,
    required String diagnosis,
    required String clinicalNotes,
    String? treatment,
    String? prescriptionFilePath,
    String? radiologyFilePath,
  }) async {
    final formData = FormData.fromMap({
      'PatientId': int.tryParse(patientId) ?? patientId,
      if (appointmentId != null && appointmentId.isNotEmpty)
        'AppointmentId': int.tryParse(appointmentId) ?? appointmentId,
      'RecordDateTime': DateTime.now().toIso8601String(),
      'ChiefComplaint': chiefComplaint,
      'Diagnosis': diagnosis,
      'ClinicalNotes': clinicalNotes,
      if (treatment != null && treatment.isNotEmpty) 'Treatment': treatment,
      if (prescriptionFilePath != null && prescriptionFilePath.isNotEmpty)
        'PrescriptionFile':
            await MultipartFile.fromFile(prescriptionFilePath),
      if (radiologyFilePath != null && radiologyFilePath.isNotEmpty)
        'RadiologyFile': await MultipartFile.fromFile(radiologyFilePath),
    });

    final response = await _dio.post(
      '/MedicalRecords',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );

    return MedicalRecordModel.fromDetailsDto(
        response.data as Map<String, dynamic>);
  }

  Future<List<MedicalRecordModel>> getPatientImaging() async {
    final response = await _dio.get('/PatientImaging');
    final body = response.data;
    final List items =
        (body is Map ? (body['items'] ?? []) : body) as List;
    return items
        .map((e) =>
            MedicalRecordModel.fromImagingDto(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<MedicalRecordModel>> getActivePrescriptions() async {
    final response = await _dio.get(
      '/PatientPrescriptions',
      queryParameters: {'tab': 'active'},
    );
    final List items =
        ((response.data as Map)['items'] ?? []) as List;
    return items
        .map((e) =>
            MedicalRecordModel.fromPrescriptionDto(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<MedicalRecordModel>> getPastPrescriptions() async {
    final response = await _dio.get(
      '/PatientPrescriptions',
      queryParameters: {'tab': 'past'},
    );
    final List items =
        ((response.data as Map)['items'] ?? []) as List;
    return items
        .map((e) =>
            MedicalRecordModel.fromPrescriptionDto(e as Map<String, dynamic>))
        .toList();
  }
}

