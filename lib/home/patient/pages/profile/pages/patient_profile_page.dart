
import 'dart:io';
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
import 'package:ehr_app/home/change_password/change_password_page.dart';
import 'package:ehr_app/home/patient/pages/profile/pages/edit_patient_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:image_picker/image_picker.dart';

class PatientProfilePage extends StatefulWidget {
  const PatientProfilePage({super.key});

  @override
  State<PatientProfilePage> createState() => _PatientProfilePageState();
}

class _PatientProfilePageState extends State<PatientProfilePage> {
  Future<void> _pickImage() async {
    final image =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      PatientSession.profileImagePathNotifier.value = image.path;
    }
  }

  Color _iconColor(String key) {
    // أعطي لون مختلف لكل نوع أيقونة
    switch (key) {
      case 'patient_id':
        return Colors.deepPurple;
      case 'full_name':
        return Colors.teal;
      case 'gender':
        return Colors.pink;
      case 'date_of_birth':
        return Colors.orange;
      case 'email':
        return Colors.blue;
      case 'phone':
        return Colors.green;
      case 'address':
        return Colors.indigo;
      case 'blood_type':
        return Colors.red;
      case 'height_cm':
        return Colors.brown;
      case 'weight_kg':
        return Colors.cyan;
      case 'ssn':
        return Colors.amber;
      case 'age':
        return Colors.deepOrange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xffF7F8FA),
        appBar: AppBar(
          elevation: 0,
          title: Text(
            LocaleHelper.tr('personal_information'),
            style: const TextStyle(color: Colors.black),
          ),
          backgroundColor: Colors.white,
          actions: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.black),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EditPatientProfilePage(),
                  ),
                );
                setState(() {});
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  ValueListenableBuilder<String?>(
                    valueListenable: PatientSession.profileImagePathNotifier,
                    builder: (context, path, _) {
                      return CircleAvatar(
                        radius: 60,
                        backgroundImage: path != null
                            ? FileImage(File(path))
                            : const AssetImage("images/patient.avif")
                                as ImageProvider,
                      );
                    },
                  ),
                  Positioned(
                    bottom: 0,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Colors.blue,
                        child: const Icon(
                          Icons.camera_alt,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // هنا بنعمل كل كونتنر بمظهر لطيف
              _buildProfileItem(
                  key: 'patient_id',
                  icon: Icons.badge,
                  title: LocaleHelper.tr('patient_id'),
                  value: PatientSession.patientId),
              _buildProfileItem(
                  key: 'full_name',
                  icon: Icons.person,
                  title: LocaleHelper.tr('full_name'),
                  value: PatientSession.name),
              _buildProfileItem(
                  key: 'gender',
                  icon: Icons.woman,
                  title: LocaleHelper.tr('gender'),
                  value: LocaleHelper.tr(PatientSession.genderKey)),
              _buildProfileItem(
                  key: 'date_of_birth',
                  icon: Icons.cake,
                  title: LocaleHelper.tr('date_of_birth'),
                  value: PatientSession.birthDate),
              _buildProfileItem(
                  key: 'email',
                  icon: Icons.email,
                  title: LocaleHelper.tr('email'),
                  value: PatientSession.email),
              _buildProfileItem(
                  key: 'phone',
                  icon: Icons.phone,
                  title: LocaleHelper.tr('phone'),
                  value: PatientSession.phone),
              _buildProfileItem(
                  key: 'address',
                  icon: Icons.location_on,
                  title: LocaleHelper.tr('address'),
                  value: PatientSession.address),
              _buildProfileItem(
                  key: 'blood_type',
                  icon: Icons.bloodtype,
                  title: LocaleHelper.tr('blood_type'),
                  value: PatientSession.bloodType),
              _buildProfileItem(
                  key: 'height_cm',
                  icon: Icons.height,
                  title: LocaleHelper.tr('height_cm'),
                  value: "${PatientSession.height} cm"),
              _buildProfileItem(
                  key: 'weight_kg',
                  icon: Icons.monitor_weight,
                  title: LocaleHelper.tr('weight_kg'),
                  value: "${PatientSession.weight} kg"),
              _buildProfileItem(
                  key: 'ssn',
                  icon: Icons.credit_card,
                  title: LocaleHelper.tr('ssn'),
                  value: PatientSession.nationalId),
              _buildProfileItem(
                  key: 'age',
                  icon: Icons.numbers,
                  title: LocaleHelper.tr('age'),
                  value: PatientSession.age),

              const SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ChangePasswordPage()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.only(bottom: 30),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lock, color: Colors.pink, size: 28),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Center(
                          child: Text(
                            LocaleHelper.tr('changePassword'),
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileItem(
      {required String key,
      required IconData icon,
      required String title,
      required String value}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: _iconColor(key), size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 15, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}








