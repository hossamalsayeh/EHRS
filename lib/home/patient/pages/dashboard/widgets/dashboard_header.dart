import 'dart:io';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const PatientProfilePage(),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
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
            ValueListenableBuilder<String?>(
              valueListenable:
                  PatientSession.profileImagePathNotifier,
              builder: (_, path, __) {
                return CircleAvatar(
                  radius: 22,
                  backgroundImage: path != null
                      ? FileImage(File(path))
                      : const AssetImage("images/patient.avif")
                          as ImageProvider,
                );
              },
            ),

            const SizedBox(width: 10),

            Expanded(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // الاسم
      ValueListenableBuilder<String>(
        valueListenable: PatientSession.nameNotifier,
        builder: (context, name, _) {
          return Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          );
        },
      ),
      const SizedBox(height: 4),
      // رقم المريض
      ValueListenableBuilder<String>(
        valueListenable: PatientSession.patientIdNotifier,
        builder: (context, id, _) {
          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "${LocaleHelper.tr('patient_id')} $id",
              style: const TextStyle(
                fontSize: 11,
                color: Colors.blue,
              ),
            ),
          );
        },
      ),
    ],
  ),
),


            // Expanded(
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Text(
            //         PatientSession.name,
            //         maxLines: 1,
            //         overflow: TextOverflow.ellipsis,
            //         style: const TextStyle(
            //           fontSize: 14,
            //           fontWeight: FontWeight.w600,
            //         ),
            //       ),
            //       const SizedBox(height: 4),
            //       Container(
            //         padding: const EdgeInsets.symmetric(
            //           horizontal: 8,
            //           vertical: 2,
            //         ),
            //         decoration: BoxDecoration(
            //           color: Colors.blue.withOpacity(0.1),
            //           borderRadius: BorderRadius.circular(20),
            //         ),
            //         child: Text(
            //           "${LocaleHelper.tr('patient_id')} ${PatientSession.patientId}",
            //           style: const TextStyle(
            //             fontSize: 11,
            //             color: Colors.blue,
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),

            const Icon(
              Icons.chevron_right,
              size: 20,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}

