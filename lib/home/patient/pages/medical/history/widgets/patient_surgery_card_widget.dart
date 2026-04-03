
import 'dart:io';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/core/models/doctor_model.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';

class PatientSurgeryCardWidget extends StatelessWidget {
  final SurgeryModel surgery;
  final Responsive resp;

  const PatientSurgeryCardWidget({
    super.key,
    required this.surgery,
    required this.resp,
  });

  @override
  Widget build(BuildContext context) {
    final r = resp;

    final DoctorModel? doctor =
        FakeDoctorsService.getDoctorById(surgery.doctorId);

    final String doctorName = doctor?.name ?? 'Unknown Doctor';
    final String doctorSpecialty = doctor?.specialty ?? '';
    final String doctorImagePath = doctor?.image ?? '';

    ImageProvider doctorImage;

    if (doctorImagePath.isNotEmpty) {
      if (doctorImagePath.startsWith('http')) {
        doctorImage = NetworkImage(doctorImagePath);
      } else if (doctorImagePath.startsWith('assets/')) {
        doctorImage = AssetImage(doctorImagePath);
      } else if (File(doctorImagePath).existsSync()) {
        doctorImage = FileImage(File(doctorImagePath));
      } else {
        doctorImage = const AssetImage('images/doctor_avatar.png');
      }
    } else {
      doctorImage = const AssetImage('images/doctor_avatar.png');
    }

    final String formattedDate =
        DateFormat('dd/MM/yyyy').format(surgery.date);

    return Container(
      margin: EdgeInsets.only(bottom: r.h(12)),
      padding: EdgeInsets.all(r.w(14)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(14)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: r.sp(18),
                backgroundImage: doctorImage,
              ),

              SizedBox(width: r.w(8)),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctorName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: r.sp(14),
                    ),
                  ),

                  Text(
                    doctor != null
                        ? LocaleHelper.translateLookup(
                            doctorSpecialty,
                            AppLookupTables.specialties,
                          )
                        : "",
                    style: TextStyle(
                      fontSize: r.sp(12),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: r.h(10)),

          Text(
            surgery.surgeryType,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: r.sp(14),
              color: Theme.of(context).primaryColor,
            ),
          ),

          SizedBox(height: r.h(4)),

          Text(
            formattedDate,
            style: TextStyle(
              fontSize: r.sp(12),
              color: Colors.grey.shade600,
            ),
          ),

          SizedBox(height: r.h(10)),

          if (surgery.notes.isNotEmpty)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(r.w(10)),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(r.w(10)),
              ),
              child: Text(
                surgery.notes,
                style: TextStyle(fontSize: r.sp(12)),
              ),
            ),
        ],
      ),
    );
  }
}


