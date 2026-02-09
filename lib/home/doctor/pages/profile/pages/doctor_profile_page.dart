import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/doctor/doctor_session.dart';
import 'edit_doctor_profile_page.dart';

class DoctorProfilePage extends StatefulWidget {
  const DoctorProfilePage({super.key});

  @override
  State<DoctorProfilePage> createState() => _DoctorProfilePageState();
}

class _DoctorProfilePageState extends State<DoctorProfilePage> {
  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      DoctorSession.profileImagePathNotifier.value = image.path;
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

        /// ===== APP BAR =====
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
                      builder: (_) => const EditDoctorProfilePage(),
                    ),
                  );
                  setState(() {}); // ممكن تسيبها للتاكد من تحديث بعد الرجوع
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
              /// ===== BACKGROUND =====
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

              /// ===== MAIN CONTAINER =====
              Container(
                margin: const EdgeInsets.only(top: 100),
                padding: const EdgeInsets.only(top: 50, bottom: 23),
                decoration: const BoxDecoration(
                  color: Color(0xffFAFAFA),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    /// NAME
                    ValueListenableBuilder<String>(
                      valueListenable: DoctorSession.nameNotifier,
                      builder: (_, value, __) => Text(
                        value,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    /// SPECIALTY
                    ValueListenableBuilder<String>(
                      valueListenable: DoctorSession.specialtyNotifier,
                      builder: (_, value, __) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          value,
                          style: const TextStyle(color: Colors.blue),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// LOCATION (AREA)
                    ValueListenableBuilder<String>(
                      valueListenable: DoctorSession.areaNotifier,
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

                    /// INFO CARDS
                    _infoCard(
                      icon: Icons.badge,
                      title: LocaleHelper.tr('medical_license'),
                      value: DoctorSession.medicalLicenseNotifier.value,
                    ),
                    ValueListenableBuilder<String>(
                      valueListenable: DoctorSession.phoneNotifier,
                      builder: (_, value, __) => _infoCard(
                        icon: Icons.phone,
                        title: LocaleHelper.tr('phone'),
                        value: value,
                      ),
                    ),
                    ValueListenableBuilder<String>(
                      valueListenable: DoctorSession.emailNotifier,
                      builder: (_, value, __) => _infoCard(
                        icon: Icons.email,
                        title: LocaleHelper.tr('email'),
                        value: value,
                      ),
                    ),
                    ValueListenableBuilder<String>(
                      valueListenable: DoctorSession.hospitalNotifier,
                      builder: (_, value, __) => _infoCard(
                        icon: Icons.apartment,
                        title: LocaleHelper.tr('affiliatedhospital'),
                        value: value,
                      ),
                    ),
                    ValueListenableBuilder<String>(
                      valueListenable: DoctorSession.aboutNotifier,
                      builder: (_, value, __) => _infoCard(
                        icon: Icons.info,
                        title: LocaleHelper.tr('about'),
                        value: value,
                        multiline: true,
                      ),
                    ),
                  ],
                ),
              ),

              /// ===== PROFILE IMAGE =====
              Positioned(
                top: 25,
                left: 0,
                right: 0,
                child: Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      ValueListenableBuilder<String?>(
                        valueListenable: DoctorSession.profileImagePathNotifier,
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

                      /// CAMERA ICON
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

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
    bool multiline = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: multiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue.withOpacity(0.1),
            child: Icon(icon, color: Colors.blue),
          ),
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
                Text(value, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ===== PRESS EFFECT =====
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
      child: AnimatedScale(
        scale: _pressed ? 0.9 : 1,
        duration: const Duration(milliseconds: 120),
        child: widget.child,
      ),
    );
  }
}
















// import 'dart:io';
// import 'package:ehr_app/core/services/doctor/doctor_profile_service.dart';
// import 'package:ehr_app/home/doctor/pages/profile/pages/edit_doctor_profile_page.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:image_picker/image_picker.dart';

// class DoctorProfilePage extends StatefulWidget {
//   const DoctorProfilePage({super.key});

//   @override
//   State<DoctorProfilePage> createState() => _DoctorProfilePageState();
// }

// class _DoctorProfilePageState extends State<DoctorProfilePage> {
//   Future<void> _pickImage() async {
//     final image =
//         await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       DoctorSession.profileImagePathNotifier.value = image.path;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection:
//           LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xffF7F8FA),
//         appBar: AppBar(
//           elevation: 0,
//           title: Text(
//             LocaleHelper.tr('doctorProfile'),
//             style: const TextStyle(color: Colors.black),
//           ),
//           backgroundColor: Colors.white,
//           actions: [
//             _PressableIcon(
//               onTap: () async {
//                 await Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => const EditDoctorProfilePage(),
//                   ),
//                 );
//                 setState(() {});
//               },
//               child: const Icon(Icons.edit, color: Colors.black),
//             ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               /// الصورة
//               Stack(
//                 alignment: Alignment.bottomCenter,
//                 children: [
//                   ValueListenableBuilder<String?>(
//                     valueListenable:
//                         DoctorSession.profileImagePathNotifier,
//                     builder: (context, path, _) {
//                       return CircleAvatar(
//                         radius: 60,
//                         backgroundImage: path != null
//                             ? FileImage(File(path))
//                             : const AssetImage("images/doctor.png")
//                                 as ImageProvider,
//                       );
//                     },
//                   ),
//                   Positioned(
//                     bottom: 0,
//                     child: _PressableIcon(
//                       onTap: _pickImage,
//                       child: CircleAvatar(
//                         radius: 18,
//                         backgroundColor: Colors.blue,
//                         child: const Icon(Icons.camera_alt,
//                             size: 18, color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 24),

//               _item("doctor_id", Icons.badge, DoctorSession.doctorId),
//               _item("full_name", Icons.person, DoctorSession.name),
//               _item("specialty", Icons.medical_services,
//                   DoctorSession.specialty),
//               _item("medical_license", Icons.verified,
//                   DoctorSession.medicalLicense),
//               _item("email", Icons.email, DoctorSession.email),
//               _item("phone", Icons.phone, DoctorSession.phone),
//               _item("hospital", Icons.local_hospital,
//                   DoctorSession.hospital),
//               _item("about", Icons.info, DoctorSession.about),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _item(String key, IconData icon, String value) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade200,
//             blurRadius: 6,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.blue, size: 28),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Text(
//               LocaleHelper.tr(key),
//               style: const TextStyle(
//                   fontSize: 16, fontWeight: FontWeight.w600),
//             ),
//           ),
//           Text(value,
//               style:
//                   const TextStyle(fontSize: 15, color: Colors.black54)),
//         ],
//       ),
//     );
//   }
// }
