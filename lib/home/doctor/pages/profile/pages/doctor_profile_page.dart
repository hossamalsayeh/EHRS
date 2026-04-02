
import 'dart:io';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/models/doctor_model.dart';
import 'edit_doctor_profile_page.dart';

class DoctorProfilePage extends StatefulWidget {
  final String doctorId;
  const DoctorProfilePage({super.key, required this.doctorId});

  @override
  State<DoctorProfilePage> createState() => _DoctorProfilePageState();
}

class _DoctorProfilePageState extends State<DoctorProfilePage> {
  DoctorModel? doctor;
  final profileImageNotifier = ValueNotifier<String?>(null);
  late Responsive resp;

  @override
  void initState() {
    super.initState();
    _loadDoctorData();
  }

  void _loadDoctorData() {
    doctor = FakeDoctorsService.getDoctorById(widget.doctorId);
    profileImageNotifier.value = doctor?.image;
  }

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      profileImageNotifier.value = image.path;

      FakeDoctorsService.updateDoctor(
        widget.doctorId,
        {"image": image.path},
      );

      _loadDoctorData();
      setState(() {});
    }
  }

  String _translateSpecialty(String specialtyRaw) {
    return LocaleHelper.translateLookup(
      specialtyRaw,
      AppLookupTables.specialties,
    );
  }

  String _translateArea(String areaRaw) {
    final entry = AppLookupTables.areas.entries.firstWhere(
      (e) => e.value['en'] == areaRaw || e.value['ar'] == areaRaw,
      orElse: () => MapEntry('', {'en': areaRaw, 'ar': areaRaw}),
    );

    return LocaleHelper.isRTL()
        ? entry.value['ar']!
        : entry.value['en']!;
  }

  @override
  Widget build(BuildContext context) {
    resp = Responsive(context);

    if (doctor == null) {
      return Scaffold(
        body: Center(
          child: Text(LocaleHelper.tr('doctorNotFound')),
        ),
      );
    }

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape = screenWidth > screenHeight;
    final minScreenDim =
        screenHeight < screenWidth ? screenHeight : screenWidth;

    final avatarRadius = minScreenDim * (isLandscape ? 0.22 : 0.16);
    final cameraRadius = avatarRadius * 0.28;
    final imageOffsetTop = minScreenDim * 0.01;
    final containerMarginTop = avatarRadius * 1.3;

    final name = doctor!.name;
    final specialty = _translateSpecialty(doctor!.specialty);
    final area = _translateArea(doctor!.area);

    final medicalLicense = doctor!.medicalLicense;
    final phone = doctor!.phone;
    final email = doctor!.email;
    final hospital = doctor!.hospital;
    final about = doctor!.about;

    return Directionality(
      textDirection:
          LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color.fromARGB(155, 216, 216, 216),
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: resp.w(8)),
              child: _PressableIcon(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditDoctorProfilePage(
                        doctorId: widget.doctorId,
                      ),
                    ),
                  );

                  setState(() {
                    _loadDoctorData();
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: resp.h(10),
                    horizontal: resp.w(20),
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xEEF5FF),
                    borderRadius: BorderRadius.circular(resp.w(10)),
                  ),
                  child: Icon(
                    Icons.edit,
                    color: Colors.blue,
                    size: resp.sp(20),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: minScreenDim * 0.40,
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
                  bottom: resp.sp(30),
                ),
                decoration: const BoxDecoration(
                  color: Color(0xffFAFAFA),
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    SizedBox(height: avatarRadius * 0.6),

                    Text(
                      name,
                      style: TextStyle(
                        fontSize: resp.sp(14),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: resp.h(6)),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: resp.w(14),
                        vertical: resp.h(6),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(resp.w(20)),
                      ),
                      child: Text(
                        specialty,
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: resp.sp(12),
                        ),
                      ),
                    ),

                    SizedBox(height: resp.h(8)),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on,
                            size: resp.sp(16), color: Colors.grey),
                        SizedBox(width: resp.w(4)),
                        Text(
                          area,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: resp.sp(14),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: resp.h(12)),

                    _infoCard(Icons.badge,
                        LocaleHelper.tr('medical_license'), medicalLicense),
                    _infoCard(Icons.phone, LocaleHelper.tr('phone'), phone),
                    _infoCard(Icons.email, LocaleHelper.tr('email'), email),
                    _infoCard(Icons.apartment,
                        LocaleHelper.tr('affiliatedhospital'), hospital),
                    _infoCard(Icons.info, LocaleHelper.tr('about'), about,
                        multiline: true),

                    SizedBox(height: resp.h(30)),
                  ],
                ),
              ),

              Positioned(
                top: imageOffsetTop,
                left: 0,
                right: 0,
                child: Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      ValueListenableBuilder<String?>(
                        valueListenable: profileImageNotifier,
                        builder: (_, path, __) {
                          return CircleAvatar(
                            radius: avatarRadius,
                            backgroundColor: const Color(0xffFAFAFA),
                            child: CircleAvatar(
                              radius: avatarRadius * 0.93,
                              backgroundImage: path != null
                                  ? (path.startsWith("http")
                                      ? NetworkImage(path)
                                      : FileImage(File(path)))
                                  : const AssetImage(
                                      "images/doctor_avatar.png",
                                    ),
                            ),
                          );
                        },
                      ),

                      _PressableIcon(
                        onTap: _pickImage,
                        child: CircleAvatar(
                          radius: cameraRadius,
                          backgroundColor: const Color(0xffFAFAFA),
                          child: Icon(
                            Icons.camera_alt,
                            size: cameraRadius * 1.2,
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

  Widget _infoCard(IconData icon, String title, String value,
      {bool multiline = false}) {
    final r = resp;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(6)),
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(14)),
      ),
      child: Row(
        crossAxisAlignment: multiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue.withOpacity(0.1),
            radius: r.w(20),
            child: Icon(icon, color: Colors.blue, size: r.sp(20)),
          ),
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
                        color: Colors.grey, fontSize: r.sp(12))),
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
        await Future.delayed(
          Duration(milliseconds: (120 * r.scaleWidth).toInt()),
        );
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.9 : 1,
        duration: Duration(milliseconds: (120 * r.scaleWidth).toInt()),
        child: widget.child,
      ),
    );
  }
}















