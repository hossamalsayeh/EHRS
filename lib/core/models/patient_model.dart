class PatientModel {
  final String id;
  final String name;
  final String gender;
  final String age;
  final String birthDate;
  final String bloodType;
  final String email;
  final String password;
  final String phone;
  final String address;
  final String height;
  final String weight;
  final String ssn;
  final String? image;

  PatientModel({
    required this.id,
    required this.name,
    required this.gender,
    required this.age,
    required this.birthDate,
    required this.bloodType,
    required this.email,
    required this.password,
    required this.phone,
    required this.address,
    required this.height,
    required this.weight,
    required this.ssn,
    this.image,
  });

  /// 🔹 من Map → Model
  factory PatientModel.fromMap(Map<String, dynamic> map) {
    return PatientModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      gender: map['gender'] ?? '',
      age: map['age'] ?? '',
      birthDate: map['birth_date'] ?? '',
      bloodType: map['bloodType'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
      height: map['height'] ?? '',
      weight: map['weight'] ?? '',
      ssn: map['ssn'] ?? '',
      image: map['image'],
    );
  }

  /// 🔹 من Model → Map
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "gender": gender,
      "age": age,
      "birth_date": birthDate,
      "bloodType": bloodType,
      "email": email,
      "password": password,
      "phone": phone,
      "address": address,
      "height": height,
      "weight": weight,
      "ssn": ssn,
      "image": image,
    };
  }
}