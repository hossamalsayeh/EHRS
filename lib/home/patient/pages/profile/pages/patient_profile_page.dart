import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'edit_patient_profile_page.dart';

class PatientProfilePage extends StatefulWidget {
  final String patientId;
  final bool isReadOnly;

  const PatientProfilePage({
    super.key,
    required this.patientId,
    this.isReadOnly = false,
  });

  @override
  State<PatientProfilePage> createState() => _PatientProfilePageState();
}

class _PatientProfilePageState extends State<PatientProfilePage> {
  late Map<String, dynamic> patientData;

  @override
  void initState() {
    super.initState();
    _loadPatientData();
  }

  void _loadPatientData() {
    patientData = FakePatientsService.getPatientById(widget.patientId) ?? {};
  }

  Future<void> _pickImage() async {
    if (widget.isReadOnly) return;
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        patientData['image'] = image.path;
        FakePatientsService.updatePatient(widget.patientId, {
          'image': image.path,
        });
      });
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
      case 'height':
        return Colors.brown;
      case 'weight':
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
    final r = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.isRTL()
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        // backgroundColor: Colors.grey[200],
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color.fromARGB(155, 216, 216, 216),
          title: const SizedBox(),
          actions: [
            if (!widget.isReadOnly)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: r.w(8)),
                child: _PressableIcon(
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            EditPatientProfilePage(patientId: widget.patientId),
                      ),
                    );
                    setState(() {
                      _loadPatientData();
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: r.h(10),
                      horizontal: r.w(20),
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xEEF5FF),
                      borderRadius: BorderRadius.circular(r.w(10)),
                    ),
                    child: Icon(Icons.edit, color: Colors.blue, size: r.w(20)),
                  ),
                ),
              ),
          ],
        ),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Container(
                height: r.sp(140),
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
                margin: EdgeInsets.only(top: r.sp(100)),
                padding: EdgeInsets.only(top: r.sp(50), bottom: r.h(23)),
                decoration: const BoxDecoration(
                  color: Color(0xffFAFAFA),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    Text(
                      patientData['name'] ?? '',
                      style: TextStyle(
                        fontSize: r.sp(20),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: r.h(6)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_on,
                          size: r.w(16),
                          color: Colors.grey,
                        ),
                        SizedBox(width: r.w(4)),
                        Text(
                          patientData['address'] ?? '',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: r.sp(12),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: r.h(24)),
                    _profileItem(
                      'patient_id',
                      Icons.badge,
                      LocaleHelper.tr('patient_id'),
                      patientData['id'] ?? '',
                      r,
                    ),
                    _profileItem(
                      'full_name',
                      Icons.person,
                      LocaleHelper.tr('full_name'),
                      patientData['name'] ?? '',
                      r,
                    ),
                    _profileItem(
                      'gender',
                      Icons.woman,
                      LocaleHelper.tr('gender'),
                      patientData['gender'] ?? 'غير محدد',
                      r,
                    ),
                    _profileItem(
                      'date_of_birth',
                      Icons.cake,
                      LocaleHelper.tr('date_of_birth'),
                      patientData['birth_date'] ?? '',
                      r,
                    ),
                    _profileItem(
                      'email',
                      Icons.email,
                      LocaleHelper.tr('email'),
                      patientData['email'] ?? '',
                      r,
                    ),
                    _profileItem(
                      'phone',
                      Icons.phone,
                      LocaleHelper.tr('phone'),
                      patientData['phone'] ?? '',
                      r,
                    ),
                    _profileItem(
                      'address',
                      Icons.location_on,
                      LocaleHelper.tr('address'),
                      patientData['address'] ?? '',
                      r,
                    ),
                    _profileItem(
                      'blood_type',
                      Icons.bloodtype,
                      LocaleHelper.tr('blood_type'),
                      patientData['bloodType'] ?? 'غير محدد',
                      r,
                    ),
                    _profileItem(
                      'height',
                      Icons.height,
                      LocaleHelper.tr('height_cm'),
                      patientData['height'] ?? '',
                      r,
                    ),
                    _profileItem(
                      'weight',
                      Icons.monitor_weight,
                      LocaleHelper.tr('weight_kg'),
                      patientData['weight'] ?? '',
                      r,
                    ),
                    _profileItem(
                      'ssn',
                      Icons.credit_card,
                      LocaleHelper.tr('ssn'),
                      patientData['ssn'] ?? '',
                      r,
                    ),
                    _profileItem(
                      'age',
                      Icons.numbers,
                      LocaleHelper.tr('age'),
                      patientData['age'] ?? '',
                      r,
                    ),
                    SizedBox(height: r.h(30)),
                  ],
                ),
              ),
              Positioned(
                top: r.h(25),
                left: 0,
                right: 0,
                child: Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: r.w(60),
                        backgroundColor: const Color(0xffFAFAFA),
                        child: CircleAvatar(
                          radius: r.w(56),
                          backgroundImage: patientData['image'] != null
                              ? FileImage(File(patientData['image']))
                              : const AssetImage("images/patient.avif")
                                    as ImageProvider,
                        ),
                      ),
                      if (!widget.isReadOnly)
                        _PressableIcon(
                          onTap: _pickImage,
                          child: CircleAvatar(
                            radius: r.w(16),
                            backgroundColor: const Color(0xffFAFAFA),
                            child: Icon(
                              Icons.camera_alt,
                              size: r.w(16),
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
    String value,
    Responsive r,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: r.h(16), horizontal: r.w(16)),
      margin: EdgeInsets.symmetric(vertical: r.h(6), horizontal: r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(14)),
      ),
      child: Row(
        children: [
          Icon(icon, color: _iconColor(key), size: r.w(28)),
          SizedBox(width: r.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: r.sp(14),
                  ),
                ),
                SizedBox(height: r.h(4)),
                Text(
                  value,
                  style: TextStyle(color: Colors.grey, fontSize: r.sp(13)),
                ),
              ],
            ),
          ),
        ],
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
    final r = Responsive(context);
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
