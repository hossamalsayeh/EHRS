
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/doctor/pages/profile/pages/doctor_profile_page.dart';
import 'package:ehr_app/home/change_password/change_password_page.dart';
import 'package:ehr_app/home/first_screen.dart';
import '../widgets/doctor_more_item.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/models/doctor_model.dart';

class DoctorMorePage extends StatefulWidget {
  final String doctorId;
  const DoctorMorePage({super.key, required this.doctorId});

  @override
  State<DoctorMorePage> createState() => _DoctorMorePageState();
}

class _DoctorMorePageState extends State<DoctorMorePage> {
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

  void _refreshData() {
    setState(() {
      _loadDoctorData();
    });
  }

  @override
  Widget build(BuildContext context) {
    resp = Responsive(context);

    return ValueListenableBuilder<String?>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, lang, _) {
        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                LocaleHelper.tr('more'),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: resp.sp(22),
                ),
              ),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(resp.w(16)),
                child: Column(
                  children: [
                    if (doctor != null)
                      _PressableDoctorCard(
                        doctor: doctor!,
                        resp: resp,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DoctorProfilePage(
                                doctorId: widget.doctorId,
                              ),
                            ),
                          );
                          _refreshData();
                        },
                      ),

                    SizedBox(height: resp.h(24)),

                    DoctorMoreItem(
                      icon: Icons.language,
                      title: LocaleHelper.tr('chooseLanguage'),
                      onTap: () => _showLanguageDialog(context),
                      resp: resp,
                    ),

                    DoctorMoreItem(
                      icon: Icons.lock_outline,
                      title: LocaleHelper.tr('changePassword'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ChangePasswordPage(),
                          ),
                        );
                      },
                      resp: resp,
                    ),




                    DoctorMoreItem(
  icon: Icons.logout,
  title: LocaleHelper.tr('logout'),
  color: Colors.red,
  onTap: () async {
    SessionSearch().clear();

    await AuthSession.logout();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const FirstScreen(),
      ),
      (route) => false,
    );
  },
  resp: resp,
),







                    // DoctorMoreItem(
                    //   icon: Icons.logout,
                    //   title: LocaleHelper.tr('logout'),
                    //   color: Colors.red,
                    //   onTap: () async {
                    //     await AuthSession.logout();
                    //     Navigator.pushAndRemoveUntil(
                    //       context,
                    //       MaterialPageRoute(
                    //         builder: (_) => const FirstScreen(),
                    //       ),
                    //       (route) => false,
                    //     );
                    //   },
                    //   resp: resp,
                    // ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(LocaleHelper.tr('chooseLanguage')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('🇪🇬 العربية'),
              onTap: () {
                LocaleHelper.changeLanguage('ar');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('English 🇺🇸'),
              onTap: () {
                LocaleHelper.changeLanguage('en');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PressableDoctorCard extends StatefulWidget {
  final DoctorModel doctor;
  final Responsive resp;
  final VoidCallback onTap;

  const _PressableDoctorCard({
    required this.doctor,
    required this.resp,
    required this.onTap,
  });

  @override
  State<_PressableDoctorCard> createState() => _PressableDoctorCardState();
}

class _PressableDoctorCardState extends State<_PressableDoctorCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final doctor = widget.doctor;
    final r = widget.resp;

    final imageProvider = doctor.image != null && doctor.image!.isNotEmpty
        ? (doctor.image!.startsWith('http')
            ? NetworkImage(doctor.image!)
            : FileImage(File(doctor.image!)) as ImageProvider)
        : const AssetImage("images/doctor_avatar.png");

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(
          Duration(milliseconds: (100 * r.scaleWidth).toInt()),
        );
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: (100 * r.scaleWidth).toInt()),
        curve: Curves.easeOut,
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        margin: EdgeInsets.symmetric(vertical: r.h(8)),
        padding: EdgeInsets.all(r.w(16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: r.w(8),
              offset: Offset(0, r.h(4)),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: r.w(24),
              backgroundImage: imageProvider,
            ),
            SizedBox(width: r.w(18)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.name,
                    style: TextStyle(
                      fontSize: r.sp(13),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: r.h(4)),
                  Text(
                    doctor.medicalLicense,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: r.sp(13),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: r.sp(16)),
          ],
        ),
      ),
    );
  }
}







