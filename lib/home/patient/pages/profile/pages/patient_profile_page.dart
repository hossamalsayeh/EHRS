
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
      textDirection: LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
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
                    MaterialPageRoute(builder: (_) => const EditPatientProfilePage()),
                  );
                  setState(() {});
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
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
              /// ===== TOP BACKGROUND =====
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

                    /// ADDRESS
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

                    /// PROFILE ITEMS
                    _profileItem('patient_id', Icons.badge,
                        LocaleHelper.tr('patient_id'), PatientSession.patientIdNotifier, readOnly: true),
                    _profileItem('full_name', Icons.person,
                        LocaleHelper.tr('full_name'), PatientSession.nameNotifier),
                    _profileItem('gender', Icons.woman,
                        LocaleHelper.tr('gender'), PatientSession.genderNotifier),
                    _profileItem('date_of_birth', Icons.cake,
                        LocaleHelper.tr('date_of_birth'), PatientSession.birthDateNotifier),
                    _profileItem('email', Icons.email,
                        LocaleHelper.tr('email'), PatientSession.emailNotifier),
                    _profileItem('phone', Icons.phone,
                        LocaleHelper.tr('phone'), PatientSession.phoneNotifier),
                    _profileItem('address', Icons.location_on,
                        LocaleHelper.tr('address'), PatientSession.addressNotifier),
                    _profileItem('blood_type', Icons.bloodtype,
                        LocaleHelper.tr('blood_type'), PatientSession.bloodTypeNotifier),
                    _profileItem('height_cm', Icons.height,
                        LocaleHelper.tr('height_cm'), PatientSession.heightNotifier),
                    _profileItem('weight_kg', Icons.monitor_weight,
                        LocaleHelper.tr('weight_kg'), PatientSession.weightNotifier),
                    _profileItem('ssn', Icons.credit_card,
                        LocaleHelper.tr('ssn'), PatientSession.nationalIdNotifier, readOnly: true),
                    _profileItem('age', Icons.numbers,
                        LocaleHelper.tr('age'), PatientSession.ageNotifier),

                    const SizedBox(height: 30),

                    // Change Password Button
                    // _PressableCard(
                    //   onTap: () {
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(builder: (_) => const ChangePasswordPage()),
                    //     );
                    //   },
                    //   child: Container(
                    //     padding: const EdgeInsets.all(16),
                    //     margin: const EdgeInsets.only(bottom: 30),
                    //     decoration: BoxDecoration(
                    //       color: Colors.white,
                    //       borderRadius: BorderRadius.circular(16),
                    //     ),
                    //     child: Row(
                    //       children: [
                    //         const Icon(Icons.lock, color: Colors.pink, size: 28),
                    //         const SizedBox(width: 16),
                    //         Expanded(
                    //           child: Center(
                    //             child: Text(
                    //               LocaleHelper.tr('changePassword'),
                    //               style: const TextStyle(
                    //                   fontSize: 16, fontWeight: FontWeight.bold),
                    //             ),
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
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
                        valueListenable: PatientSession.profileImagePathNotifier,
                        builder: (_, path, __) {
                          return CircleAvatar(
                            radius: 60,
                            backgroundColor: const Color(0xffFAFAFA),
                            child: CircleAvatar(
                              radius: 56,
                              backgroundImage: path != null
                                  ? FileImage(File(path))
                                  : const AssetImage("images/patient.avif") as ImageProvider,
                            ),
                          );
                        },
                      ),

                      // Camera Icon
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

  Widget _profileItem(String key, IconData icon, String title,
      ValueNotifier<String> notifier,
      {bool readOnly = false}) {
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

/// Pressable Card & Icon Animation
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
        transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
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
        transform: _pressed ? (Matrix4.identity()..scale(0.9)) : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}





















// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
// import 'edit_patient_profile_page.dart';
// import 'package:ehr_app/home/change_password/change_password_page.dart';

// class PatientProfilePage extends StatefulWidget {
//   const PatientProfilePage({super.key});

//   @override
//   State<PatientProfilePage> createState() => _PatientProfilePageState();
// }

// class _PatientProfilePageState extends State<PatientProfilePage> {
//   Future<void> _pickImage() async {
//     final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       PatientSession.profileImagePathNotifier.value = image.path;
//     }
//   }

//   Color _iconColor(String key) {
//     switch (key) {
//       case 'patient_id':
//         return Colors.deepPurple;
//       case 'full_name':
//         return Colors.teal;
//       case 'gender':
//         return Colors.pink;
//       case 'date_of_birth':
//         return Colors.orange;
//       case 'email':
//         return Colors.blue;
//       case 'phone':
//         return Colors.green;
//       case 'address':
//         return Colors.indigo;
//       case 'blood_type':
//         return Colors.red;
//       case 'height_cm':
//         return Colors.brown;
//       case 'weight_kg':
//         return Colors.cyan;
//       case 'ssn':
//         return Colors.amber;
//       case 'age':
//         return Colors.deepOrange;
//       default:
//         return Colors.grey;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xffF7F8FA),
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: const Color.fromARGB(155, 216, 216, 216),
//           title: const SizedBox(),
//           actions: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8),
//               child: _PressableIcon(
//                 onTap: () async {
//                   await Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => const EditPatientProfilePage()),
//                   );
//                   setState(() {}); // تحديث فور الرجوع
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//                   decoration: BoxDecoration(
//                     color: const Color(0xEEF5FF),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Icon(Icons.edit, color: Colors.blue, size: 20),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               Stack(
//                 alignment: Alignment.bottomCenter,
//                 children: [
//                   ValueListenableBuilder<String?>(
//                     valueListenable: PatientSession.profileImagePathNotifier,
//                     builder: (context, path, _) {
//                       return CircleAvatar(
//                         radius: 60,
//                         backgroundColor: const Color(0xffF7F8FA),
//                         child: CircleAvatar(
//                           radius: 56,
//                           backgroundImage: path != null
//                               ? FileImage(File(path))
//                               : const AssetImage("images/patient.avif") as ImageProvider,
//                         ),
//                       );
//                     },
//                   ),
//                   Positioned(
//                     bottom: 0,
//                     child: _PressableIcon(
//                       onTap: _pickImage,
//                       child: const CircleAvatar(
//                         radius: 18,
//                         backgroundColor: Colors.blue,
//                         child: Icon(Icons.camera_alt, size: 18, color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 24),

//               // عناصر البروفايل مرتبطة بالـ ValueNotifier
//               _profileItem('patient_id', Icons.badge,
//                   LocaleHelper.tr('patient_id'), PatientSession.patientIdNotifier, readOnly: true),
//               _profileItem('full_name', Icons.person,
//                   LocaleHelper.tr('full_name'), PatientSession.nameNotifier),
//               _profileItem('gender', Icons.woman,
//                   LocaleHelper.tr('gender'), PatientSession.genderNotifier),
//               _profileItem('date_of_birth', Icons.cake,
//                   LocaleHelper.tr('date_of_birth'), PatientSession.birthDateNotifier),
//               _profileItem('email', Icons.email,
//                   LocaleHelper.tr('email'), PatientSession.emailNotifier),
//               _profileItem('phone', Icons.phone,
//                   LocaleHelper.tr('phone'), PatientSession.phoneNotifier),
//               _profileItem('address', Icons.location_on,
//                   LocaleHelper.tr('address'), PatientSession.addressNotifier),
//               _profileItem('blood_type', Icons.bloodtype,
//                   LocaleHelper.tr('blood_type'), PatientSession.bloodTypeNotifier),
//               _profileItem('height_cm', Icons.height,
//                   LocaleHelper.tr('height_cm'), PatientSession.heightNotifier),
//               _profileItem('weight_kg', Icons.monitor_weight,
//                   LocaleHelper.tr('weight_kg'), PatientSession.weightNotifier),
//               _profileItem('ssn', Icons.credit_card,
//                   LocaleHelper.tr('ssn'), PatientSession.nationalIdNotifier, readOnly: true),
//               _profileItem('age', Icons.numbers,
//                   LocaleHelper.tr('age'), PatientSession.ageNotifier),

//               const SizedBox(height: 30),

//               // زر تغيير كلمة المرور
//               _PressableCard(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => const ChangePasswordPage()),
//                   );
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.all(16),
//                   margin: const EdgeInsets.only(bottom: 30),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.lock, color: Colors.pink, size: 28),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         child: Center(
//                           child: Text(
//                             LocaleHelper.tr('changePassword'),
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _profileItem(String key, IconData icon, String title,
//       ValueNotifier<String> notifier,
//       {bool readOnly = false}) {
//     return ValueListenableBuilder<String>(
//       valueListenable: notifier,
//       builder: (context, value, _) {
//         return Container(
//           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//           margin: const EdgeInsets.symmetric(vertical: 6),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.shade200,
//                 blurRadius: 6,
//                 offset: const Offset(0, 3),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               Icon(icon, color: _iconColor(key), size: 28),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                 ),
//               ),
//               Text(
//                 value,
//                 style: TextStyle(
//                     fontSize: 15,
//                     color: readOnly ? Colors.grey : Colors.black54),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// /// Pressable Card & Icon Animation
// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableCard({required this.child, required this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 120));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }

// class _PressableIcon extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableIcon({required this.child, required this.onTap});

//   @override
//   State<_PressableIcon> createState() => _PressableIconState();
// }

// class _PressableIconState extends State<_PressableIcon> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 120));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform: _pressed ? (Matrix4.identity()..scale(0.9)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }



















// import 'dart:io';
// import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
// import 'package:ehr_app/home/change_password/change_password_page.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:image_picker/image_picker.dart';

// class PatientProfilePage extends StatefulWidget {
//   const PatientProfilePage({super.key});

//   @override
//   State<PatientProfilePage> createState() => _PatientProfilePageState();
// }

// class _PatientProfilePageState extends State<PatientProfilePage> {
//   Future<void> _pickImage() async {
//     final image =
//         await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       PatientSession.profileImagePathNotifier.value = image.path;
//     }
//   }

//   Color _iconColor(String key) {
//     switch (key) {
//       case 'patient_id':
//         return Colors.deepPurple;
//       case 'full_name':
//         return Colors.teal;
//       case 'gender':
//         return Colors.pink;
//       case 'date_of_birth':
//         return Colors.orange;
//       case 'email':
//         return Colors.blue;
//       case 'phone':
//         return Colors.green;
//       case 'address':
//         return Colors.indigo;
//       case 'blood_type':
//         return Colors.red;
//       case 'height_cm':
//         return Colors.brown;
//       case 'weight_kg':
//         return Colors.cyan;
//       case 'ssn':
//         return Colors.amber;
//       case 'age':
//         return Colors.deepOrange;
//       default:
//         return Colors.grey;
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
//             LocaleHelper.tr('personal_information'),
//             style: const TextStyle(color: Colors.black),
//           ),
//           backgroundColor: Colors.white,
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               Stack(
//                 alignment: Alignment.bottomCenter,
//                 children: [
//                   ValueListenableBuilder<String?>(
//                     valueListenable: PatientSession.profileImagePathNotifier,
//                     builder: (context, path, _) {
//                       return CircleAvatar(
//                         radius: 60,
//                         backgroundImage: path != null
//                             ? FileImage(File(path))
//                             : const AssetImage("images/patient.avif")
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
//                         child: const Icon(
//                           Icons.camera_alt,
//                           size: 18,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 24),

//               // عناصر البروفايل مرتبطة بالـ ValueNotifier
//               _profileItem('patient_id', Icons.badge,
//                   LocaleHelper.tr('patient_id'), PatientSession.patientIdNotifier, readOnly: true),
//               _profileItem('full_name', Icons.person,
//                   LocaleHelper.tr('full_name'), PatientSession.nameNotifier),
//               _profileItem('gender', Icons.woman,
//                   LocaleHelper.tr('gender'), PatientSession.genderNotifier),
//               _profileItem('date_of_birth', Icons.cake,
//                   LocaleHelper.tr('date_of_birth'), PatientSession.birthDateNotifier),
//               _profileItem('email', Icons.email,
//                   LocaleHelper.tr('email'), PatientSession.emailNotifier),
//               _profileItem('phone', Icons.phone,
//                   LocaleHelper.tr('phone'), PatientSession.phoneNotifier),
//               _profileItem('address', Icons.location_on,
//                   LocaleHelper.tr('address'), PatientSession.addressNotifier),
//               _profileItem('blood_type', Icons.bloodtype,
//                   LocaleHelper.tr('blood_type'), PatientSession.bloodTypeNotifier),
//               _profileItem('height_cm', Icons.height,
//                   LocaleHelper.tr('height_cm'), PatientSession.heightNotifier),
//               _profileItem('weight_kg', Icons.monitor_weight,
//                   LocaleHelper.tr('weight_kg'), PatientSession.weightNotifier),
//               _profileItem('ssn', Icons.credit_card,
//                   LocaleHelper.tr('ssn'), PatientSession.nationalIdNotifier, readOnly: true),
//               _profileItem('age', Icons.numbers,
//                   LocaleHelper.tr('age'), PatientSession.ageNotifier),

//               const SizedBox(height: 30),

//               // زر تغيير كلمة المرور
//               _PressableCard(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (_) => const ChangePasswordPage()),
//                   );
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.all(16),
//                   margin: const EdgeInsets.only(bottom: 30),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.lock, color: Colors.pink, size: 28),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         child: Center(
//                           child: Text(
//                             LocaleHelper.tr('changePassword'),
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _profileItem(String key, IconData icon, String title,
//       ValueNotifier<String> notifier,
//       {bool readOnly = false}) {
//     return ValueListenableBuilder<String>(
//       valueListenable: notifier,
//       builder: (context, value, _) {
//         return Container(
//           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//           margin: const EdgeInsets.symmetric(vertical: 6),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.shade200,
//                 blurRadius: 6,
//                 offset: const Offset(0, 3),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               Icon(icon, color: _iconColor(key), size: 28),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: const TextStyle(
//                       fontSize: 16, fontWeight: FontWeight.w600),
//                 ),
//               ),
//               Text(
//                 value,
//                 style: TextStyle(
//                     fontSize: 15,
//                     color: readOnly ? Colors.grey : Colors.black54),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// /// Pressable Card & Icon Animation
// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableCard({required this.child, required this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 120));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform:
//             _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }

// /// Pressable Icon Animation
// class _PressableIcon extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableIcon({required this.child, required this.onTap});

//   @override
//   State<_PressableIcon> createState() => _PressableIconState();
// }

// class _PressableIconState extends State<_PressableIcon> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 120));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform:
//             _pressed ? (Matrix4.identity()..scale(0.9)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }















// import 'dart:io';
// import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
// import 'package:ehr_app/home/change_password/change_password_page.dart';
// import 'package:ehr_app/home/patient/pages/profile/pages/edit_patient_profile_page.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:image_picker/image_picker.dart';

// class PatientProfilePage extends StatefulWidget {
//   const PatientProfilePage({super.key});

//   @override
//   State<PatientProfilePage> createState() => _PatientProfilePageState();
// }

// class _PatientProfilePageState extends State<PatientProfilePage> {
//   Future<void> _pickImage() async {
//     final image =
//         await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       PatientSession.profileImagePathNotifier.value = image.path;
//     }
//   }

//   Color _iconColor(String key) {
//     switch (key) {
//       case 'patient_id':
//         return Colors.deepPurple;
//       case 'full_name':
//         return Colors.teal;
//       case 'gender':
//         return Colors.pink;
//       case 'date_of_birth':
//         return Colors.orange;
//       case 'email':
//         return Colors.blue;
//       case 'phone':
//         return Colors.green;
//       case 'address':
//         return Colors.indigo;
//       case 'blood_type':
//         return Colors.red;
//       case 'height_cm':
//         return Colors.brown;
//       case 'weight_kg':
//         return Colors.cyan;
//       case 'ssn':
//         return Colors.amber;
//       case 'age':
//         return Colors.deepOrange;
//       default:
//         return Colors.grey;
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
//             LocaleHelper.tr('personal_information'),
//             style: const TextStyle(color: Colors.black),
//           ),
//           backgroundColor: Colors.white,
//           actions: [
//             _PressableIcon(
//               onTap: () async {
//                 await Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => const EditPatientProfilePage(),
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
//               Stack(
//                 alignment: Alignment.bottomCenter,
//                 children: [
//                   ValueListenableBuilder<String?>(
//                     valueListenable: PatientSession.profileImagePathNotifier,
//                     builder: (context, path, _) {
//                       return CircleAvatar(
//                         radius: 60,
//                         backgroundImage: path != null
//                             ? FileImage(File(path))
//                             : const AssetImage("images/patient.avif")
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
//                         child: const Icon(
//                           Icons.camera_alt,
//                           size: 18,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 24),

//               // عناصر البروفايل
//               _buildProfileItem(
//                   key: 'patient_id',
//                   icon: Icons.badge,
//                   title: LocaleHelper.tr('patient_id'),
//                   value: PatientSession.patientId),
//               _buildProfileItem(
//                   key: 'full_name',
//                   icon: Icons.person,
//                   title: LocaleHelper.tr('full_name'),
//                   value: PatientSession.name),
//               _buildProfileItem(
//                   key: 'gender',
//                   icon: Icons.woman,
//                   title: LocaleHelper.tr('gender'),
//                   value: LocaleHelper.tr(PatientSession.genderKey)),
//               _buildProfileItem(
//                   key: 'date_of_birth',
//                   icon: Icons.cake,
//                   title: LocaleHelper.tr('date_of_birth'),
//                   value: PatientSession.birthDate),
//               _buildProfileItem(
//                   key: 'email',
//                   icon: Icons.email,
//                   title: LocaleHelper.tr('email'),
//                   value: PatientSession.email),
//               _buildProfileItem(
//                   key: 'phone',
//                   icon: Icons.phone,
//                   title: LocaleHelper.tr('phone'),
//                   value: PatientSession.phone),
//               _buildProfileItem(
//                   key: 'address',
//                   icon: Icons.location_on,
//                   title: LocaleHelper.tr('address'),
//                   value: PatientSession.address),
//               _buildProfileItem(
//                   key: 'blood_type',
//                   icon: Icons.bloodtype,
//                   title: LocaleHelper.tr('blood_type'),
//                   value: PatientSession.bloodType),
//               _buildProfileItem(
//                   key: 'height_cm',
//                   icon: Icons.height,
//                   title: LocaleHelper.tr('height_cm'),
//                   value: "${PatientSession.height} cm"),
//               _buildProfileItem(
//                   key: 'weight_kg',
//                   icon: Icons.monitor_weight,
//                   title: LocaleHelper.tr('weight_kg'),
//                   value: "${PatientSession.weight} kg"),
//               _buildProfileItem(
//                   key: 'ssn',
//                   icon: Icons.credit_card,
//                   title: LocaleHelper.tr('ssn'),
//                   value: PatientSession.nationalId),
//               _buildProfileItem(
//                   key: 'age',
//                   icon: Icons.numbers,
//                   title: LocaleHelper.tr('age'),
//                   value: PatientSession.age),

//               const SizedBox(height: 30),

//               // تغيير كلمة المرور مع انيميشن
//               _PressableCard(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (_) => const ChangePasswordPage()),
//                   );
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.all(16),
//                   margin: const EdgeInsets.only(bottom: 30),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.shade300,
//                         blurRadius: 8,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.lock, color: Colors.pink, size: 28),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         child: Center(
//                           child: Text(
//                             LocaleHelper.tr('changePassword'),
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileItem(
//       {required String key,
//       required IconData icon,
//       required String title,
//       required String value}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//       margin: const EdgeInsets.symmetric(vertical: 6),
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
//           Icon(icon, color: _iconColor(key), size: 28),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Text(
//               title,
//               style:
//                   const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//             ),
//           ),
//           Text(
//             value,
//             style: const TextStyle(fontSize: 15, color: Colors.black54),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// Pressable Card & Icon Animation
// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableCard({required this.child, required this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 120));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform:
//             _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }

// /// Pressable Icon Animation
// class _PressableIcon extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableIcon({required this.child, required this.onTap});

//   @override
//   State<_PressableIcon> createState() => _PressableIconState();
// }

// class _PressableIconState extends State<_PressableIcon> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 120));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform:
//             _pressed ? (Matrix4.identity()..scale(0.9)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }











// import 'dart:io';
// import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
// import 'package:ehr_app/home/change_password/change_password_page.dart';
// import 'package:ehr_app/home/patient/pages/profile/pages/edit_patient_profile_page.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:image_picker/image_picker.dart';

// class PatientProfilePage extends StatefulWidget {
//   const PatientProfilePage({super.key});

//   @override
//   State<PatientProfilePage> createState() => _PatientProfilePageState();
// }

// class _PatientProfilePageState extends State<PatientProfilePage> {
//   Future<void> _pickImage() async {
//     final image =
//         await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       PatientSession.profileImagePathNotifier.value = image.path;
//     }
//   }

//   Color _iconColor(String key) {
//     // أعطي لون مختلف لكل نوع أيقونة
//     switch (key) {
//       case 'patient_id':
//         return Colors.deepPurple;
//       case 'full_name':
//         return Colors.teal;
//       case 'gender':
//         return Colors.pink;
//       case 'date_of_birth':
//         return Colors.orange;
//       case 'email':
//         return Colors.blue;
//       case 'phone':
//         return Colors.green;
//       case 'address':
//         return Colors.indigo;
//       case 'blood_type':
//         return Colors.red;
//       case 'height_cm':
//         return Colors.brown;
//       case 'weight_kg':
//         return Colors.cyan;
//       case 'ssn':
//         return Colors.amber;
//       case 'age':
//         return Colors.deepOrange;
//       default:
//         return Colors.grey;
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
//             LocaleHelper.tr('personal_information'),
//             style: const TextStyle(color: Colors.black),
//           ),
//           backgroundColor: Colors.white,
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.edit, color: Colors.black),
//               onPressed: () async {
//                 await Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => const EditPatientProfilePage(),
//                   ),
//                 );
//                 setState(() {});
//               },
//             ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               Stack(
//                 alignment: Alignment.bottomCenter,
//                 children: [
//                   ValueListenableBuilder<String?>(
//                     valueListenable: PatientSession.profileImagePathNotifier,
//                     builder: (context, path, _) {
//                       return CircleAvatar(
//                         radius: 60,
//                         backgroundImage: path != null
//                             ? FileImage(File(path))
//                             : const AssetImage("images/patient.avif")
//                                 as ImageProvider,
//                       );
//                     },
//                   ),
//                   Positioned(
//                     bottom: 0,
//                     child: GestureDetector(
//                       onTap: _pickImage,
//                       child: CircleAvatar(
//                         radius: 18,
//                         backgroundColor: Colors.blue,
//                         child: const Icon(
//                           Icons.camera_alt,
//                           size: 18,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 24),

//               // هنا بنعمل كل كونتنر بمظهر لطيف
//               _buildProfileItem(
//                   key: 'patient_id',
//                   icon: Icons.badge,
//                   title: LocaleHelper.tr('patient_id'),
//                   value: PatientSession.patientId),
//               _buildProfileItem(
//                   key: 'full_name',
//                   icon: Icons.person,
//                   title: LocaleHelper.tr('full_name'),
//                   value: PatientSession.name),
//               _buildProfileItem(
//                   key: 'gender',
//                   icon: Icons.woman,
//                   title: LocaleHelper.tr('gender'),
//                   value: LocaleHelper.tr(PatientSession.genderKey)),
//               _buildProfileItem(
//                   key: 'date_of_birth',
//                   icon: Icons.cake,
//                   title: LocaleHelper.tr('date_of_birth'),
//                   value: PatientSession.birthDate),
//               _buildProfileItem(
//                   key: 'email',
//                   icon: Icons.email,
//                   title: LocaleHelper.tr('email'),
//                   value: PatientSession.email),
//               _buildProfileItem(
//                   key: 'phone',
//                   icon: Icons.phone,
//                   title: LocaleHelper.tr('phone'),
//                   value: PatientSession.phone),
//               _buildProfileItem(
//                   key: 'address',
//                   icon: Icons.location_on,
//                   title: LocaleHelper.tr('address'),
//                   value: PatientSession.address),
//               _buildProfileItem(
//                   key: 'blood_type',
//                   icon: Icons.bloodtype,
//                   title: LocaleHelper.tr('blood_type'),
//                   value: PatientSession.bloodType),
//               _buildProfileItem(
//                   key: 'height_cm',
//                   icon: Icons.height,
//                   title: LocaleHelper.tr('height_cm'),
//                   value: "${PatientSession.height} cm"),
//               _buildProfileItem(
//                   key: 'weight_kg',
//                   icon: Icons.monitor_weight,
//                   title: LocaleHelper.tr('weight_kg'),
//                   value: "${PatientSession.weight} kg"),
//               _buildProfileItem(
//                   key: 'ssn',
//                   icon: Icons.credit_card,
//                   title: LocaleHelper.tr('ssn'),
//                   value: PatientSession.nationalId),
//               _buildProfileItem(
//                   key: 'age',
//                   icon: Icons.numbers,
//                   title: LocaleHelper.tr('age'),
//                   value: PatientSession.age),

//               const SizedBox(height: 30),
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (_) => const ChangePasswordPage()),
//                   );
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.all(16),
//                   margin: const EdgeInsets.only(bottom: 30),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.shade300,
//                         blurRadius: 8,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.lock, color: Colors.pink, size: 28),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         child: Center(
//                           child: Text(
//                             LocaleHelper.tr('changePassword'),
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileItem(
//       {required String key,
//       required IconData icon,
//       required String title,
//       required String value}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//       margin: const EdgeInsets.symmetric(vertical: 6),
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
//           Icon(icon, color: _iconColor(key), size: 28),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Text(
//               title,
//               style:
//                   const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//             ),
//           ),
//           Text(
//             value,
//             style: const TextStyle(fontSize: 15, color: Colors.black54),
//           ),
//         ],
//       ),
//     );
//   }
// }








