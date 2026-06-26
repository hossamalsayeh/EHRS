import 'package:ehr_app/core/config/app_config.dart';

const String _baseServerUrl = AppConfig.serverUrl;

class DoctorModel {
  final int id;
  final String fullName;
  final String specialization;
  final String medicalLicense;
  final String email;
  final String contactNumber;
  final String affiliatedHospital;
  final String gender;
  final String? birthDate;
  final int? age;
  final String? about;
  final String? profilePicture;
  final String? certificatePdf;
  final String? area;

  DoctorModel({
    required this.id,
    required this.fullName,
    required this.specialization,
    required this.medicalLicense,
    required this.email,
    required this.contactNumber,
    required this.affiliatedHospital,
    required this.gender,
    this.birthDate,
    this.age,
    this.about,
    this.profilePicture,
    this.certificatePdf,
    this.area,
  });

  String get name => fullName;
  String get specialty => specialization;
  String get phone => contactNumber;
  String get hospital => affiliatedHospital;
  String? get image => profilePicture;

  static int? _calcAgeFromBirthDate(String? birthDate) {
    if (birthDate == null || birthDate.isEmpty) return null;
    final dob = DateTime.tryParse(birthDate);
    if (dob == null) return null;
    final today = DateTime.now();
    int age = today.year - dob.year;
    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) age--;
    return age;
  }

  factory DoctorModel.fromMap(Map<String, dynamic> map) {
    String? pic = map['profilePicture'] ?? map['image'];
    if (pic != null && pic.isNotEmpty && pic.startsWith('/')) {
      pic = '$_baseServerUrl$pic';
    }

    final birthDate = map['birthDate']?.toString();

    // لو الـ API بعت age نستخدمه، لو لأ نحسبه من birthDate
    int? age = map['age'] is int
        ? map['age']
        : int.tryParse(map['age']?.toString() ?? '');
    age ??= _calcAgeFromBirthDate(birthDate);

    return DoctorModel(
      id: map['userId'] ?? map['doctorId'] ?? map['id'] ?? 0,
      fullName: map['fullName'] ?? map['name'] ?? '',
      specialization: map['specialization'] ?? map['specialty'] ?? '',
      medicalLicense: map['medicalLicense'] ?? '',
      email: map['email'] ?? '',
      contactNumber: map['contactNumber'] ?? map['phone'] ?? '',
      affiliatedHospital: map['affiliatedHospital'] ?? map['hospital'] ?? '',
      gender: map['gender'] ?? '',
      birthDate: birthDate,
      age: age,
      about: map['about'],
      profilePicture: pic,
      certificatePdf: map['certificatePdf'] ?? map['certificates'],
      area: map['area'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': id,
      'fullName': fullName,
      'specialization': specialization,
      'medicalLicense': medicalLicense,
      'email': email,
      'contactNumber': contactNumber,
      'affiliatedHospital': affiliatedHospital,
      'gender': gender,
      'birthDate': birthDate,
      'age': age,
      'about': about,
      'profilePicture': profilePicture,
      'certificatePdf': certificatePdf,
      'area': area,
    };
  }

  DoctorModel copyWith({
    int? id,
    String? fullName,
    String? specialization,
    String? medicalLicense,
    String? email,
    String? contactNumber,
    String? affiliatedHospital,
    String? gender,
    String? birthDate,
    int? age,
    String? about,
    String? profilePicture,
    String? certificatePdf,
    String? area,
  }) {
    return DoctorModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      specialization: specialization ?? this.specialization,
      medicalLicense: medicalLicense ?? this.medicalLicense,
      email: email ?? this.email,
      contactNumber: contactNumber ?? this.contactNumber,
      affiliatedHospital: affiliatedHospital ?? this.affiliatedHospital,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      age: age ?? this.age,
      about: about ?? this.about,
      profilePicture: profilePicture ?? this.profilePicture,
      certificatePdf: certificatePdf ?? this.certificatePdf,
      area: area ?? this.area,
    );
  }
}
