import 'package:ehr_app/core/config/app_config.dart';

const String _baseServerUrl = AppConfig.serverUrl;

class PatientModel {
  final int id;
  final String fullName;
  final String gender;
  final String? birthDate;
  final String? bloodType;
  final String email;
  final String? contactNumber;
  final String? address;
  final double? heightCm;
  final double? weightKg;
  final String ssn;
  final String? profilePicture;

  PatientModel({
    required this.id,
    required this.fullName,
    required this.gender,
    required this.email,
    required this.ssn,
    this.birthDate,
    this.bloodType,
    this.contactNumber,
    this.address,
    this.heightCm,
    this.weightKg,
    this.profilePicture,
  });

  String get name => fullName;
  String get phone => contactNumber ?? '';
  String get age {
    if (birthDate == null) return '';
    final birth = DateTime.tryParse(birthDate!);
    if (birth == null) return '';
    final today = DateTime.now();
    int a = today.year - birth.year;
    if (today.month < birth.month ||
        (today.month == birth.month && today.day < birth.day)) a--;
    return a.toString();
  }

  factory PatientModel.fromMap(Map<String, dynamic> map) {
    String? pic = map['profilePicture'] ?? map['image'];
    if (pic != null && pic.isNotEmpty && pic.startsWith('/')) {
      pic = '$_baseServerUrl$pic';
    }

    return PatientModel(
      id: map['patientId'] ?? map['userId'] ?? map['id'] ?? 0,
      fullName: map['fullName'] ?? map['name'] ?? '',
      gender: map['gender'] ?? '',
      email: map['email'] ?? '',
      ssn: map['ssn'] ?? '',
      birthDate: map['birthDate'] ?? map['birth_date'],
      bloodType: map['bloodType'],
      contactNumber: map['contactNumber'] ?? map['phone'],
      address: map['address'],
      heightCm: (map['heightCm'] ?? map['height'] as num?)?.toDouble(),
      weightKg: (map['weightKg'] ?? map['weight'] as num?)?.toDouble(),
      profilePicture: pic,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': id,
      'fullName': fullName,
      'gender': gender,
      'email': email,
      'ssn': ssn,
      'birthDate': birthDate,
      'bloodType': bloodType,
      'contactNumber': contactNumber,
      'address': address,
      'heightCm': heightCm,
      'weightKg': weightKg,
      'profilePicture': profilePicture,
    };
  }

  PatientModel copyWith({
    String? fullName,
    String? gender,
    String? birthDate,
    String? bloodType,
    String? contactNumber,
    String? address,
    double? heightCm,
    double? weightKg,
    String? profilePicture,
    String? email,
  }) {
    return PatientModel(
      id: id,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      email: email ?? this.email,
      ssn: ssn,
      birthDate: birthDate ?? this.birthDate,
      bloodType: bloodType ?? this.bloodType,
      contactNumber: contactNumber ?? this.contactNumber,
      address: address ?? this.address,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      profilePicture: profilePicture ?? this.profilePicture,
    );
  }
}
