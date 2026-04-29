
const String _baseServerUrl = 'http://192.168.1.17:5175';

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

  factory DoctorModel.fromMap(Map<String, dynamic> map) {
    String? pic = map['profilePicture'] ?? map['image'];
    if (pic != null && pic.isNotEmpty && pic.startsWith('/')) {
      pic = '$_baseServerUrl$pic';
    }

    return DoctorModel(
      id: map['userId'] ?? map['id'] ?? 0,
      fullName: map['fullName'] ?? map['name'] ?? '',
      specialization: map['specialization'] ?? map['specialty'] ?? '',
      medicalLicense: map['medicalLicense'] ?? '',
      email: map['email'] ?? '',
      contactNumber: map['contactNumber'] ?? map['phone'] ?? '',
      affiliatedHospital:
          map['affiliatedHospital'] ?? map['hospital'] ?? '',
      gender: map['gender'] ?? '',
      birthDate: map['birthDate'],
      about: map['about'],
      profilePicture: pic,
      certificatePdf: map['certificatePdf'],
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
      'about': about,
      'profilePicture': profilePicture,
      'certificatePdf': certificatePdf,
      'area': area,
    };
  }
}

