import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
import 'edit_patient_profile_page.dart';

class PatientProfilePage extends StatefulWidget {
  const PatientProfilePage({super.key});

  @override
  State<PatientProfilePage> createState() => _PatientProfilePageState();
}

class _PatientProfilePageState extends State<PatientProfilePage> {
  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      PatientSession.profileImagePathNotifier.value = image.path;
    }
  }

  Color _iconColor(String key) {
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
      textDirection: LocaleHelper.isRTL()
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color.fromARGB(155, 216, 216, 216),
          title: const SizedBox(),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: _PressableIcon(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EditPatientProfilePage(),
                    ),
                  );
                  setState(() {});
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xEEF5FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.edit, color: Colors.blue, size: 20),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Container(
                height: 140,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(155, 216, 216, 216),
                      Color.fromARGB(255, 232, 235, 241),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              Container(
                margin: const EdgeInsets.only(top: 100),
                padding: const EdgeInsets.only(top: 50, bottom: 23),
                decoration: const BoxDecoration(
                  color: Color(0xffFAFAFA),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    ValueListenableBuilder<String>(
                      valueListenable: PatientSession.nameNotifier,
                      builder: (_, value, __) => Text(
                        value,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),

                    ValueListenableBuilder<String>(
                      valueListenable: PatientSession.addressNotifier,
                      builder: (_, value, __) => Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 16,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            value,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    _profileItem(
                      'patient_id',
                      Icons.badge,
                      LocaleHelper.tr('patient_id'),
                      PatientSession.patientIdNotifier,
                      readOnly: true,
                    ),
                    _profileItem(
                      'full_name',
                      Icons.person,
                      LocaleHelper.tr('full_name'),
                      PatientSession.nameNotifier,
                    ),
                    _profileItem(
                      'gender',
                      Icons.woman,
                      LocaleHelper.tr('gender'),
                      PatientSession.genderNotifier,
                    ),
                    _profileItem(
                      'date_of_birth',
                      Icons.cake,
                      LocaleHelper.tr('date_of_birth'),
                      PatientSession.birthDateNotifier,
                    ),
                    _profileItem(
                      'email',
                      Icons.email,
                      LocaleHelper.tr('email'),
                      PatientSession.emailNotifier,
                    ),
                    _profileItem(
                      'phone',
                      Icons.phone,
                      LocaleHelper.tr('phone'),
                      PatientSession.phoneNotifier,
                    ),
                    _profileItem(
                      'address',
                      Icons.location_on,
                      LocaleHelper.tr('address'),
                      PatientSession.addressNotifier,
                    ),
                    _profileItem(
                      'blood_type',
                      Icons.bloodtype,
                      LocaleHelper.tr('blood_type'),
                      PatientSession.bloodTypeNotifier,
                    ),
                    _profileItem(
                      'height_cm',
                      Icons.height,
                      LocaleHelper.tr('height_cm'),
                      PatientSession.heightNotifier,
                    ),
                    _profileItem(
                      'weight_kg',
                      Icons.monitor_weight,
                      LocaleHelper.tr('weight_kg'),
                      PatientSession.weightNotifier,
                    ),
                    _profileItem(
                      'ssn',
                      Icons.credit_card,
                      LocaleHelper.tr('ssn'),
                      PatientSession.nationalIdNotifier,
                      readOnly: true,
                    ),
                    _profileItem(
                      'age',
                      Icons.numbers,
                      LocaleHelper.tr('age'),
                      PatientSession.ageNotifier,
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),

              Positioned(
                top: 25,
                left: 0,
                right: 0,
                child: Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      ValueListenableBuilder<String?>(
                        valueListenable:
                            PatientSession.profileImagePathNotifier,
                        builder: (_, path, __) {
                          return CircleAvatar(
                            radius: 60,
                            backgroundColor: const Color(0xffFAFAFA),
                            child: CircleAvatar(
                              radius: 56,
                              backgroundImage: path != null
                                  ? FileImage(File(path))
                                  : const AssetImage("images/patient.avif")
                                        as ImageProvider,
                            ),
                          );
                        },
                      ),

                      _PressableIcon(
                        onTap: _pickImage,
                        child: const CircleAvatar(
                          radius: 16,
                          backgroundColor: Color(0xffFAFAFA),
                          child: Icon(
                            Icons.camera_alt,
                            size: 16,
                            color: Colors.blue,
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

  Widget _profileItem(
    String key,
    IconData icon,
    String title,
    ValueNotifier<String> notifier, {
    bool readOnly = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: _iconColor(key), size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                ValueListenableBuilder<String>(
                  valueListenable: notifier,
                  builder: (_, value, __) {
                    return Text(
                      value,
                      style: const TextStyle(color: Colors.grey),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _PressableCard({required this.child, required this.onTap});

  @override
  State<_PressableCard> createState() => _PressableCardState();
}

class _PressableCardState extends State<_PressableCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 120));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}

class _PressableIcon extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _PressableIcon({required this.child, required this.onTap});

  @override
  State<_PressableIcon> createState() => _PressableIconState();
}

class _PressableIconState extends State<_PressableIcon> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 120));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform: _pressed
            ? (Matrix4.identity()..scale(0.9))
            : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}
