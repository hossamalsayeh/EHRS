import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/home/patient/pages/medical/prescriptions/pages/prescription_image_viewer_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'dart:ui' as ui;

class PrescriptionCard extends StatefulWidget {
  final MedicalRecordModel record;

  const PrescriptionCard({super.key, required this.record});

  @override
  State<PrescriptionCard> createState() => _PrescriptionCardState();
}

class _PrescriptionCardState extends State<PrescriptionCard> {
  bool _doctorImageFailed = false;

  String _translateSpecialty(BuildContext context, String value) {
    return LocaleHelper.translateLookup(
      value,
      AppLookupTables.specialties,
    );
  }

  @override
  Widget build(BuildContext context) {
    final record = widget.record;
    final r = Responsive(context);

    final prescription = record.prescription;
    final String formattedDate = DateFormat('dd/MM/yyyy').format(record.date);

    final imageUrl = prescription?.imageUrl ?? '';
    final downloadUrl = prescription?.downloadUrl ?? '';

    final String? doctorImgUrl = record.doctorImageUrl;
    final bool hasDoctorImage = !_doctorImageFailed &&
        doctorImgUrl != null &&
        doctorImgUrl.isNotEmpty &&
        doctorImgUrl.startsWith('http');

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
          child: TweenAnimationBuilder<double>(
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
                  BoxShadow(color: Colors.black12, blurRadius: 6),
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
                        backgroundColor: Colors.grey.shade200,
                        backgroundImage: hasDoctorImage
                            ? NetworkImage(doctorImgUrl) as ImageProvider
                            : const AssetImage('images/doctor_avatar.png'),
                        onBackgroundImageError: hasDoctorImage
                            ? (_, __) {
                                if (mounted) {
                                  setState(() => _doctorImageFailed = true);
                                }
                              }
                            : null,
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
                                    record.doctorName.isNotEmpty
                                        ? record.doctorName
                                        : LocaleHelper.tr('doctor'),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: r.sp(12),
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: r.w(10),
                                    vertical: r.h(4),
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        AppTheme.primaryColor.withOpacity(0.12),
                                    borderRadius:
                                        BorderRadius.circular(r.w(12)),
                                  ),
                                  child: Text(
                                    formattedDate,
                                    style: TextStyle(
                                      fontSize: r.sp(10),
                                      fontWeight: FontWeight.w500,
                                      color: AppTheme.primaryColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: r.h(4)),
                            Text(
                              record.doctorSpecialization?.isNotEmpty == true
                                  ? _translateSpecialty(
                                      context,
                                      record.doctorSpecialization!,
                                    )
                                  : '',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: r.sp(12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: r.h(14)),
                  if (imageUrl.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PrescriptionImageViewerPage(
                              imageUrl: imageUrl,
                              downloadUrl: downloadUrl,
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
                        child: imageUrl.startsWith('http')
                            ? Image.network(
                                imageUrl,
                                height: r.h(180),
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  height: r.h(180),
                                  color: Colors.grey.shade200,
                                  child: const Center(
                                    child: Icon(Icons.image_not_supported,
                                        size: 40),
                                  ),
                                ),
                              )
                            : Container(
                                height: r.h(180),
                                color: Colors.grey.shade200,
                                child: const Center(
                                  child:
                                      Icon(Icons.image_not_supported, size: 40),
                                ),
                              ),
                      ),
                    ),
                  if (imageUrl.isNotEmpty) SizedBox(height: r.h(14)),
                  if (record.chiefComplaint?.isNotEmpty == true)
                    _buildDetailContainer(
                      context,
                      LocaleHelper.tr('chiefComplaint'),
                      record.chiefComplaint!,
                      r,
                    ),
                  if (record.diagnosis?.isNotEmpty == true)
                    _buildDetailContainer(
                      context,
                      LocaleHelper.tr('diagnosis'),
                      record.diagnosis!,
                      r,
                    ),
                  if (record.treatment?.isNotEmpty == true)
                    _buildDetailContainer(
                      context,
                      LocaleHelper.tr('treatment'),
                      record.treatment!,
                      r,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailContainer(
    BuildContext context,
    String title,
    String content,
    Responsive r,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: r.sp(13),
            color: Theme.of(context).primaryColor,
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
