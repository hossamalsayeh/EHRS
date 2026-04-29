import 'package:dio/dio.dart';
import 'package:ehr_app/core/network/api_client.dart';
 
class DoctorPatientSearchService {
  final Dio _dio = ApiClient.instance;
 
  Future<Map<String, dynamic>> getMedicalHistoryBySsn(String ssn) async {
    final res = await _dio.get(
      '/DoctorPatients/medical-records',
      queryParameters: {'ssn': ssn},
    );
    return res.data as Map<String, dynamic>;
  }
 
  Future<Map<String, dynamic>> getSurgeriesBySsn(String ssn) async {
    final res = await _dio.get(
      '/DoctorPatients/surgeries',
      queryParameters: {'ssn': ssn},
    );
    return res.data as Map<String, dynamic>;
  }
}