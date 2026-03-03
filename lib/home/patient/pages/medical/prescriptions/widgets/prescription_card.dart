
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/home/patient/pages/medical/prescriptions/pages/prescription_image_viewer_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PrescriptionCard extends StatelessWidget {
  final MedicalRecordModel record;

  const PrescriptionCard({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final doctor = FakeDoctorsService.getDoctorById(record.doctorId);
    final prescription = record.prescription;

    ImageProvider doctorImage;
    if (doctor != null &&
        doctor['image'] != null &&
        doctor['image'].toString().isNotEmpty) {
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

    final ImageProvider? prescriptionImage =
        (prescription != null && prescription.image.isNotEmpty)
            ? (prescription.image.startsWith('assets/')
                ? AssetImage(prescription.image)
                : FileImage(File(prescription.image)) as ImageProvider)
            : null;

    final String formattedDate =
        DateFormat('dd/MM/yyyy').format(record.date);

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 350),
      tween: Tween(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, r.h(20) * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: r.w(16)),
        padding: EdgeInsets.all(r.w(16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(16)),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6)
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: r.sp(14),
                  backgroundImage: doctorImage,
                ),
                SizedBox(width: r.w(12)),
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
                                fontSize: r.sp(12),
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: r.w(10),
                              vertical: r.h(4),
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.12),
                              borderRadius:
                                  BorderRadius.circular(r.w(12)),
                            ),
                            child: Text(
                              formattedDate,
                              style: TextStyle(
                                fontSize: r.sp(10),
                                fontWeight: FontWeight.w500,
                                color: Colors.blueAccent,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: r.h(6)),
                      Text(
                        doctor?['specialty'] ?? "",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: r.sp(11),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: r.h(14)),

            /// Prescription image
            if (prescriptionImage != null)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PrescriptionImageViewerPage(
                        imagePath: prescription!.image,
                        date: formattedDate,
                        chiefComplaint: record.chiefComplaint,
                        diagnosis: record.diagnosis,
                        treatment: record.treatment,
                      ),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(r.w(12)),
                  child: Image(
                    image: prescriptionImage,
                    height: r.h(180),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

            SizedBox(height: r.h(14)),

            /// Details
            if (record.chiefComplaint != null &&
                record.chiefComplaint!.isNotEmpty)
              _buildDetailContainer(
                context,
                LocaleHelper.tr('chiefComplaint'),
                record.chiefComplaint!,
              ),
            if (record.diagnosis != null &&
                record.diagnosis!.isNotEmpty)
              _buildDetailContainer(
                context,
                LocaleHelper.tr('diagnosis'),
                record.diagnosis!,
              ),
            if (record.treatment != null &&
                record.treatment!.isNotEmpty)
              _buildDetailContainer(
                context,
                LocaleHelper.tr('treatment'),
                record.treatment!,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailContainer(
      BuildContext context, String title, String content) {
    final r = Responsive(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: r.sp(13),
            color: Theme.of(context).primaryColor
          ),
        ),
        SizedBox(height: r.h(6)),
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(bottom: r.h(14)),
          padding: EdgeInsets.all(r.w(14)),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(r.w(12)),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Text(
            content,
            style: TextStyle(
              fontSize: r.sp(12),
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}











