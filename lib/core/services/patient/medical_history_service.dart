

import 'package:dio/dio.dart';
import 'package:ehr_app/core/network/api_client.dart';

class MedicalHistoryService {
  final Dio _dio = ApiClient.instance;

  Future<Map<String, dynamic>> getMedicalHistory() async {
    final res = await _dio.get('/PatientMedicalHistory');
    return res.data as Map<String, dynamic>;
  }

  Future<void> updateMedicalHistory({
    List<String>? chronicDiseases,
    List<String>? allergies,
  }) async {
    await _dio.put('/PatientMedicalHistory', data: {
      if (chronicDiseases != null)
        'chronicDiseases': chronicDiseases,
      if (allergies != null) 'allergies': allergies,
    });
  }
}

