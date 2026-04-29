
import 'package:dio/dio.dart';
import 'package:ehr_app/core/network/api_client.dart';
import 'package:ehr_app/core/models/patient_model.dart';
 
class PatientProfileService {
  final Dio _dio = ApiClient.instance;
 
  Future<PatientModel> getProfile() async {
    final res = await _dio.get('/PatientProfile');
    return PatientModel.fromMap(res.data as Map<String, dynamic>);
  }
 
  Future<PatientModel?> getPatientById(String patientId) async {
    try {
      final res = await _dio.get('/patientprofile/$patientId');
      return PatientModel.fromMap(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }
 
  Future<PatientModel> updateProfile({
    required PatientModel patient,
    String? newImagePath,
  }) async {
    final map = <String, dynamic>{
      'FullName': patient.fullName,
      'Gender': patient.gender,
      'Email': patient.email,
      'ContactNumber': patient.contactNumber ?? '',
      'Address': patient.address ?? '',
      'BloodType': patient.bloodType ?? '',
    };
 
    if (patient.birthDate != null && patient.birthDate!.isNotEmpty) {
      map['BirthDate'] = patient.birthDate;
    }
 
    if (patient.heightCm != null) {
      map['HeightCm'] = patient.heightCm!.toInt();
    }
    if (patient.weightKg != null) {
      map['WeightKg'] = patient.weightKg!.toInt();
    }
 
    if (newImagePath != null) {
      map['ProfilePicture'] = await MultipartFile.fromFile(newImagePath);
    }
 
    final res = await _dio.put(
      '/PatientProfile',
      data: FormData.fromMap(map),
    );
 
    return PatientModel.fromMap(res.data as Map<String, dynamic>);
  }
}
 

