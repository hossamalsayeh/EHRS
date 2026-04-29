
import 'package:dio/dio.dart';
import 'package:ehr_app/core/network/api_client.dart';

class SurgeryApiService {
  final Dio _dio = ApiClient.instance;

  Future<List<dynamic>> getDoctorSurgeries({String? search}) async {
    final res = await _dio.get(
      '/DoctorSurgeries/all',
      queryParameters: search != null && search.isNotEmpty
          ? {'search': search}
          : null,
    );
    return res.data as List<dynamic>;
  }

  Future<List<dynamic>> getPatientSurgeries() async {
    final res = await _dio.get('/PatientSurgeries');
    return res.data as List<dynamic>;
  }

  Future<int> addSurgery({
    required int patientId,
    required String surgeryType,
    required DateTime date,
    required String notes,
  }) async {
    final res = await _dio.post(
      '/DoctorSurgeries',
      queryParameters: {'patientId': patientId},
      data: {
        'surgeryType': surgeryType,
        'surgeryDate': date.toIso8601String().split('T')[0],
        'notes': notes,
      },
    );
    return res.data['surgeryId'] as int;
  }

  Future<void> updateSurgery({
    required int surgeryId,
    required int patientId,
    required String surgeryType,
    required DateTime date,
    required String notes,
  }) async {
    await _dio.put(
      '/DoctorSurgeries/$surgeryId',
      queryParameters: {'patientId': patientId},
      data: {
        'surgeryType': surgeryType,
        'surgeryDate': date.toIso8601String().split('T')[0],
        'notes': notes,
      },
    );
  }

  Future<void> deleteSurgery({
    required int surgeryId,
    required int patientId,
  }) async {
    await _dio.delete(
      '/DoctorSurgeries/$surgeryId',
      queryParameters: {'patientId': patientId},
    );
  }
}




