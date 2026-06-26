import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/home/patient/pages/medical/imaging/pages/radiology_image_viewer_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'dart:ui' as ui;

class ImagingCard extends StatelessWidget {
  final MedicalRecordModel record;

  const ImagingCard({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);

    final radiology = record.radiology;
    if (radiology == null) return const SizedBox();

    final bool hasReport = (record.clinicalNotes ?? '').isNotEmpty;

    final DateTime scanDate =
        DateTime.tryParse(radiology.date.toString()) ?? DateTime.now();

    final String formattedDate = DateFormat('dd/MM/yyyy').format(scanDate);

    final imageUrl = radiology.imageUrl;
    final downloadUrl = radiology.downloadUrl;

    final bool hasValidUrl = imageUrl.isNotEmpty && imageUrl.startsWith('http');

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
          child: Container(
            margin: EdgeInsets.only(bottom: res.h(16)),
            padding: EdgeInsets.all(res.w(16)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(res.w(16)),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 6),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: res.w(10),
                      vertical: res.h(4),
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(res.w(12)),
                    ),
                    child: Text(
                      formattedDate,
                      style: TextStyle(
                        fontSize: res.sp(10),
                        fontWeight: FontWeight.w500,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: res.h(14)),

                GestureDetector(
                  onTap: hasValidUrl
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RadiologyImageViewerPage(
                                imageUrl: imageUrl,
                                downloadUrl: downloadUrl,
                                scanDate: formattedDate,
                              ),
                            ),
                          );
                        }
                      : null,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(res.w(14)),
                    child: hasValidUrl
                        ? Image.network(
                            imageUrl,
                            height: res.h(180),
                            width: double.infinity,
                            fit: BoxFit.cover,
                          )
                        : Container(
                            height: res.h(180),
                            color: Colors.grey.shade200,
                            child: const Center(
                              child: Icon(Icons.broken_image_outlined),
                            ),
                          ),
                  ),
                ),

                SizedBox(height: res.h(14)),

                /// 📄 Report
                if (hasReport)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(res.w(14)),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(res.w(12)),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      record.clinicalNotes ?? '',
                      style: TextStyle(
                        fontSize: res.sp(12),
                        height: 1.5,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
