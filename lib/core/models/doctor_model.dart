class DoctorModel {
  final String id;
  final String name;
  final String specialty;
  final String medicalLicense;
  final String email;
  final String password;
  final String phone;
  final String hospital;
  final String area;
  final String about;
  final String? image;

  DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.medicalLicense,
    required this.email,
    required this.password,
    required this.phone,
    required this.hospital,
    required this.area,
    required this.about,
    this.image,
  });

  /// 🔹 من Map → Model
  factory DoctorModel.fromMap(Map<String, dynamic> map) {
    return DoctorModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      specialty: map['specialty'] ?? '',
      medicalLicense: map['medicalLicense'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      phone: map['phone'] ?? '',
      hospital: map['hospital'] ?? '',
      area: map['area'] ?? '',
      about: map['about'] ?? '',
      image: map['image'],
    );
  }

  /// 🔹 من Model → Map
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "specialty": specialty,
      "medicalLicense": medicalLicense,
      "email": email,
      "password": password,
      "phone": phone,
      "hospital": hospital,
      "area": area,
      "about": about,
      "image": image,
    };
  }
}