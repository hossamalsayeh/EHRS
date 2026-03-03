
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/home/patient/pages/medical/imaging/pages/radiology_image_viewer_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class ImagingCard extends StatelessWidget {
  final MedicalRecordModel record;

  const ImagingCard({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);  

    final radiology = record.radiology;
    if (radiology == null) return const SizedBox();

    final doctor = FakeDoctorsService.getDoctorById(record.doctorId);
    final hasReport = record.clinicalNotes.isNotEmpty;

    ImageProvider doctorImage;
    if (doctor != null && doctor['image'] != null && doctor['image'].toString().isNotEmpty) {
      final img = doctor['image'].toString();
      if (img.startsWith('assets/')) {
        doctorImage = AssetImage(img);
      } else if (img.startsWith('http')) {
        doctorImage = NetworkImage(img);
      } else if (File(img).existsSync()) {
        doctorImage = FileImage(File(img));
      } else {
        doctorImage = const AssetImage('assets/default_doctor.png');
      }
    } else {
      doctorImage = const AssetImage('assets/default_doctor.png');
    }

    final ImageProvider radiologyImage = radiology.image.startsWith('assets/')
        ? AssetImage(radiology.image)
        : FileImage(File(radiology.image));

    final formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.parse(radiology.date));

    return Container(
      margin: EdgeInsets.only(bottom: res.h(16)),
      padding: EdgeInsets.all(res.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(res.w(16)),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Doctor row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: res.sp(14),
                backgroundImage: doctorImage,
              ),
              SizedBox(width: res.w(12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            doctor?['name'] ?? "Unknown Doctor",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: res.sp(12),
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: res.w(10), vertical: res.h(4)),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(res.w(12)),
                          ),
                          child: Text(
                            formattedDate,
                            style: TextStyle(
                              fontSize: res.sp(10),
                              fontWeight: FontWeight.w500,
                              color: Colors.blueAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: res.h(4)),
                    Text(
                      doctor?['specialty'] ?? "",
                      style: TextStyle(color: Colors.grey, fontSize: res.sp(12)),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: res.h(14)),

          /// Radiology image
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RadiologyImageViewerPage(
                    imagePath: radiology.image,
                    scanDate: formattedDate,
                  ),
                ),
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(res.w(14)),
              child: Image(
                image: radiologyImage,
                height: res.h(180),
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          SizedBox(height: res.h(14)),

          if (hasReport)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleHelper.tr('report'),
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: res.sp(14),color: Theme.of(context).primaryColor ),
                ),
                SizedBox(height: res.h(6)),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(res.w(14)),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(res.w(12)),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    record.clinicalNotes,
                    style: TextStyle(
                        fontSize: res.sp(12),
                        height: 1.5,
                        color: Colors.black87),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}








