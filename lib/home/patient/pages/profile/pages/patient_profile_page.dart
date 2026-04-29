


import 'dart:io';
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/cubits/patient/patient_cubit.dart';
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
  @override
  void initState() {
    super.initState();
    context.read<PatientCubit>().loadPatient(widget.patientId);
  }

  Future<void> _pickImage() async {
    if (widget.isReadOnly) return;
    // الـ cubit بيعمل الـ pick والـ upload للـ API
    await context.read<PatientCubit>().pickAndUpdateImage();
  }

  Color _iconColor(String key) => AppTheme.primaryColor;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape = screenWidth > screenHeight;
    final minScreenDim =
        screenHeight < screenWidth ? screenHeight : screenWidth;
    final avatarRadius = minScreenDim * (isLandscape ? 0.22 : 0.16);
    final cameraRadius = avatarRadius * 0.28;
    final imageOffsetTop = minScreenDim * 0.01;
    final containerMarginTop = avatarRadius * 1.3;

    return Directionality(
      textDirection:
          LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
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
                        builder: (_) => BlocProvider.value(
                          value: context.read<PatientCubit>(),
                          child: EditPatientProfilePage(
                            patientId: widget.patientId,
                          ),
                        ),
                      ),
                    );
                    context.read<PatientCubit>().reloadPatient();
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
                    child: Icon(Icons.edit,
                        color: AppTheme.primaryColor, size: r.w(20)),
                  ),
                ),
              ),
          ],
        ),
        body: BlocBuilder<PatientCubit, PatientState>(
          builder: (context, state) {
            if (state is PatientLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is PatientError) {
              return Center(
                  child: Text(LocaleHelper.tr(state.message)));
            }

            if (state is! PatientLoaded) {
              return const SizedBox();
            }

            final p = state.patient;

            // ── helper لعرض الصورة ──
            ImageProvider _buildImage() {
              final pic = p.profilePicture;
              if (pic != null && pic.isNotEmpty) {
                if (pic.startsWith('http')) return NetworkImage(pic);
                return FileImage(File(pic));
              }
              return const AssetImage('images/patient.avif');
            }

            return SingleChildScrollView(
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
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(32)),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: avatarRadius * 0.5),

                        Text(
                          p.fullName,
                          style: TextStyle(
                            fontSize: r.sp(16),
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: r.h(6)),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.location_on,
                                size: r.w(16), color: Colors.grey),
                            SizedBox(width: r.w(4)),
                            Text(
                              p.address ?? '',
                              style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: r.sp(12)),
                            ),
                          ],
                        ),

                        SizedBox(height: r.h(12)),

                        _profileItem('patient_id', Icons.badge,
                            LocaleHelper.tr('patient_id'),
                            p.id.toString(), r),
                        _profileItem('full_name', Icons.person,
                            LocaleHelper.tr('full_name'),
                            p.fullName, r),
                        _profileItem('gender', Icons.woman,
                            LocaleHelper.tr('gender'),
                            p.gender, r),
                        _profileItem('date_of_birth', Icons.cake,
                            LocaleHelper.tr('date_of_birth'),
                            p.birthDate ?? '—', r),
                        _profileItem('email', Icons.email,
                            LocaleHelper.tr('email'),
                            p.email, r),
                        _profileItem('phone', Icons.phone,
                            LocaleHelper.tr('phone'),
                            p.contactNumber ?? '—', r),
                        _profileItem('address', Icons.location_on,
                            LocaleHelper.tr('address'),
                            p.address ?? '—', r),
                        _profileItem('blood_type', Icons.bloodtype,
                            LocaleHelper.tr('blood_type'),
                            p.bloodType ?? '—', r),
                        _profileItem(
                            'height',
                            Icons.height,
                            LocaleHelper.tr('height_cm'),
                            p.heightCm != null
                                ? '${p.heightCm!.toStringAsFixed(0)} cm'
                                : '—',
                            r),
                        _profileItem(
                            'weight',
                            Icons.monitor_weight,
                            LocaleHelper.tr('weight_kg'),
                            p.weightKg != null
                                ? '${p.weightKg!.toStringAsFixed(0)} kg'
                                : '—',
                            r),
                        _profileItem('ssn', Icons.credit_card,
                            LocaleHelper.tr('ssn'),
                            p.ssn, r),
                        _profileItem('age', Icons.numbers,
                            LocaleHelper.tr('age'),
                            p.age, r),

                        SizedBox(height: r.h(30)),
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
                          CircleAvatar(
                            radius: avatarRadius,
                            backgroundColor: const Color(0xffFAFAFA),
                            child: CircleAvatar(
                              radius: avatarRadius * 0.93,
                              backgroundImage: _buildImage(),
                            ),
                          ),
                          if (!widget.isReadOnly)
                            _PressableIcon(
                              onTap: _pickImage,
                              child: CircleAvatar(
                                radius: cameraRadius,
                                backgroundColor:
                                    const Color(0xffFAFAFA),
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
            );
          },
        ),
      ),
    );
  }

  Widget _profileItem(String key, IconData icon, String title,
      String value, Responsive r) {
    return Container(
      padding:
          EdgeInsets.symmetric(vertical: r.h(16), horizontal: r.w(16)),
      margin:
          EdgeInsets.symmetric(vertical: r.h(6), horizontal: r.w(16)),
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


