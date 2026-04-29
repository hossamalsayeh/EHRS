
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class RecordPatientProfilePage extends StatelessWidget {
  final PatientSummary patient;

  const RecordPatientProfilePage({super.key, required this.patient});

  double get _bmi {
    final h = patient.heightCm ?? 0;
    final w = patient.weightKg ?? 0;
    if (h == 0) return 0;
    return w / ((h / 100) * (h / 100));
  }

  String _toFullUrl(String path) {
    if (path.isEmpty) return '';

    if (path.startsWith('http')) return path;

    const baseUrl = 'http://192.168.1.17:5175';

    return path.startsWith('/')
        ? '$baseUrl$path'
        : '$baseUrl/$path';
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final bmi = _bmi;

    String? formattedBirth;
    if (patient.birthDate != null && patient.birthDate!.isNotEmpty) {
      final parsed = DateTime.tryParse(patient.birthDate!);
      if (parsed != null) {
        formattedBirth = DateFormat('dd/MM/yyyy').format(parsed);
      }
    }

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape = screenWidth > screenHeight;
    final minScreenDim = screenHeight < screenWidth ? screenHeight : screenWidth;
    final avatarRadius = minScreenDim * (isLandscape ? 0.22 : 0.16);
    final containerMarginTop = avatarRadius * 1.3;
    final imageOffsetTop = minScreenDim * 0.01;

    ImageProvider _buildImage() {
      final pic = patient.profilePicture;

      if (pic != null && pic.isNotEmpty) {
        final url = _toFullUrl(pic);
        if (url.startsWith('http')) {
          return NetworkImage(url);
        }
      }

      return const AssetImage('images/patient.avif');
    }

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color.fromARGB(155, 216, 216, 216),
          title: const SizedBox(),
        ),
        body: SingleChildScrollView(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: minScreenDim * 0.3,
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
                margin: EdgeInsets.only(top: containerMarginTop),
                padding: EdgeInsets.only(
                  top: avatarRadius * 0.3,
                  bottom: r.sp(25),
                ),
                decoration: const BoxDecoration(
                  color: Color(0xffFAFAFA),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    SizedBox(height: avatarRadius * 0.5),

                    Text(
                      patient.fullName,
                      style: TextStyle(
                        fontSize: r.sp(16),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: r.h(6)),

                    if (patient.address != null && patient.address!.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on,
                              size: r.w(16), color: Colors.grey),
                          SizedBox(width: r.w(4)),
                          Text(
                            patient.address!,
                            style: TextStyle(
                                color: Colors.grey, fontSize: r.sp(12)),
                          ),
                        ],
                      ),

                    SizedBox(height: r.h(12)),

                    _profileItem(Icons.badge, LocaleHelper.tr('patient_id'),
                        patient.id, r),
                    _profileItem(Icons.person, LocaleHelper.tr('full_name'),
                        patient.fullName, r),
                    _profileItem(Icons.person_outline, LocaleHelper.tr('gender'),
                        patient.gender, r),
                    _profileItem(Icons.cake, LocaleHelper.tr('date_of_birth'),
                        formattedBirth ?? '—', r),
                    _profileItem(Icons.numbers, LocaleHelper.tr('age'),
                        patient.age != null ? patient.age.toString() : '—', r),
                    _profileItem(Icons.bloodtype, LocaleHelper.tr('blood_type'),
                        patient.bloodType ?? '—', r),
                    _profileItem(
                      Icons.height,
                      LocaleHelper.tr('height_cm'),
                      patient.heightCm != null
                          ? '${patient.heightCm!.toStringAsFixed(0)} cm'
                          : '—',
                      r,
                    ),
                    _profileItem(
                      Icons.monitor_weight,
                      LocaleHelper.tr('weight_kg'),
                      patient.weightKg != null
                          ? '${patient.weightKg!.toStringAsFixed(0)} kg'
                          : '—',
                      r,
                    ),
                    _profileItem(
                      Icons.calculate_outlined,
                      'BMI',
                      bmi == 0 ? '—' : bmi.toStringAsFixed(1),
                      r,
                    ),

                    SizedBox(height: r.h(30)),
                  ],
                ),
              ),

              Positioned(
                top: imageOffsetTop,
                left: 0,
                right: 0,
                child: Center(
                  child: CircleAvatar(
                    radius: avatarRadius,
                    backgroundColor: const Color(0xffFAFAFA),
                    child: CircleAvatar(
                      radius: avatarRadius * 0.93,
                      backgroundImage: _buildImage(),
                    ),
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
      IconData icon, String title, String value, Responsive r) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: r.h(16), horizontal: r.w(16)),
      margin: EdgeInsets.symmetric(vertical: r.h(6), horizontal: r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(14)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: r.w(28)),
          SizedBox(width: r.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: r.sp(14))),
                SizedBox(height: r.h(4)),
                Text(value,
                    style: TextStyle(
                        color: Colors.grey, fontSize: r.sp(13))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


