
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class DashboardHeader extends StatefulWidget {
  final String patientId;

  const DashboardHeader({super.key, required this.patientId});

  @override
  State<DashboardHeader> createState() => _DashboardHeaderState();
}

class _DashboardHeaderState extends State<DashboardHeader> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    final PatientModel? patient =
        FakePatientsService.getPatientById(widget.patientId);

    final String name = patient?.name ?? 'Unknown';
    final String id = patient?.id ?? '';
    final String? imagePath = patient?.image;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);

        if (id.isEmpty) return;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PatientProfilePage(patientId: id),
          ),
        );
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform:
            _pressed ? (Matrix4.identity()..scale(0.95)) : Matrix4.identity(),
        padding: EdgeInsets.symmetric(
          horizontal: responsive.w(12),
          vertical: responsive.h(12),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(responsive.w(16)),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            _buildAvatar(responsive, imagePath),
            SizedBox(width: responsive.w(10)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: responsive.sp(14),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: responsive.h(4)),

                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: responsive.w(8),
                      vertical: responsive.h(2),
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(responsive.w(20)),
                    ),
                    child: Text(
                      "${LocaleHelper.tr('patient_id')} $id",
                      style: TextStyle(
                        fontSize: responsive.sp(10),
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.chevron_right,
              size: responsive.w(20),
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- CLEAN AVATAR HANDLING
  Widget _buildAvatar(Responsive responsive, String? imagePath) {
    final ImageProvider imageProvider;

    if (imagePath != null &&
        imagePath.isNotEmpty &&
        File(imagePath).existsSync()) {
      imageProvider = FileImage(File(imagePath));
    } else {
      imageProvider = const AssetImage("images/patient.avif");
    }

    return Container(
      width: responsive.w(44),
      height: responsive.w(44),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(responsive.w(22)),
        image: DecorationImage(
          image: imageProvider,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}



















// import 'dart:io';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class DashboardHeader extends StatefulWidget {
//   final String patientId;

//   const DashboardHeader({super.key, required this.patientId});

//   @override
//   State<DashboardHeader> createState() => _DashboardHeaderState();
// }

// class _DashboardHeaderState extends State<DashboardHeader> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);
//     final patient = FakePatientsService.getPatientById(widget.patientId) ?? {};
//     final name = patient['name'] ?? 'Unknown';
//     final patientId = patient['id'] ?? '';
//     final imagePath = patient['image'];

//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) {
//         setState(() => _pressed = false);
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => PatientProfilePage(patientId: patientId),
//           ),
//         );
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.95))
//             : Matrix4.identity(),
//         padding: EdgeInsets.symmetric(
//             horizontal: responsive.w(12), vertical: responsive.h(12)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(responsive.w(16)),
//           boxShadow: const [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 6,
//               offset: Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: responsive.w(44),
//               height: responsive.w(44),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(responsive.w(22)),
//                 image: DecorationImage(
//                   image: imagePath != null && File(imagePath).existsSync()
//                       ? FileImage(File(imagePath))
//                       : const AssetImage("images/patient.avif")
//                           as ImageProvider,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(width: responsive.w(10)),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     name,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontSize: responsive.sp(14),
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   SizedBox(height: responsive.h(4)),
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                         horizontal: responsive.w(8),
//                         vertical: responsive.h(2)),
//                     decoration: BoxDecoration(
//                       color: Colors.blue.withOpacity(0.1),
//                       borderRadius:
//                           BorderRadius.circular(responsive.w(20)),
//                     ),
//                     child: Text(
//                       "${LocaleHelper.tr('patient_id')} $patientId",
//                       style: TextStyle(
//                         fontSize: responsive.sp(10),
//                         color: Colors.blue,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Icon(Icons.chevron_right,
//                 size: responsive.w(20), color: Colors.grey),
//           ],
//         ),
//       ),
//     );
//   }
// }







