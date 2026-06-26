
import 'package:dio/dio.dart';
import 'package:ehr_app/core/network/api_client.dart';
import 'package:ehr_app/core/models/doctor_model.dart';

class DoctorProfileService {
  final Dio _dio = ApiClient.instance;

  Future<DoctorModel> getProfile() async {
    final res = await _dio.get('/DoctorProfile');
    return DoctorModel.fromMap(res.data as Map<String, dynamic>);
  }

  Future<void> updateProfile({
    required DoctorModel doctor,
    String? newImagePath,
    String? newCertificatePath,
  }) async {
    final map = <String, dynamic>{
      'FullName': doctor.fullName,
      'MedicalLicense': doctor.medicalLicense,
      'Specialization': doctor.specialization,
      'Email': doctor.email,
      'ContactNumber': doctor.contactNumber,
      'Gender': doctor.gender,
      'AffiliatedHospital': doctor.affiliatedHospital,
      'About': doctor.about ?? '',
      if (doctor.birthDate != null && doctor.birthDate!.isNotEmpty)
        'BirthDate': doctor.birthDate,
      if (doctor.area != null && doctor.area!.isNotEmpty)
        'Area': doctor.area,
    };

    if (newImagePath != null) {
      map['ProfilePictureFile'] =
          await MultipartFile.fromFile(newImagePath);
    }

    if (newCertificatePath != null) {
      map['CertificatePdfFile'] =
          await MultipartFile.fromFile(newCertificatePath);
    }

    await _dio.put(
      '/DoctorProfile',
      data: FormData.fromMap(map),
    );
  }
}



