import 'package:dio/dio.dart';
import 'package:ehr_app/core/network/api_client.dart';

class PatientDashboardService {
  final Dio _dio = ApiClient.instance;

  Future<Map<String, dynamic>> getDashboard() async {
    final response = await _dio.get('/PatientDashboard');
    return response.data as Map<String, dynamic>;
  }
}