
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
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
  late PatientModel patientData;

  @override
  void initState() {
    super.initState();
    _loadPatientData();
  }

  void _loadPatientData() {
    patientData =
        FakePatientsService.getPatientById(widget.patientId)!;
  }

  Future<void> _pickImage() async {
    if (widget.isReadOnly) return;

    final image =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        patientData = PatientModel(
          id: patientData.id,
          name: patientData.name,
          gender: patientData.gender,
          age: patientData.age,
          birthDate: patientData.birthDate,
          bloodType: patientData.bloodType,
          email: patientData.email,
          password: patientData.password,
          phone: patientData.phone,
          address: patientData.address,
          height: patientData.height,
          weight: patientData.weight,
          ssn: patientData.ssn,
          image: image.path,
        );

        FakePatientsService.updatePatient(patientData.id, {
          'image': image.path,
        });
      });
    }
  }

  Color _iconColor(String key) => Colors.blue;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape = screenWidth > screenHeight;

    final minScreenDim =
        screenHeight < screenWidth ? screenHeight : screenWidth;

    final avatarRadius =
        minScreenDim * (isLandscape ? 0.22 : 0.16);

    final cameraRadius = avatarRadius * 0.28;

    final imageOffsetTop = minScreenDim * 0.01;

    final containerMarginTop = avatarRadius * 1.3;

    return Directionality(
      textDirection:
          LocaleHelper.isRTL()
              ? TextDirection.rtl
              : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor:
              const Color.fromARGB(155, 216, 216, 216),
          title: const SizedBox(),
          actions: [
            if (!widget.isReadOnly)
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: r.w(8)),
                child: _PressableIcon(
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditPatientProfilePage(
                          patientId: widget.patientId,
                        ),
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
                      borderRadius:
                          BorderRadius.circular(r.w(10)),
                    ),
                    child: Icon(
                      Icons.edit,
                      color: Colors.blue,
                      size: r.w(20),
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
                margin:
                    EdgeInsets.only(top: containerMarginTop),
                padding: EdgeInsets.only(
                  top: avatarRadius * 0.3,
                  bottom: r.sp(25),
                ),
                decoration: const BoxDecoration(
                  color: Color(0xffFAFAFA),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(32),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: avatarRadius * 0.5),

                    Text(
                      patientData.name,
                      style: TextStyle(
                        fontSize: r.sp(16),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: r.h(6)),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on,
                            size: r.w(16),
                            color: Colors.grey),
                        SizedBox(width: r.w(4)),
                        Text(
                          patientData.address,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: r.sp(12),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: r.h(12)),

                    _profileItem(
                        'patient_id',
                        Icons.badge,
                        LocaleHelper.tr('patient_id'),
                        patientData.id,
                        r),

                    _profileItem(
                        'full_name',
                        Icons.person,
                        LocaleHelper.tr('full_name'),
                        patientData.name,
                        r),

                    _profileItem(
                        'gender',
                        Icons.woman,
                        LocaleHelper.tr('gender'),
                        patientData.gender,
                        r),

                    _profileItem(
                        'date_of_birth',
                        Icons.cake,
                        LocaleHelper.tr('date_of_birth'),
                        patientData.birthDate,
                        r),

                    _profileItem(
                        'email',
                        Icons.email,
                        LocaleHelper.tr('email'),
                        patientData.email,
                        r),

                    _profileItem(
                        'phone',
                        Icons.phone,
                        LocaleHelper.tr('phone'),
                        patientData.phone,
                        r),

                    _profileItem(
                        'address',
                        Icons.location_on,
                        LocaleHelper.tr('address'),
                        patientData.address,
                        r),

                    _profileItem(
                        'blood_type',
                        Icons.bloodtype,
                        LocaleHelper.tr('blood_type'),
                        patientData.bloodType,
                        r),

                    _profileItem(
                        'height',
                        Icons.height,
                        LocaleHelper.tr('height_cm'),
                        patientData.height,
                        r),

                    _profileItem(
                        'weight',
                        Icons.monitor_weight,
                        LocaleHelper.tr('weight_kg'),
                        patientData.weight,
                        r),

                    _profileItem(
                        'ssn',
                        Icons.credit_card,
                        LocaleHelper.tr('ssn'),
                        patientData.ssn,
                        r),

                    _profileItem(
                        'age',
                        Icons.numbers,
                        LocaleHelper.tr('age'),
                        patientData.age,
                        r),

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
                        backgroundColor:
                            const Color(0xffFAFAFA),
                        child: CircleAvatar(
                          radius: avatarRadius * 0.93,
                          backgroundImage:
                              patientData.image != null
                                  ? FileImage(
                                      File(patientData.image!))
                                  : const AssetImage(
                                          "images/patient.avif")
                                      as ImageProvider,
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
      padding: EdgeInsets.symmetric(
        vertical: r.h(16),
        horizontal: r.w(16),
      ),
      margin: EdgeInsets.symmetric(
        vertical: r.h(6),
        horizontal: r.w(16),
      ),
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
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: r.sp(13),
                  ),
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

  const _PressableIcon({
    required this.child,
    required this.onTap,
  });

  @override
  State<_PressableIcon> createState() =>
      _PressableIconState();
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
          const Duration(milliseconds: 120),
        );
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () =>
          setState(() => _pressed = false),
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













// import 'dart:io';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'edit_patient_profile_page.dart';

// class PatientProfilePage extends StatefulWidget {
//   final String patientId;
//   final bool isReadOnly;

//   const PatientProfilePage({
//     super.key,
//     required this.patientId,
//     this.isReadOnly = false,
//   });

//   @override
//   State<PatientProfilePage> createState() => _PatientProfilePageState();
// }

// class _PatientProfilePageState extends State<PatientProfilePage> {
//   late Map<String, dynamic> patientData;

//   @override
//   void initState() {
//     super.initState();
//     _loadPatientData();
//   }

//   void _loadPatientData() {
//     patientData = FakePatientsService.getPatientById(widget.patientId) ?? {};
//   }

//   Future<void> _pickImage() async {
//     if (widget.isReadOnly) return;
//     final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       setState(() {
//         patientData['image'] = image.path;
//         FakePatientsService.updatePatient(widget.patientId, {
//           'image': image.path,
//         });
//       });
//     }
//   }

//   Color _iconColor(String key) => Colors.blue;

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//     final isLandscape = screenWidth > screenHeight;

//     // أصغر قيمة بين العرض والارتفاع لضمان تناسب الصورة
//     final minScreenDim = screenHeight < screenWidth ? screenHeight : screenWidth;

//     // حجم الصورة الكبير المناسب
//   final avatarRadius = minScreenDim * (isLandscape ? 0.22 : 0.16);
// final cameraRadius = avatarRadius * 0.28;

//     // رفع الصورة قليلاً لأعلى
//     final imageOffsetTop = minScreenDim * 0.01; // قلّل الرقم لترفع الصورة

//     // مكان الـ Container الأبيض أسفل الصورة
//     final containerMarginTop = avatarRadius * 1.3;

//     return Directionality(
//       textDirection:
//           LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: const Color.fromARGB(155, 216, 216, 216),
//           title: const SizedBox(),
//           actions: [
//             if (!widget.isReadOnly)
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: r.w(8)),
//                 child: _PressableIcon(
//                   onTap: () async {
//                     await Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) =>
//                             EditPatientProfilePage(patientId: widget.patientId),
//                       ),
//                     );
//                     setState(() {
//                       _loadPatientData();
//                     });
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(
//                       vertical: r.h(10),
//                       horizontal: r.w(20),
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xEEF5FF),
//                       borderRadius: BorderRadius.circular(r.w(10)),
//                     ),
//                     child: Icon(Icons.edit, color: Colors.blue, size: r.w(20)),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           child: Stack(
//             clipBehavior: Clip.none,
//             children: [
//               // Gradient Background
//               Container(
//                 height: minScreenDim * 0.3,
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Color.fromARGB(155, 216, 216, 216),
//                       Color.fromARGB(255, 232, 235, 241),
//                     ],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                 ),
//               ),
//               // White Container
//               Container(
//                 margin: EdgeInsets.only(top: containerMarginTop),
//                 padding: EdgeInsets.only(
//                     top: avatarRadius * 0.3, bottom: r.sp(25)),
//                 decoration: const BoxDecoration(
//                   color: Color(0xffFAFAFA),
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
//                 ),
//                 child: Column(
//                   children: [
//                     SizedBox(height: avatarRadius * 0.5),
//                     Text(
//                       patientData['name'] ?? '',
//                       style: TextStyle(
//                         fontSize: r.sp(16),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: r.h(6)),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.location_on,
//                           size: r.w(16),
//                           color: Colors.grey,
//                         ),
//                         SizedBox(width: r.w(4)),
//                         Text(
//                           patientData['address'] ?? '',
//                           style: TextStyle(
//                             color: Colors.grey,
//                             fontSize: r.sp(12),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: r.h(12)),
//                     _profileItem('patient_id', Icons.badge,
//                         LocaleHelper.tr('patient_id'), patientData['id'] ?? '', r),
//                     _profileItem('full_name', Icons.person,
//                         LocaleHelper.tr('full_name'), patientData['name'] ?? '', r),
//                     _profileItem(
//                         'gender',
//                         Icons.woman,
//                         LocaleHelper.tr('gender'),
//                         patientData['gender'] ?? 'غير محدد',
//                         r),
//                     _profileItem(
//                         'date_of_birth',
//                         Icons.cake,
//                         LocaleHelper.tr('date_of_birth'),
//                         patientData['birth_date'] ?? '',
//                         r),
//                     _profileItem(
//                         'email',
//                         Icons.email,
//                         LocaleHelper.tr('email'),
//                         patientData['email'] ?? '',
//                         r),
//                     _profileItem(
//                         'phone',
//                         Icons.phone,
//                         LocaleHelper.tr('phone'),
//                         patientData['phone'] ?? '',
//                         r),
//                     _profileItem(
//                         'address',
//                         Icons.location_on,
//                         LocaleHelper.tr('address'),
//                         patientData['address'] ?? '',
//                         r),
//                     _profileItem(
//                         'blood_type',
//                         Icons.bloodtype,
//                         LocaleHelper.tr('blood_type'),
//                         patientData['bloodType'] ?? 'غير محدد',
//                         r),
//                     _profileItem(
//                         'height',
//                         Icons.height,
//                         LocaleHelper.tr('height_cm'),
//                         patientData['height'] ?? '',
//                         r),
//                     _profileItem(
//                         'weight',
//                         Icons.monitor_weight,
//                         LocaleHelper.tr('weight_kg'),
//                         patientData['weight'] ?? '',
//                         r),
//                     _profileItem(
//                         'ssn',
//                         Icons.credit_card,
//                         LocaleHelper.tr('ssn'),
//                         patientData['ssn'] ?? '',
//                         r),
//                     _profileItem(
//                         'age',
//                         Icons.numbers,
//                         LocaleHelper.tr('age'),
//                         patientData['age'] ?? '',
//                         r),
//                     SizedBox(height: r.h(30)),
//                   ],
//                 ),
//               ),
//               // Patient Image
//               Positioned(
//                 top: imageOffsetTop,
//                 left: 0,
//                 right: 0,
//                 child: Center(
//                   child: Stack(
//                     alignment: Alignment.bottomRight,
//                     children: [
//                       CircleAvatar(
//                         radius: avatarRadius,
//                         backgroundColor: const Color(0xffFAFAFA),
//                         child: CircleAvatar(
//                           radius: avatarRadius * 0.93,
//                           backgroundImage: patientData['image'] != null
//                               ? FileImage(File(patientData['image']))
//                               : const AssetImage("images/patient.avif")
//                                   as ImageProvider,
//                         ),
//                       ),
//                       if (!widget.isReadOnly)
//                         _PressableIcon(
//                           onTap: _pickImage,
//                           child: CircleAvatar(
//                             radius: cameraRadius,
//                             backgroundColor: const Color(0xffFAFAFA),
//                             child: Icon(
//                               Icons.camera_alt,
//                               size: cameraRadius * 1.2,
//                               color: Colors.blue,
//                             ),
//                           ),
//                         ),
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

//   Widget _profileItem(
//       String key, IconData icon, String title, String value, Responsive r) {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: r.h(16), horizontal: r.w(16)),
//       margin: EdgeInsets.symmetric(vertical: r.h(6), horizontal: r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(14)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: _iconColor(key), size: r.w(28)),
//           SizedBox(width: r.w(12)),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: r.sp(14),
//                   ),
//                 ),
//                 SizedBox(height: r.h(4)),
//                 Text(
//                   value,
//                   style: TextStyle(color: Colors.grey, fontSize: r.sp(13)),
//                 ),
//               ],
//             ),
//           ),
//         ],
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
//     final r = Responsive(context);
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
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.9))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }















// import 'dart:io';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'edit_patient_profile_page.dart';

// class PatientProfilePage extends StatefulWidget {
//   final String patientId;
//   final bool isReadOnly;

//   const PatientProfilePage({
//     super.key,
//     required this.patientId,
//     this.isReadOnly = false,
//   });

//   @override
//   State<PatientProfilePage> createState() => _PatientProfilePageState();
// }

// class _PatientProfilePageState extends State<PatientProfilePage> {
//   late Map<String, dynamic> patientData;

//   @override
//   void initState() {
//     super.initState();
//     _loadPatientData();
//   }

//   void _loadPatientData() {
//     patientData = FakePatientsService.getPatientById(widget.patientId) ?? {};
//   }

//   Future<void> _pickImage() async {
//     if (widget.isReadOnly) return;
//     final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       setState(() {
//         patientData['image'] = image.path;
//         FakePatientsService.updatePatient(widget.patientId, {
//           'image': image.path,
//         });
//       });
//     }
//   }

//   Color _iconColor(String key) {
//     return Colors.blue;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);
//     final screenHeight = MediaQuery.of(context).size.height;

//     return Directionality(
//       textDirection:
//           LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: const Color.fromARGB(155, 216, 216, 216),
//           title: const SizedBox(),
//           actions: [
//             if (!widget.isReadOnly)
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: r.w(8)),
//                 child: _PressableIcon(
//                   onTap: () async {
//                     await Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) =>
//                             EditPatientProfilePage(patientId: widget.patientId),
//                       ),
//                     );
//                     setState(() {
//                       _loadPatientData();
//                     });
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(
//                       vertical: r.h(10),
//                       horizontal: r.w(20),
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xEEF5FF),
//                       borderRadius: BorderRadius.circular(r.w(10)),
//                     ),
//                     child: Icon(Icons.edit, color: Colors.blue, size: r.w(20)),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           child: Stack(
//             children: [
//               // Gradient Background
//               Container(
//                 height: screenHeight * 0.25, // 25% من ارتفاع الشاشة
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Color.fromARGB(155, 216, 216, 216),
//                       Color.fromARGB(255, 232, 235, 241),
//                     ],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                 ),
//               ),
//               // White Container
//               Container(
//                 margin: EdgeInsets.only(top: screenHeight * 0.11),
//                 padding: EdgeInsets.only(
//                     top: screenHeight * 0.08, bottom: r.sp(25)),
//                 decoration: const BoxDecoration(
//                   color: Color(0xffFAFAFA),
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
//                 ),
//                 child: Column(
//                   children: [
//                     Text(
//                       patientData['name'] ?? '',
//                       style: TextStyle(
//                         fontSize: r.sp(20),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: r.h(6)),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.location_on,
//                           size: r.w(16),
//                           color: Colors.grey,
//                         ),
//                         SizedBox(width: r.w(4)),
//                         Text(
//                           patientData['address'] ?? '',
//                           style: TextStyle(
//                             color: Colors.grey,
//                             fontSize: r.sp(12),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: r.h(24)),
//                     _profileItem(
//                         'patient_id',
//                         Icons.badge,
//                         LocaleHelper.tr('patient_id'),
//                         patientData['id'] ?? '',
//                         r),
//                     _profileItem(
//                         'full_name',
//                         Icons.person,
//                         LocaleHelper.tr('full_name'),
//                         patientData['name'] ?? '',
//                         r),
//                     _profileItem(
//                         'gender',
//                         Icons.woman,
//                         LocaleHelper.tr('gender'),
//                         patientData['gender'] ?? 'غير محدد',
//                         r),
//                     _profileItem(
//                         'date_of_birth',
//                         Icons.cake,
//                         LocaleHelper.tr('date_of_birth'),
//                         patientData['birth_date'] ?? '',
//                         r),
//                     _profileItem(
//                         'email',
//                         Icons.email,
//                         LocaleHelper.tr('email'),
//                         patientData['email'] ?? '',
//                         r),
//                     _profileItem(
//                         'phone',
//                         Icons.phone,
//                         LocaleHelper.tr('phone'),
//                         patientData['phone'] ?? '',
//                         r),
//                     _profileItem(
//                         'address',
//                         Icons.location_on,
//                         LocaleHelper.tr('address'),
//                         patientData['address'] ?? '',
//                         r),
//                     _profileItem(
//                         'blood_type',
//                         Icons.bloodtype,
//                         LocaleHelper.tr('blood_type'),
//                         patientData['bloodType'] ?? 'غير محدد',
//                         r),
//                     _profileItem(
//                         'height',
//                         Icons.height,
//                         LocaleHelper.tr('height_cm'),
//                         patientData['height'] ?? '',
//                         r),
//                     _profileItem(
//                         'weight',
//                         Icons.monitor_weight,
//                         LocaleHelper.tr('weight_kg'),
//                         patientData['weight'] ?? '',
//                         r),
//                     _profileItem(
//                         'ssn',
//                         Icons.credit_card,
//                         LocaleHelper.tr('ssn'),
//                         patientData['ssn'] ?? '',
//                         r),
//                     _profileItem(
//                         'age',
//                         Icons.numbers,
//                         LocaleHelper.tr('age'),
//                         patientData['age'] ?? '',
//                         r),
//                     SizedBox(height: r.h(30)),
//                   ],
//                 ),
//               ),
//               // Patient Image
//               Positioned(
//                 top: screenHeight * 0.02,
//                 left: 0,
//                 right: 0,
//                 child: Center(
//                   child: Stack(
//                     alignment: Alignment.bottomRight,
//                     children: [
//                       CircleAvatar(
//                         radius: screenHeight * 0.08,
//                         backgroundColor: const Color(0xffFAFAFA),
//                         child: CircleAvatar(
//                           radius: screenHeight * 0.075,
//                           backgroundImage: patientData['image'] != null
//                               ? FileImage(File(patientData['image']))
//                               : const AssetImage("images/patient.avif")
//                                     as ImageProvider,
//                         ),
//                       ),
//                       if (!widget.isReadOnly)
//                         _PressableIcon(
//                           onTap: _pickImage,
//                           child: CircleAvatar(
//                             radius: screenHeight * 0.02,
//                             backgroundColor: const Color(0xffFAFAFA),
//                             child: Icon(
//                               Icons.camera_alt,
//                               size: screenHeight * 0.025,
//                               color: Colors.blue,
//                             ),
//                           ),
//                         ),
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

//   Widget _profileItem(
//     String key,
//     IconData icon,
//     String title,
//     String value,
//     Responsive r,
//   ) {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: r.h(16), horizontal: r.w(16)),
//       margin: EdgeInsets.symmetric(vertical: r.h(6), horizontal: r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(14)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: _iconColor(key), size: r.w(28)),
//           SizedBox(width: r.w(12)),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: r.sp(14),
//                   ),
//                 ),
//                 SizedBox(height: r.h(4)),
//                 Text(
//                   value,
//                   style: TextStyle(color: Colors.grey, fontSize: r.sp(13)),
//                 ),
//               ],
//             ),
//           ),
//         ],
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
//     final r = Responsive(context);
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
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.9))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }



























// import 'dart:io';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'edit_patient_profile_page.dart';

// class PatientProfilePage extends StatefulWidget {
//   final String patientId;
//   final bool isReadOnly;

//   const PatientProfilePage({
//     super.key,
//     required this.patientId,
//     this.isReadOnly = false,
//   });

//   @override
//   State<PatientProfilePage> createState() => _PatientProfilePageState();
// }

// class _PatientProfilePageState extends State<PatientProfilePage> {
//   late Map<String, dynamic> patientData;

//   @override
//   void initState() {
//     super.initState();
//     _loadPatientData();
//   }

//   void _loadPatientData() {
//     patientData = FakePatientsService.getPatientById(widget.patientId) ?? {};
//   }

//   Future<void> _pickImage() async {
//     if (widget.isReadOnly) return;
//     final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       setState(() {
//         patientData['image'] = image.path;
//         FakePatientsService.updatePatient(widget.patientId, {
//           'image': image.path,
//         });
//       });
//     }
//   }

//   Color _iconColor(String key) {
//     switch (key) {
//       case 'patient_id':
//         return Colors.blue;
//       case 'full_name':
//         return Colors.blue;
//       case 'gender':
//         return Colors.blue;
//       case 'date_of_birth':
//         return Colors.blue;
//       case 'email':
//         return Colors.blue;
//       case 'phone':
//         return Colors.blue;
//       case 'address':
//         return Colors.blue;
//       case 'blood_type':
//         return Colors.blue;
//       case 'height':
//         return Colors.blue;
//       case 'weight':
//         return Colors.blue;
//       case 'ssn':
//         return Colors.blue;
//       case 'age':
//         return Colors.blue;
//       default:
//         return Colors.blue;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.isRTL()
//           ? TextDirection.rtl
//           : TextDirection.ltr,
//       child: Scaffold(
//         // backgroundColor: Colors.grey[200],
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: const Color.fromARGB(155, 216, 216, 216),
//           title: const SizedBox(),
//           actions: [
//             if (!widget.isReadOnly)
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: r.w(8)),
//                 child: _PressableIcon(
//                   onTap: () async {
//                     await Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) =>
//                             EditPatientProfilePage(patientId: widget.patientId),
//                       ),
//                     );
//                     setState(() {
//                       _loadPatientData();
//                     });
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(
//                       vertical: r.h(10),
//                       horizontal: r.w(20),
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xEEF5FF),
//                       borderRadius: BorderRadius.circular(r.w(10)),
//                     ),
//                     child: Icon(Icons.edit, color: Colors.blue, size: r.w(20)),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           child: Stack(
//             children: [
//               Container(
//                 height: r.w(120),
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Color.fromARGB(155, 216, 216, 216),
//                       Color.fromARGB(255, 232, 235, 241),
//                     ],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                 ),
//               ),
//               Container(
//                 margin: EdgeInsets.only(top: r.w(80)),
//                 padding: EdgeInsets.only(top: r.w(40), bottom: r.sp(25)),
//                 decoration: const BoxDecoration(
//                   color: Color(0xffFAFAFA),
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
//                 ),
//                 child: Column(
//                   children: [
//                     Text(
//                       patientData['name'] ?? '',
//                       style: TextStyle(
//                         fontSize: r.sp(20),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: r.h(6)),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.location_on,
//                           size: r.w(16),
//                           color: Colors.grey,
//                         ),
//                         SizedBox(width: r.w(4)),
//                         Text(
//                           patientData['address'] ?? '',
//                           style: TextStyle(
//                             color: Colors.grey,
//                             fontSize: r.sp(12),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: r.h(24)),
//                     _profileItem(
//                       'patient_id',
//                       Icons.badge,
//                       LocaleHelper.tr('patient_id'),
//                       patientData['id'] ?? '',
//                       r,
//                     ),
//                     _profileItem(
//                       'full_name',
//                       Icons.person,
//                       LocaleHelper.tr('full_name'),
//                       patientData['name'] ?? '',
//                       r,
//                     ),
//                     _profileItem(
//                       'gender',
//                       Icons.woman,
//                       LocaleHelper.tr('gender'),
//                       patientData['gender'] ?? 'غير محدد',
//                       r,
//                     ),
//                     _profileItem(
//                       'date_of_birth',
//                       Icons.cake,
//                       LocaleHelper.tr('date_of_birth'),
//                       patientData['birth_date'] ?? '',
//                       r,
//                     ),
//                     _profileItem(
//                       'email',
//                       Icons.email,
//                       LocaleHelper.tr('email'),
//                       patientData['email'] ?? '',
//                       r,
//                     ),
//                     _profileItem(
//                       'phone',
//                       Icons.phone,
//                       LocaleHelper.tr('phone'),
//                       patientData['phone'] ?? '',
//                       r,
//                     ),
//                     _profileItem(
//                       'address',
//                       Icons.location_on,
//                       LocaleHelper.tr('address'),
//                       patientData['address'] ?? '',
//                       r,
//                     ),
//                     _profileItem(
//                       'blood_type',
//                       Icons.bloodtype,
//                       LocaleHelper.tr('blood_type'),
//                       patientData['bloodType'] ?? 'غير محدد',
//                       r,
//                     ),
//                     _profileItem(
//                       'height',
//                       Icons.height,
//                       LocaleHelper.tr('height_cm'),
//                       patientData['height'] ?? '',
//                       r,
//                     ),
//                     _profileItem(
//                       'weight',
//                       Icons.monitor_weight,
//                       LocaleHelper.tr('weight_kg'),
//                       patientData['weight'] ?? '',
//                       r,
//                     ),
//                     _profileItem(
//                       'ssn',
//                       Icons.credit_card,
//                       LocaleHelper.tr('ssn'),
//                       patientData['ssn'] ?? '',
//                       r,
//                     ),
//                     _profileItem(
//                       'age',
//                       Icons.numbers,
//                       LocaleHelper.tr('age'),
//                       patientData['age'] ?? '',
//                       r,
//                     ),
//                     SizedBox(height: r.h(30)),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 top: r.h(25),
//                 left: 0,
//                 right: 0,
//                 child: Center(
//                   child: Stack(
//                     alignment: Alignment.bottomRight,
//                     children: [
//                       CircleAvatar(
//                         radius: r.w(60),
//                         backgroundColor: const Color(0xffFAFAFA),
//                         child: CircleAvatar(
//                           radius: r.w(56),
//                           backgroundImage: patientData['image'] != null
//                               ? FileImage(File(patientData['image']))
//                               : const AssetImage("images/patient.avif")
//                                     as ImageProvider,
//                         ),
//                       ),
//                       if (!widget.isReadOnly)
//                         _PressableIcon(
//                           onTap: _pickImage,
//                           child: CircleAvatar(
//                             radius: r.w(16),
//                             backgroundColor: const Color(0xffFAFAFA),
//                             child: Icon(
//                               Icons.camera_alt,
//                               size: r.w(16),
//                               color: Colors.blue,
//                             ),
//                           ),
//                         ),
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

//   Widget _profileItem(
//     String key,
//     IconData icon,
//     String title,
//     String value,
//     Responsive r,
//   ) {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: r.h(16), horizontal: r.w(16)),
//       margin: EdgeInsets.symmetric(vertical: r.h(6), horizontal: r.w(16)),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(r.w(14)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: _iconColor(key), size: r.w(28)),
//           SizedBox(width: r.w(12)),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: r.sp(14),
//                   ),
//                 ),
//                 SizedBox(height: r.h(4)),
//                 Text(
//                   value,
//                   style: TextStyle(color: Colors.grey, fontSize: r.sp(13)),
//                 ),
//               ],
//             ),
//           ),
//         ],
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
//     final r = Responsive(context);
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
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.9))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }
